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
(defclass ImageScaleUtil []
  (setv #^ ImageScaleUtil instance None)
  (defn _init_fields [self]
    (import playn.html.HTMLPlaynUtil [HTMLPlaynUtil])
    (setv self.playnUtil (HTMLPlaynUtil.getInstance))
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
    (setv scaleX (if scaleDenominatorX (/ scaleNominatorX scaleDenominatorX) (java_fdiv scaleNominatorX scaleDenominatorX)))
    (setv scaleY (if scaleDenominatorY (/ scaleNominatorY scaleDenominatorY) (java_fdiv scaleNominatorY scaleDenominatorY)))
    (return (self.createImage imageCache originalImage scaleX scaleY cached)))
  (defn createImage [self #^ ImageCache imageCache #^ Image originalImage #^ float scaleX #^ float scaleY #^ bool cached]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.ImageCache [ImageCache])
    (return (self.createImageInternal originalImage scaleX scaleY)))
  (defn createImageInternal [self #^ Image originalImage #^ float scaleX #^ float scaleY]
    (import org.allbinary.media.image.ImageCreationUtil [ImageCreationUtil])
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynImmutableImage [PlaynImmutableImage])
    (import org.microemu.device.playn.PlaynMutableImage [PlaynMutableImage])
    (import playn.core.CoreCanvas [CoreCanvas])
    (import playn.core.CoreImage [CoreImage])
    (import playn.core.ImageImpl [ImageImpl])
    (setv image (. (ImageCreationUtil.getInstance) (createImageWH (int (* (originalImage.getWidth) scaleX)) (int (* (originalImage.getHeight) scaleY)))))
    (if (java_predicate image "isMutable")
      (do
        (setv originalPlayNImage None)
        (if (java_predicate originalImage "isMutable")
          (do
            (setv originalHTMLImage originalImage)
            (setv originalPlayNImage (originalHTMLImage.getImage)))
          (do
            (setv originalHTMLImage originalImage)
            (setv originalPlayNImage (originalHTMLImage.getImage))))
        (setv htmlImage image)
        (setv canvasImage (htmlImage.getImage))
        (setv canvas (self.playnUtil.getCanvas canvasImage))
        (canvas.drawScale originalPlayNImage 0.0 0.0 (image.getWidth) (image.getHeight) 0.0 0.0 (originalImage.getWidth) (originalImage.getHeight))
        (return image))
      (raise (Exception "Not Mutable")))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.image.ImageCache import ImageCache
; from org.microemu.device.playn.PlaynImmutableImage import PlaynImmutableImage
; from org.microemu.device.playn.PlaynMutableImage import PlaynMutableImage
; from playn.core.CoreCanvas import CoreCanvas
; from playn.core.CoreImage import CoreImage
; from playn.core.ImageImpl import ImageImpl
; from playn.html.HTMLPlaynUtil import HTMLPlaynUtil
(defn _ImageScaleUtil_instance []
  (return (ImageScaleUtil)))

(lazy_static ImageScaleUtil "instance" _ImageScaleUtil_instance)

