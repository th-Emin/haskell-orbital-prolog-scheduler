-- This code write for Principles of Programming Languages Homework 2
-- th-Emin

module Orbital2D.Maneuvers
( calculateHohmannTransfer
, calculateBiEllipticalTransfer
) where

import Orbital2D.Physics
import Orbital2D.Types

calculateHohmannTransfer :: Orbit -> Orbit -> TransferResult
calculateHohmannTransfer start target = 
  let mu      = bodyMu (orbitBody start)
      r1      = orbitRadius start
      r2      = orbitRadius target
      aTrans  = calcSemiMajorAxis r1 r2
      vCirc1  = circularVelocity mu r1
      vCirc2  = circularVelocity mu r2
      vTrans1 = visViva mu r1 aTrans  
      vTrans2 = visViva mu r2 aTrans 
      deltaV1 = abs (vTrans1 - vCirc1)
      deltaV2 = abs (vCirc2 - vTrans2)
      total   = deltaV1 + deltaV2
      tof     = halfOrbitalPeriod mu aTrans
  in TransferResult
    { startOrbit   = start
    , targetOrbit  = target
    , dv1          = deltaV1
    , dv2          = deltaV2
    , dv3          = Nothing
    , totalDv      = total
    , timeOfFlight = tof
    }

calculateBiEllipticalTransfer :: Orbit -> Orbit -> Radius ->  TransferResult
calculateBiEllipticalTransfer start target rApo = 
  let mu = bodyMu (orbitBody start)
      r1 = orbitRadius start
      r2 = orbitRadius target
      a1 = calcSemiMajorAxis r1 rApo
      a2 = calcSemiMajorAxis r2 rApo
      v1Circ = circularVelocity mu r1
      v2Circ = circularVelocity mu r2
      vT1Peri = visViva mu r1 a1
      vT2Peri = visViva mu r2 a2
      vT1Apo = visViva mu rApo a1
      vT2Apo = visViva mu rApo a2
      deltaV1 = abs (vT1Peri - v1Circ)
      deltaV2 = abs (vT2Apo - vT1Apo)
      deltaV3 = abs (v2Circ - vT2Peri)
      total = deltaV1 + deltaV2 + deltaV3
      tof1 = halfOrbitalPeriod mu a1
      tof2 = halfOrbitalPeriod mu a2
      totalTof = tof1 + tof2
    in TransferResult
      { startOrbit   = start
      , targetOrbit  = target
      , dv1          = deltaV1
      , dv2          = deltaV2
      , dv3          = Just deltaV3
      , totalDv      = total
      , timeOfFlight = totalTof
      }
