; Generated Code Do Not Modify
; package org.allbinary.logic.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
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
  (defn getTotalDigits [self digits]
    (setv total 0)
    (while (> digits 0)
      (setv digits (int (/ digits 10)))
      (+= total 1))
    (return total))
  (defn sqrt [self value]
    (when (<= value 1)
      (return value))
    (setv accumulated (>> (int value) (& (int 1) 31)))
    (setv result (>> (int (+ accumulated (int (/ value accumulated)))) (& (int 1) 31)))
    (while True
      (setv accumulated result)
      (setv result (>> (int (+ accumulated (int (/ value accumulated)))) (& (int 1) 31)))
      (when (not (> accumulated result))
        (break)))
    (return accumulated))
  (defn sqrtd [self x]
    (when (= x 0)
      (return 0.0))
    (when (< x 0)
      (return (- 1.0)))
    (setv result (float x))
    (for [index (range 0 self.ACCURACY)]
      (setv result (/ (+ result (/ (float x) result)) 2.0)))
    (return result))
  (defn abs [self value]
    (return (if (< value 0) (- value) value)))
  (defn abslong [self value]
    (return (if (< value 0) (- value) value)))
  (defn min [self value value2]
    (return (if (<= value value2) value value2)))
  (defn max [self value value2]
    (return (if (>= value value2) value value2))))

; from jsinterop.annotations.JsType import JsType
(defn _MathUtil_instance []
  (return (MathUtil)))

(lazy_static MathUtil "instance" _MathUtil_instance)

