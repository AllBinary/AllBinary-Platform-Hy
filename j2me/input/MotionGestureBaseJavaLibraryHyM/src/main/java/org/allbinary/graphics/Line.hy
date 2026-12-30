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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass Line []
  (defn _init_fields [self]
    (when (not-in "p1" (vars self))
      (setv self.p1 None))
    (when (not-in "p2" (vars self))
      (setv self.p2 None))
    (when (not-in "deltaX" (vars self))
      (setv self.deltaX 0.0))
    (when (not-in "deltaY" (vars self))
      (setv self.deltaY 0.0))
    None)
  (defn __init__ [self #^ GPoint p1 #^ GPoint p2]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (__class__._init_fields self)
    (setv self.p1 (. (PointFactory.getInstance) ZERO_ZERO))
    (setv self.p2 self.p1)
    (self.setP1 p1)
    (self.setP2 p2)
    None)
  (defn getGradient [self]
    (return (java_fdiv (self.getDeltaY) (self.getDeltaX))))
  (defn update [self]
    (setv self.deltaX (- (float (. (self.getP1) (getX))) (. (self.getP2) (getX))))
    (setv self.deltaY (- (float (. (self.getP1) (getY))) (. (self.getP2) (getY))))
    None)
  (defn getDeltaX [self]
    (return self.deltaX))
  (defn getDeltaY [self]
    (return self.deltaY))
  (defn getP1 [self]
    (return self.p1))
  (defn getP2 [self]
    (return self.p2))
  (defn setP1 [self #^ GPoint p1]
    (setv self.p1 p1)
    (self.update)
    None)
  (defn setP2 [self #^ GPoint p2]
    (setv self.p2 p2)
    (self.update)
    None))


