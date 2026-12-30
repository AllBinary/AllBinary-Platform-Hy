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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageUnifierUtil []
  (setv #^ ImageUnifierUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.imageUtil (ImageUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ImageUnifierUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getDefaultConfiguration [self]
    (setv ge (GraphicsEnvironment.getLocalGraphicsEnvironment))
    (setv gd (ge.getDefaultScreenDevice))
    (return (gd.getDefaultConfiguration)))
  (defn getImage [self #^ (get list BufferedImage) bufferedImageArray #^ ImageUnifierProperties imageUnifierProperties]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv newBufferedImage (self.imageUtil.create (imageUnifierProperties.getWidth) (imageUnifierProperties.getHeight)))
    (setv commonLabels (CommonLabels.getInstance))
    (self.logUtil.putF (+ "Setting Image - " (if (is-not commonLabels.WIDTH_LABEL None) commonLabels.WIDTH_LABEL "null") (java_str (newBufferedImage.getWidth)) (if (is-not commonLabels.HEIGHT_LABEL None) commonLabels.HEIGHT_LABEL "null") (java_str (newBufferedImage.getHeight))) self "getImage")
    (setv g (newBufferedImage.createGraphics))
    (setv columnIndex 0)
    (setv rowIndex 0)
    (for [index (range 0 (len bufferedImageArray))]
      (setv x (if (and (<= (setx _jw (* (int (. (imageUnifierProperties.getImageUnifierCell) (getWidth))) (if (< columnIndex 1073741823) (- (setx columnIndex (+ columnIndex 1)) 1) (if (!= columnIndex 2147483647) (- (setx columnIndex (+ columnIndex 1)) 1) (+ (setx columnIndex (- 2147483648)) 4294967295))))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv y (if (and (<= (setx _jw (* (int (. (imageUnifierProperties.getImageUnifierCell) (getHeight))) rowIndex)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.logUtil.putF (+ "Adding Image: " (str index) " x: " (str x) " y: " (str y)) self "getImage")
      (g.drawImage (get bufferedImageArray index) x y (int (. (imageUnifierProperties.getImageUnifierCell) (getWidth))) (int (. (imageUnifierProperties.getImageUnifierCell) (getHeight))) None)
      (setv totalColumnsMinusOne (if (and (<= (setx _jw (- (int (imageUnifierProperties.getColumns)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (when (> columnIndex totalColumnsMinusOne)
        (setv rowIndex (if (!= rowIndex 2147483647) (+ rowIndex 1) (- 2147483648)))
        (setv columnIndex 0)))
    (g.dispose)
    (return newBufferedImage)))

; from java.awt.GraphicsEnvironment import GraphicsEnvironment
; from java.awt.GraphicsDevice import GraphicsDevice
; from java.awt.GraphicsConfiguration import GraphicsConfiguration
; from java.awt.Graphics2D import Graphics2D
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
(import org.allbinary.media.image.ImageUtil [ImageUtil])
(defn _ImageUnifierUtil_instance []
  (return (ImageUnifierUtil)))

(lazy_static ImageUnifierUtil "instance" _ImageUnifierUtil_instance)

