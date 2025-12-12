-- | Тесты для модулей интерполяции
module Main (main) where

import Test.HUnit
import Types
import Parser
import Interpolation
import Generator

-- Тесты для парсера
testParsePoint1 :: Test
testParsePoint1 = TestCase $ 
  assertEqual "Parse point with semicolon" 
    (Right $ Point 1.0 2.0) 
    (parsePoint "1.0;2.0")

testParsePoint2 :: Test
testParsePoint2 = TestCase $ 
  assertEqual "Parse point with tab" 
    (Right $ Point 3.5 4.5) 
    (parsePoint "3.5\t4.5")

testParsePoint3 :: Test
testParsePoint3 = TestCase $ 
  assertEqual "Parse point with space" 
    (Right $ Point 0.0 0.0) 
    (parsePoint "0.0 0.0")

-- Тесты для линейной интерполяции
testLinearInterpolation1 :: Test
testLinearInterpolation1 = TestCase $ do
  let p1 = Point 0.0 0.0
      p2 = Point 1.0 1.0
      result = linearInterpolate [p1, p2] 0.5
  assertEqual "Linear interpolation at 0.5" (Just 0.5) result

testLinearInterpolation2 :: Test
testLinearInterpolation2 = TestCase $ do
  let p1 = Point 0.0 0.0
      p2 = Point 2.0 4.0
      result = linearInterpolate [p1, p2] 1.0
  assertEqual "Linear interpolation at 1.0" (Just 2.0) result

-- Тесты для генератора точек
testGeneratePoints :: Test
testGeneratePoints = TestCase $ do
  let points = generatePoints 0.0 2.0 0.5
  assertEqual "Generate points from 0 to 2 with step 0.5" 
    [0.0, 0.5, 1.0, 1.5, 2.0] points

-- Группировка тестов
tests :: Test
tests = TestList
  [ TestLabel "Parse point with semicolon" testParsePoint1
  , TestLabel "Parse point with tab" testParsePoint2
  , TestLabel "Parse point with space" testParsePoint3
  , TestLabel "Linear interpolation 1" testLinearInterpolation1
  , TestLabel "Linear interpolation 2" testLinearInterpolation2
  , TestLabel "Generate points" testGeneratePoints
  ]

main :: IO ()
main = do
  counts <- runTestTT tests
  print counts
