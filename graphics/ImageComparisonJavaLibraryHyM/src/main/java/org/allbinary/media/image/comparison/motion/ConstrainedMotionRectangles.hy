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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.media.image.comparison.motion.MotionRectangles [MotionRectangles])
(defclass [java_inherited_overloads] ConstrainedMotionRectangles [MotionRectangles]
  (setv #^ str NAME "constrainedMotionRectangles_")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "motionRectangleConstraintsInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "motionRectangleConstraintsInterface" (vars self))
      (setv self.motionRectangleConstraintsInterface None))
    None)
  (defn __init__ [self motionRectangleConstraintsInterface motionRectangles]
    (__class__._java_defaults self)
    (. (super) (__init__ ConstrainedMotionRectangles.NAME (motionRectangles.getImageComparisonResult)))
    (__class__._init_fields self)
    (self.setMotionRectangleConstraintsInterface motionRectangleConstraintsInterface)
    None)
  (defn applyMotionRectangleConstraints [self motionRectangles]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (self.logUtil.putF (+ "Start - Size Before: " (str (. (motionRectangles.getVector) (size)))) self "applyMotionRectangleConstraints")
    (setv bufferedImageArray (. (motionRectangles.getImageComparisonResult) (getBufferedImages)))
    (setv bufferedImage (get bufferedImageArray 1))
    (setv vector (BasicArrayListD))
    (setv vector2 (motionRectangles.getVector))
    (setv size (vector2.size))
    (for [index (range 0 size)]
      (setv motionRectangle (vector2.get index))
      (setv rectangle (motionRectangle.getRectangle))
      (setv isTooSmall (. (self.getMotionRectangleConstraintsInterface) (isTooSmall rectangle)))
      (when isTooSmall
        (continue))
      (setv isAreaTooSmall (. (self.getMotionRectangleConstraintsInterface) (isAreaTooSmall rectangle)))
      (when isAreaTooSmall
        (continue))
      (setv isTooBig (. (self.getMotionRectangleConstraintsInterface) (isTooBig rectangle)))
      (when isTooBig
        (continue))
      (setv isValid (. (self.getMotionRectangleConstraintsInterface) (isValid (. (self.getImageComparisonResult) (getFrameTwo)) bufferedImage (motionRectangle.getRectangle))))
      (when (not isValid)
        (continue))
      (when (and (not isTooSmall) (not isAreaTooSmall) (not isTooBig) isValid)
        (vector.add motionRectangle)))
    (self.setVector vector)
    None)
  (defn getMotionRectangleConstraintsInterface [self]
    (return self.motionRectangleConstraintsInterface))
  (defn setMotionRectangleConstraintsInterface [self motionRectangleConstraintsInterface]
    (setv self.motionRectangleConstraintsInterface motionRectangleConstraintsInterface)
    None))

; from java.awt.Rectangle import Rectangle
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

