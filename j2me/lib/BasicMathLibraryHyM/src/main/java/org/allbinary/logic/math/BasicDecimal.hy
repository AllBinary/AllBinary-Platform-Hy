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
; package org.allbinary.logic.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicDecimal []
  (setv #^ BasicDecimal ZERO_BIGDECIMAL None)
  (defn _init_fields [self]
    (when (not-in "units" (vars self))
      (setv self.units 0))
    (when (not-in "scaled" (vars self))
      (setv self.scaled 0))
    (setv self.factor (. (ScaleFactorFactory.getInstance) DEFAULT_SCALE_FACTOR))
    (setv self.factorValue (. (ScaleFactorFactory.getInstance) DEFAULT_SCALE_VALUE))
    None)
  (defn [staticmethod] createBigDecimal [#^ BasicDecimal bigDecimal]
    (return (BasicDecimal (bigDecimal.getUnscaled))))
  (defn __init__ [self #^ long units]
    (__class__._init_fields self)
    (setv self.units units)
    (self.updateScaled)
    None)
  (defn setint [self #^ int value]
    (setv self.units value)
    (self.updateScaled)
    None)
  (defn setlong [self #^ long value]
    (setv self.units value)
    (self.updateScaled)
    None)
  (defn set [self #^ BasicDecimal bigDecimal]
    (setv self.units (bigDecimal.getUnscaled))
    (self.updateScaled)
    None)
  (defn addint [self #^ int value]
    (setv self.units (if (and (<= (setx _jw (+ self.units value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (self.updateScaled)
    None)
  (defn addlong [self #^ long value]
    (setv self.units (if (and (<= (setx _jw (+ self.units value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (self.updateScaled)
    None)
  (defn add [self #^ BasicDecimal bigDecimal]
    (setv self.units (if (and (<= (setx _jw (+ self.units (bigDecimal.getUnscaled))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (self.updateScaled)
    None)
  (defn subtractint [self #^ int value]
    (setv self.units (if (and (<= (setx _jw (- self.units value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (self.updateScaled)
    None)
  (defn subtractlong [self #^ long value]
    (setv self.units (if (and (<= (setx _jw (- self.units value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (self.updateScaled)
    None)
  (defn subtract [self #^ BasicDecimal bigDecimal]
    (setv self.units (if (and (<= (setx _jw (- self.units (bigDecimal.getUnscaled))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (self.updateScaled)
    None)
  (defn multiplyint [self #^ int value]
    (setv self.units (if (and (<= (setx _jw (* self.units value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (self.updateScaled)
    None)
  (defn multiplylong [self #^ long value]
    (setv self.units (if (and (<= (setx _jw (* self.units value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (self.updateScaled)
    None)
  (defn multiply [self #^ BasicDecimal bigDecimal]
    (setv self.units (if (and (<= (setx _jw (* self.units (bigDecimal.getUnscaled))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (self.updateScaled)
    None)
  (defn divideint [self #^ int value]
    (setv self.units (java_ldiv self.units value))
    (self.updateScaled)
    None)
  (defn dividelong [self #^ long value]
    (setv self.units (java_ldiv self.units value))
    (self.updateScaled)
    None)
  (defn divide [self #^ BasicDecimal bigDecimal]
    (setv self.units (java_ldiv self.units (bigDecimal.getUnscaled)))
    (self.updateScaled)
    None)
  (defn getUnscaled [self]
    (return self.units))
  (defn updateScaled [self]
    (setv self.scaled (if (and (<= (setx _jw (java_ldiv self.units self.factorValue)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn getScaled [self]
    (return self.scaled))
  (defn toString [self]
    (return (str self.units)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getScaledFactor [self]
    (return self.factor))
  (defn getScaledFactorValue [self]
    (return self.factorValue)))

(import org.allbinary.logic.math.ScaleFactorFactory [ScaleFactorFactory])
(defn _BasicDecimal_ZERO_BIGDECIMAL []
  (return (BasicDecimal 0)))

(lazy_static BasicDecimal "ZERO_BIGDECIMAL" _BasicDecimal_ZERO_BIGDECIMAL)

