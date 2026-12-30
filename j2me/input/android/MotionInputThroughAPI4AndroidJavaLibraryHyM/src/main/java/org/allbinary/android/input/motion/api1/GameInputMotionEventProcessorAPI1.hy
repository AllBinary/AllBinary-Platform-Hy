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
; package org.allbinary.android.input.motion.api1
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor [BaseGameInputMotionEventProcessor])
(defclass [java_inherited_overloads] GameInputMotionEventProcessorAPI1 [BaseGameInputMotionEventProcessor]
  (setv #^ object instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "motionRecognizer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.input.motion.AllMotionRecognizer [AllMotionRecognizer])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.motionRecognizer (AllMotionRecognizer))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is GameInputMotionEventProcessorAPI1.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GameInputMotionEventProcessorAPI1.instance (GameInputMotionEventProcessorAPI1)))
    (return GameInputMotionEventProcessorAPI1.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn process [self #^ MotionEvent motionEvent]
    (import android.view.MotionEvent [MotionEvent])
    (try
      (setv x (int (motionEvent.getX)))
      (setv y (int (motionEvent.getY)))
      (setv action (motionEvent.getAction))
      (cond
        (= action MotionEvent.ACTION_DOWN)
          (self.motionRecognizer.processStartMotionEvent x y (motionEvent.getDeviceId) 0)
        (or (= action MotionEvent.ACTION_UP) (= action MotionEvent.ACTION_CANCEL))
          (self.motionRecognizer.processEndMotionEvent x y (motionEvent.getDeviceId) 0)
        (= action MotionEvent.ACTION_MOVE)
          (self.motionRecognizer.processDraggedMotionEvent x y (motionEvent.getDeviceId) 0))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))
    None))

; from android.view.MotionEvent import MotionEvent
; from org.allbinary.input.motion.AllMotionRecognizer import AllMotionRecognizer
; from org.allbinary.input.motion.MotionRecognizer import MotionRecognizer
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _GameInputMotionEventProcessorAPI1_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GameInputMotionEventProcessorAPI1 "instance" _GameInputMotionEventProcessorAPI1_instance)

