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
; package org.allbinary.graphics.color
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] ColorChangeEventHandler [BasicEventHandler]
  (setv #^ object CLASS_LOCK_OBJECT None)
  (setv #^ ColorChangeEventHandler eventHandler None)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (with [(java_monitor ColorChangeEventHandler.CLASS_LOCK_OBJECT)]
      (return ColorChangeEventHandler.eventHandler))
    None))

(defn _ColorChangeEventHandler_CLASS_LOCK_OBJECT []
  (return (object)))

(lazy_static ColorChangeEventHandler "CLASS_LOCK_OBJECT" _ColorChangeEventHandler_CLASS_LOCK_OBJECT)
(defn _ColorChangeEventHandler_eventHandler []
  (return (ColorChangeEventHandler)))

(lazy_static ColorChangeEventHandler "eventHandler" _ColorChangeEventHandler_eventHandler)

