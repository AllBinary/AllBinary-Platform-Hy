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
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ResizableListenerHandler []
  (setv #^ ResizableListenerHandler instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (setv self.lockObject (object))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ResizableListenerHandler.instance))
  (defn setListener [self #^ ResizableListenerInterface resizableListenerInterface]
    None)
  (defn fire [self #^ bool isFullScreen]
    None)
  (defn fireEvent [self #^ bool value]
    (with [(java_monitor self.lockObject)]
      None)
    None))

(defn _ResizableListenerHandler_instance []
  (return (ResizableListenerHandler)))

(lazy_static ResizableListenerHandler "instance" _ResizableListenerHandler_instance)

