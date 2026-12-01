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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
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
  (defn onDownGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onDownGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onDownGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    None)
  (defn onUpGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onUpGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onUpGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    None)
  (defn onMotionGestureEvent [self motionGestureEvent]
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    None))

; from javax.microedition.lcdui.NullCanvas import NullCanvas
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _NoMenuInputProcessor_SINGLETON []
  (return (NoMenuInputProcessor)))

(lazy_static NoMenuInputProcessor "SINGLETON" _NoMenuInputProcessor_SINGLETON)

