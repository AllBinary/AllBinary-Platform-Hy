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
; package org.allbinary.input.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass InputImageIOInterfaceFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [#^ InputImageType imageType]
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (import org.allbinary.input.media.image.capture.CapturedImageInputOutput [CapturedImageInputOutput])
    (import org.allbinary.media.image.comparison.ComparisonImageInputOutput [ComparisonImageInputOutput])
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput [MotionRectanglesImageInputOutput])
    (import org.allbinary.media.image.io.ImageIOInterface [ImageIOInterface])
    (cond
      (is imageType InputImageType.CAPTURE)
        (return (CapturedImageInputOutput))
      (is imageType InputImageType.COMPARISON)
        (return (ComparisonImageInputOutput))
      (is imageType InputImageType.MOTION)
        (return (MotionRectanglesImageInputOutput))
      True
        (raise (Exception (+ "No ImageIOInterface for: " (if (is-not (setx _js (str imageType)) None) _js "null")))))
    None))

; from org.allbinary.input.media.image.capture.CapturedImageInputOutput import CapturedImageInputOutput
; from org.allbinary.media.image.comparison.ComparisonImageInputOutput import ComparisonImageInputOutput
; from org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput import MotionRectanglesImageInputOutput
; from org.allbinary.media.image.io.ImageIOInterface import ImageIOInterface

