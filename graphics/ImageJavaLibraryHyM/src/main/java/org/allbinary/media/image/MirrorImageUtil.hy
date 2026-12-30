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
(defclass MirrorImageUtil []
  (setv #^ MirrorImageUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.imageUtil (ImageUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return MirrorImageUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getImage [self #^ BufferedImage bufferedImage #^ bool verticle #^ bool horizontal]
    (self.logUtil.putF "Starting" self "getImage")
    (setv newBufferedImage (self.imageUtil.create (bufferedImage.getWidth None) (bufferedImage.getHeight None)))
    (setv g (newBufferedImage.createGraphics))
    (when verticle
      (setv tx (AffineTransform.getScaleInstance 1 (- 1)))
      (tx.translate 0 (- (bufferedImage.getHeight None)))
      (setv op (AffineTransformOp tx AffineTransformOp.TYPE_NEAREST_NEIGHBOR))
      (setv bufferedImage (op.filter bufferedImage None)))
    (when horizontal
      (setv tx (AffineTransform.getScaleInstance (- 1) 1))
      (tx.translate (- (bufferedImage.getWidth None)) 0)
      (setv op (AffineTransformOp tx AffineTransformOp.TYPE_NEAREST_NEIGHBOR))
      (setv bufferedImage (op.filter bufferedImage None)))
    (g.drawImage bufferedImage 0 0 (bufferedImage.getWidth None) (bufferedImage.getHeight None) None)
    (g.dispose)
    (return newBufferedImage))
  (defn getImages [self #^ BufferedImage bufferedImage #^ bool verticle #^ bool horizontal]
    (setv width (bufferedImage.getWidth))
    (setv height (bufferedImage.getHeight))
    (setv cellHeight height)
    (setv cellWidth height)
    (setv numberOfFramesPerOrientation (java_idiv width cellWidth))
    (setv numberOfFrames numberOfFramesPerOrientation)
    (when verticle
      (setv numberOfFrames (if (and (<= (setx _jw (* numberOfFrames 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (when horizontal
      (setv numberOfFrames (if (and (<= (setx _jw (* numberOfFrames 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (self.logUtil.putF (+ "numberOfFramesPerOrientation: " (str numberOfFramesPerOrientation) " numberOfFrames: " (str numberOfFrames)) self "getImages")
    (setv bufferedImageArray (* [None] numberOfFrames))
    (setv y 0)
    (for [index (range 0 numberOfFramesPerOrientation)]
      (setv x (if (and (<= (setx _jw (* index cellWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv (get bufferedImageArray index) (bufferedImage.getSubimage x y cellWidth cellHeight)))
    (for [index (range 0 numberOfFramesPerOrientation)]
      (setv (get bufferedImageArray (+ index numberOfFramesPerOrientation)) (self.getImage (get bufferedImageArray index) verticle horizontal)))
    (return bufferedImageArray)))

; from java.awt.Graphics2D import Graphics2D
; from java.awt.geom.AffineTransform import AffineTransform
; from java.awt.image.AffineTransformOp import AffineTransformOp
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(import org.allbinary.media.image.ImageUtil [ImageUtil])
(defn _MirrorImageUtil_instance []
  (return (MirrorImageUtil)))

(lazy_static MirrorImageUtil "instance" _MirrorImageUtil_instance)

