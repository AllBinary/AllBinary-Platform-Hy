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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageRotationUtil []
  (setv #^ ImageRotationUtil instance None)
  (defn [staticmethod] getInstance []
    (return ImageRotationUtil.instance))
  (defn __init__ [self]
    None)
  (defn rotateImage [self originalImage image totalAngle]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynMutableImage [PlaynMutableImage])
    (import playn.core.CanvasImage [CanvasImage])
    (import playn.core.CanvasSurface [CanvasSurface])
    (if (java_predicate image "isMutable")
      (do
        (setv htmlImage image)
        (setv canvasImage (htmlImage.getImage))
        (setv canvasSurface (htmlImage.getCanvasSurface canvasImage))
        (canvasSurface.translate (java_divide (originalImage.getWidth) 2) (java_divide (originalImage.getHeight) 2))
        (setv image2 (self.rotateImageCanvasSurface originalImage image canvasSurface totalAngle))
        (self.drawImage originalImage image canvasSurface)
        (return image2))
      (return None))
    None)
  (defn rotateImageCanvasSurfaceClear [self originalImage image canvasSurface totalAngle]
    (import javax.microedition.lcdui.Image [Image])
    (import playn.core.CanvasSurface [CanvasSurface])
    (if (java_predicate image "isMutable")
      (do
        (canvasSurface.translate (java_divide (- (originalImage.getWidth)) 2) (java_divide (- (originalImage.getHeight)) 2))
        (canvasSurface.clear)
        (canvasSurface.translate (java_divide (originalImage.getWidth) 2) (java_divide (originalImage.getHeight) 2))
        (return (self.rotateImageCanvasSurface originalImage image canvasSurface totalAngle)))
      (return None))
    None)
  (defn rotateImageCanvasSurface [self originalImage image canvasSurface totalAngle]
    (import javax.microedition.lcdui.Image [Image])
    (import playn.core.CanvasSurface [CanvasSurface])
    (if (java_predicate image "isMutable")
      (do
        (canvasSurface.rotate (float (math.radians totalAngle)))
        (return image))
      (return None))
    None)
  (defn drawImage [self originalImage image canvasSurface]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynImmutableImage [PlaynImmutableImage])
    (import org.microemu.device.playn.PlaynMutableImage [PlaynMutableImage])
    (import playn.core.CanvasSurface [CanvasSurface])
    (setv originalPlayNImage None)
    (if (java_predicate originalImage "isMutable")
      (do
        (setv originalHTMLImage originalImage)
        (setv originalPlayNImage (originalHTMLImage.getImage)))
      (do
        (setv originalHTMLImage originalImage)
        (setv originalPlayNImage (originalHTMLImage.getImage))))
    (canvasSurface.drawImage originalPlayNImage (java_divide (- (originalImage.getWidth)) 2) (java_divide (- (originalImage.getHeight)) 2))
    None)
  (defn createRotatedImage [self originalImage rotationInDegrees]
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
; from playn.core.CanvasImage import CanvasImage
; from playn.core.CanvasSurface import CanvasSurface
(defn _ImageRotationUtil_instance []
  (return (ImageRotationUtil)))

(lazy_static ImageRotationUtil "instance" _ImageRotationUtil_instance)

