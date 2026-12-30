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
(import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
(defclass [java_inherited_overloads] RaceTrackGeographicMapCellTypeFactory [GeographicMapCellTypeFactory]
  (setv #^ RaceTrackGeographicMapCellTypeFactory instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "EMPTY_CELL_TYPE" None))
    (. (vars self) (setdefault "EASY_CELL_TYPE" None))
    (. (vars self) (setdefault "BOTTOM_LEFT_TURN_ROAD_CELL_TYPE" None))
    (. (vars self) (setdefault "BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE" None))
    (. (vars self) (setdefault "TOP_LEFT_TURN_ROAD_CELL_TYPE" None))
    (. (vars self) (setdefault "TOP_RIGHT_TURN_ROAD_CELL_TYPE" None))
    (. (vars self) (setdefault "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE" None))
    (. (vars self) (setdefault "VERTICAL_STRAIGHT_ROAD_CELL_TYPE" None))
    (. (vars self) (setdefault "START_LINE_ROAD_CELL_TYPE" None))
    (. (vars self) (setdefault "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE" None))
    (. (vars self) (setdefault "FINISH_LINE_ROAD_CELL_TYPE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (setv self.EMPTY_CELL_TYPE (GeographicMapCellType 0 (- 1)))
    (setv self.EASY_CELL_TYPE self.EMPTY_CELL_TYPE)
    (when (not-in "BOTTOM_LEFT_TURN_ROAD_CELL_TYPE" (vars self))
      (setv self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE None))
    (when (not-in "BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE" (vars self))
      (setv self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE None))
    (when (not-in "TOP_LEFT_TURN_ROAD_CELL_TYPE" (vars self))
      (setv self.TOP_LEFT_TURN_ROAD_CELL_TYPE None))
    (when (not-in "TOP_RIGHT_TURN_ROAD_CELL_TYPE" (vars self))
      (setv self.TOP_RIGHT_TURN_ROAD_CELL_TYPE None))
    (when (not-in "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE" (vars self))
      (setv self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE None))
    (when (not-in "VERTICAL_STRAIGHT_ROAD_CELL_TYPE" (vars self))
      (setv self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE None))
    (when (not-in "START_LINE_ROAD_CELL_TYPE" (vars self))
      (setv self.START_LINE_ROAD_CELL_TYPE None))
    (when (not-in "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE" (vars self))
      (setv self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE None))
    (setv self.FINISH_LINE_ROAD_CELL_TYPE GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE)
    None)
  (defn [staticmethod] getInstance []
    (return RaceTrackGeographicMapCellTypeFactory.instanceC))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes [RaceTrackGeographicMapCellTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv raceTrackGeographicMapCellTypes (RaceTrackGeographicMapCellTypes.getInstance))
    (setv self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE)
    (setv self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE)
    (setv self.TOP_LEFT_TURN_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE)
    (setv self.TOP_RIGHT_TURN_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE)
    (setv self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)
    (setv self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE)
    (setv self.START_LINE_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE)
    (setv self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE)
    None)
  (defn getStartType [self]
    (return (self.START_LINE_ROAD_CELL_TYPE.getType)))
  (defn getEndType [self]
    (return (self.FINISH_LINE_ROAD_CELL_TYPE.getType)))
  (defn getEmptyType [self]
    (return (self.EMPTY_CELL_TYPE.getType)))
  (defn isPath [self #^ GeographicMapCellType cellType]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (when (and (is-not cellType self.EMPTY_CELL_TYPE) (is-not cellType self.EASY_CELL_TYPE))
      (return True))
    (return False)))

; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
(defn _RaceTrackGeographicMapCellTypeFactory_instanceC []
  (return (RaceTrackGeographicMapCellTypeFactory)))

(lazy_static RaceTrackGeographicMapCellTypeFactory "instanceC" _RaceTrackGeographicMapCellTypeFactory_instanceC)

