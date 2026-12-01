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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.input.gyro.AllBinaryOrientationSensor [AllBinaryOrientationSensor])
(defclass [java_inherited_overloads] NoAccelerometerSensor [AllBinaryOrientationSensor]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn getOrientation [self]
    (import org.allbinary.logic.math.Orientation [Orientation])
    (return Orientation.NONE))
  (defn onSensorChange [self]
    None))

; from org.allbinary.logic.math.Orientation import Orientation

