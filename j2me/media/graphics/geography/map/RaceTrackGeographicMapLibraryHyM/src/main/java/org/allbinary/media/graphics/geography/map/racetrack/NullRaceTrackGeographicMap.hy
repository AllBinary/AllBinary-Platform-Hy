; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
;  
; By agreeing to this license you and any business entity you represent are 
; legally bound to the AllBinary Open License Version 1 legal agreement. 
;  
; You may obtain the AllBinary Open License Version 1 legal agreement from 
; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;  
; Created By: Travis Berthelot 
;   
; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface [RaceTrackGeographicMapInterface])
(defclass NullRaceTrackGeographicMap [RaceTrackGeographicMapInterface]
  (setv #^ NullRaceTrackGeographicMap NULL_RACE_TRACK_GEOGRAPHIC_MAP None)
  (defn getId [self]
    (raise (RuntimeError)))
  (defn getName [self]
    (raise (RuntimeError)))
  (defn reset [self]
    (raise (RuntimeError)))
  (defn getAllBinaryTiledLayer [self]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (raise (RuntimeError)))
  (defn getCellPositionsAt [self layer currentCellPositionArray cellPositionArray]
    (import org.allbinary.layer.Layer [Layer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getCellPositionAtXY [self x y]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getCellPositionAtXYNoThrow [self x y]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getCellTypeFromMapCellTypeInt [self cellTypeId]
    (raise (RuntimeError)))
  (defn getCellTypeAtXY [self x y]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (raise (RuntimeError)))
  (defn getCellTypeAt [self geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (raise (RuntimeError)))
  (defn getGeographicMapCellPositionFactory [self]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (raise (RuntimeError)))
  (defn getGeographicMapCellPositionFactoryInterface [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface [GeographicMapCellPositionFactoryInterface])
    (raise (RuntimeError)))
  (defn getForegroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (raise (RuntimeError)))
  (defn getBackgroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (raise (RuntimeError)))
  (defn getRaceTrackInfo [self]
    (raise (RuntimeError)))
  (defn setRaceTrackInfo [self aRaceTrackInfo]
    (raise (RuntimeError)))
  (defn getRaceTrackData [self]
    (raise (RuntimeError)))
  (defn setRaceTrackData [self raceTrackData]
    (raise (RuntimeError))))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.layer.Layer import Layer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface import GeographicMapCellPositionFactoryInterface
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
(defn _NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAP []
  (return (NullRaceTrackGeographicMap)))

(lazy_static NullRaceTrackGeographicMap "NULL_RACE_TRACK_GEOGRAPHIC_MAP" _NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAP)

