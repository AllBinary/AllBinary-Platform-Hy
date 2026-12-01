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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageModifierUtil []
  (setv #^ ImageModifierUtil instance None)
  (defn [staticmethod] getInstanceOrCreate []
    (return ImageModifierUtil.instance))
  (defn setColor [self unusedOriginalImage image imageIndex basicColor]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn changeColor [self unusedOriginalImage image imageIndex basicColor]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn setAlpha [self originalImage image imageIndex alphaInt]
    (import javax.microedition.lcdui.Image [Image])
    None)
  (defn getImageArray [self originalImageArray]
    (import javax.microedition.lcdui.Image [Image])
    (return originalImageArray))
  (defn handleImage [self imageArray index image]
    (import javax.microedition.lcdui.Image [Image])
    None)
  (defn reset [self]
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.microemu.device.playn.PlaynMutableImage import PlaynMutableImage
; from playn.core.CanvasImage import CanvasImage
; from playn.core.CanvasSurface import CanvasSurface
(defn _ImageModifierUtil_instance []
  (return (ImageModifierUtil)))

(lazy_static ImageModifierUtil "instance" _ImageModifierUtil_instance)

