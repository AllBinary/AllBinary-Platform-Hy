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
; package org.allbinary.logic.util.queue
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(defclass BasicQueue []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.lockObject (object))
    (setv self.queueVector (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn offer [self #^ object anyType]
    (with [(java_monitor self.lockObject)]
      (self.queueVector.add anyType)
      (return True))
    None)
  (defn remove [self #^ object anyType]
    (with [(java_monitor self.lockObject)]
      (self.queueVector.remove anyType))
    None)
  (defn removeLast [self]
    (with [(java_monitor self.lockObject)]
      (setv anyType (self.queueVector.get (if (and (<= (setx _jw (- (self.queueVector.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (self.queueVector.remove anyType)
      (return anyType))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

