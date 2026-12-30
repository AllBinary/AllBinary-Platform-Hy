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
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass GPoint []
  (setv #^ str POINT_LABEL "Point: ")
  (defn _init_fields [self]
    (when (not-in "x" (vars self))
      (setv self.x 0))
    (when (not-in "y" (vars self))
      (setv self.y 0))
    (when (not-in "z" (vars self))
      (setv self.z 0))
    None)
  (defn [staticmethod] getInstance [#^ GPoint point]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (GPoint (point.getX) (point.getY) (point.getZ))))
  (defn __init__ [self #^ int x #^ int y #^ int z]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv self.x x)
    (setv self.y y)
    (setv self.z z)
    None)
  (defn getX [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.x))
  (defn getY [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.y))
  (defn getZ [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.z))
  (defn getRawX [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.x))
  (defn getRawY [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.y))
  (defn getRawZ [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.z))
  (defn toString [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (GPoint.toStringStatic (self.getX) (self.getY) (self.getZ))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn [staticmethod] toStringStatic [#^ int x #^ int y #^ int z]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (setv positionStrings (PositionStrings.getInstance))
    (stringBuffer.append GPoint.POINT_LABEL)
    (stringBuffer.append positionStrings.X_LABEL)
    (stringBuffer.appendint x)
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append positionStrings.Y_LABEL)
    (stringBuffer.appendint y)
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append positionStrings.Z_LABEL)
    (stringBuffer.appendint z)
    (return (str stringBuffer))))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.string.CommonSeps import CommonSeps

