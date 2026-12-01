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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageCopyUtil []
  (setv #^ ImageCopyUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLUtil [OpenGLUtil])
    (import org.allbinary.image.opengles.OpenGLESImageExclusionUtil [OpenGLESImageExclusionUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.gameFeatureFactory (GameFeatureFactory.getInstance))
    (setv self.features (Features.getInstance))
    (setv self.openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
    (setv self.openGLUtil (OpenGLUtil.getInstance))
    (setv self.openGLESImageExclusionUtil (OpenGLESImageExclusionUtil.getInstance))
    (setv self.NO_COPY "SWT should not copy images after initial loading as the alpha is not honored")
    (setv self.UNABLE "Unable to scale image without dimensions")
    (setv self.INFORMATION "about_")
    (setv self.LEADERBOARD "leaderboard")
    None)
  (defn [staticmethod] getInstance []
    (return ImageCopyUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn createImageForRotation [self originalImage]
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import javax.microedition.lcdui.Image [Image])
    (if (self.features.isFeature self.openGLFeatureFactory.OPENGL)
      (do
        (setv image originalImage)
        (setv image (SwtOpenGLESImageBridge.addImage self.openGLUtil image))
        (return image))
      (return (self.createImage originalImage)))
    None)
  (defn createImage [self originalImage]
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (import org.microemu.app.ui.swt.SwtDeviceComponent [SwtDeviceComponent])
    (import org.microemu.device.swt.SwtImmutableImage [SwtImmutableImage])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      (return originalImage))
    (setv originalImage2 originalImage)
    (when (self.features.isFeature self.openGLFeatureFactory.OPENGL)
      (when (>= (originalImage.getType) OpenGLESImage.TYPE)
        (setv openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage originalImage))
        (setv originalImage2 (SwtOpenGLESImageBridge.getBitmapImage openGLESImage))))
    (setv image None)
    (if (java_predicate originalImage2 "isMutable")
      (do
        (setv originalMutableImage originalImage2)
        (setv image (SwtMutableImage (SwtDeviceComponent.createImage (originalMutableImage.image.getImageData)))))
      (do
        (setv originalImmutableImage originalImage2)
        (setv image (SwtMutableImage (SwtDeviceComponent.createImage (originalImmutableImage.image.getImageData))))))
    (setv image (SwtOpenGLESImageBridge.addImage self.openGLUtil image))
    (return image))
  (defn createImageWH [self originalImage width height mutable]
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.microemu.app.ui.swt.SwtDeviceComponent [SwtDeviceComponent])
    (import org.microemu.device.swt.PostLoadSwtImmutableImageProcessor [PostLoadSwtImmutableImageProcessor])
    (import org.microemu.device.swt.PostLoadSwtMutableImageProcessor [PostLoadSwtMutableImageProcessor])
    (import org.microemu.device.swt.SwtImmutableImage [SwtImmutableImage])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (setv originalImage2 originalImage)
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      (return originalImage))
    (when (self.features.isFeature self.openGLFeatureFactory.OPENGL)
      (when (SwtOpenGLESImageBridge.isCustomScaling self.openGLESImageExclusionUtil originalImage)
        (return (self.createImage2 originalImage width height mutable)))
      (when (>= (originalImage.getType) OpenGLESImage.TYPE)
        (setv openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage originalImage))
        (setv originalImage2 (SwtOpenGLESImageBridge.getBitmapImage openGLESImage))))
    (setv image None)
    (if (and (java_predicate originalImage2 "isMutable") mutable)
      (do
        (setv originalMutableImage originalImage2)
        (if (is-not (originalMutableImage.getImage) None)
          (do
            (setv imageData2 (originalMutableImage.image.getImageData))
            (setv imageData (imageData2.scaledTo width height))
            (setv image (SwtMutableImage (SwtDeviceComponent.createImage imageData))))
          (setv image (SwtMutableImage (originalMutableImage.getName) (PostLoadSwtMutableImageProcessor originalMutableImage)))))
      (do
        (setv originalImmutableImage originalImage2)
        (if (is-not (originalImmutableImage.getImage) None)
          (do
            (setv imageData2 (originalImmutableImage.image.getImageData))
            (if (and (> width 0) (> height 0))
              (do
                (setv imageData (imageData2.scaledTo width height))
                (setv image (SwtImmutableImage (originalImage.getName) (SwtDeviceComponent.createImage imageData))))
              (do
                (self.logUtil.putF self.UNABLE self self.commonStrings.CONSTRUCTOR)
                (setv image (SwtImmutableImage (originalImmutableImage.getName) (PostLoadSwtImmutableImageProcessor originalImmutableImage))))))
          (setv image (SwtImmutableImage (originalImmutableImage.getName) (PostLoadSwtImmutableImageProcessor originalImmutableImage))))))
    (setv image (SwtOpenGLESImageBridge.addImage self.openGLUtil image))
    (return image))
  (defn createImage2 [self originalImage width height mutable]
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.image.opengles.OpenGLESDeviceImageTranslate [OpenGLESDeviceImageTranslate])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (import org.allbinary.image.opengles.OpenGLESImageProperties [OpenGLESImageProperties])
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.microemu.app.ui.swt.SwtDeviceComponent [SwtDeviceComponent])
    (import org.microemu.device.swt.PostLoadSwtImmutableImageProcessor [PostLoadSwtImmutableImageProcessor])
    (import org.microemu.device.swt.PostLoadSwtMutableImageProcessor [PostLoadSwtMutableImageProcessor])
    (import org.microemu.device.swt.SwtImmutableImage [SwtImmutableImage])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (setv originalImage2 originalImage)
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      (return originalImage))
    (setv image None)
    (if (self.features.isFeature self.openGLFeatureFactory.OPENGL)
      (do
        (setv displayInfoSingleton (DisplayInfoSingleton.getInstance))
        (if (>= (originalImage.getType) OpenGLESImage.TYPE)
          (do
            (setv openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage originalImage))
            (setv openGLESImageProperties openGLESImage.openGLESImageProperties)
            (setv openGLWidth (openGLESImage.openGLBitmap.getWidth))
            (setv openGLHeight (openGLESImage.openGLBitmap.getHeight))
            (setv openGLESImageProperties.scaleX2 (/ (float width) (float openGLWidth)))
            (setv openGLESImageProperties.scaleX openGLESImageProperties.scaleX2)
            (setv openGLESImageProperties.scaleY2 (/ (float height) (float openGLHeight)))
            (setv openGLESImageProperties.scaleY openGLESImageProperties.scaleY2)
            (setv openGLESImageProperties.scaleX (* openGLESImageProperties.scaleX 0.75))
            (setv openGLESImageProperties.scaleY (* openGLESImageProperties.scaleY 0.75))
            (when (!= (% (originalImage.getHeight) 2) 0)
              (+= openGLESImageProperties.scaleX2 (/ 1.0 (float openGLWidth)))
              (+= openGLESImageProperties.scaleY2 (/ 1.0 (float openGLHeight))))
            (setv image (SwtOpenGLESImageBridge.asImage openGLESImage)))
          (do
            (setv image originalImage)
            (setv openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage (SwtOpenGLESImageBridge.addImage self.openGLUtil image)))
            (setv openGLESImageProperties openGLESImage.openGLESImageProperties)
            (setv openGLESImageProperties.scaleX2 (float (/ (float width) (openGLESImage.getWidth))))
            (setv openGLESImageProperties.scaleX openGLESImageProperties.scaleX2)
            (setv openGLESImageProperties.scaleY2 (float (/ (float height) (openGLESImage.getHeight))))
            (setv openGLESImageProperties.scaleY openGLESImageProperties.scaleY2)
            (if (. (image.getName) (startsWith self.INFORMATION))
              (do
                (setv openGLESImage.openGLESImageTranslate (OpenGLESDeviceImageTranslate))
                (setv openGLESDeviceImageTranslate openGLESImage.openGLESImageTranslate)
                (setv openGLESDeviceImageTranslate.translateX (java_divide (/ (displayInfoSingleton.getLastWidth) 1.4) openGLESImageProperties.scaleX))
                (setv openGLESDeviceImageTranslate.translateY (java_divide (java_divide (displayInfoSingleton.getLastHeight) 4) openGLESImageProperties.scaleY))
                (setv openGLESImageProperties.scaleX (* openGLESImageProperties.scaleX 0.25))
                (setv openGLESImageProperties.scaleY (* openGLESImageProperties.scaleY 0.25)))
              (do
                (setv openGLESImageProperties.scaleX (* openGLESImageProperties.scaleX 0.75))
                (setv openGLESImageProperties.scaleY (* openGLESImageProperties.scaleY 0.75))
                (when (. (image.getName) (startsWith self.LEADERBOARD))
                  (setv openGLESImage.openGLESImageTranslate (OpenGLESDeviceImageTranslate))
                  (setv openGLESDeviceImageTranslate openGLESImage.openGLESImageTranslate)
                  (setv openGLESDeviceImageTranslate.translateX (java_divide (java_divide (- (displayInfoSingleton.getLastWidth)) 40) openGLESImageProperties.scaleX)))
                (if (. (image.getName) (startsWith self.LEADERBOARD))
                  None
                  (do
                    (setv openGLESImageProperties.scaleX 1.0)
                    (setv openGLESImageProperties.scaleY 1.0)))))
            (setv image (SwtOpenGLESImageBridge.asImage openGLESImage)))))
      (do
        (if (and (java_predicate originalImage2 "isMutable") mutable)
          (do
            (setv originalMutableImage originalImage2)
            (if (is-not (originalMutableImage.getImage) None)
              (do
                (setv imageData2 (originalMutableImage.image.getImageData))
                (setv imageData (imageData2.scaledTo width height))
                (setv image (SwtMutableImage (SwtDeviceComponent.createImage imageData))))
              (setv image (SwtMutableImage (originalMutableImage.getName) (PostLoadSwtMutableImageProcessor originalMutableImage)))))
          (do
            (setv originalImmutableImage originalImage2)
            (if (is-not (originalImmutableImage.getImage) None)
              (do
                (setv imageData2 (originalImmutableImage.image.getImageData))
                (setv imageData (imageData2.scaledTo width height))
                (setv image (SwtImmutableImage (originalImage.getName) (SwtDeviceComponent.createImage imageData))))
              (setv image (SwtImmutableImage (originalImmutableImage.getName) (PostLoadSwtImmutableImageProcessor originalImmutableImage))))))
        (setv image (SwtOpenGLESImageBridge.addImage self.openGLUtil image))))
    (return image))
  (defn createImageScale [self originalImage canvasScale resize]
    (import javax.microedition.lcdui.Image [Image])
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.microemu.device.swt.SwtImmutableImage [SwtImmutableImage])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      (return originalImage))
    (setv newWidth (int (* (originalImage.getWidth) canvasScale)))
    (setv newHeight (int (* (originalImage.getHeight) canvasScale)))
    (when resize
      (when (< newWidth newHeight)
        (setv newWidth newHeight))
      (when (< newHeight newWidth)
        (setv newHeight newWidth)))
    (setv image (self.createImageWH originalImage newWidth newHeight True))
    (if (java_predicate image "isMutable")
      (do
        (setv originalImageData (. (originalImage.getImage) (getImageData)))
        (setv mutableImage2 image)
        (setv halfWidthDelta (java_divide (- newWidth (originalImage.getWidth)) 2))
        (setv halfHeightDelta (java_divide (- newHeight (originalImage.getHeight)) 2))
        (setv originalPixelArray (* [0] (* (originalImage.getWidth) (originalImage.getHeight))))
        (setv newPixelArray (* [0] (* (image.getWidth) (image.getHeight))))
        (setv width (originalImage.getWidth))
        (setv height (originalImage.getHeight))
        (for [i (range 0 height)]
          (originalImageData.getPixels 0 i width originalPixelArray (* i width)))
        (for [index (range halfWidthDelta width)]
          (for [index2 (range halfHeightDelta height)]
            (setv (get newPixelArray (+ index (* index2 width))) (get originalPixelArray (+ (- index halfWidthDelta) (* (- index2 halfHeightDelta) width))))))
        (. (mutableImage2.getImage) (getImageData) (setPixels 0 0 (image.getWidth) newPixelArray 0))
        (return image))
      (do
        (setv originalImmutableImage image)
        (setv originalImageData (. (originalImage.getImage) (getImageData)))
        (setv halfWidthDelta (java_divide (- newWidth (originalImage.getWidth)) 2))
        (setv halfHeightDelta (java_divide (- newHeight (originalImage.getHeight)) 2))
        (setv originalPixelArray (* [0] (* (originalImage.getWidth) (originalImage.getHeight))))
        (setv newPixelArray (* [0] (* (image.getWidth) (image.getHeight))))
        (setv width (originalImage.getWidth))
        (setv height (originalImage.getHeight))
        (for [i (range 0 height)]
          (originalImageData.getPixels 0 i width originalPixelArray (* i width)))
        (for [index (range halfWidthDelta width)]
          (for [index2 (range halfHeightDelta height)]
            (setv (get newPixelArray (+ index (* index2 width))) (get originalPixelArray (+ (- index halfWidthDelta) (* (- index2 halfHeightDelta) width))))))
        (. (originalImmutableImage.getImage) (getImageData) (setPixels 0 0 (image.getWidth) newPixelArray 0))
        (return image)))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.graphics.opengles.OpenGLUtil import OpenGLUtil
; from org.allbinary.image.opengles.OpenGLESDeviceImageTranslate import OpenGLESDeviceImageTranslate
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
; from org.allbinary.image.opengles.OpenGLESImageExclusionUtil import OpenGLESImageExclusionUtil
; from org.allbinary.image.opengles.OpenGLESImageProperties import OpenGLESImageProperties
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.eclipse.swt.graphics.ImageData import ImageData
; from org.microemu.app.ui.swt.SwtDeviceComponent import SwtDeviceComponent
; from org.microemu.device.swt.PostLoadSwtImmutableImageProcessor import PostLoadSwtImmutableImageProcessor
; from org.microemu.device.swt.PostLoadSwtMutableImageProcessor import PostLoadSwtMutableImageProcessor
; from org.microemu.device.swt.SwtImmutableImage import SwtImmutableImage
; from org.microemu.device.swt.SwtMutableImage import SwtMutableImage
(defn _ImageCopyUtil_instance []
  (return (ImageCopyUtil)))

(lazy_static ImageCopyUtil "instance" _ImageCopyUtil_instance)

