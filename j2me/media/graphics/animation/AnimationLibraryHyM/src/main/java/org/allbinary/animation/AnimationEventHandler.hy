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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] AnimationEventHandler [BasicEventHandler]
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ AnimationEventHandler eventHandler None)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (with [(java_monitor AnimationEventHandler.CLASS_LOCK_OBJECT)]
      (return AnimationEventHandler.eventHandler))
    None))

; from org.allbinary.thread.SynchObject import SynchObject
(defn _AnimationEventHandler_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static AnimationEventHandler "CLASS_LOCK_OBJECT" _AnimationEventHandler_CLASS_LOCK_OBJECT)
(defn _AnimationEventHandler_eventHandler []
  (return (AnimationEventHandler)))

(lazy_static AnimationEventHandler "eventHandler" _AnimationEventHandler_eventHandler)

