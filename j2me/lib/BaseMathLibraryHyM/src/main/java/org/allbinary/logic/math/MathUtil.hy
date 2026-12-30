; Generated Code Do Not Modify
; package org.allbinary.logic.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MathUtil []
  (setv #^ MathUtil instance None)
  (defn _init_fields [self]
    (setv self.ACCURACY 100)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return MathUtil.instance))
  (defn getTotalDigits [self #^ int digits]
    (setv total 0)
    (while (> digits 0)
      (setv digits (java_idiv digits 10))
      (setv total (if (!= total 2147483647) (+ total 1) (- 2147483648))))
    (return total))
  (defn sqrt [self #^ int value]
    (when (<= value 1)
      (return value))
    (setv accumulated (>> (int value) (& (int 1) 31)))
    (setv result (>> (int (if (and (<= (setx _jw (+ accumulated (java_idiv value accumulated))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int 1) 31)))
    (while True
      (setv accumulated result)
      (setv result (>> (int (if (and (<= (setx _jw (+ accumulated (java_idiv value accumulated))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int 1) 31)))
      (when (not (> accumulated result))
        (break)))
    (return accumulated))
  (defn sqrtd [self #^ int x]
    (when (= x 0)
      (return 0.0))
    (when (< x 0)
      (return (- 1.0)))
    (setv result (float x))
    (for [index (range 0 self.ACCURACY)]
      (setv result (/ (+ result (if result (/ (float x) result) (java_fdiv (float x) result))) 2.0)))
    (return result))
  (defn abs [self #^ int value]
    (return (if (< value 0) (if (and (<= (setx _jw (- value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) value)))
  (defn abslong [self #^ long value]
    (return (if (< value 0) (if (and (<= (setx _jw (- value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)) value)))
  (defn min [self #^ int value #^ int value2]
    (return (if (<= value value2) value value2)))
  (defn max [self #^ int value #^ int value2]
    (return (if (>= value value2) value value2))))

; from jsinterop.annotations.JsType import JsType
(defn _MathUtil_instance []
  (return (MathUtil)))

(lazy_static MathUtil "instance" _MathUtil_instance)

