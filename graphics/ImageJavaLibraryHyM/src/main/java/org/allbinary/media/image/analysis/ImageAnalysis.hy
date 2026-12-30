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
; package org.allbinary.media.image.analysis
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageAnalysis []
  (setv #^ ImageAnalysis instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ImageAnalysis.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn process_j2_1 [self #^ (get list BufferedImage) bufferedImageArray #^ ColorRangeInterface colorRangeInterface]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) START)) None) _js "null") (if (is-not (setx _js (str colorRangeInterface)) None) _js "null")) self commonStrings.PROCESS)
    (setv imageAnalysisResultsArray (* [None] (len bufferedImageArray)))
    (for [index (range 0 (len bufferedImageArray))]
      (setv (get imageAnalysisResultsArray index) ((getattr ImageAnalysis "process_j2_2" ImageAnalysis.process) (get bufferedImageArray index) colorRangeInterface)))
    (return imageAnalysisResultsArray))
  (defn [staticmethod] process_j2_2 [#^ BufferedImage bufferedImage #^ ColorRangeInterface colorRangeInterface]
    (import org.allbinary.media.image.analysis.ImageAnalysisResults [ImageAnalysisResults])
    (import org.allbinary.graphics.color.ColorCacheFactory [ColorCacheFactory])
    (import org.allbinary.graphics.color.ColorCacheable [ColorCacheable])
    (setv imageAnalysisResults (ImageAnalysisResults))
    (setv redTotal 0)
    (setv greenTotal 0)
    (setv blueTotal 0)
    (for [indexY (range 0 (bufferedImage.getHeight))]
      (for [indexX (range 0 (bufferedImage.getWidth))]
        (setv keyInteger (int (bufferedImage.getRGB indexX indexY)))
        (setv colorCacheable (. (ColorCacheFactory.getInstance) (get keyInteger)))
        (setv color (colorCacheable.getColor))
        (ImageAnalysis.processColorRangeResults imageAnalysisResults colorRangeInterface color)
        (ImageAnalysis.processImageColorResults (imageAnalysisResults.getImageColorResults) colorRangeInterface color)
        (+= redTotal (color.getRed))
        (+= greenTotal (color.getGreen))
        (+= blueTotal (color.getBlue))))
    (setv totalPixels (. (imageAnalysisResults.getImageColorRangeResults) (getTotalPixelsChecked)))
    (setv colorAverage (. (imageAnalysisResults.getImageColorResults) (getColorAverage)))
    (colorAverage.setAvgRed (if (float totalPixels) (/ (float redTotal) (float totalPixels)) (java_fdiv (float redTotal) (float totalPixels))))
    (colorAverage.setAvgGreen (if (float totalPixels) (/ (float greenTotal) (float totalPixels)) (java_fdiv (float greenTotal) (float totalPixels))))
    (colorAverage.setAvgBlue (if (float totalPixels) (/ (float blueTotal) (float totalPixels)) (java_fdiv (float blueTotal) (float totalPixels))))
    (return imageAnalysisResults))
  (defn process [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (isinstance (get args 0) list)) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "ColorRangeInterface")))))
      (return ((. (get __class__.__dict__ "process_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "process_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "process_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (process #* args))))
  (defn [staticmethod] processColorRangeResults [#^ ImageAnalysisResults imageAnalysisResults #^ ColorRangeInterface colorRangeInterface #^ Color color]
    (if (colorRangeInterface.isInRange color)
      (. (imageAnalysisResults.getImageColorRangeResults) (addMatchingPixelsChecked))
      None)
    (. (imageAnalysisResults.getImageColorRangeResults) (addTotalPixelsChecked))
    None)
  (defn [staticmethod] processImageColorResults [#^ ImageColorResults imageColorResults #^ ColorRangeInterface colorRangeInterface #^ Color color]
    (when (< (color.getRed) (. (imageColorResults.getColorRange) (getMinRed)))
      (. (imageColorResults.getColorRange) (setMinRed (color.getRed))))
    (when (< (color.getGreen) (. (imageColorResults.getColorRange) (getMinGreen)))
      (. (imageColorResults.getColorRange) (setMinGreen (color.getGreen))))
    (when (< (color.getBlue) (. (imageColorResults.getColorRange) (getMinBlue)))
      (. (imageColorResults.getColorRange) (setMinBlue (color.getBlue))))
    (when (> (color.getRed) (. (imageColorResults.getColorRange) (getMaxRed)))
      (. (imageColorResults.getColorRange) (setMaxRed (color.getRed))))
    (when (> (color.getGreen) (. (imageColorResults.getColorRange) (getMaxGreen)))
      (. (imageColorResults.getColorRange) (setMaxGreen (color.getGreen))))
    (when (> (color.getBlue) (. (imageColorResults.getColorRange) (getMaxBlue)))
      (. (imageColorResults.getColorRange) (setMaxBlue (color.getBlue))))
    None))

; from java.awt.Color import Color
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.graphics.color.ColorCacheFactory import ColorCacheFactory
; from org.allbinary.graphics.color.ColorCacheable import ColorCacheable
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ImageAnalysis_instance []
  (return (ImageAnalysis)))

(lazy_static ImageAnalysis "instance" _ImageAnalysis_instance)

