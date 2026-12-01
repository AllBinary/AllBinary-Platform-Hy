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
(defclass InputImageIOInterfaceFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [imageType]
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (import org.allbinary.input.media.image.capture.CapturedImageInputOutput [CapturedImageInputOutput])
    (import org.allbinary.media.image.comparison.ComparisonImageInputOutput [ComparisonImageInputOutput])
    (import org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput [MotionRectanglesImageInputOutput])
    (import org.allbinary.media.image.io.ImageIOInterface [ImageIOInterface])
    (cond
      (= imageType InputImageType.CAPTURE)
        (return (CapturedImageInputOutput))
      (= imageType InputImageType.COMPARISON)
        (return (ComparisonImageInputOutput))
      (= imageType InputImageType.MOTION)
        (return (MotionRectanglesImageInputOutput))
      True
        (raise (Exception (+ "No ImageIOInterface for: " (str imageType)))))
    None))

; from org.allbinary.input.media.image.capture.CapturedImageInputOutput import CapturedImageInputOutput
; from org.allbinary.media.image.comparison.ComparisonImageInputOutput import ComparisonImageInputOutput
; from org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput import MotionRectanglesImageInputOutput
; from org.allbinary.media.image.io.ImageIOInterface import ImageIOInterface

