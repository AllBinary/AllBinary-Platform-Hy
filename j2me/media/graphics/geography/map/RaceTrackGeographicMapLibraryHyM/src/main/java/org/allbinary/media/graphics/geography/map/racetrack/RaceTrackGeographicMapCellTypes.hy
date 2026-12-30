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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RaceTrackGeographicMapCellTypes []
  (setv #^ RaceTrackGeographicMapCellTypes instance None)
  (defn _init_fields [self]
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
    None)
  (defn [staticmethod] getInstance []
    (return RaceTrackGeographicMapCellTypes.instance))
  (defn __init__ [self]
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (__class__._init_fields self)
    (setv self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType "Bottom Left Turn" 1 1 0))
    (setv self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType "Bottom Right Turn" 2 1 0))
    (setv self.TOP_LEFT_TURN_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType "Top Left Turn" 3 1 0))
    (setv self.TOP_RIGHT_TURN_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType "Top Right Turne" 4 1 0))
    (setv self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType "Horizontal Straight" 5 1 0))
    (setv self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType "Vertical Straight" 6 1 0))
    (setv self.START_LINE_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType "Start Line" 7 1 0))
    (setv self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE (RaceTrackGeographicMapCellType "Finish Line" 8 1 0))
    None))

(defn _RaceTrackGeographicMapCellTypes_instance []
  (return (RaceTrackGeographicMapCellTypes)))

(lazy_static RaceTrackGeographicMapCellTypes "instance" _RaceTrackGeographicMapCellTypes_instance)

