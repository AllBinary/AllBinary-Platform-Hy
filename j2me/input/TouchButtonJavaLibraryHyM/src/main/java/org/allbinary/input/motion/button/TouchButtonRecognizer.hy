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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(defclass TouchButtonRecognizer []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.game.input.event.DownGameKeyEventHandler [DownGameKeyEventHandler])
    (import org.allbinary.game.input.event.UpGameKeyEventHandler [UpGameKeyEventHandler])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.math.RectangleCollisionUtil [RectangleCollisionUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
    (setv self.upGameKeyEventHandler (UpGameKeyEventHandler.getInstance))
    (setv self.downGameKeyEventHandler (DownGameKeyEventHandler.getInstance))
    (setv self.lastPressedTouchButtonInput (. (BasicTouchInputFactory.getInstance) NONE))
    (setv self.currentlyPressedTouchButtonSingleton (CurrentlyPressedTouchButtonSingleton.getInstance))
    (when (not-in "releaseHelper" (vars self))
      (setv self.releaseHelper None))
    None)
  (defn __init__ [self]
    (import org.allbinary.input.motion.button.TouchScreenFactory [TouchScreenFactory])
    (import org.allbinary.input.motion.button.ReleaseHelper [ReleaseHelper])
    (import org.allbinary.input.motion.button.MultitouchReleaseHelper [MultitouchReleaseHelper])
    (__class__._init_fields self)
    (if (java_predicate (TouchScreenFactory.getInstance) "isMultiTouch")
      (setv self.releaseHelper (MultitouchReleaseHelper self))
      (setv self.releaseHelper (ReleaseHelper self)))
    None)
  (defn processRelease [self touchButtonInput deviceId]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (self.releaseHelper.release touchButtonInput deviceId)
    (setv gameKeyEvent (touchButtonInput.getGameKeyEvent))
    (self.upGameKeyEventHandler.fireEvent gameKeyEvent)
    (. (self.upGameKeyEventHandler.getInstanceForDevice deviceId) (fireEvent gameKeyEvent))
    (self.currentlyPressedTouchButtonSingleton.remove touchButtonInput)
    None)
  (defn releaseTouchButtonInput [self x y deviceId]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_releaseTouchButtonInput_unlocked") (__get__ self __class__)) x y deviceId)))
    None)
  (defn _releaseTouchButtonInput_unlocked [self x y deviceId]
    (import org.allbinary.input.motion.button.TouchButtonFactory [TouchButtonFactory])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv touchButtonInput self.lastPressedTouchButtonInput)
    (if (self.currentlyPressedTouchButtonSingleton.contains touchButtonInput)
      (do
        (setv self.lastPressedTouchButtonInput (. (BasicTouchInputFactory.getInstance) NONE))
        (self.processRelease touchButtonInput deviceId)
        (return True))
      (do
        (setv list_ (. (TouchButtonFactory.getInstance) (getList)))
        (setv rectangle None)
        (setv point None)
        (setv touchButton None)
        (for [index (range (- (list_.size) 1) (- 0 1) (- 1))]
          (setv touchButton (get list_.objectArray index))
          (setv rectangle (touchButton.getRectangle))
          (setv point (rectangle.getPoint))
          (when (self.rectangleCollisionUtil.isInside (point.getX) (point.getY) (rectangle.getMaxX) (rectangle.getMaxY) x y)
            (setv touchButtonInput (touchButton.getTouchButtonInput))
            (self.processRelease touchButtonInput deviceId)
            (return True)))))
    (return False))
  (defn pressTouchButtonInput [self x y deviceId]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_pressTouchButtonInput_unlocked") (__get__ self __class__)) x y deviceId)))
    None)
  (defn _pressTouchButtonInput_unlocked [self x y deviceId]
    (import org.allbinary.input.motion.button.TouchButtonFactory [TouchButtonFactory])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (. (TouchButtonFactory.getInstance) (getList)))
    (setv rectangle None)
    (setv point None)
    (setv touchButton None)
    (setv touchButtonInput None)
    (setv gameKeyEvent None)
    (for [index (range (- (list_.size) 1) (- 0 1) (- 1))]
      (setv touchButton (get list_.objectArray index))
      (setv rectangle (touchButton.getRectangle))
      (setv point (rectangle.getPoint))
      (when (self.rectangleCollisionUtil.isInside (point.getX) (point.getY) (rectangle.getMaxX) (rectangle.getMaxY) x y)
        (setv touchButtonInput (touchButton.getTouchButtonInput))
        (when (not (self.currentlyPressedTouchButtonSingleton.contains touchButtonInput))
          (self.releaseHelper.release touchButtonInput deviceId)
          (setv self.lastPressedTouchButtonInput touchButtonInput)
          (self.currentlyPressedTouchButtonSingleton.add touchButtonInput)
          (setv gameKeyEvent (touchButtonInput.getGameKeyEvent))
          (self.downGameKeyEventHandler.fireEvent gameKeyEvent)
          (. (self.downGameKeyEventHandler.getInstanceForDevice deviceId) (fireEvent gameKeyEvent)))
        (return True)))
    (return False)))

; from org.allbinary.game.input.event.DownGameKeyEventHandler import DownGameKeyEventHandler
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.UpGameKeyEventHandler import UpGameKeyEventHandler
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
(import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
(import org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton [CurrentlyPressedTouchButtonSingleton])

