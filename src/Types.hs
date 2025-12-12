-- | Типы данных для лабораторной работы по интерполяции
module Types where

-- | Точка на плоскости (x, y)
data Point = Point 
  { pointX :: Double
  , pointY :: Double
  } deriving (Show, Eq)

-- | Метод интерполяции
data InterpolationMethod 
  = Linear      -- ^ Линейная интерполяция
  | Newton Int  -- ^ Интерполяционный многочлен Ньютона (n точек)
  deriving (Show, Eq)

-- | Конфигурация приложения
data Config = Config
  { cfgMethods :: [InterpolationMethod]  -- ^ Методы интерполяции
  , cfgStep :: Double                    -- ^ Шаг дискретизации
  } deriving (Show, Eq)
