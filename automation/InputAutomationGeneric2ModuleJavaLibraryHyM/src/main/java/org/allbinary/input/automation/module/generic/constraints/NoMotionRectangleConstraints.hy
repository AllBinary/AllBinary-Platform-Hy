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
; package org.allbinary.input.automation.module.generic.constraints
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.input.automation.module.MotionRectangleConstraints [MotionRectangleConstraints])
(defclass [java_inherited_overloads] NoMotionRectangleConstraints [MotionRectangleConstraints]
  (defn __init__ [self]
    (. (super) (__init__))
    (self.setMinDimension (Dimension 0 0))
    (self.setMinArea 0)
    (self.setMaxDimension (Dimension 2147483647 2147483647))
    (self.setMaxMotionRectangles 2147483647)
    None)
  (defn isValid [self #^ int frame #^ BufferedImage bufferedImage #^ Rectangle rectangle]
    (return True)))

; from java.awt.Dimension import Dimension
; from java.awt.Rectangle import Rectangle
; from java.awt.image.BufferedImage import BufferedImage

