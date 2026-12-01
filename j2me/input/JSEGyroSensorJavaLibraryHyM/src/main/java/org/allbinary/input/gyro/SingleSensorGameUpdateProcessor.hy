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
(import org.allbinary.input.gyro.SensorGameUpdateProcessor [SensorGameUpdateProcessor])
(defclass [java_inherited_overloads] SingleSensorGameUpdateProcessor [SensorGameUpdateProcessor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "accelerometerSensorUpdateProcessor" None))
    (. (vars self) (setdefault "gyroSensorUpdateProcessor" None))
    None)
  (defn _init_fields [self]
    (setv self.accelerometerSensorUpdateProcessor (AccelerometerSensorUpdateProcessor))
    (setv self.gyroSensorUpdateProcessor (GyroSensorUpdateProcessor))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn process [self anyType]
    (self.setNoSensors)
    None)
  (defn sendNotifications [self anyType]
    None))

; from org.allbinary.canvas.Processor import Processor
(import org.allbinary.input.gyro.AccelerometerSensorUpdateProcessor [AccelerometerSensorUpdateProcessor])
(import org.allbinary.input.gyro.GyroSensorUpdateProcessor [GyroSensorUpdateProcessor])

