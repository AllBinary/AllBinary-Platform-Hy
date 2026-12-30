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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.displayable.canvas.BasicMenuInputProcessor [BasicMenuInputProcessor])
(defclass [java_inherited_overloads] NoMenuInputProcessor [BasicMenuInputProcessor]
  (setv #^ NoMenuInputProcessor SINGLETON None)
  (setv _lock (threading.RLock))
  (defn [staticmethod] getInstance []
    (return NoMenuInputProcessor.SINGLETON))
  (defn __init__ [self]
    (import javax.microedition.lcdui.NullCanvas [NullCanvas])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (. (super) (__init__ (. (BasicArrayListUtil.getInstance) (getImmutableInstance)) (- 1) NullCanvas.NULL_CANVAS))
    None)
  (defn onDownGameKeyEvent [self #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (with [(java_monitor self.lockObject)]
      None)
    None)
  (defn onUpGameKeyEvent [self #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (with [(java_monitor self.lockObject)]
      None)
    None)
  (defn onMotionGestureEvent [self #^ MotionGestureEvent motionGestureEvent]
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    None))

; from javax.microedition.lcdui.NullCanvas import NullCanvas
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _NoMenuInputProcessor_SINGLETON []
  (return (NoMenuInputProcessor)))

(lazy_static NoMenuInputProcessor "SINGLETON" _NoMenuInputProcessor_SINGLETON)

