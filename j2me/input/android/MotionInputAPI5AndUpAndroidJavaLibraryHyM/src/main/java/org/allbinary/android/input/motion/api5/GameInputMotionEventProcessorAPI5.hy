;
; AllBinary Open License Version 1
; Copyright (c) 2009 AllBinary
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
; package org.allbinary.android.input.motion.api5
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor [BaseGameInputMotionEventProcessor])
(defclass [java_inherited_overloads] GameInputMotionEventProcessorAPI5 [BaseGameInputMotionEventProcessor]
  (setv #^ object instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "displayInfo" None))
    (. (vars self) (setdefault "motionRecognizerArray" None))
    (. (vars self) (setdefault "TOTAL_MINUS_ONE" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.displayInfo (DisplayInfoSingleton.getInstance))
    (when (not-in "motionRecognizerArray" (vars self))
      (setv self.motionRecognizerArray None))
    (when (not-in "TOTAL_MINUS_ONE" (vars self))
      (setv self.TOTAL_MINUS_ONE 0))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is GameInputMotionEventProcessorAPI5.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GameInputMotionEventProcessorAPI5.instance (GameInputMotionEventProcessorAPI5)))
    (return GameInputMotionEventProcessorAPI5.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.android.input.motion.api5.GameInputMotionInfoAPI5 [GameInputMotionInfoAPI5])
    (import org.allbinary.input.motion.AllMotionRecognizer [AllMotionRecognizer])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv size (. (GameInputMotionInfoAPI5.getInstance) MAX_POINTERS))
    (setv self.motionRecognizerArray (* [None] size))
    (setv self.TOTAL_MINUS_ONE size)
    (for [index (range 0 size)]
      (self.motionRecognizerArray.__setitem__ index (AllMotionRecognizer)))
    None)
  (defn isValid [self #^ int pointerId]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (if (> pointerId self.TOTAL_MINUS_ONE)
      (do
        (setv message "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ")
        (ForcedLogUtil.log (+ (if (is-not message None) message "null") (str pointerId)) self)
        (return False))
      (return True))
    None)
  (defn process [self #^ MotionEvent motionEvent]
    (import android.view.MotionEvent [MotionEvent])
    (import org.allbinary.graphics.displayable.ScalableListener [ScalableListener])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (try
      (setv action (motionEvent.getAction))
      (setv total (len self.motionRecognizerArray))
      (if (> total (motionEvent.getPointerCount))
        (setv total (motionEvent.getPointerCount))
        (do
          (setv message "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ")
          (ForcedLogUtil.log (+ (if (is-not message None) message "null") (java_str (motionEvent.getPointerCount))) self)))
      (setv totalMinusOne (if (and (<= (setx _jw (- total 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (cond
        (= action MotionEvent.ACTION_DOWN)
          (for [pointerIndex (range totalMinusOne (- 0 1) (- 1))]
            (setv pointerId (motionEvent.getPointerId pointerIndex))
            (when (self.isValid pointerId)
              (setv scalableListener (self.displayInfo.getScalableListener))
              (setv x (int (java_divide (- (motionEvent.getX pointerIndex) (self.displayInfo.getLeft)) (scalableListener.getRatio (self.displayInfo.getRatio)))))
              (setv y (int (java_divide (- (motionEvent.getY pointerIndex) (self.displayInfo.getTop)) (scalableListener.getRatio (self.displayInfo.getRatio)))))
              (. (get self.motionRecognizerArray pointerId) (processStartMotionEvent x y (motionEvent.getDeviceId) 0))))
        (or (= action MotionEvent.ACTION_UP) (= action MotionEvent.ACTION_CANCEL))
          (for [pointerIndex (range totalMinusOne (- 0 1) (- 1))]
            (setv pointerId (motionEvent.getPointerId pointerIndex))
            (when (self.isValid pointerId)
              (setv scalableListener (self.displayInfo.getScalableListener))
              (setv x (int (java_divide (- (motionEvent.getX pointerIndex) (self.displayInfo.getLeft)) (scalableListener.getRatio (self.displayInfo.getRatio)))))
              (setv y (int (java_divide (- (motionEvent.getY pointerIndex) (self.displayInfo.getTop)) (scalableListener.getRatio (self.displayInfo.getRatio)))))
              (. (get self.motionRecognizerArray pointerId) (processEndMotionEvent x y (motionEvent.getDeviceId) 0))))
        (= action MotionEvent.ACTION_MOVE)
          (for [pointerIndex (range totalMinusOne (- 0 1) (- 1))]
            (setv pointerId (motionEvent.getPointerId pointerIndex))
            (when (self.isValid pointerId)
              (setv scalableListener (self.displayInfo.getScalableListener))
              (setv x (int (java_divide (- (motionEvent.getX pointerIndex) (self.displayInfo.getLeft)) (scalableListener.getRatio (self.displayInfo.getRatio)))))
              (setv y (int (java_divide (- (motionEvent.getY pointerIndex) (self.displayInfo.getTop)) (scalableListener.getRatio (self.displayInfo.getRatio)))))
              (. (get self.motionRecognizerArray pointerId) (processDraggedMotionEvent x y (motionEvent.getDeviceId) 0)))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))
    None))

; from android.view.MotionEvent import MotionEvent
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.displayable.ScalableListener import ScalableListener
; from org.allbinary.input.motion.AllMotionRecognizer import AllMotionRecognizer
; from org.allbinary.input.motion.MotionRecognizer import MotionRecognizer
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _GameInputMotionEventProcessorAPI5_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GameInputMotionEventProcessorAPI5 "instance" _GameInputMotionEventProcessorAPI5_instance)

