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
; package org.allbinary.input.motion.gesture.observer
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(defclass MotionEventCircularPool []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.logic.util.event.AllBinaryEventCircularPool [AllBinaryEventCircularPool])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.MIN (. (TouchMotionGestureFactory.getInstance) LAST_MOTION (getId)))
    (setv self.eventPool (AllBinaryEventCircularPool (- (& (+ (- (. (InputFactory.getInstance) MAX) 1 self.MIN) 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn [staticmethod] createPool [#^ int id]
    (return (MotionEventCircularPool id)))
  (defn __init__ [self #^ int id]
    (import org.allbinary.input.motion.gesture.observer.MotionEventFactory [MotionEventFactory])
    (__class__._init_fields self)
    (self.eventPool.initAllBinaryEventCircularPool (MotionEventFactory self.eventPool id))
    None)
  (defn getInstance [self #^ MotionGestureInput motionGestureInput]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (with [(java_monitor self.lockObject)]
      (return (self.eventPool.getInstance (- (motionGestureInput.getId) self.MIN))))
    None))

; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.logic.util.event.AllBinaryEventCircularPool import AllBinaryEventCircularPool
; from org.allbinary.thread.SynchObject import SynchObject

