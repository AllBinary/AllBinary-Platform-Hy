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
; Java interface
(import __future__ [annotations])
(defclass MotionRectangleConstraintsInterface []
  (defn getMaxMotionRectangles [self]
    (raise (NotImplementedError)))
  (defn getMinDimension [self]
    (raise (NotImplementedError)))
  (defn getMinArea [self]
    (raise (NotImplementedError)))
  (defn getMaxDimension [self]
    (raise (NotImplementedError)))
  (defn isTooSmall [self rectangle]
    (raise (NotImplementedError)))
  (defn isAreaTooSmall [self rectangle]
    (raise (NotImplementedError)))
  (defn isTooBig [self rectangle]
    (raise (NotImplementedError)))
  (defn isValid [self frame bufferedImage rectangle]
    (raise (NotImplementedError))))

; from java.awt.Dimension import Dimension
; from java.awt.Rectangle import Rectangle
; from java.awt.image.BufferedImage import BufferedImage

