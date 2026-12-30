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
; package org.allbinary.vector
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PointsUtil []
  (setv #^ PointsUtil instance None)
  (defn [staticmethod] getInstance []
    (return PointsUtil.instance))
  (defn adjustXY [self #^ (get list (get list (get list int))) points #^ int x #^ int y]
    (setv size (len points))
    (setv newPoints (lfor _ (range size) (lfor _ (range 0) (* [0] 0))))
    (for [index (range 0 size)]
      (setv size2 (len (get points index)))
      (setv (get newPoints index) (lfor _ (range size2) (* [0] 2)))
      (for [index2 (range 0 size2)]
        (if (!= (get (get (get points index) index2) 0) 1000)
          (do
            (setv (get (get (get newPoints index) index2) 0) (if (and (<= (setx _jw (+ (get (get (get points index) index2) 0) x)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (setv (get (get (get newPoints index) index2) 1) (if (and (<= (setx _jw (+ (get (get (get points index) index2) 1) y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
          (do
            (setv (get (get (get newPoints index) index2) 0) 1000)
            (setv (get (get (get newPoints index) index2) 1) 1000)))))
    (return newPoints))
  (defn adjust_j2 [self #^ (get list (get list int)) points #^ int both]
    (return (self.adjust points both both)))
  (defn adjust_j3 [self #^ (get list (get list int)) points #^ int x #^ int y]
    (setv newPoints (lfor _ (range (len points)) (* [0] 2)))
    (for [index2 (range 0 (len points))]
      (if (!= (get (get points index2) 0) 1000)
        (do
          (setv (get (get newPoints index2) 0) (if (and (<= (setx _jw (+ (get (get points index2) 0) x)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv (get (get newPoints index2) 1) (if (and (<= (setx _jw (+ (get (get points index2) 1) y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (do
          (setv (get (get newPoints index2) 0) 1000)
          (setv (get (get newPoints index2) 1) 1000))))
    (return newPoints))
  (defn adjust [self #* args]
    (setv implementation (__class__.__dict__.get (+ "adjust_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (adjust #* args)))))

(defn _PointsUtil_instance []
  (return (PointsUtil)))

(lazy_static PointsUtil "instance" _PointsUtil_instance)

