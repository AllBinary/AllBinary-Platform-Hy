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
(import java.lang.JavaThread [JavaThread])
(import threading)
(import org.allbinary.thread.RunnableInterface [RunnableInterface])
(defclass ABRunnable [RunnableInterface]
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (setv self.running False)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setThread [self thread]
    None)
  (defn isRunning [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_isRunning_unlocked") (__get__ self __class__)))))
    None)
  (defn _isRunning_unlocked [self]
    (return self.running))
  (defn setRunning [self running]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_setRunning_unlocked") (__get__ self __class__)) running)))
    None)
  (defn _setRunning_unlocked [self running]
    (setv self.running running)
    None)
  (defn run [self]
    None)
  (defn getType [self]
    (return (- 1))))


