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
(import org.allbinary.game.configuration.feature.GameFeature [GameFeature])
(defclass [java_inherited_overloads] RaceTrackGameFeature [GameFeature]
  (setv #^ GameFeature MINI_MAP None)
  (setv #^ GameFeature AUTO_FINISH_AI None)
  (defn __init__ [self #^ str name]
    (. (super) (__init__ name))
    None))

(defn _RaceTrackGameFeature_MINI_MAP []
  (return (RaceTrackGameFeature "Mini Map")))

(lazy_static RaceTrackGameFeature "MINI_MAP" _RaceTrackGameFeature_MINI_MAP)
(defn _RaceTrackGameFeature_AUTO_FINISH_AI []
  (return (RaceTrackGameFeature "Auto Finish AI")))

(lazy_static RaceTrackGameFeature "AUTO_FINISH_AI" _RaceTrackGameFeature_AUTO_FINISH_AI)

