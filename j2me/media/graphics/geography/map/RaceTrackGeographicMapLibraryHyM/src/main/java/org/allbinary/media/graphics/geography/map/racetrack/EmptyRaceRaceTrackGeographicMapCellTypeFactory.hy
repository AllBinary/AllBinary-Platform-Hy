;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory])
(defclass [java_inherited_overloads] EmptyRaceRaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory]
  (setv #^ EmptyRaceRaceTrackGeographicMapCellTypeFactory instanceC None)
  (defn [staticmethod] getInstance []
    (return EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC))
  (defn __init__ [self]
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData [PathFindingNodeCostInfoData])
    (. (super) (__init__))
    (setv commonStrings (CommonStrings.getInstance))
    (setv self.EMPTY_CELL_TYPE (RaceTrackGeographicMapCellType commonStrings.EMPTY 0 (. (PathFindingNodeCostInfoData.getInstance) MAX_NODE_COST) 1))
    (setv self.EASY_CELL_TYPE (RaceTrackGeographicMapCellType "Easy" 19 1 0))
    (setv self.FINISH_LINE_ROAD_CELL_TYPE self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE)
    None))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData import PathFindingNodeCostInfoData
(defn _EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceC []
  (return (EmptyRaceRaceTrackGeographicMapCellTypeFactory)))

(lazy_static EmptyRaceRaceTrackGeographicMapCellTypeFactory "instanceC" _EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceC)

