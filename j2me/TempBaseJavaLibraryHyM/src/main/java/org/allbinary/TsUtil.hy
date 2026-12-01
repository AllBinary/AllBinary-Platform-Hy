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
(import java.lang.JavaRuntimeStatic [lazy_static])
;TempBase
(defclass TsUtil []
  (setv #^ TsUtil instance None)
  (defn [staticmethod] getInstance []
    (return TsUtil.instance))
  (defn longBitsToDouble [self bits]
    (return (Double.longBitsToDouble bits)))
  (defn intBitsToFloat [self bits]
    (return (Float.intBitsToFloat bits)))
  (defn hashCode [self anyType]
    (return (hash anyType)))
  (defn waitFor [self any timeoutMillis]
    (setv anyType any)
    (java_wait anyType timeoutMillis)
    None)
  (defn compareTo [self a b]
    (return (- (> a b) (< a b)))))

(defn _TsUtil_instance []
  (return (TsUtil)))

(lazy_static TsUtil "instance" _TsUtil_instance)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.lang.Double [Double])
(import java.lang.Float [Float])

