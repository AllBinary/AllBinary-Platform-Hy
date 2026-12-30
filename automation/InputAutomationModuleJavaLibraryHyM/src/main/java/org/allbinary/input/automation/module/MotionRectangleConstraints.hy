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
; package org.allbinary.input.automation.module
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface [MotionRectangleConstraintsInterface])
(defclass MotionRectangleConstraints [MotionRectangleConstraintsInterface]
  (defn _init_fields [self]
    (when (not-in "minDimension" (vars self))
      (setv self.minDimension None))
    (when (not-in "maxDimension" (vars self))
      (setv self.maxDimension None))
    (when (not-in "maxMotionRectangles" (vars self))
      (setv self.maxMotionRectangles 0))
    (when (not-in "minArea" (vars self))
      (setv self.minArea 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getMinDimension [self]
    (return self.minDimension))
  (defn getMaxDimension [self]
    (return self.maxDimension))
  (defn isTooSmall [self #^ Rectangle rectangle]
    (if (or (< rectangle.width (. (self.getMinDimension) width)) (< rectangle.height (. (self.getMinDimension) height)))
      (return True)
      (return False))
    None)
  (defn isAreaTooSmall [self #^ Rectangle rectangle]
    (if (< (* rectangle.width rectangle.height) (self.getMinArea))
      (return True)
      (return False))
    None)
  (defn isTooBig [self #^ Rectangle rectangle]
    (if (or (> rectangle.width (. (self.getMaxDimension) width)) (> rectangle.height (. (self.getMaxDimension) height)))
      (return True)
      (return False))
    None)
  (defn isValid [self #^ int frame #^ BufferedImage bufferedImage #^ Rectangle rectangle]
    (raise (RuntimeError)))
  (defn setMinDimension [self #^ Dimension minDimension]
    (setv self.minDimension minDimension)
    None)
  (defn setMaxDimension [self #^ Dimension maxDimension]
    (setv self.maxDimension maxDimension)
    None)
  (defn getMaxMotionRectangles [self]
    (return self.maxMotionRectangles))
  (defn setMaxMotionRectangles [self #^ int maxMotionRectangles]
    (setv self.maxMotionRectangles maxMotionRectangles)
    None)
  (defn getMinArea [self]
    (return self.minArea))
  (defn setMinArea [self #^ int minArea]
    (setv self.minArea minArea)
    None))

; from java.awt.Dimension import Dimension
; from java.awt.Rectangle import Rectangle
; from java.awt.image.BufferedImage import BufferedImage

