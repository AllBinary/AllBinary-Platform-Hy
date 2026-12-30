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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageModifierUtil []
  (setv #^ ImageModifierUtil instance None)
  (defn _init_fields [self]
    (setv self.imageUtil (ImageUtil.getInstance))
    (setv self.colorArray (* [0] 1))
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
    (setv newBufferedImage (self.imageUtil.getBufferedImage image))
    (setv r basicColor.red)
    (setv g basicColor.green)
    (setv b basicColor.blue)
    (setv width (image.getWidth))
    (setv height (image.getHeight))
    (setv colorModel None)
    (setv dataElements None)
    (setv ax 0)
    (setv rx 0)
    (setv gx 0)
    (setv bx 0)
    (for [index (range 0 width)]
      (for [index2 (range 0 height)]
        (setv colorModel (newBufferedImage.getColorModel))
        (setv dataElements (. (newBufferedImage.getRaster) (getDataElements index index2 None)))
        (setv ax (colorModel.getAlpha dataElements))
        (setv rx (colorModel.getRed dataElements))
        (setv gx (colorModel.getGreen dataElements))
        (setv bx (colorModel.getBlue dataElements))
        (when (or (!= rx 0) (!= gx 0) (!= bx 0))
          (newBufferedImage.setRGB index index2 (| (- (% (+ (<< ax (& 24 31)) 0x80000000) 0x100000000) 0x80000000) (- (% (+ (<< r (& 16 31)) 0x80000000) 0x100000000) 0x80000000) (- (% (+ (<< g (& 8 31)) 0x80000000) 0x100000000) 0x80000000) b)))))
    None)
  (defn changeColor [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ BasicColor basicColor]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv newBufferedImage (self.imageUtil.getBufferedImage image))
    (setv MAX 255.0)
    (setv r (if MAX (/ (float basicColor.red) MAX) (java_fdiv (float basicColor.red) MAX)))
    (setv g (if MAX (/ (float basicColor.green) MAX) (java_fdiv (float basicColor.green) MAX)))
    (setv b (if MAX (/ (float basicColor.blue) MAX) (java_fdiv (float basicColor.blue) MAX)))
    (setv width (image.getWidth))
    (setv height (image.getHeight))
    (setv colorModel None)
    (setv dataElements None)
    (setv ax 0)
    (setv rx 0)
    (setv gx 0)
    (setv bx 0)
    (for [index (range 0 width)]
      (for [index2 (range 0 height)]
        (setv colorModel (newBufferedImage.getColorModel))
        (setv dataElements (. (newBufferedImage.getRaster) (getDataElements index index2 None)))
        (setv ax (colorModel.getAlpha dataElements))
        (setv rx (colorModel.getRed dataElements))
        (setv gx (colorModel.getGreen dataElements))
        (setv bx (colorModel.getBlue dataElements))
        (setv rx (java_d2i (* rx r)))
        (setv gx (java_d2i (* gx g)))
        (setv bx (java_d2i (* bx b)))
        (newBufferedImage.setRGB index index2 (| (- (% (+ (<< ax (& 24 31)) 0x80000000) 0x100000000) 0x80000000) (- (% (+ (<< rx (& 16 31)) 0x80000000) 0x100000000) 0x80000000) (- (% (+ (<< gx (& 8 31)) 0x80000000) 0x100000000) 0x80000000) bx))))
    None)
  (defn setAlpha [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ int alphaInt]
    (import javax.microedition.lcdui.Image [Image])
    (setv alpha (- (% (+ (int alphaInt) 128) 256) 128))
    (setv newBufferedImage (self.imageUtil.getBufferedImage image))
    (setv width (image.getWidth))
    (setv height (image.getHeight))
    (setv raster (newBufferedImage.getAlphaRaster))
    (for [index (range 0 width)]
      (for [index2 (range 0 height)]
        (raster.getPixel index index2 self.colorArray)
        (setv (get self.colorArray 0) (& alpha (get self.colorArray 0)))
        (raster.setPixel index index2 self.colorArray)))
    None)
  (defn getImageArray [self #^ (get list Image) originalImageArray]
    (import org.allbinary.media.image.ImageCreationUtil [ImageCreationUtil])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv newImageArray (* [None] (len originalImageArray)))
      (setv size (len newImageArray))
      (setv originalImage None)
      (for [index (range 0 size)]
        (setv originalImage (get originalImageArray index))
        (setv image (. (ImageCreationUtil.getInstance) (createImageWH (originalImage.getWidth) (originalImage.getHeight))))
        (. (image.getGraphics) (drawImage originalImage 0 0 Anchor.TOP_LEFT))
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

; from java.awt.image.BufferedImage import BufferedImage
; from java.awt.image.ColorModel import ColorModel
; from java.awt.image.WritableRaster import WritableRaster
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.media.image.ImageUtil [ImageUtil])
(defn _ImageModifierUtil_instance []
  (return (ImageModifierUtil)))

(lazy_static ImageModifierUtil "instance" _ImageModifierUtil_instance)

