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
; package org.allbinary.direction
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DirectionUtil []
  (setv #^ DirectionUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.math.Angle [Angle])
    (setv self.directionArray (* [None] 10))
    (setv self.directionArray2 (* [None] 10))
    None)
  (defn [staticmethod] getInstance []
    (return DirectionUtil.instance))
  (defn __init__ [self]
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (__class__._init_fields self)
    (setv angleFactory (AngleFactory.getInstance))
    (setv directionFactory (DirectionFactory.getInstance))
    (setv (get self.directionArray (directionFactory.LEFT.getValue)) angleFactory.LEFT)
    (setv (get self.directionArray (directionFactory.RIGHT.getValue)) angleFactory.RIGHT)
    (setv (get self.directionArray (directionFactory.UP.getValue)) angleFactory.UP)
    (setv (get self.directionArray (directionFactory.DOWN.getValue)) angleFactory.DOWN)
    (setv (get self.directionArray2 (directionFactory.LEFT.getValue)) angleFactory.LEFT)
    (setv (get self.directionArray2 (directionFactory.RIGHT.getValue)) angleFactory.RIGHT)
    (setv (get self.directionArray2 (directionFactory.UP.getValue)) angleFactory.UP)
    (setv (get self.directionArray2 (directionFactory.DOWN.getValue)) angleFactory.DOWN)
    None)
  (defn getAngle [self #^ Direction direction]
    (import org.allbinary.math.Angle [Angle])
    (return (get self.directionArray2 (direction.getValue))))
  (defn getFrameAngle [self #^ Direction direction]
    (import org.allbinary.math.Angle [Angle])
    (return (get self.directionArray (direction.getValue)))))

; from org.allbinary.math.Angle import Angle
; from org.allbinary.math.AngleFactory import AngleFactory
(defn _DirectionUtil_instance []
  (return (DirectionUtil)))

(lazy_static DirectionUtil "instance" _DirectionUtil_instance)

