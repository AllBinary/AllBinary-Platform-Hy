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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory])
(defclass [java_inherited_overloads] NormalRaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory]
  (setv #^ NormalRaceTrackGeographicMapCellTypeFactory instanceC None)
  (defn [staticmethod] getInstance []
    (return NormalRaceTrackGeographicMapCellTypeFactory.instanceC))
  (defn __init__ [self]
    (import org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory [EmptyRaceRaceTrackGeographicMapCellTypeFactory])
    (. (super) (__init__))
    (setv self.EMPTY_CELL_TYPE (. (EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance) EMPTY_CELL_TYPE))
    (setv self.EASY_CELL_TYPE self.EMPTY_CELL_TYPE)
    (setv self.FINISH_LINE_ROAD_CELL_TYPE self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE)
    None))

(defn _NormalRaceTrackGeographicMapCellTypeFactory_instanceC []
  (return (NormalRaceTrackGeographicMapCellTypeFactory)))

(lazy_static NormalRaceTrackGeographicMapCellTypeFactory "instanceC" _NormalRaceTrackGeographicMapCellTypeFactory_instanceC)

