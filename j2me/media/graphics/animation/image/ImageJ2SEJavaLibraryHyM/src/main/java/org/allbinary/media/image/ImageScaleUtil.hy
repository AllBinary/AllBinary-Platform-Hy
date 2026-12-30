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
(defclass ImageScaleUtil []
  (setv #^ ImageScaleUtil instance None)
  (defn _init_fields [self]
    (setv self.imageUtil (ImageUtil.getInstance))
    (setv self.imageJ2SEUtil (ImageJ2SEUtil.getInstance))
    (setv self.imageCreationUtil (ImageCreationUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ImageScaleUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn createImage2 [self #^ ImageCache imageCache #^ Image originalImage #^ float scaleNominatorX #^ float scaleDenominatorX #^ float scaleNominatorY #^ float scaleDenominatorY #^ bool cached]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.ImageCache [ImageCache])
    (return (self.createImage3 imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached True)))
  (defn createImage3 [self #^ ImageCache imageCache #^ Image originalImage #^ float scaleNominatorX #^ float scaleDenominatorX #^ float scaleNominatorY #^ float scaleDenominatorY #^ bool cached #^ bool mutable]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.ImageCache [ImageCache])
    (setv width (originalImage.getWidth))
    (setv height (originalImage.getHeight))
    (setv scaleX (if scaleDenominatorX (/ scaleNominatorX scaleDenominatorX) (java_fdiv scaleNominatorX scaleDenominatorX)))
    (setv scaleY (if scaleDenominatorY (/ scaleNominatorY scaleDenominatorY) (java_fdiv scaleNominatorY scaleDenominatorY)))
    (setv image None)
    (if cached
      (setv image (imageCache.get (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))) (java_d2i (* (float width) scaleX)) (java_d2i (* (float height) scaleY))))
      (setv image (imageCache.get "createImage" (java_d2i (* (float width) scaleX)) (java_d2i (* (float height) scaleY)))))
    (self.scale originalImage image scaleX scaleY True)
    (return image))
  (defn scale2 [self #^ Image originalImage #^ (get list Image) originalImageArray #^ (get list Image) ximageToShowArray #^ int unused #^ float scaleX #^ float scaleY #^ float maxScaleX #^ float maxScaleY]
    (import javax.microedition.lcdui.Image [Image])
    (when (or (> (* maxScaleX (originalImage.getWidth)) (. (get originalImageArray 0) (getWidth))) (> (* maxScaleY (originalImage.getHeight)) (. (get originalImageArray 0) (getHeight))))
      (setv (get originalImageArray 0) (self.imageCreationUtil.createImage (originalImage.getWidth) (originalImage.getHeight) maxScaleX maxScaleY)))
    (self.scale originalImage (get originalImageArray 0) scaleX scaleY False)
    None)
  (defn scale [self #^ Image originalImage #^ Image newMaxSizeImage #^ float scaleX #^ float scaleY #^ bool clear]
    (import javax.microedition.lcdui.Image [Image])
    (setv bufferedImage (self.imageUtil.getBufferedImage originalImage))
    (setv newBufferedImage (self.imageUtil.getBufferedImage newMaxSizeImage))
    (setv at (AffineTransform.getScaleInstance scaleX scaleY))
    (setv g (newBufferedImage.createGraphics))
    (when clear
      (g.setBackground self.imageJ2SEUtil.TRANSPARENT_COLOR)
      (g.clearRect 0 0 (newBufferedImage.getWidth) (newBufferedImage.getHeight)))
    (g.drawRenderedImage bufferedImage at)
    (g.dispose)
    None))

; from java.awt.Graphics2D import Graphics2D
; from java.awt.geom.AffineTransform import AffineTransform
; from java.awt.image.BufferedImage import BufferedImage
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.image.ImageCache import ImageCache
(import org.allbinary.media.image.ImageUtil [ImageUtil])
(import org.allbinary.media.image.ImageJ2SEUtil [ImageJ2SEUtil])
(import org.allbinary.media.image.ImageCreationUtil [ImageCreationUtil])
(defn _ImageScaleUtil_instance []
  (return (ImageScaleUtil)))

(lazy_static ImageScaleUtil "instance" _ImageScaleUtil_instance)

