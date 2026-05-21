-- This code write for Principles of Programming Languages Homework 2
-- th-Emin

module Orbital2D.Physics 
( SemiMajorAxis
, calcSemiMajorAxis
, circularVelocity
, visViva
, halfOrbitalPeriod
) where

import Orbital2D.Types

type SemiMajorAxis = Radius

calcSemiMajorAxis :: Radius -> Radius -> SemiMajorAxis
calcSemiMajorAxis (Meters r1) (Meters r2) = 
  Meters $ (r1 + r2) / 2.0

circularVelocity :: Mu -> Radius -> Velocity
circularVelocity (MetersCubedPerSecondSquared mu) (Meters r) =
  MetersPerSecond $ sqrt (mu / r)

visViva :: Mu -> Radius -> SemiMajorAxis -> Velocity
visViva (MetersCubedPerSecondSquared mu) (Meters r) (Meters a) =
  MetersPerSecond $ sqrt (mu * (2.0 / r - 1.0 / a))

halfOrbitalPeriod :: Mu -> SemiMajorAxis -> Time
halfOrbitalPeriod (MetersCubedPerSecondSquared mu) (Meters a) = 
  Seconds $ pi * sqrt ((a ^ 3) / mu)
