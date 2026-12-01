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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import org.allbinary.game.displayable.canvas.CommandFormInputProcessor [CommandFormInputProcessor])
(defclass [java_inherited_overloads] ImmediateCommandFormInputProcessor [CommandFormInputProcessor]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "timeHelper" None))
    (. (vars self) (setdefault "gameCommandCanvas" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.timeHelper (TimeDelayHelper 25))
    (when (not-in "gameCommandCanvas" (vars self))
      (setv self.gameCommandCanvas None))
    None)
  (defn __init__ [self gameKeyEventList playerInputId gameCommandCanvas form]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ gameKeyEventList playerInputId gameCommandCanvas form))
    (__class__._init_fields self)
    (setv self.gameCommandCanvas gameCommandCanvas)
    None)
  (defn onPressGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onPressGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onPressGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (try
      (java_super_call (super) "onPressGameKeyEvent" gameKeyEvent)
      (when (java_predicate self.timeHelper "isTimeTNT")
        (self.processInputList)
        (self.gameCommandCanvas.repaintBehavior.onChangeRepaint (self.getCanvas)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.ON_PRESS_GAME_KEY e)))
    None)
  (defn onDownGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onDownGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onDownGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (try
      (java_super_call (super) "onDownGameKeyEvent" gameKeyEvent)
      (when (java_predicate self.timeHelper "isTimeTNT")
        (self.processInputList)
        (self.gameCommandCanvas.repaintBehavior.onChangeRepaint (self.getCanvas)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.ON_DOWN_GAME_KEY e)))
    None)
  (defn onUpGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onUpGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onUpGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (try
      (java_super_call (super) "onUpGameKeyEvent" gameKeyEvent)
      (when (java_predicate self.timeHelper "isTimeTNT")
        (self.processInputList)
        (self.gameCommandCanvas.repaintBehavior.onChangeRepaint (self.getCanvas)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.ON_UP_GAME_KEY e)))
    None)
  (defn onMotionGestureEvent [self motionGestureEvent]
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (try
      (java_super_call (super) "onMotionGestureEvent" motionGestureEvent)
      (when (java_predicate self.timeHelper "isTimeTNT")
        (self.processInputList)
        (self.gameCommandCanvas.repaintBehavior.onChangeRepaint (self.getCanvas)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onMotionGestureEvent" e)))
    None))

; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList

