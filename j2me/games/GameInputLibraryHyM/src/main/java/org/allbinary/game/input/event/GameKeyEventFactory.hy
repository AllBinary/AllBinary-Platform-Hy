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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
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
    (setv self.ARRAY ((fn [_jd1 _jd2] (lfor _ (range _jd1) (* [None] _jd2))) self.MAX_SOURCES (. (InputFactory.getInstance) MAX)))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is GameKeyEventFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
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
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv index2 size)
      (while (>= (setx index2 (if (> index2 (- 1073741823)) (- index2 1) (if (!= index2 (- 2147483648)) (- index2 1) 2147483647))) 0)
        (. (get self.ARRAY index) (__setitem__ index2 (GameKeyEvent.createEvent nullUtil.NULL_OBJECT index index2)))))
    None)
  (defn getInstanceForKey [self #^ GameKeyEventSourceInterface anyType #^ int key]
    (import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
    (setv gameKeyEvent (get (get self.ARRAY (anyType.getSourceId)) key))
    (return gameKeyEvent))
  (defn getInstanceForInput [self #^ GameKeyEventSourceInterface anyType #^ Input input]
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

