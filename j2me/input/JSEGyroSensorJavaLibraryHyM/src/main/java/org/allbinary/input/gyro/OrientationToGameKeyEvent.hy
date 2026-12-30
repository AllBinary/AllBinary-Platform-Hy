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
; package org.allbinary.input.gyro
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass OrientationToGameKeyEvent []
  (defn _init_fields [self]
    (when (not-in "allBinaryGyroSensor" (vars self))
      (setv self.allBinaryGyroSensor None))
    (setv self.MIN 15)
    None)
  (defn __init__ [self]
    (import org.allbinary.input.gyro.NoGyroSensor [NoGyroSensor])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.SensorFeatureFactory [SensorFeatureFactory])
    (__class__._init_fields self)
    (if (. (Features.getInstance) (isFeature (. (SensorFeatureFactory.getInstance) NO_ORIENTATION)))
      (setv self.allBinaryGyroSensor (NoGyroSensor))
      (raise (Exception "Not Such Feature")))
    None)
  (defn setAllBinaryGyroSensor [self #^ AllBinaryOrientationSensor allBinaryGyroSensor]
    (setv self.allBinaryGyroSensor allBinaryGyroSensor)
    None)
  (defn getAllBinaryGyroSensor [self]
    (return self.allBinaryGyroSensor))
  (defn process [self]
    None)
  (defn updateGameKeyEvents [self #^ Orientation orientation #^ int yaw #^ int pitch #^ int roll]
    (import org.allbinary.logic.math.Orientation [Orientation])
    None))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.SensorFeatureFactory import SensorFeatureFactory
; from org.allbinary.logic.math.Orientation import Orientation

