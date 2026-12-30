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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.displayable.canvas.BasicMenuInputProcessor [BasicMenuInputProcessor])
(defclass [java_inherited_overloads] PopupMenuInputProcessor [BasicMenuInputProcessor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "rectangleCollisionUtil" None))
    (. (vars self) (setdefault "CLICK_DELAY" 0))
    (. (vars self) (setdefault "clickTimeHelper" None))
    (. (vars self) (setdefault "rectangle" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.math.RectangleCollisionUtil [RectangleCollisionUtil])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
    (setv self.CLICK_DELAY 120)
    (setv self.clickTimeHelper (TimeDelayHelper self.CLICK_DELAY))
    (when (not-in "rectangle" (vars self))
      (setv self.rectangle None))
    None)
  (defn __init__ [self #^ BasicArrayList gameKeyEventList #^ int playerInputId #^ MyCanvas gameCanvas #^ Rectangle rectangle]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ gameKeyEventList playerInputId gameCanvas))
    (__class__._init_fields self)
    (setv self.rectangle rectangle)
    None)
  (defn init [self #^ Rectangle rectangle]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (setv self.rectangle rectangle)
    None)
  (defn processInput [self #^ int key]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (when (= key Canvas.KEY_STAR)
      (setv gameCanvas (self.getCanvas))
      (gameCanvas.toggleMenu)
      (return 1))
    (return 0))
  (defn processInputList [self]
    (import org.allbinary.game.input.GameInputStrings [GameInputStrings])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv motionInputsIndex (self.processMotionInputs))
      (setv list_ (self.getGameKeyEventList))
      (setv size (list_.size))
      (setv key 0)
      (setv gameKeyEvent None)
      (for [index (range 0 size)]
        (setv gameKeyEvent (get list_.objectArray index))
        (when (is-not gameKeyEvent None)
          (setv key (gameKeyEvent.getKey))
          (when (= (self.processInput key) 1)
            (break))))
      (self.clear)
      (if (or (> size 0) (>= motionInputsIndex 0))
        (return 1)
        (return (- 1)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self (. (GameInputStrings.getInstance) PROCESS_INPUT) e)
        (return (- 1))))
    None)
  (defn processMotionInputs [self]
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (setv lastIndex (if (and (<= (setx _jw (- (self.motionGestureEventList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (when (>= lastIndex 0)
      (setv motionGestureEvent (get self.motionGestureEventList.objectArray lastIndex))
      (self.processMotionInput motionGestureEvent))
    (self.motionGestureEventList.clear)
    (return lastIndex))
  (defn processMotionInput [self #^ MotionGestureEvent motionGestureEvent]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (when (is motionGestureEvent None)
      (self.logUtil.putF "Exception: Bug" self self.gameInputStrings.PROCESS_MOTION_INPUT)
      (return))
    (setv touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
    (setv motionGestureInput (motionGestureEvent.getMotionGesture))
    (when (is motionGestureInput touchMotionGestureFactory.RELEASED)
      (setv point (motionGestureEvent.getCurrentPoint))
      (setv rectPoint (self.rectangle.getPoint))
      (when (self.rectangleCollisionUtil.isInside (rectPoint.getX) (rectPoint.getY) (+ (self.rectangle.getMaxX) 20) (self.rectangle.getMaxY) (point.getX) (point.getY))
        (when (java_predicate self.clickTimeHelper "isTimeTNT")
          (setv gameCanvas (self.getCanvas))
          (gameCanvas.toggleMenu))))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameInputStrings import GameInputStrings
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList

