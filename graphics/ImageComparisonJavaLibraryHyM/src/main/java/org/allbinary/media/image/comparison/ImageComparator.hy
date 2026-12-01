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
(import math)
(defclass ImageComparator []
  (defn _init_fields [self]
    (when (not-in "imageComparatorConstraintsInterface" (vars self))
      (setv self.imageComparatorConstraintsInterface None))
    None)
  (defn __init__ [self imageComparatorConstraintsInterface]
    (__class__._init_fields self)
    (setv self.imageComparatorConstraintsInterface imageComparatorConstraintsInterface)
    None)
  (defn process [self imageComparisonInfo point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.color.ColorCacheFactory [ColorCacheFactory])
    (import org.allbinary.graphics.color.ColorCacheable [ColorCacheable])
    (import org.allbinary.logic.util.cache.AutomaticCacheInterface [AutomaticCacheInterface])
    (import org.allbinary.media.image.comparison.pixel.PixelDeltaFactory [PixelDeltaFactory])
    (setv isCollsionWithAvoidRectangles (self.imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles point))
    (if (not isCollsionWithAvoidRectangles)
      (do
        (setv rgb1 (. (get (imageComparisonInfo.getBufferedImages) 0) (getRGB (point.getX) (point.getY))))
        (setv rgb2 (. (get (imageComparisonInfo.getBufferedImages) 1) (getRGB (point.getX) (point.getY))))
        (setv automaticCacheInterface (ColorCacheFactory.getInstance))
        (setv colorInteger (str rgb1))
        (setv colorCacheable (automaticCacheInterface.get colorInteger))
        (setv color (colorCacheable.getColor))
        (setv colorInteger2 (str rgb2))
        (setv colorCacheable2 (automaticCacheInterface.get colorInteger))
        (setv color2 (colorCacheable.getColor))
        (when (or (self.imageComparatorConstraintsInterface.isColorAllowed 0 point color) (self.imageComparatorConstraintsInterface.isColorAllowed 1 point color2))
          (if (<= (abs (- rgb1 rgb2)) (imageComparisonInfo.getTolerance))
            (+= imageComparisonInfo.pixelsThatMatch 1)
            (imageComparisonInfo.add (PixelDeltaFactory.getInstance (point.getX) (point.getY) rgb1 rgb2)))))
      (+= imageComparisonInfo.pixelsIgnored 1))
    None)
  (defn compare_j5 [self bufferedImage1 bufferedImage2 frameOne frameTwo tolerance]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (self.compare bufferedImage1 bufferedImage2 frameOne frameTwo tolerance (. (StringUtil.getInstance) EMPTY_STRING))))
  (defn compare_j6 [self bufferedImage1 bufferedImage2 frameOne frameTwo tolerance name]
    (import org.allbinary.media.image.comparison.ImageComparisonResult [ImageComparisonResult])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (when (or (is bufferedImage1 None) (is bufferedImage2 None))
      (raise (Exception "Input images must not be null.")))
    (setv imageComparisonInfo (ImageComparisonResult name bufferedImage1 bufferedImage2 frameOne frameTwo tolerance))
    (for [indexY (range 0 imageComparisonInfo.imageHeight)]
      (for [indexX (range 0 imageComparisonInfo.imageWidth)]
        (self.process imageComparisonInfo (. (PointFactory.getInstance) (createXY indexX indexY)))
        (when (> (. (imageComparisonInfo.getNonMatchingPixelVector) (size)) (self.imageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas))
          (break))))
    (return imageComparisonInfo))
  (defn compare [self #* args]
    (setv implementation (__class__.__dict__.get (+ "compare_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (compare #* args)))))

; from java.awt.Color import Color
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.color.ColorCacheFactory import ColorCacheFactory
; from org.allbinary.graphics.color.ColorCacheable import ColorCacheable
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.cache.AutomaticCacheInterface import AutomaticCacheInterface
; from org.allbinary.media.image.comparison.pixel.PixelDeltaFactory import PixelDeltaFactory

