-- This code write for Principles of Programming Languages Homework 2
-- th-Emin

module Orbital2D.Types 
( Radius(..)
, Velocity(..)
, Mu(..)
, Mass(..)
, Time(..)
, Body(..)
, Orbit(..)
, TransferResult(..)
) where

newtype Radius = Meters Double deriving (Show, Eq, Ord, Num)
newtype Velocity = MetersPerSecond Double deriving (Show, Eq, Ord, Num)
newtype Mu = MetersCubedPerSecondSquared Double deriving (Show, Eq, Ord, Num)
newtype Mass = Kilograms Double deriving (Show, Eq, Ord, Num)
newtype Time = Seconds Double deriving (Show, Eq, Ord, Num)

data Body = Body { bodyName :: String, bodyMu :: Mu } deriving (Show, Eq)
data Orbit = Orbit { orbitBody :: Body, orbitRadius :: Radius } deriving (Show, Eq)

data TransferResult = TransferResult
  { startOrbit   :: Orbit
  , targetOrbit  :: Orbit
  , dv1          :: Velocity
  , dv2          :: Velocity
  , dv3          :: Maybe Velocity
  , totalDv      :: Velocity
  , timeOfFlight :: Time
  } deriving (Show, Eq)
