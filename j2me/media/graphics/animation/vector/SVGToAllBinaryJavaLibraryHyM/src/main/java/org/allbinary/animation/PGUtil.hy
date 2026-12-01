; Generated Code Do Not Modify
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PGUtil []
  (setv #^ PGUtil instance None)
  (defn [staticmethod] getInstance []
    (return PGUtil.instance))
  (defn flattenCubicBezier [self x0 y0 x1 y1 x2 y2 x3 y3 outX outY count maxPoints]
    (import org.allbinary.animation.FixedPoint [FixedPoint])
    (setv fixedPoint (FixedPoint.getInstance))
    (setv steps 10)
    (for [i (range 1 (+ steps 1))]
      (setv t (fixedPoint.div (fixedPoint.toFixed (float i)) (fixedPoint.toFixed steps)))
      (setv mt (- fixedPoint.ONE t))
      (setv mt3 (fixedPoint.mul (fixedPoint.mul mt mt) mt))
      (setv mt2t3 (* 3 (fixedPoint.mul (fixedPoint.mul mt mt) t)))
      (setv mtt23 (* 3 (fixedPoint.mul (fixedPoint.mul mt t) t)))
      (setv t3 (fixedPoint.mul (fixedPoint.mul t t) t))
      (setv x (+ (fixedPoint.mul mt3 x0) (fixedPoint.mul mt2t3 x1) (fixedPoint.mul mtt23 x2) (fixedPoint.mul t3 x3)))
      (setv y (+ (fixedPoint.mul mt3 y0) (fixedPoint.mul mt2t3 y1) (fixedPoint.mul mtt23 y2) (fixedPoint.mul t3 y3)))
      (when (< (get count 0) maxPoints)
        (setv (get outX (get count 0)) x)
        (setv (get outY (get count 0)) y)
        (+= (get count 0) 1)))
    None))

(defn _PGUtil_instance []
  (return (PGUtil)))

(lazy_static PGUtil "instance" _PGUtil_instance)

