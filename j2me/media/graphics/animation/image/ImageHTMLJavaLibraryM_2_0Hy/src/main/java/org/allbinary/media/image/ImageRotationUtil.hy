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
(import math)
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageRotationUtil []
  (setv #^ ImageRotationUtil instance None)
  (defn _init_fields [self]
    (import playn.html.HTMLPlaynUtil [HTMLPlaynUtil])
    (setv self.playnUtil (HTMLPlaynUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ImageRotationUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn rotateImage [self #^ Image originalImage #^ Image image #^ int totalAngle]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynMutableImage [PlaynMutableImage])
    (import playn.core.CoreCanvas [CoreCanvas])
    (import playn.core.ImageImpl [ImageImpl])
    (if (java_predicate image "isMutable")
      (do
        (setv htmlImage image)
        (setv canvasImage (htmlImage.getImage))
        (setv canvas (self.playnUtil.getCanvas canvasImage))
        (canvas.save)
        (canvas.clear)
        (canvas.translate (java_divide (originalImage.getWidth) 2) (java_divide (originalImage.getHeight) 2))
        (setv image2 (self.rotateImageCanvasSurface originalImage image canvas totalAngle))
        (self.drawImage originalImage image canvas)
        (canvas.restore)
        (return image2))
      (return None))
    None)
  (defn rotateImageCanvasSurfaceClear [self #^ Image originalImage #^ Image image #^ CoreCanvas canvasSurface #^ int totalAngle]
    (import javax.microedition.lcdui.Image [Image])
    (import playn.core.CoreCanvas [CoreCanvas])
    (if (java_predicate image "isMutable")
      (do
        (canvasSurface.translate (java_divide (- (originalImage.getWidth)) 2) (java_divide (- (originalImage.getHeight)) 2))
        (canvasSurface.clear)
        (canvasSurface.translate (java_divide (originalImage.getWidth) 2) (java_divide (originalImage.getHeight) 2))
        (return (self.rotateImageCanvasSurface originalImage image canvasSurface totalAngle)))
      (return None))
    None)
  (defn rotateImageCanvasSurface [self #^ Image originalImage #^ Image image #^ CoreCanvas canvasSurface #^ int totalAngle]
    (import javax.microedition.lcdui.Image [Image])
    (import playn.core.CoreCanvas [CoreCanvas])
    (if (java_predicate image "isMutable")
      (do
        (canvasSurface.rotate (math.radians totalAngle))
        (return image))
      (return None))
    None)
  (defn drawImage [self #^ Image originalImage #^ Image image #^ CoreCanvas canvasSurface]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynImmutableImage [PlaynImmutableImage])
    (import org.microemu.device.playn.PlaynMutableImage [PlaynMutableImage])
    (import playn.core.CoreCanvas [CoreCanvas])
    (import playn.core.CoreImage [CoreImage])
    (setv originalPlayNImage None)
    (if (java_predicate originalImage "isMutable")
      (do
        (setv originalHTMLImage originalImage)
        (setv originalPlayNImage (originalHTMLImage.getImage)))
      (do
        (setv originalHTMLImage originalImage)
        (setv originalPlayNImage (originalHTMLImage.getImage))))
    (canvasSurface.draw originalPlayNImage (java_divide (- (originalImage.getWidth)) 2) (java_divide (- (originalImage.getHeight)) 2))
    None)
  (defn createRotatedImage [self #^ Image originalImage #^ int rotationInDegrees]
    (import org.allbinary.media.image.ImageCreationUtil [ImageCreationUtil])
    (import javax.microedition.lcdui.Image [Image])
    (setv image (. (ImageCreationUtil.getInstance) (createImageWH (originalImage.getWidth) (originalImage.getHeight))))
    (setv rotatedImage (self.rotateImage originalImage image rotationInDegrees))
    (when (is rotatedImage None)
      (raise (Exception "Not Mutable")))
    (return rotatedImage)))

; from javax.microedition.lcdui.Image import Image
; from org.microemu.device.playn.PlaynImmutableImage import PlaynImmutableImage
; from org.microemu.device.playn.PlaynMutableImage import PlaynMutableImage
; from playn.core.CoreCanvas import CoreCanvas
; from playn.core.CoreImage import CoreImage
; from playn.core.ImageImpl import ImageImpl
; from playn.html.HTMLPlaynUtil import HTMLPlaynUtil
(defn _ImageRotationUtil_instance []
  (return (ImageRotationUtil)))

(lazy_static ImageRotationUtil "instance" _ImageRotationUtil_instance)

