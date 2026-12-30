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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageCopyUtil []
  (setv #^ ImageCopyUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.imageCreationUtil (ImageCreationUtil.getInstance))
    (setv self.anchor Anchor.TOP_LEFT)
    (setv self.gameFeatureFactory (GameFeatureFactory.getInstance))
    (setv self.features (Features.getInstance))
    (setv self.NO_COPY "J2ME does not need to copy images after initial loading")
    None)
  (defn [staticmethod] getInstance []
    (return ImageCopyUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn createImageForRotation [self #^ Image originalImage]
    (import javax.microedition.lcdui.Image [Image])
    (return (self.createImage originalImage)))
  (defn createImage [self #^ Image originalImage]
    (import javax.microedition.lcdui.Image [Image])
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.put self.NO_COPY self self.commonStrings.CONSTRUCTOR (Exception))
      (return originalImage))
    (setv image (self.imageCreationUtil.createImageWH (originalImage.getWidth) (originalImage.getHeight)))
    (if (java_predicate image "isMutable")
      (do
        (. (image.getGraphics) (drawImage originalImage 0 0 self.anchor))
        (return image))
      (raise (Exception "Not Mutable")))
    None)
  (defn createImageScale [self #^ Image originalImage #^ float canvasScale #^ bool resize]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    (when (not (self.features.isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
      (self.logUtil.put self.NO_COPY self self.commonStrings.CONSTRUCTOR (Exception))
      (return originalImage))
    (setv newWidth (int (* (originalImage.getWidth) canvasScale)))
    (setv newHeight (int (* (originalImage.getHeight) canvasScale)))
    (when resize
      (when (< newWidth newHeight)
        (setv newWidth newHeight))
      (when (< newHeight newWidth)
        (setv newHeight newWidth)))
    (setv image (self.imageCreationUtil.createImageWH newWidth newHeight))
    (if (java_predicate image "isMutable")
      (do
        (setv halfWidthDelta (java_divide (- newWidth (originalImage.getWidth)) 2))
        (setv halfHeightDelta (java_divide (- newHeight (originalImage.getHeight)) 2))
        (setv graphics (image.getGraphics))
        (graphics.drawImage originalImage halfWidthDelta halfHeightDelta self.anchor)
        (return image))
      (raise (Exception "Not Mutable")))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.media.image.ImageCreationUtil [ImageCreationUtil])
(defn _ImageCopyUtil_instance []
  (return (ImageCopyUtil)))

(lazy_static ImageCopyUtil "instance" _ImageCopyUtil_instance)

