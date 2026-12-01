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
; package org.allbinary.input.magnetic.field
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.AllBinarySensorListener [AllBinarySensorListener])
(import org.allbinary.input.magnetic.field.AllBinaryMagneticFieldSensor [AllBinaryMagneticFieldSensor])
(defclass [java_inherited_overloads] NoMagneticFieldSensor [#* (java_bases AllBinaryMagneticFieldSensor AllBinarySensorListener)]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn getOrientation [self]
    (import org.allbinary.logic.math.Orientation [Orientation])
    (return Orientation.NONE))
  (defn onSensorChange [self]
    None))

; from org.allbinary.logic.math.Orientation import Orientation

