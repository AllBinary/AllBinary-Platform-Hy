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
(import org.allbinary.input.automation.module.ImageComparatorConstraints [ImageComparatorConstraints])
(defclass [java_inherited_overloads] NoImageComparatorConstraints [ImageComparatorConstraints]
  (defn __init__ [self]
    (. (super) (__init__ 1))
    (self.setMaxNonMatchingPixelDeltas 2147483647)
    None)
  (defn isColorAllowed [self #^ int frame #^ GPoint point #^ Color color]
    (import org.allbinary.graphics.GPoint [GPoint])
    (return True))
  (defn isImageValid [self #^ BufferedImage bufferedImage]
    (return True)))

; from java.awt.Color import Color
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.graphics.GPoint import GPoint

