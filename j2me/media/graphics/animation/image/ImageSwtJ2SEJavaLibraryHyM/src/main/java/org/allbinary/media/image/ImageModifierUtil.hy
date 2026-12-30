; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(defclass ImageModifierUtil []
  (setv #^ ImageModifierUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.imageCopyUtil (ImageCopyUtil.getInstance))
    (setv self.features (Features.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstanceOrCreate []
    (return ImageModifierUtil.instance))
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn setColor [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ BasicColor basicColor]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.microemu.device.swt.SwtImmutableImage [SwtImmutableImage])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (setv newBufferedImage None)
    (if (java_predicate image "isMutable")
      (do
        (setv swtImage image)
        (setv newBufferedImage (swtImage.getImage)))
      (do
        (setv swtImage image)
        (setv newBufferedImage (swtImage.getImage))))
    (setv r basicColor.red)
    (setv g basicColor.green)
    (setv b basicColor.blue)
    (setv imageData (newBufferedImage.getImageData))
    (when (= imageData.depth 24)
      (setv width imageData.width)
      (setv height imageData.height)
      (setv bytesPerPixel (java_divide imageData.depth Byte.SIZE))
      (setv rx 0)
      (setv gx 0)
      (setv bx 0)
      (setv index3 0)
      (for [index (range 0 width)]
        (for [index2 (range 0 height)]
          (setv index3 (if (and (<= (setx _jw (+ (* index2 imageData.bytesPerLine) (* index bytesPerPixel))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv rx (- (% (+ (<< (& (get imageData.data index3) 0xff) (& 16 31)) 0x80000000) 0x100000000) 0x80000000))
          (setv gx (- (% (+ (<< (& (get imageData.data (+ index3 1)) 0xff) (& 8 31)) 0x80000000) 0x100000000) 0x80000000))
          (setv bx (& (get imageData.data (+ index3 2)) 0xff))
          (when (or (!= rx 0) (!= gx 0) (!= bx 0))
            (setv (get imageData.data index3) (- (% (+ (int r) 128) 256) 128))
            (setv (get imageData.data (+ index3 1)) (- (% (+ (int g) 128) 256) 128))
            (setv (get imageData.data (+ index3 2)) (- (% (+ (int b) 128) 256) 128))))))
    None)
  (defn changeColor [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ BasicColor basicColor]
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.image.opengles.ModifierOpenGLESImageProcessor [ModifierOpenGLESImageProcessor])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.microemu.device.swt.SwtImmutableImage [SwtImmutableImage])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (when (self.features.isFeature (. (OpenGLFeatureFactory.getInstance) OPENGL))
      (when (>= (image.getType) OpenGLESImage.TYPE)
        (setv openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage image))
        (setv openGLESImage.imageProcessor (ModifierOpenGLESImageProcessor.getInstance))
        (setattr openGLESImage.openGLESImageProperties "redf" (basicColor.getRedComponent))
        (setattr openGLESImage.openGLESImageProperties "greenf" (basicColor.getGreenComponent))
        (setattr openGLESImage.openGLESImageProperties "bluef" (basicColor.getBlueComponent))
        (return)))
    (setv newBufferedImage None)
    (if (java_predicate image "isMutable")
      (do
        (setv swtImage image)
        (setv newBufferedImage (swtImage.getImage)))
      (do
        (setv swtImage image)
        (setv newBufferedImage (swtImage.getImage))))
    (setv MAX 255.0)
    (setv r (if MAX (/ (float basicColor.red) MAX) (java_fdiv (float basicColor.red) MAX)))
    (setv g (if MAX (/ (float basicColor.green) MAX) (java_fdiv (float basicColor.green) MAX)))
    (setv b (if MAX (/ (float basicColor.blue) MAX) (java_fdiv (float basicColor.blue) MAX)))
    (setv rx 0)
    (setv gx 0)
    (setv bx 0)
    (setv imageData (newBufferedImage.getImageData))
    (when (= imageData.depth 24)
      (setv size (len imageData.data))
      (for [index (range 0 size 4)]
        (setv rx (- (% (+ (<< (& (get imageData.data index) 0xff) (& 16 31)) 0x80000000) 0x100000000) 0x80000000))
        (setv gx (- (% (+ (<< (& (get imageData.data (+ index 1)) 0xff) (& 8 31)) 0x80000000) 0x100000000) 0x80000000))
        (setv bx (& (get imageData.data (+ index 2)) 0xff))
        (setv rx (java_d2i (* rx r)))
        (setv gx (java_d2i (* gx g)))
        (setv bx (java_d2i (* bx b)))
        (setv (get imageData.data index) (- (% (+ (int rx) 128) 256) 128))
        (setv (get imageData.data (+ index 1)) (- (% (+ (int gx) 128) 256) 128))
        (setv (get imageData.data (+ index 2)) (- (% (+ (int bx) 128) 256) 128))))
    None)
  (defn setAlpha [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ int alphaInt]
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.image.opengles.ModifierOpenGLESImageProcessor [ModifierOpenGLESImageProcessor])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (when (self.features.isFeature (. (OpenGLFeatureFactory.getInstance) OPENGL))
      (when (>= (image.getType) OpenGLESImage.TYPE)
        (setv openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage image))
        (setv openGLESImage.imageProcessor (ModifierOpenGLESImageProcessor.getInstance))
        (setv openGLESImage.openGLESImageProperties.alphaf (/ (float alphaInt) 255.0))
        (return)))
    (self.setAlphaSWT image alphaInt)
    None)
  (defn setAlphaSWT [self #^ Image image #^ int alphaInt]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.swt.SwtImmutableImage [SwtImmutableImage])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (setv alpha (- (% (+ (int alphaInt) 128) 256) 128))
    (setv newBufferedImage None)
    (if (java_predicate image "isMutable")
      (do
        (setv swtImage image)
        (setv newBufferedImage (swtImage.getImage)))
      (do
        (setv swtImage image)
        (setv newBufferedImage (swtImage.getImage))))
    (setv (. (newBufferedImage.getImageData) alpha) alpha)
    None)
  (defn getImageArray [self #^ (get list Image) originalImageArray]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (setv newImageArray (* [None] (len originalImageArray)))
      (setv size (len newImageArray))
      (setv originalImage None)
      (for [index (range 0 size)]
        (setv originalImage (get originalImageArray index))
        (setv image (self.imageCopyUtil.createImage originalImage))
        (setv (get newImageArray index) image))
      (return newImageArray)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE commonStrings.EXCEPTION self "getImageArray" e)
        (return originalImageArray)))
    None)
  (defn handleImage [self #^ (get list Image) imageArray #^ int index #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    None)
  (defn reset [self]
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.image.opengles.ModifierOpenGLESImageProcessor import ModifierOpenGLESImageProcessor
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.eclipse.swt.graphics.ImageData import ImageData
; from org.microemu.device.swt.SwtImmutableImage import SwtImmutableImage
; from org.microemu.device.swt.SwtMutableImage import SwtMutableImage
(import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
(defn _ImageModifierUtil_instance []
  (return (ImageModifierUtil)))

(lazy_static ImageModifierUtil "instance" _ImageModifierUtil_instance)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.lang.Byte [Byte])

