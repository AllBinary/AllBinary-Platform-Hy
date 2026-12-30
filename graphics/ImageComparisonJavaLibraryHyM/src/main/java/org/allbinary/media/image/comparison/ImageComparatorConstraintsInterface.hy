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
; package org.allbinary.media.image.comparison
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass ImageComparatorConstraintsInterface []
  (defn getMaxNonMatchingPixelDeltas [self]
    (raise (NotImplementedError)))
  (defn isCollisionWithAvoidRectangles_j1_1 [self #^ Rectangle rectangle]
    (raise (NotImplementedError)))
  (defn isCollisionWithAvoidRectangles_j1_2 [self #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (raise (NotImplementedError)))
  (defn isCollisionWithAvoidRectangles [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Rectangle")))))
      (return ((. (get __class__.__dict__ "isCollisionWithAvoidRectangles_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "isCollisionWithAvoidRectangles_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "isCollisionWithAvoidRectangles_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (isCollisionWithAvoidRectangles #* args))))
  (defn isColorAllowed [self #^ int frame #^ GPoint point #^ Color color]
    (import org.allbinary.graphics.GPoint [GPoint])
    (raise (NotImplementedError)))
  (defn isImageValid [self #^ BufferedImage bufferedImage]
    (raise (NotImplementedError)))
  (defn isFrameAllowed [self #^ int frame]
    (raise (NotImplementedError))))

; from java.awt.Rectangle import Rectangle
; from java.awt.Color import Color
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.graphics.GPoint import GPoint

