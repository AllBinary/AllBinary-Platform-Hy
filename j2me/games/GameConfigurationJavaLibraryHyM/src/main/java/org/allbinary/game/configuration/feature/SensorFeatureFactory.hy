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
; package org.allbinary.game.configuration.feature
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SensorFeatureFactory []
  (setv #^ SensorFeatureFactory instance None)
  (defn _init_fields [self]
    (setv self.NO_ORIENTATION (SensorFeature "No Orientation"))
    (setv self.ORIENTATION_SENSORS (SensorFeature "Orientation Sensors"))
    (setv self.SIMULATED_ORIENTATION_SENSORS (SensorFeature "Simulated Orientation Sensors"))
    (setv self.YAW (SensorFeature "Yaw"))
    (setv self.YAW_MINUS_RIGHT_PLUS_LEFT (SensorFeature "Yaw -Right +Left"))
    (setv self.YAW_MINUS_LEFT_PLUS_RIGHT (SensorFeature "Yaw -Left +Right "))
    (setv self.PITCH (SensorFeature "Pitch"))
    (setv self.ROLL (SensorFeature "Roll"))
    None)
  (defn [staticmethod] getInstance []
    (return SensorFeatureFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(import org.allbinary.game.configuration.feature.SensorFeature [SensorFeature])
(defn _SensorFeatureFactory_instance []
  (return (SensorFeatureFactory)))

(lazy_static SensorFeatureFactory "instance" _SensorFeatureFactory_instance)

