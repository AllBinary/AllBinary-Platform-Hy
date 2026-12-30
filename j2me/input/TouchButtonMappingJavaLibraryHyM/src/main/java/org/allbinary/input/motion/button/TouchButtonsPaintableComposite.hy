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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface [CompleteMotionGestureInputEventListenerInterface])
(import org.allbinary.graphics.paint.ProcessPaintable [ProcessPaintable])
(defclass [java_inherited_overloads] TouchButtonsPaintableComposite [#* (java_bases ProcessPaintable CompleteMotionGestureInputEventListenerInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "inputMappingInterface" None))
    (. (vars self) (setdefault "touchButtonsPaintable" None))
    (. (vars self) (setdefault "timeHelper" None))
    (. (vars self) (setdefault "released" False))
    (. (vars self) (setdefault "METHOD_NAME" None))
    (. (vars self) (setdefault "RELEASE" None))
    (. (vars self) (setdefault "FAST_REPEAT" None))
    (. (vars self) (setdefault "IGNORE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "inputMappingInterface" (vars self))
      (setv self.inputMappingInterface None))
    (when (not-in "touchButtonsPaintable" (vars self))
      (setv self.touchButtonsPaintable None))
    (setv self.timeHelper (TimeDelayHelper 250))
    (setv self.released True)
    (setv self.METHOD_NAME "onCompleteMotionGestureInputEvent")
    (setv self.RELEASE "Ignoring: MotionGestureInput Release")
    (setv self.FAST_REPEAT "Ignoring: MotionGestureInput Repeated To Quickly")
    (setv self.IGNORE "Ignoring: Until Released")
    None)
  (defn __init__ [self #^ InputMappingInterface inputMappingInterface #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.input.motion.button.TouchButtonsMappingPaintable [TouchButtonsMappingPaintable])
    (import org.allbinary.game.input.CompleteMotionGestureInputEventHandler [CompleteMotionGestureInputEventHandler])
    (import org.allbinary.game.input.mapping.InputMappingInterface [InputMappingInterface])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.inputMappingInterface inputMappingInterface)
    (. (CompleteMotionGestureInputEventHandler.getInstance) (addListenerInterface self))
    (setv self.touchButtonsPaintable (TouchButtonsMappingPaintable basicColor))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onCompleteMotionGestureInputEvent [self #^ CompleteMotionGestureInputEvent completeMotionGestureInputEvent]
    (import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent [GameKeyCompleteMotionGestureInputEvent])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (self.logUtil.putF self.commonStrings.START self "onCompleteMotionGestureInputEvent")
      (setv touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
      (setv gameKeyCompleteMotionGestureInputEvent completeMotionGestureInputEvent)
      (setv gameKey (gameKeyCompleteMotionGestureInputEvent.getGameKey))
      (setv motionGestureInput (completeMotionGestureInputEvent.getMotionGestureInput))
      (when (is motionGestureInput touchMotionGestureFactory.RELEASED)
        (self.logUtil.putF self.RELEASE self self.METHOD_NAME)
        (setv self.released True)
        (return))
      (when (and (is motionGestureInput (. (TouchMotionGestureFactory.getInstance) NO_MOTION)) (not (java_predicate self.timeHelper "isTimeTNT")))
        (self.logUtil.putF self.FAST_REPEAT self self.METHOD_NAME)
        (return))
      (when (not self.released)
        (self.logUtil.putF self.IGNORE self self.METHOD_NAME)
        (return))
      (setv self.released False)
      (self.logUtil.putF (str (. (StringMaker) (append "GameKey: ") (append (. (StringUtil.getInstance) (toString gameKey))) (append " MotionGestureInput: ") (append (. (StringUtil.getInstance) (toString motionGestureInput))))) self self.METHOD_NAME)
      (self.inputMappingInterface.processInputMapping gameKey motionGestureInput)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.METHOD_NAME e)))
    None)
  (defn process [self]
    (import org.allbinary.game.input.CompleteMotionGestureInputEventHandler [CompleteMotionGestureInputEventHandler])
    (. (CompleteMotionGestureInputEventHandler.getInstance) (removeListener self))
    None))

; from org.allbinary.game.input.CompleteMotionGestureInputEvent import CompleteMotionGestureInputEvent
; from org.allbinary.game.input.CompleteMotionGestureInputEventHandler import CompleteMotionGestureInputEventHandler
; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.mapping.InputMappingInterface import InputMappingInterface
; from org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent import GameKeyCompleteMotionGestureInputEvent
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

