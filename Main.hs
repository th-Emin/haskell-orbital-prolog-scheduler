-- This code write for Principles of Programming Languages Homework 2
-- th-Emin

module Main where

import Orbital2D.Types
import Orbital2D.Maneuvers

sunMu :: Mu
sunMu = MetersCubedPerSecondSquared 1.32712440018e20

sun :: Body
sun = Body { bodyName = "Sun", bodyMu = sunMu }

earthRadius :: Radius
earthRadius = Meters 1.495978707e11

jupiterRadius :: Radius
jupiterRadius = Meters 7.7834e11

plutoRadius :: Radius
plutoRadius = Meters 5.90638e12

oortCloudRadius :: Radius
oortCloudRadius = Meters 1.5e14

earthOrbit :: Orbit
earthOrbit = Orbit { orbitBody = sun, orbitRadius = earthRadius }

jupiterOrbit :: Orbit
jupiterOrbit = Orbit { orbitBody = sun, orbitRadius = jupiterRadius }

plutoOrbit :: Orbit
plutoOrbit = Orbit { orbitBody = sun, orbitRadius = plutoRadius }

printResult :: String -> TransferResult -> IO ()
printResult name (TransferResult _ _ (MetersPerSecond v1) (MetersPerSecond v2) optV3 (MetersPerSecond tot) (Seconds tof)) = do
    putStrLn $ name
    putStrLn $ "  Burn 1 Δv:      " ++ show v1 ++ " m/s"
    putStrLn $ "  Burn 2 Δv:      " ++ show v2 ++ " m/s"
    case optV3 of
        Just (MetersPerSecond v3) -> putStrLn $ "  Burn 3 Δv:      " ++ show v3 ++ " m/s"
        Nothing                   -> return ()
    putStrLn $ "  Total Δv:       " ++ show tot ++ " m/s"
    let years = tof / (3600 * 24 * 365.25)
    putStrLn $ "  Time of Flight: " ++ show years ++ " years (" ++ show tof ++ " s)"
    putStrLn "----------------------------------------"

main :: IO ()
main = do
    putStrLn "=== Interplanetary Maneuver Calculator ===\n"
    putStrLn "----------------------------------------"
    let hohmannEarthToJupiter = calculateHohmannTransfer earthOrbit jupiterOrbit
    printResult "Hohmann Transfer (Earth -> Jupiter)" hohmannEarthToJupiter
    let hohmannEarthToPluto = calculateHohmannTransfer earthOrbit plutoOrbit
    printResult "Hohmann Transfer (Earth -> Pluto)" hohmannEarthToPluto
    let biEllipticalEarthToPluto = calculateBiEllipticalTransfer earthOrbit plutoOrbit oortCloudRadius
    printResult "Bi-Elliptical Transfer (Earth -> Pluto via Oort Cloud)" biEllipticalEarthToPluto
