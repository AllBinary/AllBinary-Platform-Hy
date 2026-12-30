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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
(import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface [RaceTrackGeographicMapInterface])
(defclass [java_inherited_overloads] BaseRaceTrackGeographicMap [#* (java_bases BasicGeographicMap RaceTrackGeographicMapInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "raceTrackInfo" None))
    (. (vars self) (setdefault "raceTrackData" None))
    (. (vars self) (setdefault "miniGeographicMap" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "raceTrackInfo" (vars self))
      (setv self.raceTrackInfo None))
    (when (not-in "raceTrackData" (vars self))
      (setv self.raceTrackData None))
    (when (not-in "miniGeographicMap" (vars self))
      (setv self.miniGeographicMap None))
    None)
  (defn __init__ [self #^ RaceTrackInfo raceTrackInfo #^ RaceTrackData raceTrackData #^ AllBinaryTiledLayer tiledLayer #^ BasicGeographicMap miniGeographicMap #^ GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface #^ GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory #^ GeographicMapCellTypeFactory geographicMapCellTypeFactory]
    (__class__._java_defaults self)
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory [GeographicMapCellPositionBaseFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface [GeographicMapCellPositionFactoryInterface])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
    (. (super) (__init__ (raceTrackInfo.getId) (raceTrackInfo.getName) (raceTrackData.getCellTypeIdToGeographicMapCellTypeArray) tiledLayer (raceTrackInfo.getForegroundBasicColor) (raceTrackInfo.getBackgroundBasicColor) geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory))
    (__class__._init_fields self)
    (setv self.raceTrackInfo raceTrackInfo)
    (setv self.raceTrackData raceTrackData)
    (setv self.miniGeographicMap miniGeographicMap)
    (setv miniTiledLayer (self.miniGeographicMap.getAllBinaryTiledLayer))
    (when (!= (miniTiledLayer.getColumns) (. (self.getGeographicMapCellPositionFactory) (getColumns)))
      (setv error (str (. (StringMaker) (append "RaceTrackMap has incorrect Mini Map columns: ") (appendint (int (miniTiledLayer.getColumns))) (append " != ") (appendint (int (. (self.getGeographicMapCellPositionFactory) (getColumns)))))))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR)
      (raise (Exception error)))
    (when (!= (miniTiledLayer.getRows) (. (self.getGeographicMapCellPositionFactory) (getRows)))
      (setv error "RaceTrackMap has incorrect Mini Map rows")
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR)
      (raise (Exception error)))
    None)
  (defn getRaceTrackInfo [self]
    (return self.raceTrackInfo))
  (defn setRaceTrackInfo [self #^ RaceTrackInfo aRaceTrackInfo]
    (setv self.raceTrackInfo aRaceTrackInfo)
    None)
  (defn setMiniBasicGeographicMap [self #^ BasicGeographicMap miniBasicGeographicMap]
    (setv self.miniGeographicMap miniBasicGeographicMap)
    None)
  (defn getMiniBasicGeographicMap [self]
    (return self.miniGeographicMap))
  (defn getRaceTrackData [self]
    (return self.raceTrackData))
  (defn setRaceTrackData [self #^ RaceTrackData raceTrackData]
    (setv self.raceTrackData raceTrackData)
    None)
  (defn getId [self]
    (return (java_super_call (super) "getId")))
  (defn getName [self]
    (return (java_super_call (super) "getName")))
  (defn reset [self]
    (java_super_call (super) "reset")
    None)
  (defn getAllBinaryTiledLayer [self]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (return (java_super_call (super) "getAllBinaryTiledLayer")))
  (defn getCellTypeFromMapCellTypeInt [self #^ int cellTypeId]
    (return (java_super_call (super) "getCellTypeFromMapCellTypeInt" cellTypeId)))
  (defn getCellTypeAt [self #^ GeographicMapCellPosition cellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (return (java_super_call (super) "getCellTypeAt" cellPosition)))
  (defn getForegroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (java_super_call (super) "getForegroundBasicColor")))
  (defn getBackgroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (java_super_call (super) "getBackgroundBasicColor"))))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory import GeographicMapCellPositionBaseFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface import GeographicMapCellPositionFactoryInterface
; from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType

