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
(defclass SensorGameUpdateProcessor []
  (defn _init_fields [self]
    (when (not-in "inputSensor" (vars self))
      (setv self.inputSensor None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setInputSensor [self #^ AllBinarySensor inputSensor]
    (import org.allbinary.input.AllBinarySensor [AllBinarySensor])
    (setv self.inputSensor inputSensor)
    None)
  (defn getInputSensor [self]
    (import org.allbinary.input.AllBinarySensor [AllBinarySensor])
    (return self.inputSensor))
  (defn process [self #^ object anyType]
    None)
  (defn sendNotifications [self #^ object anyType]
    None)
  (defn isAnySensor [self]
    (import org.allbinary.input.NoAllBinarySensor [NoAllBinarySensor])
    (if (is self.inputSensor (NoAllBinarySensor.getInstance))
      (return False)
      (return True))
    None)
  (defn setNoSensors [self]
    (import org.allbinary.input.gyro.GyroSensorFactory [GyroSensorFactory])
    (import org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener [NoCompleteMotionGestureInputEventListener])
    (import org.allbinary.input.NoAllBinarySensor [NoAllBinarySensor])
    (import org.allbinary.input.accelerometer.AccelerometerSensorFactory [AccelerometerSensorFactory])
    (. (GyroSensorFactory.getInstance) (setCompleteMotionGestureInputEventListener (NoCompleteMotionGestureInputEventListener.getInstance)))
    (. (AccelerometerSensorFactory.getInstance) (setCompleteMotionGestureInputEventListener (NoCompleteMotionGestureInputEventListener.getInstance)))
    (self.setInputSensor (NoAllBinarySensor.getInstance))
    None))

; from org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener import NoCompleteMotionGestureInputEventListener
; from org.allbinary.input.AllBinarySensor import AllBinarySensor
; from org.allbinary.input.NoAllBinarySensor import NoAllBinarySensor
; from org.allbinary.input.accelerometer.AccelerometerSensorFactory import AccelerometerSensorFactory

