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
  (defn getRotatedImage [self bufferedImage totalAngle]
    (import org.eclipse.swt.graphics.Image [Image])
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      (return bufferedImage))
    (return bufferedImage))
  (defn getRotatedImage2 [self bufferedImage newBufferedImage gc angle]
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.eclipse.swt.graphics.Image [Image])
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      (return bufferedImage))
    (return bufferedImage))
  (defn rotateImage [self originalSwtImage newSwtImage gc totalAngle]
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.eclipse.swt.graphics.Image [Image])
    (return (self.getRotatedImage2 originalSwtImage newSwtImage gc totalAngle)))
  (defn getRotatedImageSWT [self bufferedImage newSwtImage gc totalAngle]
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.eclipse.swt.graphics.Image [Image])
    (return (self.getRotatedImage2 bufferedImage newSwtImage gc totalAngle)))
  (defn getRotatedImages [self bufferedImage numberOfFrames totalAngle]
    (import org.eclipse.swt.graphics.Image [Image])
    (setv bufferedImageArray (* [None] numberOfFrames))
    (setv angle 0)
    (setv size (len bufferedImageArray))
    (for [index (range 0 size)]
      (setv angle (* (int (/ totalAngle size)) index))
      (setv (get bufferedImageArray index) (self.getRotatedImage bufferedImage angle)))
    (return bufferedImageArray))
  (defn createSpriteImage [self bufferedImageArray]
    (import org.eclipse.swt.SWT [SWT])
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.eclipse.swt.graphics.Image [Image])
    (setv columns 9)
    (setv rows 0)
    (setv size (len bufferedImageArray))
    (when (< size columns)
      (setv columns size))
    (setv rows (int (/ size columns)))
    (when (!= (% size columns) 0)
      (+= rows 1))
    (setv firstBufferedImage (get bufferedImageArray 0))
    (setv imageData (firstBufferedImage.getImageData))
    (setv bufferedImage (self.imageUtil.create (* imageData.width columns) (* imageData.height rows)))
    (setv gc (GC bufferedImage))
    (gc.setAntialias SWT.ON)
    (gc.setInterpolation SWT.HIGH)
    (setv columnIndex 0)
    (setv rowIndex 0)
    (setv nextBufferedImage None)
    (for [index (range 0 size)]
      (when (and (!= (int (/ index 9)) 0) (= (% index 9) 0))
        (+= rowIndex 1)
        (setv columnIndex 0))
      (setv nextBufferedImage (get bufferedImageArray index))
      (setv imageData (nextBufferedImage.getImageData))
      (gc.drawImage bufferedImage 0 0 (. (bufferedImage.getBounds) width) (. (bufferedImage.getBounds) height) (* imageData.width columnIndex) (* imageData.height rowIndex) imageData.width imageData.height)
      (+= columnIndex 1))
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

