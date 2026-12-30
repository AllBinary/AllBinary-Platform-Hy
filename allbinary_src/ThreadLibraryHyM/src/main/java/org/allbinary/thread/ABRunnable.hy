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
; package org.allbinary.thread
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import org.allbinary.thread.RunnableInterface [RunnableInterface])
(defclass ABRunnable [RunnableInterface]
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (setv self.lockObject (SynchObject))
    (setv self.running False)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setThread [self #^ JavaThread thread]
    None)
  (defn isRunning [self]
    (with [(java_monitor self.lockObject)]
      (return self.running))
    None)
  (defn setRunning [self #^ bool running]
    (with [(java_monitor self.lockObject)]
      (setv self.running running))
    None)
  (defn run [self]
    None)
  (defn getType [self]
    (return (- 1))))

(import org.allbinary.thread.SynchObject [SynchObject])

