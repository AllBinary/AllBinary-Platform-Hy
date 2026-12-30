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
; package org.allbinary.input.motion.gesture.observer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.input.motion.gesture.observer.MotionGestureEventListener [MotionGestureEventListener])
(defclass ReleaseControlledMotionGestureListener [MotionGestureEventListener]
  (defn _init_fields [self]
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.currentMotionGesture (. (TouchMotionGestureFactory.getInstance) NO_MOTION))
    (setv self.isMouseGestureOccurring False)
    (setv self.motionGestureCollection (BasicArrayListD))
    (when (not-in "signed" (vars self))
      (setv self.signed None))
    None)
  (defn __init__ [self #^ CompleteMotionGestureListenerInterface signed]
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv self.signed signed)
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
    None)
  (defn onUpMotionGestureEvent [self #^ MotionGestureEvent ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onDownMotionGestureEvent [self #^ MotionGestureEvent ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onLeftMotionGestureEvent [self #^ MotionGestureEvent ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onRightMotionGestureEvent [self #^ MotionGestureEvent ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onDiagonalDownRightMotionGestureEvent [self #^ MotionGestureEvent ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onDiagonalDownLeftMotionGestureEvent [self #^ MotionGestureEvent ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onDiagonalUpRightMotionGestureEvent [self #^ MotionGestureEvent ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onDiagonalUpLeftMotionGestureEvent [self #^ MotionGestureEvent ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onPressedMotionGestureEvent [self #^ MotionGestureEvent ev]
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (setv self.isMouseGestureOccurring True)
    (setv self.currentMotionGesture (. (TouchMotionGestureFactory.getInstance) NO_MOTION))
    (self.onMotionGestureEvent ev)
    None)
  (defn onScrolledMotionGestureEvent [self #^ MotionGestureEvent motionGestureEvent]
    None)
  (defn released [self #^ MotionGestureEvent ev]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (when (= self.isMouseGestureOccurring False)
        (return))
      (setv self.isMouseGestureOccurring False)
      (self.signed.onMotionGestureCompleted self.motionGestureCollection)
      (self.motionGestureCollection.clear)
      (except [e Exception]
        (self.logUtil.put (str (. (StringMaker) (append self.commonStrings.EXCEPTION_LABEL) (append (. (StringUtil.getInstance) (toString (ev.getMotionGesture)))))) self "release" e)))
    None)
  (defn onMotionGestureEvent [self #^ MotionGestureEvent ev]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (when (= self.isMouseGestureOccurring False)
      (return))
    (setv motionGestureInput (ev.getMotionGesture))
    (cond
      (is motionGestureInput (. (TouchMotionGestureFactory.getInstance) PRESSED))
        (self.onPressedMotionGestureEvent ev)
      (is motionGestureInput (. (TouchMotionGestureFactory.getInstance) RELEASED))
        (self.released ev)
      True
        (when (is-not self.currentMotionGesture motionGestureInput)
          (setv self.currentMotionGesture motionGestureInput)
          (self.motionGestureCollection.add (ev.getMotionGesture))))
    None))

; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

