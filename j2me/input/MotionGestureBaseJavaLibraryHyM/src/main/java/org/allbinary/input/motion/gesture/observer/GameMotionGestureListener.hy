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
(import org.allbinary.input.motion.gesture.observer.MotionGestureEventListener [MotionGestureEventListener])
(defclass GameMotionGestureListener [MotionGestureEventListener]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.motionGestureCollection (BasicArrayListD))
    (setv self.touchGestureCollection (BasicArrayListD))
    (when (not-in "signed" (vars self))
      (setv self.signed None))
    None)
  (defn __init__ [self signed]
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv self.signed signed)
    None)
  (defn onEvent [self eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
    None)
  (defn onUpMotionGestureEvent [self ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onDownMotionGestureEvent [self ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onLeftMotionGestureEvent [self ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onRightMotionGestureEvent [self ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onDiagonalDownRightMotionGestureEvent [self ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onDiagonalDownLeftMotionGestureEvent [self ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onDiagonalUpRightMotionGestureEvent [self ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onDiagonalUpLeftMotionGestureEvent [self ev]
    (self.onMotionGestureEvent ev)
    None)
  (defn onPressedMotionGestureEvent [self ev]
    (self.touchGestureCollection.add (ev.getMotionGesture))
    None)
  (defn released [self ev]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (self.touchGestureCollection.add (ev.getMotionGesture))
      (self.signed.onMotionGestureCompleted self.touchGestureCollection)
      (self.touchGestureCollection.clear)
      (except [e Exception]
        (setv stringBuffer (StringMaker))
        (stringBuffer.append self.commonStrings.EXCEPTION_LABEL)
        (stringBuffer.append (. (StringUtil.getInstance) (toString (ev.getMotionGesture))))
        (self.logUtil.put (str stringBuffer) self "release" e)))
    None)
  (defn onScrolledMotionGestureEvent [self motionGestureEvent]
    None)
  (defn onMotionGestureEvent [self ev]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (setv motionGestureInput (ev.getMotionGesture))
      (cond
        (= motionGestureInput (. (TouchMotionGestureFactory.getInstance) PRESSED))
          (self.onPressedMotionGestureEvent ev)
        (= motionGestureInput (. (TouchMotionGestureFactory.getInstance) RELEASED))
          (self.released ev)
        True
          (do
            (self.motionGestureCollection.add motionGestureInput)
            (self.signed.onMotionGestureCompleted self.motionGestureCollection)
            (self.motionGestureCollection.clear)
            (self.touchGestureCollection.clear)))
      (except [e Exception]
        (setv stringBuffer (StringMaker))
        (stringBuffer.append self.commonStrings.EXCEPTION_LABEL)
        (stringBuffer.append (. (StringUtil.getInstance) (toString (ev.getMotionGesture))))
        (self.logUtil.put (str stringBuffer) self "onMotionGestureEvent" e)))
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

