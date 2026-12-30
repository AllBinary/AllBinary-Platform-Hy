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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(import org.allbinary.game.input.CompleteMotionGestureInputInterface [CompleteMotionGestureInputInterface])
(defclass [java_inherited_overloads] CompleteMotionGestureInputEvent [#* (java_bases AllBinaryEventObject CompleteMotionGestureInputInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "motionGestureInput" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.motionGestureInput (. (TouchMotionGestureFactory.getInstance) NO_MOTION))
    None)
  (defn __init__ [self #^ str name #^ MotionGestureInput motionGestureInput]
    (__class__._java_defaults self)
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (. (super) (__init__ motionGestureInput))
    (__class__._init_fields self)
    (self.setName name)
    (try
      (self.setMotionGestureInput motionGestureInput)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "InputToGameKeyEventAction" e)))
    None)
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn getName [self]
    (return self.name))
  (defn setMotionGestureInput [self #^ MotionGestureInput motionGestureInput]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (setv self.motionGestureInput motionGestureInput)
    None)
  (defn getMotionGestureInput [self]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (return self.motionGestureInput)))

; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings

