{-# LANGUAGE OverloadedStrings #-}

-- | Парсинг входных данных и аргументов командной строки
module Parser 
  ( parseArgs
  , parsePoint
  , parseInput
  ) where

import Types
import Data.List.Split (splitOn)

-- | Парсинг аргументов командной строки
parseArgs :: [String] -> Either String Config
parseArgs args = do
  methods <- parseMethods args
  step <- parseStep args
  return $ Config methods step

-- | Парсинг методов интерполяции
parseMethods :: [String] -> Either String [InterpolationMethod]
parseMethods args = 
  let methods = if "--linear" `elem` args 
                then [Linear] 
                else []
      newtonMethods = parseNewtonMethods args
  in if null (methods ++ newtonMethods)
     then Left "No interpolation method specified. Use --linear or --newton -n N"
     else Right (methods ++ newtonMethods)

-- | Парсинг метода Ньютона
parseNewtonMethods :: [String] -> [InterpolationMethod]
parseNewtonMethods [] = []
parseNewtonMethods ("--newton":"-n":n:rest) = 
  case reads n of
    [(num, "")] | num > 1 -> Newton num : parseNewtonMethods rest
    _ -> parseNewtonMethods rest
parseNewtonMethods (_:rest) = parseNewtonMethods rest

-- | Парсинг шага дискретизации
parseStep :: [String] -> Either String Double
parseStep args = 
  case findStep args of
    Nothing -> Left "Step not specified. Use --step VALUE"
    Just s -> case reads s of
      [(val, "")] | val > 0 -> Right val
      _ -> Left $ "Invalid step value: " ++ s

-- | Поиск значения шага
findStep :: [String] -> Maybe String
findStep [] = Nothing
findStep ("--step":val:_) = Just val
findStep (_:rest) = findStep rest

-- | Парсинг строки с точкой
parsePoint :: String -> Either String Point
parsePoint line = 
  let trimmed = trim line
      delimiters = [";", "\t", " "]
      tryParse [] = Left $ "Cannot parse point: " ++ line
      tryParse (d:ds) = 
        case splitOn d trimmed of
          [xs, ys] -> case (reads xs, reads ys) of
            ([(x, "")], [(y, "")]) -> Right $ Point x y
            _ -> tryParse ds
          _ -> tryParse ds
  in tryParse delimiters

-- | Удаление пробелов в начале и конце строки
trim :: String -> String
trim = f . f
  where f = reverse . dropWhile (\c -> c `elem` (" \t\r\n" :: String))

-- | Парсинг всего входного потока
parseInput :: String -> Either String [Point]
parseInput input = 
  let linesOfInput = filter (not . null) $ map trim $ lines input
  in mapM parsePoint linesOfInput
