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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DistanceUtil []
  (setv #^ DistanceUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (setv self.mathUtil (MathUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return DistanceUtil.instance))
  (defn getDistance [self x1 y1 x2 y2]
    (setv dx (- x1 x2))
    (setv dy (- y1 y2))
    (return (int (self.mathUtil.sqrt (+ (* dx dx) (* dy dy)))))))

; from org.allbinary.logic.math.MathUtil import MathUtil
(defn _DistanceUtil_instance []
  (return (DistanceUtil)))

(lazy_static DistanceUtil "instance" _DistanceUtil_instance)

