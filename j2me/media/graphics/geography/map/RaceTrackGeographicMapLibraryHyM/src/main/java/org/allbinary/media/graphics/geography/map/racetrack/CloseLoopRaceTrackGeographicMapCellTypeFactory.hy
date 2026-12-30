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
(defclass [java_inherited_overloads] CloseLoopRaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory]
  (setv #^ CloseLoopRaceTrackGeographicMapCellTypeFactory instanceC None)
  (defn [staticmethod] getInstance []
    (return CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC))
  (defn __init__ [self]
    (import org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory [EmptyRaceRaceTrackGeographicMapCellTypeFactory])
    (. (super) (__init__))
    (setv self.EMPTY_CELL_TYPE (. (EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance) EMPTY_CELL_TYPE))
    (setv self.EASY_CELL_TYPE self.EMPTY_CELL_TYPE)
    (setv self.FINISH_LINE_ROAD_CELL_TYPE self.START_LINE_ROAD_CELL_TYPE)
    None))

(defn _CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceC []
  (return (CloseLoopRaceTrackGeographicMapCellTypeFactory)))

(lazy_static CloseLoopRaceTrackGeographicMapCellTypeFactory "instanceC" _CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceC)

