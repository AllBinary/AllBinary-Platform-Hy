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
(defclass ImageSwtRotationUtil []
  (setv #^ ImageSwtRotationUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.imageUtil (ImageUtil.getInstance))
    (setv self.gameFeatureFactory (GameFeatureFactory.getInstance))
    (setv self.features (Features.getInstance))
    (setv self.NO_COPY "SWT should not copy images after initial loading as the alpha is not honored")
    None)
  (defn [staticmethod] getInstance []
    (return ImageSwtRotationUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getRotatedImage [self #^ Image bufferedImage #^ int totalAngle]
    (import org.eclipse.swt.graphics.Image [Image])
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      (return bufferedImage))
    (return bufferedImage))
  (defn getRotatedImage2 [self #^ Image bufferedImage #^ Image newBufferedImage #^ GC gc #^ float angle]
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.eclipse.swt.graphics.Image [Image])
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      (return bufferedImage))
    (return bufferedImage))
  (defn rotateImage [self #^ Image originalSwtImage #^ Image newSwtImage #^ GC gc #^ int totalAngle]
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.eclipse.swt.graphics.Image [Image])
    (return (self.getRotatedImage2 originalSwtImage newSwtImage gc (float totalAngle))))
  (defn getRotatedImageSWT [self #^ Image bufferedImage #^ Image newSwtImage #^ GC gc #^ int totalAngle]
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.eclipse.swt.graphics.Image [Image])
    (return (self.getRotatedImage2 bufferedImage newSwtImage gc (float totalAngle))))
  (defn getRotatedImages [self #^ Image bufferedImage #^ int numberOfFrames #^ int totalAngle]
    (import org.eclipse.swt.graphics.Image [Image])
    (setv bufferedImageArray (* [None] numberOfFrames))
    (setv angle 0)
    (setv size (len bufferedImageArray))
    (for [index (range 0 size)]
      (setv angle (if (and (<= (setx _jw (* (java_idiv totalAngle size) index)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv (get bufferedImageArray index) (self.getRotatedImage bufferedImage angle)))
    (return bufferedImageArray))
  (defn createSpriteImage [self #^ (get list Image) bufferedImageArray]
    (import org.eclipse.swt.SWT [SWT])
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.eclipse.swt.graphics.Image [Image])
    (setv columns 9)
    (setv rows 0)
    (setv size (len bufferedImageArray))
    (when (< size columns)
      (setv columns size))
    (setv rows (java_idiv size columns))
    (when (!= (java_irem size columns) 0)
      (setv rows (if (!= rows 2147483647) (+ rows 1) (- 2147483648))))
    (setv firstBufferedImage (get bufferedImageArray 0))
    (setv imageData (firstBufferedImage.getImageData))
    (setv bufferedImage (self.imageUtil.create (if (and (<= (setx _jw (* imageData.width columns)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (* imageData.height rows)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv gc (GC bufferedImage))
    (gc.setAntialias SWT.ON)
    (gc.setInterpolation SWT.HIGH)
    (setv columnIndex 0)
    (setv rowIndex 0)
    (setv nextBufferedImage None)
    (for [index (range 0 size)]
      (when (and (!= (java_idiv index 9) 0) (= (if (>= index 0) (% index 9) (- (% (- index) 9))) 0))
        (setv rowIndex (if (!= rowIndex 2147483647) (+ rowIndex 1) (- 2147483648)))
        (setv columnIndex 0))
      (setv nextBufferedImage (get bufferedImageArray index))
      (setv imageData (nextBufferedImage.getImageData))
      (gc.drawImage bufferedImage 0 0 (. (bufferedImage.getBounds) width) (. (bufferedImage.getBounds) height) (if (and (<= (setx _jw (* imageData.width columnIndex)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (* imageData.height rowIndex)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) imageData.width imageData.height)
      (setv columnIndex (if (!= columnIndex 2147483647) (+ columnIndex 1) (- 2147483648))))
    (gc.dispose)
    (return bufferedImage)))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.eclipse.swt.SWT import SWT
; from org.eclipse.swt.graphics.GC import GC
; from org.eclipse.swt.graphics.ImageData import ImageData
; from org.eclipse.swt.graphics.Image import Image
(import org.allbinary.media.image.ImageUtil [ImageUtil])
(defn _ImageSwtRotationUtil_instance []
  (return (ImageSwtRotationUtil)))

(lazy_static ImageSwtRotationUtil "instance" _ImageSwtRotationUtil_instance)

