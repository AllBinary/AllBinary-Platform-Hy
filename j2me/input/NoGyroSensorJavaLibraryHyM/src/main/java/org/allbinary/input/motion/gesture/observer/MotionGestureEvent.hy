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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] MotionGestureEvent [AllBinaryEventObject]
  (setv #^ str PREVIOUS " Previous: ")
  (setv #^ str HASHCODE " hashcode: ")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "motionGesture" None))
    (. (vars self) (setdefault "id" 0))
    (. (vars self) (setdefault "previousPoint" None))
    (. (vars self) (setdefault "currentPoint" None))
    (. (vars self) (setdefault "commonLabels" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv self.motionGesture (. (TouchMotionGestureFactory.getInstance) NO_MOTION))
    (when (not-in "id" (vars self))
      (setv self.id 0))
    (setv self.previousPoint (. (PointFactory.getInstance) ZERO_ZERO))
    (setv self.currentPoint (. (PointFactory.getInstance) ZERO_ZERO))
    (setv self.commonLabels (CommonLabels.getInstance))
    None)
  (defn __init__ [self #^ object source #^ int id #^ MotionGestureInput motionGesture]
    (__class__._java_defaults self)
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (. (super) (__init__ source))
    (__class__._init_fields self)
    (setv self.id id)
    (self.setMotionGesture motionGesture)
    None)
  (defn getMotionGesture [self]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (return self.motionGesture))
  (defn setMotionGesture [self #^ MotionGestureInput motionGesture]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (setv self.motionGesture motionGesture)
    None)
  (defn getPreviousPoint [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (return self.previousPoint))
  (defn setPreviousPoint [self #^ GPoint previousPoint]
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv self.previousPoint previousPoint)
    None)
  (defn getCurrentPoint [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (return self.currentPoint))
  (defn setCurrentPoint [self #^ GPoint currentPoint]
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv self.currentPoint currentPoint)
    None)
  (defn toString [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringBuffer (StringMaker))
    (setv stringUtil (StringUtil.getInstance))
    (stringBuffer.append (stringUtil.toString self.motionGesture))
    (stringBuffer.append self.commonLabels.CURRENT)
    (stringBuffer.append (stringUtil.toString self.currentPoint))
    (stringBuffer.append MotionGestureEvent.PREVIOUS)
    (stringBuffer.append (stringUtil.toString self.previousPoint))
    (stringBuffer.append MotionGestureEvent.HASHCODE)
    (stringBuffer.appendint (int (. (TsUtil.getInstance) (hashCode self))))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getId [self]
    (return self.id)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels

