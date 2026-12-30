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
; package org.allbinary.input.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CompleteMotionGestureInputToGameMotionGestureInput []
  (setv #^ CompleteMotionGestureInputToGameMotionGestureInput instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CompleteMotionGestureInputToGameMotionGestureInput.instance))
  (defn init [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (PreLogUtil.put "No Touch Button = No Compound Motion Gestures" self self.commonStrings.INIT)
    None))

; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _CompleteMotionGestureInputToGameMotionGestureInput_instance []
  (return (CompleteMotionGestureInputToGameMotionGestureInput)))

(lazy_static CompleteMotionGestureInputToGameMotionGestureInput "instance" _CompleteMotionGestureInputToGameMotionGestureInput_instance)

