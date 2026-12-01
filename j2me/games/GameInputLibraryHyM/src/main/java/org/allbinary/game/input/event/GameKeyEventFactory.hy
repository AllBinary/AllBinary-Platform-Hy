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
; package org.allbinary.game.input.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameKeyEventFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.TOUCH_BUTTON_SOURCE_ID 2)
    (setv self.MOTION_GESTURE_SOURCE_ID 3)
    (setv self.MAX_SOURCES 4)
    (setv self.ARRAY (lfor _ (range self.MAX_SOURCES) (* [None] (. (InputFactory.getInstance) MAX))))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (= GameKeyEventFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GameKeyEventFactory.instance (GameKeyEventFactory)))
    (return GameKeyEventFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv nullUtil (NullUtil.getInstance))
    (setv size (. (InputFactory.getInstance) MAX))
    (setv index self.MAX_SOURCES)
    (while (>= (setx index (- index 1)) 0)
      (setv index2 size)
      (while (>= (setx index2 (- index2 1)) 0)
        (setv (get (get self.ARRAY index) index2) (GameKeyEvent.createEvent nullUtil.NULL_OBJECT index index2))))
    None)
  (defn getInstanceForKey [self anyType key]
    (import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
    (setv gameKeyEvent (get (get self.ARRAY (anyType.getSourceId)) key))
    (return gameKeyEvent))
  (defn getInstanceForInput [self anyType input]
    (import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
    (import org.allbinary.game.input.Input [Input])
    (setv gameKeyEvent (get (get self.ARRAY (anyType.getSourceId)) (input.getId)))
    (return gameKeyEvent)))

; from org.allbinary.game.input.GameKeyEventSourceInterface import GameKeyEventSourceInterface
; from org.allbinary.game.input.Input import Input
; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _GameKeyEventFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GameKeyEventFactory "instance" _GameKeyEventFactory_instance)

