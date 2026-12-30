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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AngleFactory []
  (setv #^ AngleFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.TOTAL_ANGLE 360)
    (setv self.QUARTER_TOTAL_ANGLE 90)
    (setv self.angleArray (* [None] self.TOTAL_ANGLE))
    (setv self.NEGATIVE_ONE (- (% (+ (int (- 1)) 32768) 65536) 32768))
    (setv self.NOT_ANGLE (NamedAngle self.NEGATIVE_ONE (. (CommonStrings.getInstance) EMPTY)))
    (when (not-in "DOWN" (vars self))
      (setv self.DOWN None))
    (when (not-in "UP" (vars self))
      (setv self.UP None))
    (when (not-in "LEFT" (vars self))
      (setv self.LEFT None))
    (when (not-in "RIGHT" (vars self))
      (setv self.RIGHT None))
    (setv self.frameUtil (FrameUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return AngleFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.math.NamedAngle [NamedAngle])
    (import org.allbinary.math.Angle [Angle])
    (import org.allbinary.math.NamedAngle [NamedAngle])
    (import org.allbinary.math.Angle [Angle])
    (import org.allbinary.math.NamedAngle [NamedAngle])
    (import org.allbinary.math.Angle [Angle])
    (import org.allbinary.math.NamedAngle [NamedAngle])
    (import org.allbinary.math.Angle [Angle])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv commonPhoneStrings (CommonPhoneStrings.getInstance))
    (setv total (- (% (+ (int (len self.angleArray)) 32768) 65536) 32768))
    (setv self.UP (NamedAngle (- (% (+ (int 0) 32768) 65536) 32768) commonPhoneStrings.UP))
    (setv (get self.angleArray 0) self.UP)
    (for [index (range 1 90)]
      (self.angleArray.__setitem__ index (Angle (- (% (+ (int index) 32768) 65536) 32768))))
    (setv self.RIGHT (NamedAngle (- (% (+ (int 90) 32768) 65536) 32768) commonPhoneStrings.RIGHT))
    (setv (get self.angleArray 90) self.RIGHT)
    (for [index (range 91 180)]
      (self.angleArray.__setitem__ index (Angle (- (% (+ (int index) 32768) 65536) 32768))))
    (setv self.DOWN (NamedAngle (- (% (+ (int 180) 32768) 65536) 32768) commonPhoneStrings.DOWN))
    (setv (get self.angleArray 180) self.DOWN)
    (for [index (range 181 270)]
      (self.angleArray.__setitem__ index (Angle (- (% (+ (int index) 32768) 65536) 32768))))
    (setv self.LEFT (NamedAngle (- (% (+ (int 270) 32768) 65536) 32768) commonPhoneStrings.LEFT))
    (setv (get self.angleArray 270) self.LEFT)
    (for [index (range 271 total)]
      (self.angleArray.__setitem__ index (Angle (- (% (+ (int index) 32768) 65536) 32768))))
    None)
  (defn getAt [self #^ int index]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv adjustedIndex (int (self.frameUtil.adjustAngleToFrameAngle index)))
    (return (get self.angleArray adjustedIndex)))
  (defn getClosestDirection [self #^ int angle]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (cond
      (or (and (>= angle 315) (< angle 360)) (and (>= angle 0) (< angle 45)))
        (return self.UP)
      (and (>= angle 45) (< angle 135))
        (return self.RIGHT)
      (and (>= angle 135) (< angle 225))
        (return self.DOWN)
      (and (>= angle 225) (< angle 315))
        (return self.LEFT))
    (raise (RuntimeError)))
  (defn getGeneralDirection [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.NOT_ANGLE))
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv stringMaker (StringMaker))
    (setv angleFactory (AngleFactory.getInstance))
    (for [index (range 0 360)]
      (. (stringMaker.appendint index) (append (. (CommonSeps.getInstance) FORWARD_SLASH)) (appendshort (- (% (+ (int (. (angleFactory.getClosestDirection index) (getValue))) 32768) 65536) 32768)) (append (. (CommonSeps.getInstance) NEW_LINE))))
    (. (LogUtil.getInstance) (putF (str stringMaker) "main" "main"))
    None))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from jsinterop.annotations.JsProperty import JsProperty
(import org.allbinary.math.NamedAngle [NamedAngle])
(import org.allbinary.math.FrameUtil [FrameUtil])
(defn _AngleFactory_instance []
  (return (AngleFactory)))

(lazy_static AngleFactory "instance" _AngleFactory_instance)

