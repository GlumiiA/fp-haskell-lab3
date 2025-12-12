{-# LANGUAGE OverloadedStrings #-}

-- | Вывод результатов
module Output 
  ( formatOutput
  , printResults
  ) where

import Types
import Text.Printf (printf)

-- | Форматирование результата
formatOutput :: String -> Point -> String
formatOutput methodName (Point x y) = 
  printf "%s: %.10g %.10g" methodName x y

-- | Печать результатов
printResults :: [(String, Point)] -> IO ()
printResults = mapM_ (putStrLn . uncurry formatOutput)
