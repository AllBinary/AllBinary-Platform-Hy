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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.displayable.canvas.BasicMenuInputProcessor [BasicMenuInputProcessor])
;In general allow scrolling of the menu and selection the center item
(defclass [java_inherited_overloads] CommandFormInputProcessor [BasicMenuInputProcessor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "MOTION_GESTURE_SOURCE_ID" 0))
    (. (vars self) (setdefault "CLICK_DELAY" 0))
    (. (vars self) (setdefault "clickTimeHelper" None))
    (. (vars self) (setdefault "DOUBLE_CLICK_DELAY" 0))
    (. (vars self) (setdefault "doubleClickTimeHelper" None))
    (. (vars self) (setdefault "isSingleKeyProcessing" False))
    (. (vars self) (setdefault "form" None))
    (. (vars self) (setdefault "hasPressed" False))
    (. (vars self) (setdefault "PROCESS_COMMAND" None))
    (. (vars self) (setdefault "NAME_LABEL" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.MOTION_GESTURE_SOURCE_ID (. (GameKeyEventFactory.getInstance) MOTION_GESTURE_SOURCE_ID))
    (setv self.CLICK_DELAY 150)
    (setv self.clickTimeHelper (TimeDelayHelper self.CLICK_DELAY))
    (setv self.DOUBLE_CLICK_DELAY 1200)
    (setv self.doubleClickTimeHelper (TimeDelayHelper self.DOUBLE_CLICK_DELAY))
    (setv self.isSingleKeyProcessing (java_predicate (InputFeatureFactory.getInstance) "isSingleKeyProcessing"))
    (when (not-in "form" (vars self))
      (setv self.form None))
    (setv self.hasPressed False)
    (setv self.PROCESS_COMMAND "processCommand")
    (setv self.NAME_LABEL " ScrollSelectionForm: ")
    None)
  (defn __init__ [self #^ BasicArrayList gameKeyEventList #^ int playerInputId #^ MyCanvas gameCanvas #^ ScrollSelectionForm form]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ gameKeyEventList playerInputId gameCanvas))
    (__class__._init_fields self)
    (setv self.form form)
    None)
  (defn processInput [self #^ int key]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.media.audio.PrimaryPlayerQueueFactory [PrimaryPlayerQueueFactory])
    (import org.allbinary.media.audio.SelectSound [SelectSound])
    (cond
      (or (= key Canvas.LEFT) (= key Canvas.RIGHT) (= key Canvas.UP) (= key Canvas.DOWN))
        (do
          (. (PrimaryPlayerQueueFactory.getInstance) (add (SelectSound.getInstance)))
          (self.form.processInputKey key)
          (return 1))
      (= key Canvas.FIRE)
        (do
          (. (PrimaryPlayerQueueFactory.getInstance) (add (SelectSound.getInstance)))
          (return (self.processCommand))))
    (return 0))
  (defn processCommand [self]
    (import org.allbinary.game.displayable.canvas.CommandRunnable [CommandRunnable])
    (import org.allbinary.game.displayable.canvas.CommandRunnable [CommandRunnable])
    (import javax.microedition.lcdui.Command [Command])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.layer.SWTUtil [SWTUtil])
    (import org.allbinary.graphics.form.CommandCurrentSelectionForm [CommandCurrentSelectionForm])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.thread.PrimaryThreadPool [PrimaryThreadPool])
    (setv commandCurrentSelectionForm self.form)
    (setv command (commandCurrentSelectionForm.getSelectedCommand))
    (self.logUtil.putF (str command) self self.PROCESS_COMMAND)
    (setv features (Features.getInstance))
    (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
    (if (and SWTUtil.isSWT (features.isFeature openGLFeatureFactory.OPENGL) (is-not command (. (GameCommandsFactory.getInstance) EXIT_COMMAND)))
      (. (CommandRunnable self command) (run))
      (. (PrimaryThreadPool.getInstance) (runTask (CommandRunnable self command))))
    (if (is command (. (GameCommandsFactory.getInstance) QUIT_COMMAND))
      (return (- 1))
      (return 1))
    None)
  (defn processInputList [self]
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
        (setv key (gameKeyEvent.getKey))
        (when (!= (gameKeyEvent.getSourceId) self.MOTION_GESTURE_SOURCE_ID)
          (when (= (self.processInput key) 1)
            (break))))
      (self.clear)
      (if (or (> size 0) (>= motionInputsIndex 0))
        (return 1)
        (return (- 1)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.PROCESS_INPUT e)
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
    (import org.allbinary.media.audio.PrimaryPlayerQueueFactory [PrimaryPlayerQueueFactory])
    (import org.allbinary.media.audio.SelectSound [SelectSound])
    (setv touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
    (setv motionGestureInput (motionGestureEvent.getMotionGesture))
    (cond
      (is motionGestureInput touchMotionGestureFactory.RELEASED)
        (do
          (setv point (motionGestureEvent.getCurrentPoint))
          (when (self.form.isInForm point)
            (setv index (self.form.getSelectedIndexForPoint point))
            (if (!= index (- 1))
              (do
                (. (PrimaryPlayerQueueFactory.getInstance) (add (SelectSound.getInstance)))
                (if (= index (self.form.getSelectedIndex))
                  (when (java_predicate self.clickTimeHelper "isTimeTNT")
                    (self.processCommand))
                  (self.form.setSelectedIndex index)))
              None))
          (when self.hasPressed
            (when (not (java_predicate self.doubleClickTimeHelper "isTimeTNT"))
              (self.logUtil.putF "Double Press" self self.gameInputStrings.PROCESS_MOTION_INPUT)
              (self.processCommand))
            (setv self.doubleClickTimeHelper.delay self.DOUBLE_CLICK_DELAY)
            (self.doubleClickTimeHelper.setStartTimeTNT))
          (setv self.hasPressed False))
      (is motionGestureInput touchMotionGestureFactory.PRESSED)
        (do
          (setv self.doubleClickTimeHelper.delay 0)
          (setv self.hasPressed True)))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append (java_super_call (super) "toString")) (append self.NAME_LABEL) (append (str self.form))))))
  (defn __str__ [self]
    (return (self.toString))))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Command import Command
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.layer.SWTUtil import SWTUtil
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.graphics.form.CommandCurrentSelectionForm import CommandCurrentSelectionForm
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
; from org.allbinary.media.audio.SelectSound import SelectSound
; from org.allbinary.thread.PrimaryThreadPool import PrimaryThreadPool
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList

