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
; package org.allbinary.media.graphics.geography.map.racetrack.drop
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator [BaseDropCellPositionGenerator])
(defclass [java_inherited_overloads] RaceTrackDropCellPositionGenerator [BaseDropCellPositionGenerator]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "list_" None))
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "STRAIGHTAWAY" 0))
    (. (vars self) (setdefault "raceTrackGeographicMap" None))
    (. (vars self) (setdefault "raceTrackGeographicMapCellTypeFactory" None))
    (. (vars self) (setdefault "basicArrayListUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
    (import org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap [NullRaceTrackGeographicMap])
    (setv self.list_ (BasicArrayListD))
    (when (not-in "timeDelayHelper" (vars self))
      (setv self.timeDelayHelper None))
    (setv self.STRAIGHTAWAY 4)
    (setv self.raceTrackGeographicMap NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP)
    (setv self.raceTrackGeographicMapCellTypeFactory (GeographicMapCellTypeFactory.getInstance))
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.timeDelayHelper (TimeDelayHelper 10000))
    None)
  (defn init [self]
    (self.list_.clear)
    None)
  (defn isDropAllowedAt [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory])
    (setv raceTrackGeographicMapCellType (self.raceTrackGeographicMap.getCellTypeAt geographicMapCellPosition))
    (setv raceTrackGeographicMapCellTypeFactory self.raceTrackGeographicMapCellTypeFactory)
    (when (or (is raceTrackGeographicMapCellType raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) (is raceTrackGeographicMapCellType raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE))
      (return True))
    (return False))
  (defn update [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager #^ BasicGeographicMap geographicMapInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap [BaseRaceTrackGeographicMap])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory [RaceTrackRoadsGeographicMapCellHistoryFactory])
    (self.init)
    (setv baseRaceTrackGeographicMap geographicMapInterface)
    (setv self.raceTrackGeographicMap baseRaceTrackGeographicMap)
    (setv self.raceTrackGeographicMapCellTypeFactory (baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory))
    (setv roadGeographicMapCellHistory (RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance))
    (setv trackedList (roadGeographicMapCellHistory.getTracked))
    (setv geographicMapCellPosition None)
    (setv lastIndex (if (and (<= (setx _jw (- (trackedList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv total 0)
    (setv ahead 0)
    (for [index (range lastIndex 0 (- 1))]
      (setv geographicMapCellPosition (trackedList.get index))
      (setv total 0)
      (setv ahead index)
      (while (self.isDropAllowedAt (trackedList.get ahead))
        (setv total (if (!= total 2147483647) (+ total 1) (- 2147483648)))
        (when (> total self.STRAIGHTAWAY)
          (self.list_.add geographicMapCellPosition)
          (break))
        (setv ahead (if (!= ahead 2147483647) (+ ahead 1) (- 2147483648)))
        (when (> ahead lastIndex)
          (break))))
    (setv size (self.list_.size))
    (for [index (range (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (self.drop allBinaryGameLayerManager index))
    None)
  (defn processTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (when (self.timeDelayHelper.isTime (. (GameTickTimeDelayHelperFactory.getInstance) startTime))
      (setv index (self.basicArrayListUtil.getRandomIndex self.list_))
      (self.drop allBinaryLayerManager index))
    None)
  (defn drop [self #^ AllBinaryLayerManager allBinaryLayerManager #^ int index]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (raise (Exception (. (CommonStrings.getInstance) NOT_IMPLEMENTED)))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory
; from org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap import BaseRaceTrackGeographicMap
; from org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap import NullRaceTrackGeographicMap
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType import RaceTrackGeographicMapCellType
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory import RaceTrackGeographicMapCellTypeFactory
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface import RaceTrackGeographicMapInterface
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory import RaceTrackRoadsGeographicMapCellHistoryFactory
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

