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
; package org.allbinary.debug
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.debug.DebugInterface [DebugInterface])
(defclass AndroidDebug [DebugInterface]
  (defn _init_fields [self]
    (setv self.startTime 9223372036854775807)
    (setv self.running False)
    (setv self.bufferSize (* 32 1024 1024))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn start [self]
    (import android.os.Debug [Debug])
    (self.setStartTime (int (* (time.time) 1000)))
    (Debug.startMethodTracing "trace" self.bufferSize)
    (self.setRunning True)
    None)
  (defn stop [self]
    (import android.os.Debug [Debug])
    (setv self.startTime 9223372036854775807)
    (Debug.stopMethodTracing)
    (self.setRunning False)
    None)
  (defn getMaxTime [self]
    (return 120000))
  (defn setStartTime [self #^ long startTime]
    (setv self.startTime startTime)
    None)
  (defn getStartTime [self]
    (return self.startTime))
  (defn setRunning [self #^ bool running]
    (setv self.running running)
    None)
  (defn isRunning [self]
    (return self.running)))

; from android.os.Debug import Debug

