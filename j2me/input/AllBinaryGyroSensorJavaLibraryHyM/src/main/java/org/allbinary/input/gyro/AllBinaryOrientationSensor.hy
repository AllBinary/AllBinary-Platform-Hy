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
; package org.allbinary.input.gyro
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.AllBinarySensor [AllBinarySensor])
(defclass [java_inherited_overloads] AllBinaryOrientationSensor [AllBinarySensor]
  (setv #^ AllBinaryOrientationSensor NULL_ALLBINARY_ORIENTATION_SENSOR None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "sensorDataFloatArray" None))
    (. (vars self) (setdefault "listener" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener [NoCompleteMotionGestureInputEventListener])
    (import org.allbinary.logic.math.PrimitiveFloatUtil [PrimitiveFloatUtil])
    (setv self.sensorDataFloatArray (PrimitiveFloatUtil.getArrayInstance))
    (setv self.listener (NoCompleteMotionGestureInputEventListener.getInstance))
    None)
  (defn setCompleteMotionGestureInputEventListener [self #^ CompleteMotionGestureInputEventListenerInterface completeMotionGestureInputEventListenerInterface]
    (import org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface [CompleteMotionGestureInputEventListenerInterface])
    (setv self.listener completeMotionGestureInputEventListenerInterface)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn getOrientation [self]
    (import org.allbinary.logic.math.Orientation [Orientation])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED))))

; from org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface import CompleteMotionGestureInputEventListenerInterface
; from org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener import NoCompleteMotionGestureInputEventListener
; from org.allbinary.logic.math.Orientation import Orientation
; from org.allbinary.logic.math.PrimitiveFloatUtil import PrimitiveFloatUtil
(defn _AllBinaryOrientationSensor_NULL_ALLBINARY_ORIENTATION_SENSOR []
  (return (AllBinaryOrientationSensor)))

(lazy_static AllBinaryOrientationSensor "NULL_ALLBINARY_ORIENTATION_SENSOR" _AllBinaryOrientationSensor_NULL_ALLBINARY_ORIENTATION_SENSOR)

