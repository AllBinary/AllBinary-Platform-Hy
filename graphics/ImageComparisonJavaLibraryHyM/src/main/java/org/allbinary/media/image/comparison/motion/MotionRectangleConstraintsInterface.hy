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
; package org.allbinary.media.image.comparison.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass MotionRectangleConstraintsInterface []
  (defn getMaxMotionRectangles [self]
    (raise (NotImplementedError)))
  (defn getMinDimension [self]
    (raise (NotImplementedError)))
  (defn getMinArea [self]
    (raise (NotImplementedError)))
  (defn getMaxDimension [self]
    (raise (NotImplementedError)))
  (defn isTooSmall [self #^ Rectangle rectangle]
    (raise (NotImplementedError)))
  (defn isAreaTooSmall [self #^ Rectangle rectangle]
    (raise (NotImplementedError)))
  (defn isTooBig [self #^ Rectangle rectangle]
    (raise (NotImplementedError)))
  (defn isValid [self #^ int frame #^ BufferedImage bufferedImage #^ Rectangle rectangle]
    (raise (NotImplementedError))))

; from java.awt.Dimension import Dimension
; from java.awt.Rectangle import Rectangle
; from java.awt.image.BufferedImage import BufferedImage

