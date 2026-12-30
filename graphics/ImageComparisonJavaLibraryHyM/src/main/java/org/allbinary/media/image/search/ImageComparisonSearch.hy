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
; package org.allbinary.media.image.search
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass ImageComparisonSearch []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "isSameHeight" (vars self))
      (setv self.isSameHeight False))
    (when (not-in "isSameWidth" (vars self))
      (setv self.isSameWidth False))
    (when (not-in "pixelsThatMatch" (vars self))
      (setv self.pixelsThatMatch 0))
    (when (not-in "pixelsIgnored" (vars self))
      (setv self.pixelsIgnored 0))
    (when (not-in "imageHeight" (vars self))
      (setv self.imageHeight 0))
    (when (not-in "imageWidth" (vars self))
      (setv self.imageWidth 0))
    (when (not-in "tolerance" (vars self))
      (setv self.tolerance 0))
    (when (not-in "nonMatchingPixelVector" (vars self))
      (setv self.nonMatchingPixelVector None))
    (when (not-in "bufferedImages" (vars self))
      (setv self.bufferedImages None))
    (setv self.matchingPercent (float (- 1)))
    None)
  (defn __init__ [self #^ BufferedImage bufferedImage #^ BufferedImage bufferedImage2 #^ int tolerance]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.media.image.ImageUtil [ImageUtil])
    (__class__._init_fields self)
    (setv self.nonMatchingPixelVector (BasicArrayListD))
    (self.setBufferedImages (* [None] 2))
    (setv (get (self.getBufferedImages) 0) bufferedImage)
    (setv (get (self.getBufferedImages) 1) bufferedImage2)
    (setv self.imageHeight (bufferedImage.getHeight))
    (setv self.imageWidth (bufferedImage.getWidth))
    (if (!= (bufferedImage.getHeight) (bufferedImage2.getHeight))
      (do
        (setv self.isSameHeight False)
        (when (> self.imageHeight (bufferedImage2.getHeight))
          (setv self.imageHeight (bufferedImage2.getHeight))))
      (setv self.isSameHeight True))
    (if (!= (bufferedImage.getWidth) (bufferedImage2.getWidth))
      (do
        (setv self.isSameWidth False)
        (when (> self.imageWidth (bufferedImage2.getWidth))
          (setv self.imageWidth (bufferedImage2.getWidth))))
      (setv self.isSameWidth True))
    (when (or (not self.isSameWidth) (not self.isSameHeight))
      (setv imageUtil (ImageUtil.getInstance))
      (self.logUtil.putF "Images were not the same size? Most likely a resolution change." self self.commonStrings.CONSTRUCTOR)
      (self.logUtil.putF (+ "1: " (if (is-not (setx _js (imageUtil.toString bufferedImage)) None) _js "null")) self self.commonStrings.CONSTRUCTOR)
      (self.logUtil.putF (+ "2: " (if (is-not (setx _js (imageUtil.toString bufferedImage2)) None) _js "null")) self self.commonStrings.CONSTRUCTOR))
    None)
  (defn getMatchingPercent [self]
    (when (= self.matchingPercent (float (- 1)))
      (setv self.matchingPercent (java_fdiv (float self.pixelsThatMatch) (float (if (and (<= (setx _jw (* self.imageWidth self.imageHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))))
    (return self.matchingPercent))
  (defn add [self #^ PixelDelta pixel]
    (import org.allbinary.media.image.comparison.pixel.PixelDelta [PixelDelta])
    (self.nonMatchingPixelVector.add pixel)
    None)
  (defn getNonMatchingPixelVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.nonMatchingPixelVector))
  (defn toString [self]
    (return (+ "ImageComparisonInfo: " " Number Of Matching Pixels: " (str self.pixelsThatMatch) "\nNumber Of Non-Matching Pixels: " (str (. (self.getNonMatchingPixelVector) (size))) "\nNumber Of Pixels Ignored: " (str self.pixelsIgnored) "\nMatching Percentage: " (java_float_str (self.getMatchingPercent)))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getBufferedImages [self]
    (return self.bufferedImages))
  (defn setBufferedImages [self #^ (get list BufferedImage) bufferedImages]
    (setv self.bufferedImages bufferedImages)
    None)
  (defn getTolerance [self]
    (return self.tolerance))
  (defn setTolerance [self #^ int tolerance]
    (setv self.tolerance tolerance)
    None))

; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.image.ImageUtil import ImageUtil
; from org.allbinary.media.image.comparison.pixel.PixelDelta import PixelDelta
; from org.allbinary.string.CommonStrings import CommonStrings

