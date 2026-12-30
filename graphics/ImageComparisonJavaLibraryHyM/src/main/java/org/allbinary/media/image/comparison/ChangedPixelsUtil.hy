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
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import sys)
(defclass ChangedPixelsUtil []
  (setv #^ int START_X 0)
  (setv #^ int START_Y 0)
  (setv #^ int OFFSET 0)
  (setv #^ int SCAN_SIZE 0)
  (setv #^ (get list int) CLEAR_INT_ARRAY (* [0] (* 1800 1600)))
  (defn __init__ [self]
    None)
  (defn [staticmethod] generateBufferedImageChacheables [#^ ImageComparisonResult imageComparisonInfo]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.util.cache.PoolInterface [PoolInterface])
    (import org.allbinary.media.image.cache.BufferedImageCacheable [BufferedImageCacheable])
    (import org.allbinary.media.image.cache.BufferedImageInfo [BufferedImageInfo])
    (import org.allbinary.media.image.cache.BufferedImageInfoFactory [BufferedImageInfoFactory])
    (import org.allbinary.media.image.cache.BufferedImagePoolSingleton [BufferedImagePoolSingleton])
    (import org.allbinary.media.image.comparison.pixel.PixelDelta [PixelDelta])
    (setv bufferedImageCacheables None)
    (setv originalBufferedImage (get (imageComparisonInfo.getBufferedImages) 0))
    (setv bufferedImageCacheables (* [None] 2))
    (setv bufferedImageInfo (BufferedImageInfoFactory.getInstance imageComparisonInfo.imageWidth imageComparisonInfo.imageHeight (originalBufferedImage.getType)))
    (setv poolInterface (BufferedImagePoolSingleton.getInstance))
    (for [index (range 0 (len bufferedImageCacheables))]
      (setv bufferedImageCacheable (poolInterface.remove bufferedImageInfo))
      (setv (get bufferedImageCacheables index) bufferedImageCacheable)
      (. (get bufferedImageCacheables index) (getBufferedImage) (setRGB ChangedPixelsUtil.START_X ChangedPixelsUtil.START_Y (bufferedImageInfo.getWidth) (bufferedImageInfo.getHeight) ChangedPixelsUtil.CLEAR_INT_ARRAY ChangedPixelsUtil.OFFSET ChangedPixelsUtil.SCAN_SIZE)))
    (setv vector (imageComparisonInfo.getNonMatchingPixelVector))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv pixelDelta (vector.get index))
      (when (is (pixelDelta.getColorDelta) None)
        (print "ColorDelta" :end "")
        (. (__import__ "java.lang.System" :fromlist ["System"]) System (exit 0)))
      (. (get bufferedImageCacheables 0) (getBufferedImage) (setRGB (. (pixelDelta.getPoint) (getX)) (. (pixelDelta.getPoint) (getY)) (. (pixelDelta.getColorDelta) (getRgb1))))
      (. (get bufferedImageCacheables 1) (getBufferedImage) (setRGB (. (pixelDelta.getPoint) (getX)) (. (pixelDelta.getPoint) (getY)) (. (pixelDelta.getColorDelta) (getRgb2)))))
    (return bufferedImageCacheables)))

; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.util.cache.PoolInterface import PoolInterface
; from org.allbinary.media.image.cache.BufferedImageCacheable import BufferedImageCacheable
; from org.allbinary.media.image.cache.BufferedImageInfo import BufferedImageInfo
; from org.allbinary.media.image.cache.BufferedImageInfoFactory import BufferedImageInfoFactory
; from org.allbinary.media.image.cache.BufferedImagePoolSingleton import BufferedImagePoolSingleton
; from org.allbinary.media.image.comparison.pixel.PixelDelta import PixelDelta

