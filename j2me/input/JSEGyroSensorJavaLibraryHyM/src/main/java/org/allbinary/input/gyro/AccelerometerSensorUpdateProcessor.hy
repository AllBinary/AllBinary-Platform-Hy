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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.canvas.Processor [Processor])
(defclass [java_inherited_overloads] AccelerometerSensorUpdateProcessor [Processor]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn process [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.SensorFeatureFactory [SensorFeatureFactory])
    (import org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener [NoCompleteMotionGestureInputEventListener])
    (import org.allbinary.game.input.motion.action.SingleKeyPressGameKeyFromMotionGestureEventListener [SingleKeyPressGameKeyFromMotionGestureEventListener])
    (import org.allbinary.input.accelerometer.AccelerometerSensorFactory [AccelerometerSensorFactory])
    (setv sensorFeatureFactory (SensorFeatureFactory.getInstance))
    (cond
      (. (Features.getInstance) (isFeature sensorFeatureFactory.ORIENTATION_SENSORS))
        (. (AccelerometerSensorFactory.getInstance) (setCompleteMotionGestureInputEventListener (SingleKeyPressGameKeyFromMotionGestureEventListener)))
      (. (Features.getInstance) (isFeature sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS))
        (. (AccelerometerSensorFactory.getInstance) (setCompleteMotionGestureInputEventListener (SingleKeyPressGameKeyFromMotionGestureEventListener)))
      (. (Features.getInstance) (isFeature sensorFeatureFactory.NO_ORIENTATION))
        (. (AccelerometerSensorFactory.getInstance) (setCompleteMotionGestureInputEventListener (NoCompleteMotionGestureInputEventListener.getInstance)))
      True
        (raise (Exception "Sensor Feature Not Set")))
    None))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.SensorFeatureFactory import SensorFeatureFactory
; from org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener import NoCompleteMotionGestureInputEventListener
; from org.allbinary.game.input.motion.action.SingleKeyPressGameKeyFromMotionGestureEventListener import SingleKeyPressGameKeyFromMotionGestureEventListener
; from org.allbinary.input.accelerometer.AccelerometerSensorFactory import AccelerometerSensorFactory

