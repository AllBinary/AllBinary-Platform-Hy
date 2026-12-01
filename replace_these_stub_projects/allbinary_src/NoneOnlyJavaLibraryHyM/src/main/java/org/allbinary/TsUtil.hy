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
(import java.lang.JavaRuntimeStatic [java_equals])
(import gc)
(import java.lang.JavaRuntimeStatic [lazy_static])
;None - Do not use
(defclass TsUtil []
  (setv #^ TsUtil instance None)
  (defn [staticmethod] getInstance []
    (return TsUtil.instance))
  (defn hashCode [self anyType]
    (return (hash anyType)))
  (defn waitFor [self any timeoutMillis]
    (setv anyType any)
    (java_wait anyType timeoutMillis)
    None)
  (defn getRecord [self anyType recordId]
    (return (* [0] 0)))
  (defn compareTo [self a b]
    (return (- (> a b) (< a b))))
  (defn equalIgnoreCase [self a b]
    (return (= (a.lower) (. (str b) (lower)))))
  (defn equalsNotstring [self anyType object2]
    (return (java_equals anyType object2)))
  (defn toNumberFromChar [self value]
    (return (ord value)))
  (defn toNumber [self value]
    (return value))
  (defn getByteArray [self string]
    (return (list (string.encode))))
  (defn isItemListener [self owner]
    (return False))
  (defn printAvailableMethods [self anyType]
    None)
  (defn gc [self]
    (gc.collect)
    None))

(defn _TsUtil_instance []
  (return (TsUtil)))

(lazy_static TsUtil "instance" _TsUtil_instance)

