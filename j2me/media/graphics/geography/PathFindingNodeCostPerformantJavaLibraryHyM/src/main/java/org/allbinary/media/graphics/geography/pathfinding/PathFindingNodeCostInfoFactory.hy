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
; package org.allbinary.media.graphics.geography.pathfinding
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase [PathFindingNodeCostInfoFactoryBase])
(defclass [java_inherited_overloads] PathFindingNodeCostInfoFactory [PathFindingNodeCostInfoFactoryBase]
  (defn __init__ [self #^ int max]
    (. (super) (__init__))
    None)
  (defn create [self #^ BasicGeographicMap geographicMapInterface #^ GeographicMapCellPosition goingToGeographicMapCellPosition #^ GeographicMapCellPosition geographicMapCellPosition #^ long costFromStart #^ long costToEnd]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None)
  (defn getTotalCost [self #^ BasicGeographicMap geographicMapInterface #^ GeographicMapCellPosition comingFromGeographicMapCellPosition #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (setv geographicMapCellType (geographicMapInterface.getCellTypeAt comingFromGeographicMapCellPosition))
    (setv geographicMapCellType2 (geographicMapInterface.getCellTypeAt geographicMapCellPosition))
    (setv raceTrackGeographicMapCellType geographicMapCellType)
    (setv raceTrackGeographicMapCellType2 geographicMapCellType2)
    (return (+ (int (raceTrackGeographicMapCellType.getTravelCost)) (raceTrackGeographicMapCellType2.getTravelCost)))))

; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType import RaceTrackGeographicMapCellType

