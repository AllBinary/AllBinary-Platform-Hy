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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] AnimationEventHandler [BasicEventHandler]
  (setv #^ AnimationEventHandler eventHandler None)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (with [AnimationEventHandler._lock]
      (return (AnimationEventHandler._getInstance_unlocked)))
    None)
  (defn [staticmethod] _getInstance_unlocked []
    (return AnimationEventHandler.eventHandler)))

(defn _AnimationEventHandler_eventHandler []
  (return (AnimationEventHandler)))

(lazy_static AnimationEventHandler "eventHandler" _AnimationEventHandler_eventHandler)

