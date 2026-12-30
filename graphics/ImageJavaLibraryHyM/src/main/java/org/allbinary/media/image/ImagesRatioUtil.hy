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
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImagesRatioUtil []
  (setv #^ ImagesRatioUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.imageUtil (ImageUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ImagesRatioUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn isEqual [self #^ (get list BufferedImage) bufferedImageArray #^ int totalImages]
    (setv end totalImages)
    (when (< (len bufferedImageArray) totalImages)
      (setv end (len bufferedImageArray)))
    (setv ratio (java_fdiv (float (. (get bufferedImageArray 0) (getWidth))) (. (get bufferedImageArray 0) (getHeight))))
    (for [index (range 1 end)]
      (when (!= ratio (java_fdiv (float (. (get bufferedImageArray index) (getWidth))) (. (get bufferedImageArray index) (getHeight))))
        (return False)))
    (return True))
  (defn getAverage [self #^ (get list BufferedImage) bufferedImageArray #^ int totalImages]
    (setv ratio 0.0)
    (setv end totalImages)
    (when (< (len bufferedImageArray) totalImages)
      (setv end (len bufferedImageArray)))
    (for [index (range 0 end)]
      (+= ratio (java_fdiv (float (. (get bufferedImageArray index) (getWidth))) (. (get bufferedImageArray index) (getHeight)))))
    (return (if (float end) (/ ratio (float end)) (java_fdiv ratio (float end)))))
  (defn fudge_j2 [self #^ BufferedImage bufferedImage #^ float ratio]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv imageRatio (java_fdiv (float (bufferedImage.getWidth)) (bufferedImage.getHeight)))
    (setv point (Point))
    (setv newHeight (bufferedImage.getHeight))
    (setv newWidth (bufferedImage.getWidth))
    (if (> ratio imageRatio)
      (do
        (setv newWidth (java_d2i (* (float (bufferedImage.getHeight)) ratio)))
        (setv point.x (java_divide (- newWidth (bufferedImage.getWidth)) 2)))
      (do
        (setv newHeight (java_d2i (if ratio (/ (float (bufferedImage.getWidth)) ratio) (java_fdiv (float (bufferedImage.getWidth)) ratio))))
        (setv point.y (java_divide (- newHeight (bufferedImage.getHeight)) 2))))
    (setv commonLabels (CommonLabels.getInstance))
    (self.logUtil.putF (+ (if (is-not commonLabels.WIDTH_LABEL None) commonLabels.WIDTH_LABEL "null") (java_str (bufferedImage.getWidth)) " newWidth: " (str newWidth) (if (is-not commonLabels.HEIGHT_LABEL None) commonLabels.HEIGHT_LABEL "null") (java_str (bufferedImage.getHeight)) " newHeight: " (str newHeight) " needed ratio: " (java_double_str (if (float newHeight) (/ (float newWidth) (float newHeight)) (java_fdiv (float newWidth) (float newHeight))))) self "fudge")
    (setv newBufferedImage (self.imageUtil.create newWidth newHeight))
    (setv g (newBufferedImage.createGraphics))
    (when (> point.x 0)
      (setv firstColumnBufferedImage (bufferedImage.getSubimage 0 0 1 (bufferedImage.getHeight)))
      (setv lastColumnBufferedImage (bufferedImage.getSubimage (- (bufferedImage.getWidth) 1) 0 1 (bufferedImage.getHeight)))
      (self.logUtil.putF "Draw some columns to fill in gap" self "fudge")
      (for [index (range 0 point.x)]
        (g.drawImage firstColumnBufferedImage index 0 None)
        (g.drawImage lastColumnBufferedImage (if (and (<= (setx _jw (- newWidth index)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0 None)))
    (when (> point.y 0)
      (setv firstRowBufferedImage (bufferedImage.getSubimage 0 0 (bufferedImage.getWidth) 1))
      (setv lastRowBufferedImage (bufferedImage.getSubimage 0 (- (bufferedImage.getHeight) 1) (bufferedImage.getWidth) 1))
      (self.logUtil.putF "Draw some rows to fill in gap" self "fudge")
      (for [index (range 0 point.y)]
        (g.drawImage firstRowBufferedImage 0 index None)
        (g.drawImage lastRowBufferedImage 0 (if (and (<= (setx _jw (- newHeight index)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) None)))
    (g.drawImage bufferedImage point.x point.y (bufferedImage.getWidth) (bufferedImage.getHeight) None)
    (return newBufferedImage))
  (defn fudge_j3 [self #^ (get list BufferedImage) bufferedImageArray #^ int totalImages #^ float ratio]
    (setv end totalImages)
    (when (< (len bufferedImageArray) totalImages)
      (setv end (len bufferedImageArray)))
    (setv fudgedBufferedImageArray (* [None] end))
    (for [index (range 0 end)]
      (setv (get fudgedBufferedImageArray index) (self.fudge (get bufferedImageArray index) ratio)))
    (return fudgedBufferedImageArray))
  (defn fudge [self #* args]
    (setv implementation (__class__.__dict__.get (+ "fudge_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (fudge #* args)))))

; from java.awt.Point import Point
; from java.awt.Graphics2D import Graphics2D
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
(import org.allbinary.media.image.ImageUtil [ImageUtil])
(defn _ImagesRatioUtil_instance []
  (return (ImagesRatioUtil)))

(lazy_static ImagesRatioUtil "instance" _ImagesRatioUtil_instance)

