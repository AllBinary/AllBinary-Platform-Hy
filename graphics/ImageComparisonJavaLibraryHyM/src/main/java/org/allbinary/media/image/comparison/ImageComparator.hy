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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass ImageComparator []
  (defn _init_fields [self]
    (when (not-in "imageComparatorConstraintsInterface" (vars self))
      (setv self.imageComparatorConstraintsInterface None))
    None)
  (defn __init__ [self #^ ImageComparatorConstraintsInterface imageComparatorConstraintsInterface]
    (__class__._init_fields self)
    (setv self.imageComparatorConstraintsInterface imageComparatorConstraintsInterface)
    None)
  (defn process [self #^ ImageComparisonResult imageComparisonInfo #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.color.ColorCacheFactory [ColorCacheFactory])
    (import org.allbinary.graphics.color.ColorCacheable [ColorCacheable])
    (import org.allbinary.logic.util.cache.AutomaticCacheInterface [AutomaticCacheInterface])
    (import org.allbinary.media.image.comparison.pixel.PixelDeltaFactory [PixelDeltaFactory])
    (setv isCollsionWithAvoidRectangles ((if (= (. (type self.imageComparatorConstraintsInterface) __name__) "ImageComparatorConstraintsInterface") (getattr self.imageComparatorConstraintsInterface "isCollisionWithAvoidRectangles_j1_2" self.imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles) self.imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles) point))
    (if (not isCollsionWithAvoidRectangles)
      (do
        (setv rgb1 (. (get (imageComparisonInfo.getBufferedImages) 0) (getRGB (point.getX) (point.getY))))
        (setv rgb2 (. (get (imageComparisonInfo.getBufferedImages) 1) (getRGB (point.getX) (point.getY))))
        (setv automaticCacheInterface (ColorCacheFactory.getInstance))
        (setv colorInteger rgb1)
        (setv colorCacheable (automaticCacheInterface.get colorInteger))
        (setv color (colorCacheable.getColor))
        (setv colorInteger2 rgb2)
        (setv colorCacheable2 (automaticCacheInterface.get colorInteger))
        (setv color2 (colorCacheable.getColor))
        (when (or (self.imageComparatorConstraintsInterface.isColorAllowed 0 point color) (self.imageComparatorConstraintsInterface.isColorAllowed 1 point color2))
          (if (<= (abs (if (and (<= (setx _jw (- rgb1 rgb2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (imageComparisonInfo.getTolerance))
            (setv imageComparisonInfo.pixelsThatMatch (if (!= imageComparisonInfo.pixelsThatMatch 2147483647) (+ imageComparisonInfo.pixelsThatMatch 1) (- 2147483648)))
            (imageComparisonInfo.add (PixelDeltaFactory.getInstance (point.getX) (point.getY) rgb1 rgb2)))))
      (setv imageComparisonInfo.pixelsIgnored (if (!= imageComparisonInfo.pixelsIgnored 2147483647) (+ imageComparisonInfo.pixelsIgnored 1) (- 2147483648))))
    None)
  (defn compare_j5 [self #^ BufferedImage bufferedImage1 #^ BufferedImage bufferedImage2 #^ int frameOne #^ int frameTwo #^ int tolerance]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (self.compare bufferedImage1 bufferedImage2 frameOne frameTwo tolerance (. (StringUtil.getInstance) EMPTY_STRING))))
  (defn compare_j6 [self #^ BufferedImage bufferedImage1 #^ BufferedImage bufferedImage2 #^ int frameOne #^ int frameTwo #^ int tolerance #^ str name]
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

