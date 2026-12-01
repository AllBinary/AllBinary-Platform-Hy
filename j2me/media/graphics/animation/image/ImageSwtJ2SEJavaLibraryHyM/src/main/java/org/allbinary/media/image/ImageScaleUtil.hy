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
(defclass ImageScaleUtil []
  (setv #^ ImageScaleUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.imageCopyUtil (ImageCopyUtil.getInstance))
    (setv self.gameFeatureFactory (GameFeatureFactory.getInstance))
    (setv self.features (Features.getInstance))
    (setv self.NO_COPY "SWT should not copy images after initial loading as the alpha is not honored")
    None)
  (defn [staticmethod] getInstance []
    (return ImageScaleUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn createImage2 [self imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.ImageCache [ImageCache])
    (return (self.createImage3 imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached True)))
  (defn createImage3 [self imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached mutable]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.ImageCache [ImageCache])
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      (return originalImage))
    (setv width (originalImage.getWidth))
    (setv height (originalImage.getHeight))
    (setv scaleX (/ scaleNominatorX scaleDenominatorX))
    (setv scaleY (/ scaleNominatorY scaleDenominatorY))
    (setv scaledImage (self.imageCopyUtil.createImageWH originalImage (int (* scaleX (float width))) (int (* scaleY (float height))) mutable))
    (return scaledImage))
  (defn scale2 [self originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY]
    (import javax.microedition.lcdui.Image [Image])
    (self.scale originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY True)
    None)
  (defn scale [self originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY mutable]
    (import javax.microedition.lcdui.Image [Image])
    (setv width (originalImage.getWidth))
    (setv height (originalImage.getHeight))
    (setv scaledImage (self.imageCopyUtil.createImageWH originalImage (int (* scaleX (float width))) (int (* scaleY (float height))) mutable))
    (setv (get originalImageArray 0) scaledImage)
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
(defn _ImageScaleUtil_instance []
  (return (ImageScaleUtil)))

(lazy_static ImageScaleUtil "instance" _ImageScaleUtil_instance)

