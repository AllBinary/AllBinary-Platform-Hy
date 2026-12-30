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
; package org.allbinary.input.accelerometer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AccelerometerSensorFactory []
  (setv #^ AllBinaryOrientationSensor allBinaryAccelerometerSensor None)
  (defn [staticmethod] init []
    (import org.allbinary.input.accelerometer.NoAccelerometerSensor [NoAccelerometerSensor])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.SensorFeatureFactory [SensorFeatureFactory])
    (setv features (Features.getInstance))
    (setv sensorFeatureFactory (SensorFeatureFactory.getInstance))
    (cond
      (features.isFeature sensorFeatureFactory.ORIENTATION_SENSORS)
        (raise (Exception "No Orientation Sensors"))
      (features.isFeature sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)
        (raise (Exception "No Simulation Sensors"))
      (features.isFeature sensorFeatureFactory.NO_ORIENTATION)
        (setv AccelerometerSensorFactory.allBinaryAccelerometerSensor (NoAccelerometerSensor))
      True
        (raise (Exception "Not Such SensorFeature")))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.input.gyro.AllBinaryOrientationSensor [AllBinaryOrientationSensor])
    (return AccelerometerSensorFactory.allBinaryAccelerometerSensor)))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.SensorFeatureFactory import SensorFeatureFactory
; from org.allbinary.input.gyro.AllBinaryOrientationSensor import AllBinaryOrientationSensor
(defn _AccelerometerSensorFactory_allBinaryAccelerometerSensor []
  (import org.allbinary.input.gyro.AllBinaryOrientationSensor [AllBinaryOrientationSensor])
  (return AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR))

(lazy_static AccelerometerSensorFactory "allBinaryAccelerometerSensor" _AccelerometerSensorFactory_allBinaryAccelerometerSensor)

