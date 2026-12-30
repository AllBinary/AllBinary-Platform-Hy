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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.image.comparison.motion.MotionRectangles [MotionRectangles])
(defclass [java_inherited_overloads] AllMotionRectangles [MotionRectangles]
  (setv #^ str NAME "allMotionRectangles_")
  (defn __init__ [self #^ ImageComparisonResult imageComparisonResult]
    (import org.allbinary.media.image.comparison.ImageComparisonResult [ImageComparisonResult])
    (. (super) (__init__ AllMotionRectangles.NAME imageComparisonResult))
    (self.createMotionRectangles imageComparisonResult)
    None)
  (defn createMotionRectangles [self #^ ImageComparisonResult imageComparisonInfo]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.media.image.comparison.ImageComparisonResult [ImageComparisonResult])
    (import org.allbinary.media.image.comparison.pixel.PixelDelta [PixelDelta])
    (setv vector (imageComparisonInfo.getNonMatchingPixelVector))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv pixelDelta (vector.get index))
      (self.addPixelDeltaToAMotionRectangle pixelDelta))
    None)
  (defn addPixelDeltaToExistingMotionRectangle [self #^ PixelDelta pixelDelta]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.media.image.comparison.pixel.PixelDelta [PixelDelta])
    (setv vector (self.getVector))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv motionRectangle (vector.get index))
      (when (self.shouldPixelDeltaPartOfMotionRectangle motionRectangle pixelDelta)
        (setv newWidth (- (. (pixelDelta.getPoint) (getX)) (. (motionRectangle.getRectangle) x)))
        (setv newHeight (- (. (pixelDelta.getPoint) (getY)) (. (motionRectangle.getRectangle) y)))
        (when (< newWidth (. (motionRectangle.getRectangle) width))
          (setv newWidth (. (motionRectangle.getRectangle) width)))
        (when (< newHeight (. (motionRectangle.getRectangle) height))
          (setv newHeight (. (motionRectangle.getRectangle) height)))
        (. (motionRectangle.getRectangle) (setSize newWidth newHeight))
        (return True)))
    (return False))
  (defn addPixelDeltaToAMotionRectangle [self #^ PixelDelta pixelDelta]
    (import org.allbinary.media.image.comparison.motion.MotionRectangle [MotionRectangle])
    (import org.allbinary.media.image.comparison.pixel.PixelDelta [PixelDelta])
    (when (not (self.addPixelDeltaToExistingMotionRectangle pixelDelta))
      (setv newRectangle (Rectangle (. (pixelDelta.getPoint) (getX)) (. (pixelDelta.getPoint) (getY)) 1 1))
      (setv motionRectangle (MotionRectangle newRectangle))
      (. (motionRectangle.getPixelDeltaVector) (add pixelDelta))
      (. (self.getVector) (add motionRectangle)))
    None)
  (defn shouldPixelDeltaPartOfMotionRectangle [self #^ MotionRectangle motionRectangle #^ PixelDelta pixelDelta]
    (import org.allbinary.media.image.comparison.pixel.PixelDelta [PixelDelta])
    (setv isPixelLeftOfTheRectangle False)
    (when (> (. (motionRectangle.getRectangle) y) (. (pixelDelta.getPoint) (getY)))
      (raise (Exception "PixelAboveTheRectangle")))
    (when (> (. (motionRectangle.getRectangle) x) (. (pixelDelta.getPoint) (getX)))
      (setv isPixelLeftOfTheRectangle True))
    (when (not isPixelLeftOfTheRectangle)
      (return (self.isPixelDeltaLikelyPartOfMotionRectangle motionRectangle pixelDelta)))
    (return False))
  (defn isPixelDeltaLikelyPartOfMotionRectangle [self #^ MotionRectangle motionRectangle #^ PixelDelta pixelDelta]
    (import org.allbinary.media.image.comparison.pixel.PixelDelta [PixelDelta])
    (setv maxX (+ (. (motionRectangle.getRectangle) x) (. (motionRectangle.getRectangle) width)))
    (setv maxY (+ (. (motionRectangle.getRectangle) y) (. (motionRectangle.getRectangle) height)))
    (setv horizontalDistance (- (. (pixelDelta.getPoint) (getX)) maxX))
    (setv verticalDistance (- (. (pixelDelta.getPoint) (getY)) maxY))
    (when (and (< horizontalDistance self.MAX_PIXEL_DISTANCE_THRESHOLD) (< verticalDistance self.MAX_PIXEL_DISTANCE_THRESHOLD))
      (return True))
    (return False)))

; from java.awt.Rectangle import Rectangle
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.media.image.comparison.ImageComparisonResult import ImageComparisonResult
; from org.allbinary.media.image.comparison.pixel.PixelDelta import PixelDelta

