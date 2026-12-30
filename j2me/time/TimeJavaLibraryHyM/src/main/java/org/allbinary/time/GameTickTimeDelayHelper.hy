; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.time
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass GameTickTimeDelayHelper []
  (defn _init_fields [self]
    (when (not-in "timeDelta" (vars self))
      (setv self.timeDelta 0))
    (when (not-in "startTime" (vars self))
      (setv self.startTime 0))
    (when (not-in "lastStartTime" (vars self))
      (setv self.lastStartTime 0))
    None)
  (defn __init__ [self #^ long startTime]
    (__class__._init_fields self)
    (setv self.startTime startTime)
    (setv self.lastStartTime 0)
    None)
  (defn setStartTime [self]
    (setv self.startTime (int (* (time.time) 1000)))
    (return self.startTime))
  (defn loop [self]
    (if (= self.lastStartTime (- 9223372036854775808))
      (setv self.timeDelta 0)
      (setv self.timeDelta (- (int (* (time.time) 1000)) self.lastStartTime)))
    None)
  (defn getTimeFromStart [self]
    (return (if (and (<= (setx _jw (- self.startTime self.lastStartTime)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))))


