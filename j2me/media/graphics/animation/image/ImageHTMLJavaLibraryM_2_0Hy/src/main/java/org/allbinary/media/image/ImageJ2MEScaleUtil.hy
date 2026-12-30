;
; AllBinary Open License Version 1
; Copyright (c) 2023 AllBinary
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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageJ2MEScaleUtil []
  (setv #^ ImageJ2MEScaleUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ImageJ2MEScaleUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn scaleArray [self #^ (get list Image) images #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (setv scaledImages (* [None] (len images)))
    (setv index (len images))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv (get scaledImages index) (self.scale (get images index) width height)))
    (return scaledImages))
  (defn scale [self #^ Image image #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynImmutableImage [PlaynImmutableImage])
    (import org.microemu.device.playn.PlaynMutableImage [PlaynMutableImage])
    (import playn.core.CoreCanvas [CoreCanvas])
    (import playn.core.CoreImage [CoreImage])
    (import playn.core.ImageImpl [ImageImpl])
    (import playn.core.PlayN [PlayN])
    (import playn.html.HtmlGraphics [HtmlGraphics])
    (import playn.html.HtmlImage [HtmlImage])
    (setv originalPlayNImage None)
    (if (java_predicate image "isMutable")
      (do
        (setv originalHTMLImage image)
        (setv originalPlayNImage (originalHTMLImage.getImage)))
      (do
        (setv originalHTMLImage image)
        (setv originalPlayNImage (originalHTMLImage.getImage))))
    (setv scaledImage (Image.createImageWH width height))
    (setv htmlImage scaledImage)
    (setv scaledPlayNImage (htmlImage.getImage))
    (setv canvas (. (PlayN.getInstance) (graphics) (get scaledPlayNImage)))
    (canvas.drawScale originalPlayNImage 0.0 0.0 (scaledImage.getWidth) (scaledImage.getHeight) 0.0 0.0 (image.getWidth) (image.getHeight))
    (return scaledImage)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.microemu.device.playn.PlaynImmutableImage import PlaynImmutableImage
; from org.microemu.device.playn.PlaynMutableImage import PlaynMutableImage
; from playn.core.CoreCanvas import CoreCanvas
; from playn.core.CoreImage import CoreImage
; from playn.core.ImageImpl import ImageImpl
; from playn.core.PlayN import PlayN
; from playn.html.HtmlGraphics import HtmlGraphics
; from playn.html.HtmlImage import HtmlImage
(defn _ImageJ2MEScaleUtil_instance []
  (return (ImageJ2MEScaleUtil)))

(lazy_static ImageJ2MEScaleUtil "instance" _ImageJ2MEScaleUtil_instance)

