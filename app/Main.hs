-- | Главный модуль приложения
module Main where

import System.Environment (getArgs)
import System.IO (hFlush, stdout, isEOF)
import Types
import Parser
import Interpolation
import Generator
import Output

main :: IO ()
main = do
  -- Парсинг аргументов командной строки
  args <- getArgs
  case parseArgs args of
    Left err -> putStrLn $ "Error: " ++ err
    Right cfg -> runInterpolation cfg

-- | Запуск интерполяции в потоковом режиме
runInterpolation :: Config -> IO ()
runInterpolation cfg = 
  processLines cfg [] 0

-- | Обработка строк ввода
processLines :: Config -> [Point] -> Int -> IO ()
processLines cfg accPoints lastOutput = do
  eof <- isEOF
  if eof
    then do
      -- В конце вывести оставшиеся результаты
      let finalResults = processFinalWindow cfg accPoints
      printResults finalResults
    else do
      line <- getLine
      case parsePoint line of
        Left err -> do
          putStrLn $ "Parse error: " ++ err
          processLines cfg accPoints lastOutput
        Right point -> do
          let newPoints = accPoints ++ [point]
          -- Обрабатываем с учетом окна
          let (results, newLastOutput) = processIncremental cfg accPoints newPoints lastOutput
          printResults results
          hFlush stdout
          processLines cfg newPoints newLastOutput

-- | Инкрементальная обработка с окном
processIncremental :: Config -> [Point] -> [Point] -> Int -> ([(String, Point)], Int)
processIncremental cfg oldPoints newPoints lastOutput =
  let methods = cfgMethods cfg
      step = cfgStep cfg
      results = concatMap (\m -> processWithMethod m step oldPoints newPoints) methods
      newLastOutput = lastOutput + length results
  in (results, newLastOutput)

-- | Обработка одним методом
processWithMethod :: InterpolationMethod -> Double -> [Point] -> [Point] -> [(String, Point)]
processWithMethod method step oldPoints newPoints =
  let name = methodName method
      windowSize = getWindowSize method
      n = length newPoints
  in if n < windowSize
     then []
     else 
       let window = takeWindow windowSize newPoints
       in case (window, reverse window) of
            ([], _) -> []
            (_, []) -> []
            (first:_, lastPt:_) -> 
              let xMin = pointX first
                  xMax = pointX lastPt
                  -- Определяем диапазон для интерполяции
                  xPoints = if length oldPoints < windowSize
                            then generatePoints xMin xMax step  -- Первое окно - все точки
                            else [xMax]  -- Последующие окна - только новая точка
              in [(name, Point x y) | x <- xPoints,
                                      Just y <- [interpolate method window x]]

-- | Обработка финального окна (после EOF)
processFinalWindow :: Config -> [Point] -> [(String, Point)]
processFinalWindow cfg points =
  let methods = cfgMethods cfg
      step = cfgStep cfg
  in concatMap (\m -> processFinal m step points) methods

-- | Обработка финального окна для одного метода
processFinal :: InterpolationMethod -> Double -> [Point] -> [(String, Point)]
processFinal method _step points =
  let name = methodName method
      windowSize = getWindowSize method
      n = length points
  in if n < windowSize
     then []
     else
       let _window = takeWindow windowSize points
           -- В конце выводим оставшиеся точки с шагом
           xPoints = []  -- Не выводим дополнительные точки в конце
       in [(name, Point x y) | x <- xPoints,
                               Just y <- [interpolate method _window x]]

-- | Взять последние n точек
takeWindow :: Int -> [Point] -> [Point]
takeWindow n pts = drop (length pts - n) pts

-- | Получение имени метода
methodName :: InterpolationMethod -> String
methodName Linear = "linear"
methodName (Newton _) = "newton"

-- | Получение размера окна
getWindowSize :: InterpolationMethod -> Int
getWindowSize Linear = 2
getWindowSize (Newton n) = n
