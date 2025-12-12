-- | Генератор точек для интерполяции
module Generator 
  ( generatePoints
  , pointsBetween
  ) where

-- | Генерация последовательности точек с заданным шагом
generatePoints :: Double -> Double -> Double -> [Double]
generatePoints start end step = 
  takeWhile (<= end) $ iterate (+ step) start

-- | Генерация точек между двумя значениями
pointsBetween :: Double -> Double -> Double -> [Double]
pointsBetween x1 x2 step
  | x1 >= x2 = []
  | otherwise = generatePoints x1 x2 step
