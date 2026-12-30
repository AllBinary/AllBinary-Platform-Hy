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
(defclass BasicGeographicMapFactory []
  (defn getInstance [self #^ RaceTrackInfo raceTrackInfo #^ RaceTrackData raceTrackData #^ AllBinaryTiledLayerFactoryInterface tiledLayerFactoryInterface #^ GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface #^ GeographicMapCellTypeFactory geographicMapCellTypeFactory]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory [GeographicMapCellPositionBaseFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface [GeographicMapCellPositionFactoryInterface])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
    (return (BasicGeographicMap (. (SmallIntegerSingletonFactory.getInstance) (getAt (if (and (<= (setx _jw (+ (int (raceTrackInfo.getId)) 100 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))) (raceTrackInfo.getName) (raceTrackData.getCellTypeIdToGeographicMapCellTypeArray) (tiledLayerFactoryInterface.getMiniInstance raceTrackData) (. (BasicColorFactory.getInstance) CLEAR_COLOR) (. (BasicColorFactory.getInstance) CLEAR_COLOR) geographicMapCellPositionFactoryInterface (GeographicMapCellPositionBaseFactory) geographicMapCellTypeFactory))))

; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory import GeographicMapCellPositionBaseFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface import GeographicMapCellPositionFactoryInterface
; from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory

