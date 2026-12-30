; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaBoxes [Float])
(import java.lang.JavaBoxes [Double])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
;TempBase
(defclass TsUtil []
  (setv #^ TsUtil instance None)
  (defn [staticmethod] getInstance []
    (return TsUtil.instance))
  (defn longBitsToDouble [self #^ long bits]
    (return (Double.longBitsToDouble bits)))
  (defn intBitsToFloat [self #^ int bits]
    (return (Float.intBitsToFloat bits)))
  (defn hashCode [self #^ object anyType]
    (return (hash anyType)))
  (defn waitFor [self #^ object any #^ long timeoutMillis]
    (setv anyType any)
    (java_wait anyType timeoutMillis)
    None)
  (defn compareTo [self #^ str a #^ str b]
    (return (java_compare_to a b))))

(defn _TsUtil_instance []
  (return (TsUtil)))

(lazy_static TsUtil "instance" _TsUtil_instance)

