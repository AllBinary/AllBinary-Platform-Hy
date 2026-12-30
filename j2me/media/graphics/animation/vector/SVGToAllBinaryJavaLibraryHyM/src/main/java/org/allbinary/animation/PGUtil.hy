; Generated Code Do Not Modify
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PGUtil []
  (setv #^ PGUtil instance None)
  (defn [staticmethod] getInstance []
    (return PGUtil.instance))
  (defn flattenCubicBezier [self #^ int x0 #^ int y0 #^ int x1 #^ int y1 #^ int x2 #^ int y2 #^ int x3 #^ int y3 #^ (get list int) outX #^ (get list int) outY #^ (get list int) count #^ int maxPoints]
    (import org.allbinary.animation.FixedPoint [FixedPoint])
    (setv fixedPoint (FixedPoint.getInstance))
    (setv steps 10)
    (for [i (range 1 (+ steps 1))]
      (setv t (fixedPoint.div ((if (= (. (type fixedPoint) __name__) "FixedPoint") (getattr fixedPoint "toFixed_j1_1" fixedPoint.toFixed) fixedPoint.toFixed) (float i)) ((if (= (. (type fixedPoint) __name__) "FixedPoint") (getattr fixedPoint "toFixed_j1_2" fixedPoint.toFixed) fixedPoint.toFixed) (float steps))))
      (setv mt (if (and (<= (setx _jw (- fixedPoint.ONE t)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv mt3 (fixedPoint.mul (fixedPoint.mul mt mt) mt))
      (setv mt2t3 (* 3 (fixedPoint.mul (fixedPoint.mul mt mt) t)))
      (setv mtt23 (* 3 (fixedPoint.mul (fixedPoint.mul mt t) t)))
      (setv t3 (fixedPoint.mul (fixedPoint.mul t t) t))
      (setv x (+ (fixedPoint.mul mt3 x0) (fixedPoint.mul mt2t3 x1) (fixedPoint.mul mtt23 x2) (fixedPoint.mul t3 x3)))
      (setv y (+ (fixedPoint.mul mt3 y0) (fixedPoint.mul mt2t3 y1) (fixedPoint.mul mtt23 y2) (fixedPoint.mul t3 y3)))
      (when (< (get count 0) maxPoints)
        (setv (get outX (get count 0)) x)
        (setv (get outY (get count 0)) y)
        (setv (get count 0) (if (!= (get count 0) 2147483647) (+ (get count 0) 1) (- 2147483648)))))
    None))

(defn _PGUtil_instance []
  (return (PGUtil)))

(lazy_static PGUtil "instance" _PGUtil_instance)

