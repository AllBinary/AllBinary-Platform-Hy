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
; package org.allbinary.input.media.image.capture
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ProcessingFrameIndexFactory []
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ int currentFrame 0)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] next []
    (with [(java_monitor ProcessingFrameIndexFactory.CLASS_LOCK_OBJECT)]
      (return (or (setattr ProcessingFrameIndexFactory "currentFrame" (if (< (setx _jo0 ProcessingFrameIndexFactory.currentFrame) 1073741823) (+ _jo0 1) (if (!= _jo0 9223372036854775807) (+ _jo0 1) (- 9223372036854775808)))) _jo0)))
    None))

; from org.allbinary.thread.SynchObject import SynchObject
(defn _ProcessingFrameIndexFactory_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static ProcessingFrameIndexFactory "CLASS_LOCK_OBJECT" _ProcessingFrameIndexFactory_CLASS_LOCK_OBJECT)

