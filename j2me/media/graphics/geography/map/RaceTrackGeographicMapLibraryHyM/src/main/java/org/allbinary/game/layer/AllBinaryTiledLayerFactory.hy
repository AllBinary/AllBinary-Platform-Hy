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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface [AllBinaryTiledLayerFactoryInterface])
(defclass AllBinaryTiledLayerFactory [AllBinaryTiledLayerFactoryInterface]
  (defn getInstance [self #^ RaceTrackInfo raceTrackInfo #^ RaceTrackData raceTrackData]
    (import org.allbinary.game.layer.AllBinaryJ2METiledLayer [AllBinaryJ2METiledLayer])
    (import javax.microedition.lcdui.game.TiledLayer [TiledLayer])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData [RaceTrackData])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo [RaceTrackInfo])
    (import org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory [TiledLayerFactory])
    (setv allbinaryTiledLayer None)
    (setv tiledLayer (. (TiledLayerFactory) (getInstance raceTrackData)))
    (setv allbinaryTiledLayer (AllBinaryJ2METiledLayer (raceTrackData.getId) tiledLayer (raceTrackData.getMapArray) (int (. (BasicColorFactory.getInstance) RED))))
    (allbinaryTiledLayer.setCells (raceTrackData.getMapArray))
    (return allbinaryTiledLayer))
  (defn getMiniInstance [self #^ RaceTrackData raceTrackData]
    (import org.allbinary.game.layer.AllBinaryJ2METiledLayer [AllBinaryJ2METiledLayer])
    (import javax.microedition.lcdui.game.TiledLayer [TiledLayer])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData [RaceTrackData])
    (import org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory [TiledLayerFactory])
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv tiledLayer (. (TiledLayerFactory) (getMiniInstance raceTrackData)))
    (setv allbinaryTiledLayer (AllBinaryJ2METiledLayer (smallIntegerSingletonFactory.getAt (if (and (<= (setx _jw (+ (int (raceTrackData.getId)) 100 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) tiledLayer (raceTrackData.getMapArray) (int (. (BasicColorFactory.getInstance) RED))))
    (allbinaryTiledLayer.setCells (raceTrackData.getMapArray))
    (return allbinaryTiledLayer)))

; from javax.microedition.lcdui.game.TiledLayer import TiledLayer
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData import RaceTrackData
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo import RaceTrackInfo
; from org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory import TiledLayerFactory

