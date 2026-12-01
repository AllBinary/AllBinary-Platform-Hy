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
;TouchJ2ME
(import __future__ [annotations])
(defclass TouchJ2ME []
  (defn _init_fields [self]
    (import org.allbinary.input.motion.AllMotionRecognizer [AllMotionRecognizer])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.DEVICE_ID 0)
    (setv self.motionRecognizer (AllMotionRecognizer))
    None)
  (defn __init__ [self]
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (import org.allbinary.input.motion.gesture.observer.GameMotionGestureListener [GameMotionGestureListener])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory [MotionGestureReceiveInterfaceFactory])
    (__class__._init_fields self)
    (setv motionGesturesHandler (. (self.motionRecognizer.getMotionGestureRecognizer) (getMotionGesturesHandler)))
    (motionGesturesHandler.addListenerInterface (GameMotionGestureListener (MotionGestureReceiveInterfaceFactory.getInstance)))
    None)
  (defn pointerDragged [self x y]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.motionRecognizer.processDraggedMotionEvent x y self.DEVICE_ID 0)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "pointerDragged" e)))
    None)
  (defn pointerPressed [self x y]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.motionRecognizer.processStartMotionEvent x y self.DEVICE_ID 0)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "pointerPressed" e)))
    None)
  (defn pointerReleased [self x y]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.motionRecognizer.processEndMotionEvent x y self.DEVICE_ID 0)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "pointerReleased" e)))
    None))

; from org.allbinary.input.motion.AllMotionRecognizer import AllMotionRecognizer
; from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
; from org.allbinary.input.motion.gesture.observer.GameMotionGestureListener import GameMotionGestureListener
; from org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory import MotionGestureReceiveInterfaceFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

