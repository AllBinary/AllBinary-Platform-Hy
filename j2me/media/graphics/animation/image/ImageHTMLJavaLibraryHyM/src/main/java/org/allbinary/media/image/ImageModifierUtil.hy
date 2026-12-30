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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageModifierUtil []
  (setv #^ ImageModifierUtil instance None)
  (defn [staticmethod] getInstanceOrCreate []
    (return ImageModifierUtil.instance))
  (defn setColor [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ BasicColor basicColor]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn changeColor [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ BasicColor basicColor]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn setAlpha [self #^ Image originalImage #^ Image image #^ int imageIndex #^ int alphaInt]
    (import javax.microedition.lcdui.Image [Image])
    None)
  (defn getImageArray [self #^ (get list Image) originalImageArray]
    (import javax.microedition.lcdui.Image [Image])
    (return originalImageArray))
  (defn handleImage [self #^ (get list Image) imageArray #^ int index #^ Image image]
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

