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
  (defn [staticmethod] getInstance []
    (return ImageRotationUtil.instance))
  (defn __init__ [self]
    None)
  (defn createRotatedImage [self #^ Image originalImage #^ int rotationInDegrees]
    (import org.allbinary.media.image.ImageCreationUtil [ImageCreationUtil])
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynImmutableImage [PlaynImmutableImage])
    (import org.microemu.device.playn.PlaynMutableImage [PlaynMutableImage])
    (import playn.core.CanvasImage [CanvasImage])
    (import playn.core.CanvasSurface [CanvasSurface])
    (import playn.core.CoreImage [CoreImage])
    (setv image (. (ImageCreationUtil.getInstance) (getInstance (originalImage.getWidth) (originalImage.getHeight))))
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
        (setv canvasSurface (htmlImage.getCanvasSurface canvasImage))
        (canvasSurface.translate (java_divide (originalPlayNImage.width) 2) (java_divide (originalPlayNImage.height) 2))
        (canvasSurface.rotate (math.radians rotationInDegrees))
        (canvasSurface.drawImage originalPlayNImage (java_divide (- (originalPlayNImage.width)) 2) (java_divide (- (originalPlayNImage.height)) 2))
        (return image))
      (raise (Exception "Not Mutable")))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.microemu.device.playn.PlaynImmutableImage import PlaynImmutableImage
; from org.microemu.device.playn.PlaynMutableImage import PlaynMutableImage
; from playn.core.CanvasImage import CanvasImage
; from playn.core.CanvasSurface import CanvasSurface
; from playn.core.CoreImage import CoreImage
(defn _ImageRotationUtil_instance []
  (return (ImageRotationUtil)))

(lazy_static ImageRotationUtil "instance" _ImageRotationUtil_instance)

