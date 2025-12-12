-- | Потоковая обработка данных
module StreamProcessor 
  ( processStream
  , Window(..)
  , processWindow
  ) where

import Types
import Interpolation
import Generator

-- | Окно данных для обработки
data Window = Window
  { windowPoints :: [Point]        -- ^ Точки в окне
  , windowMethod :: InterpolationMethod  -- ^ Метод интерполяции
  , windowStep :: Double           -- ^ Шаг дискретизации
  } deriving (Show)

-- | Обработка потока точек
-- Возвращает список результатов интерполяции
processStream :: Config -> [Point] -> [(String, Point)]
processStream cfg points = 
  concatMap (processMethod cfg points) (cfgMethods cfg)

-- | Обработка одним методом
processMethod :: Config -> [Point] -> InterpolationMethod -> [(String, Point)]
processMethod cfg points method =
  let name = methodName method
      windowSize = getWindowSize method
  in processWithWindows name windowSize (cfgStep cfg) method points

-- | Получение размера окна для метода
getWindowSize :: InterpolationMethod -> Int
getWindowSize Linear = 2
getWindowSize (Newton n) = n

-- | Получение имени метода
methodName :: InterpolationMethod -> String
methodName Linear = "linear"
methodName (Newton _) = "newton"

-- | Обработка с использованием скользящего окна
processWithWindows :: String -> Int -> Double -> InterpolationMethod -> [Point] -> [(String, Point)]
processWithWindows name windowSize step method points
  | length points < windowSize = []
  | otherwise = 
      let windows = buildWindows windowSize points
      in concatMap (processWindow name step method) windows

-- | Построение скользящих окон
buildWindows :: Int -> [Point] -> [[Point]]
buildWindows n pts
  | length pts < n = []
  | length pts == n = [pts]
  | otherwise = take n pts : buildWindows n (drop 1 pts)

-- | Обработка одного окна
processWindow :: String -> Double -> InterpolationMethod -> [Point] -> [(String, Point)]
processWindow name step method window =
  let xMin = minimum $ map pointX window
      xMax = maximum $ map pointX window
      -- Для первого и последнего окна интерполируем все точки
      -- Для средних окон - только центральную область
      xPoints = if isFirstOrLastWindow window
                then generatePoints xMin xMax step
                else generateCenterPoints window step
  in [(name, Point x y) | x <- xPoints, 
                          Just y <- [interpolate method window x]]

-- | Проверка, является ли окно первым или последним
isFirstOrLastWindow :: [Point] -> Bool
isFirstOrLastWindow _ = False  -- Упрощенная версия

-- | Генерация точек в центральной области окна
generateCenterPoints :: [Point] -> Double -> [Double]
generateCenterPoints window step =
  let xs = map pointX window
      xMin = minimum xs
      xMax = maximum xs
      center = (xMin + xMax) / 2
      range = (xMax - xMin) / 4  -- Интерполируем в центральной четверти
  in generatePoints (center - range) (center + range) step
