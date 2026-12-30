; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase [CustomMapGeneratorBase])
(defclass [java_inherited_overloads] CustomMapGenerator [CustomMapGeneratorBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "customMapArray" None))
    (. (vars self) (setdefault "raceTrackGeographicMap" None))
    (. (vars self) (setdefault "geographicMapCellTypeFactory" None))
    (. (vars self) (setdefault "dropCellPositionHistory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory [DropCellPositionHistory])
    (when (not-in "customMapArray" (vars self))
      (setv self.customMapArray None))
    (when (not-in "raceTrackGeographicMap" (vars self))
      (setv self.raceTrackGeographicMap None))
    (when (not-in "geographicMapCellTypeFactory" (vars self))
      (setv self.geographicMapCellTypeFactory None))
    (setv self.dropCellPositionHistory (DropCellPositionHistory.getInstance))
    None)
  (defn __init__ [self #^ RaceTrackGeographicMap raceTrackGeographicMap]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.raceTrackGeographicMap raceTrackGeographicMap)
    (setv self.geographicMapCellTypeFactory (self.raceTrackGeographicMap.getGeographicMapCellTypeFactory))
    (setv mapArray (. (raceTrackGeographicMap.getRaceTrackData) (getMapArray)))
    (setv size2 (len (get mapArray 0)))
    (setv self.customMapArray (lfor _ (range (len mapArray)) (* [0] size2)))
    (when (or (!= (len mapArray) (len self.customMapArray)) (!= (len (get mapArray 0)) (len (get self.customMapArray 0))))
      (raise (Exception "Array Incorrect")))
    None)
  (defn copyMapIntoCustomMap [self]
    (setv mapArray (. (self.raceTrackGeographicMap.getRaceTrackData) (getMapArray)))
    (setv startIndex2 (if (and (<= (setx _jw (- (len (get mapArray 0)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (for [index (range (if (and (<= (setx _jw (- (len mapArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (for [index2 (range startIndex2 (- 0 1) (- 1))]
        (. (get self.customMapArray index) (__setitem__ index2 (self.getCustomType index2 index (get (get mapArray index) index2))))))
    None)
  (defn getCustomType [self #^ int column #^ int row #^ int currentType]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.waypoint.WaypointLayer [WaypointLayer])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (setv emptyType (self.geographicMapCellTypeFactory.getEmptyType))
    (setv geographicMapCellPositionFactory (self.raceTrackGeographicMap.getGeographicMapCellPositionFactory))
    (setv cellPosition (geographicMapCellPositionFactory.getAt column row))
    (when (self.dropCellPositionHistory.isCellPositionWithDrop cellPosition)
      (setv layer (self.dropCellPositionHistory.getLayerInterface cellPosition))
      (when (is layer AllBinaryLayer.NULL_ALLBINARY_LAYER)
        (return emptyType))
      (setv rtsLayer layer)
      (when (not (= (rtsLayer.getType) (WaypointLayer.getStaticType)))
        (return emptyType)))
    (return currentType))
  (defn getCustomMapArray [self]
    (return self.customMapArray)))

; from org.allbinary.game.layer.AdvancedRTSGameLayer import AdvancedRTSGameLayer
; from org.allbinary.game.layer.waypoint.WaypointLayer import WaypointLayer
; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory
; from org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory import DropCellPositionHistory

