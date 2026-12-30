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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.AllBinarySensorListener [AllBinarySensorListener])
(import org.allbinary.input.gyro.AllBinaryOrientationSensor [AllBinaryOrientationSensor])
(defclass [java_inherited_overloads] NoGyroSensor [#* (java_bases AllBinaryOrientationSensor AllBinarySensorListener)]
  (defn __init__ [self]
    (. (super) (__init__))
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    None)
  (defn getOrientation [self]
    (import org.allbinary.logic.math.Orientation [Orientation])
    (return Orientation.NONE))
  (defn onSensorChange [self]
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.Orientation import Orientation

