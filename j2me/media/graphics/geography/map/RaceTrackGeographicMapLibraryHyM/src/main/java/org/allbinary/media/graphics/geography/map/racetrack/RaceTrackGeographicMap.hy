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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap [BaseRaceTrackGeographicMap])
(defclass [java_inherited_overloads] RaceTrackGeographicMap [BaseRaceTrackGeographicMap]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "customMapGenerator" None))
    None)
  (defn _init_fields [self]
    (when (not-in "customMapGenerator" (vars self))
      (setv self.customMapGenerator None))
    None)
  (defn __init__ [self #^ RaceTrackInfo raceTrackInfo #^ RaceTrackData raceTrackData #^ AllBinaryTiledLayerFactoryInterface tiledLayerFactoryInterface #^ GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface #^ GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory #^ GeographicMapCellTypeFactory geographicMapCellTypeFactory #^ CustomMapGeneratorBaseFactory customMapGeneratorBaseFactory]
    (__class__._java_defaults self)
    (import org.allbinary.media.graphics.geography.map.racetrack.BasicGeographicMapFactory [BasicGeographicMapFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory [GeographicMapCellPositionBaseFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface [GeographicMapCellPositionFactoryInterface])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
    (. (super) (__init__ raceTrackInfo raceTrackData (tiledLayerFactoryInterface.getInstance raceTrackInfo raceTrackData) (. (BasicGeographicMapFactory) (getInstance raceTrackInfo raceTrackData tiledLayerFactoryInterface geographicMapCellPositionFactoryInterface geographicMapCellTypeFactory)) geographicMapCellPositionFactoryInterface geographicMapCellPositionBaseFactory geographicMapCellTypeFactory))
    (__class__._init_fields self)
    (setv self.customMapGenerator (customMapGeneratorBaseFactory.create self))
    None)
  (defn getCustomMapGenerator [self]
    (return self.customMapGenerator))
  (defn isValid [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv customMapArray (self.customMapGenerator.getCustomMapArray))
    (cond
      (>= (geographicMapCellPosition.getColumn) (len (get customMapArray 0)))
        (do
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Column: ")
          (stringBuffer.appendint (int (geographicMapCellPosition.getColumn)))
          (stringBuffer.append " not in: ")
          (stringBuffer.appendint (len (get customMapArray 0)))
          (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID)
          (if (= (geographicMapCellPosition.getColumn) (len (get customMapArray 0)))
            (return True)
            (return False)))
      (> (geographicMapCellPosition.getRow) (len customMapArray))
        (do
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Row: ")
          (stringBuffer.appendint (int (geographicMapCellPosition.getRow)))
          (stringBuffer.append " not in: ")
          (stringBuffer.appendint (len customMapArray))
          (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID)
          (if (= (geographicMapCellPosition.getRow) (len customMapArray))
            (return True)
            (return False))))
    (return True)))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory import GeographicMapCellPositionBaseFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface import GeographicMapCellPositionFactoryInterface
; from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory

