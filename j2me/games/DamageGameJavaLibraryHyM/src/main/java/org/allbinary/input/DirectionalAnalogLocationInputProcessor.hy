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
; package org.allbinary.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.android.input.motion.AnalogLocationInputProcessor [AnalogLocationInputProcessor])
(import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
(defclass [java_inherited_overloads] DirectionalAnalogLocationInputProcessor [#* (java_bases AnalogLocationInputProcessor GameKeyEventSourceInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "inputProcessorArray" None))
    (. (vars self) (setdefault "gameKeyFactory" None))
    (. (vars self) (setdefault "leftGameKeyEvent" None))
    (. (vars self) (setdefault "rightGameKeyEvent" None))
    (. (vars self) (setdefault "upGameKeyEvent" None))
    (. (vars self) (setdefault "downGameKeyEvent" None))
    (. (vars self) (setdefault "leftTriggerGameKeyEvent" None))
    (. (vars self) (setdefault "rightTriggerGameKeyEvent" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "inputProcessorArray" (vars self))
      (setv self.inputProcessorArray None))
    (setv self.gameKeyFactory (GameKeyFactory.getInstance))
    (setv self.leftGameKeyEvent GameKeyEvent.NONE)
    (setv self.rightGameKeyEvent GameKeyEvent.NONE)
    (setv self.upGameKeyEvent GameKeyEvent.NONE)
    (setv self.downGameKeyEvent GameKeyEvent.NONE)
    (setv self.leftTriggerGameKeyEvent GameKeyEvent.NONE)
    (setv self.rightTriggerGameKeyEvent GameKeyEvent.NONE)
    None)
  (defn __init__ [self #^ (get list GameInputProcessor) inputProcessorArray]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.inputProcessorArray inputProcessorArray)
    (try
      (setv self.leftGameKeyEvent (. (GameKeyEventFactory.getInstance) (getInstanceForInput self self.gameKeyFactory.LEFT)))
      (setv self.rightGameKeyEvent (. (GameKeyEventFactory.getInstance) (getInstanceForInput self self.gameKeyFactory.RIGHT)))
      (setv self.upGameKeyEvent (. (GameKeyEventFactory.getInstance) (getInstanceForInput self self.gameKeyFactory.UP)))
      (setv self.downGameKeyEvent (. (GameKeyEventFactory.getInstance) (getInstanceForInput self self.gameKeyFactory.DOWN)))
      (setv self.leftTriggerGameKeyEvent (. (GameKeyEventFactory.getInstance) (getInstanceForInput self self.gameKeyFactory.KEY_NUM0)))
      (setv self.rightTriggerGameKeyEvent (. (GameKeyEventFactory.getInstance) (getInstanceForInput self self.gameKeyFactory.KEY_NUM5)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    None)
  (defn process [self #^ AllBinaryLayerManager allbinaryLayerManager #^ AnalogLocationInput analogLocationInput]
    (import org.allbinary.game.input.analog.AnalogLocationInput [AnalogLocationInput])
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv customGPoint None)
      (setv customGPoint (analogLocationInput.getCustomGPoint))
      (setv x (customGPoint.getX))
      (setv y (customGPoint.getY))
      (setv leftTrigger (analogLocationInput.getLeftTrigger))
      (setv rightTrigger (analogLocationInput.getRightTrigger))
      (cond
        (< x 0)
          (. (get self.inputProcessorArray (self.leftGameKeyEvent.getKey)) (processAnalog allbinaryLayerManager self.leftGameKeyEvent x))
        (> x 0)
          (. (get self.inputProcessorArray (self.rightGameKeyEvent.getKey)) (processAnalog allbinaryLayerManager self.rightGameKeyEvent x)))
      (cond
        (< y 0)
          (. (get self.inputProcessorArray (self.downGameKeyEvent.getKey)) (processAnalog allbinaryLayerManager self.downGameKeyEvent y))
        (> y 0)
          (. (get self.inputProcessorArray (self.upGameKeyEvent.getKey)) (processAnalog allbinaryLayerManager self.upGameKeyEvent y)))
      (when (> leftTrigger 0)
        (. (get self.inputProcessorArray (self.leftTriggerGameKeyEvent.getKey)) (processAnalog allbinaryLayerManager self.leftTriggerGameKeyEvent leftTrigger)))
      (when (> rightTrigger 0)
        (. (get self.inputProcessorArray (self.rightTriggerGameKeyEvent.getKey)) (processAnalog allbinaryLayerManager self.rightTriggerGameKeyEvent rightTrigger)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put "Unable to process analog input" self commonStrings.PROCESS e)))
    None)
  (defn getSourceId [self]
    (return 0)))

; from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.analog.AnalogLocationInput import AnalogLocationInput
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.graphics.CustomGPoint import CustomGPoint
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

