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
; package org.allbinary.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass AngleInfo []
  (setv #^ str ANGLE "Angle: ")
  (defn _init_fields [self]
    (when (not-in "angleIncrementInfo" (vars self))
      (setv self.angleIncrementInfo None))
    (setv self.angle 0)
    (setv self.frameUtil (FrameUtil.getInstance))
    None)
  (defn [staticmethod] getInstance [#^ int angleIncrement]
    (import org.allbinary.math.AngleIncrementInfoFactory [AngleIncrementInfoFactory])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (AngleInfo (. (AngleIncrementInfoFactory.getInstance) (getAt angleIncrement)))))
  (defn __init__ [self #^ AngleIncrementInfo angleIncrementInfo]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv self.angleIncrementInfo angleIncrementInfo)
    None)
  (defn adjustAngle [self #^ int frame]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv newAngle (- (* (self.angleIncrementInfo.getAngleIncrement) frame) 90))
    (self.setAngle (- (% (+ (int (self.frameUtil.adjustAngleToFrameAngle newAngle)) 32768) 65536) 32768))
    None)
  (defn getAngle [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.angle))
  (defn setAngle [self #^ int angle]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv self.angle angle)
    None)
  (defn getAngleIncrementInfo [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.angleIncrementInfo))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append AngleInfo.ANGLE)
    (stringBuffer.appendshort self.angle)
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append (. (StringUtil.getInstance) (toString (self.getAngleIncrementInfo))))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
(import org.allbinary.math.FrameUtil [FrameUtil])

