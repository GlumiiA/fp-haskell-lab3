-- | Алгоритмы интерполяции
module Interpolation 
  ( interpolate
  , linearInterpolate
  , newtonInterpolate
  ) where

import Types

-- | Основная функция интерполяции
interpolate :: InterpolationMethod -> [Point] -> Double -> Maybe Double
interpolate Linear pts x = linearInterpolate pts x
interpolate (Newton n) pts x = newtonInterpolate n pts x

-- | Линейная интерполяция
-- Для заданного x находим два ближайших значения и интерполируем между ними
linearInterpolate :: [Point] -> Double -> Maybe Double
linearInterpolate [] _ = Nothing
linearInterpolate [p] _ = Just (pointY p)
linearInterpolate pts x = 
  case findSegment pts x of
    Nothing -> Nothing
    Just (p1, p2) -> Just $ interpolateLinear p1 p2 x

-- | Поиск сегмента для интерполяции
findSegment :: [Point] -> Double -> Maybe (Point, Point)
findSegment [] _ = Nothing
findSegment [_] _ = Nothing
findSegment (p1:p2:rest) x
  | x >= pointX p1 && x <= pointX p2 = Just (p1, p2)
  | x < pointX p1 = Just (p1, p2)  -- Экстраполяция слева
  | otherwise = case findSegment (p2:rest) x of
      Nothing -> Just (p1, p2)  -- Экстраполяция справа
      result -> result

-- | Линейная интерполяция между двумя точками
interpolateLinear :: Point -> Point -> Double -> Double
interpolateLinear (Point x1 y1) (Point x2 y2) x =
  if x2 == x1
  then y1
  else y1 + (y2 - y1) * (x - x1) / (x2 - x1)

-- | Интерполяция многочленом Ньютона
-- n - количество точек для интерполяции
newtonInterpolate :: Int -> [Point] -> Double -> Maybe Double
newtonInterpolate n pts x
  | length pts < n = Nothing
  | otherwise = 
      let window = selectWindow n pts x
      in Just $ newtonPolynomial window x

-- | Выбор окна из n точек вокруг заданного x
selectWindow :: Int -> [Point] -> Double -> [Point]
selectWindow n pts x = 
  let sorted = pts
      -- Находим индекс ближайшей точки
      distances = map (\p -> abs (pointX p - x)) sorted
      paired = zip distances sorted
      sortedByDist = map snd $ 
                     sortBy (\(d1, _) (d2, _) -> compare d1 d2) paired
  in take n sortedByDist
  where
    sortBy _ [] = []
    sortBy cmp (x':xs) = 
      let smaller = sortBy cmp [a | a <- xs, cmp a x' == LT || cmp a x' == EQ]
          larger  = sortBy cmp [a | a <- xs, cmp a x' == GT]
      in smaller ++ [x'] ++ larger

-- | Вычисление многочлена Ньютона
newtonPolynomial :: [Point] -> Double -> Double
newtonPolynomial [] _ = 0
newtonPolynomial pts x = 
  let xs = map pointX pts
      ys = map pointY pts
      coeffs = dividedDifferences ys xs
  in evaluateNewton coeffs xs x

-- | Вычисление разделенных разностей
dividedDifferences :: [Double] -> [Double] -> [Double]
dividedDifferences ys xs = 
  let n = length ys
      table = [ys]
      buildTable prevRow k
        | k >= n = []
        | otherwise = 
            let newRow = zipWith (\a b -> (b - a) / (xs !! k - xs !! (k - length prevRow))) 
                                 prevRow (drop 1 prevRow)
            in newRow : buildTable newRow (k + 1)
  in case table ++ buildTable ys 1 of
       [] -> []
       rows -> map (\row -> case row of [] -> 0; (h:_) -> h) rows

-- | Вычисление значения многочлена Ньютона
evaluateNewton :: [Double] -> [Double] -> Double -> Double
evaluateNewton [] _ _ = 0
evaluateNewton (c:cs) xs x = c + evaluateNewtonRec cs xs x 1
  where
    evaluateNewtonRec [] _ _ _ = 0
    evaluateNewtonRec (coeff:coeffs) xList xVal prod =
      let newProd = prod * (xVal - (xList !! (length cs - length coeffs)))
      in coeff * newProd + evaluateNewtonRec coeffs xList xVal newProd
