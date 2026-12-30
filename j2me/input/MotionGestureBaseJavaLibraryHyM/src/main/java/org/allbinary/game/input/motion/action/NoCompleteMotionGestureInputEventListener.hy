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
; package org.allbinary.game.input.motion.action
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.CompleteMotionGestureInputEventListener [CompleteMotionGestureInputEventListener])
(defclass [java_inherited_overloads] NoCompleteMotionGestureInputEventListener [CompleteMotionGestureInputEventListener]
  (setv #^ NoCompleteMotionGestureInputEventListener instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onCompleteMotionGestureInputEvent [self #^ CompleteMotionGestureInputEvent completeMotionGestureInputEvent]
    (import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
    None)
  (defn [staticmethod] getInstance []
    (return NoCompleteMotionGestureInputEventListener.instance)))

; from org.allbinary.game.input.CompleteMotionGestureInputEvent import CompleteMotionGestureInputEvent
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
(defn _NoCompleteMotionGestureInputEventListener_instance []
  (return (NoCompleteMotionGestureInputEventListener)))

(lazy_static NoCompleteMotionGestureInputEventListener "instance" _NoCompleteMotionGestureInputEventListener_instance)

