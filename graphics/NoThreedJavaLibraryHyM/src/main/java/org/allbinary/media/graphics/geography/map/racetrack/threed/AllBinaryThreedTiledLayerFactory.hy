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
; package org.allbinary.media.graphics.geography.map.racetrack.threed
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AllBinaryThreedTiledLayerFactory []
  (setv #^ AllBinaryThreedTiledLayerFactory instance None)
  (defn [staticmethod] getInstance_j0 []
    (return AllBinaryThreedTiledLayerFactory.instance))
  (defn getInstance_j2 [self #^ RaceTrackInfo raceTrackInfo #^ RaceTrackData raceTrackData]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData [RaceTrackData])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo [RaceTrackInfo])
    (raise (Exception "No Threed")))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData import RaceTrackData
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo import RaceTrackInfo
(defn _AllBinaryThreedTiledLayerFactory_instance []
  (return (AllBinaryThreedTiledLayerFactory)))

(lazy_static AllBinaryThreedTiledLayerFactory "instance" _AllBinaryThreedTiledLayerFactory_instance)

