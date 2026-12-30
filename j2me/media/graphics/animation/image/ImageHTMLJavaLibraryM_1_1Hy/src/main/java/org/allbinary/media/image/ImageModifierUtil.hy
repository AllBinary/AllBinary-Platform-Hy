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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass ImageModifierUtil []
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.microemu.device.ResourceCallbackStrings [ResourceCallbackStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.resourceCallbackStrings (ResourceCallbackStrings.getInstance))
    (when (not-in "alphaArray" (vars self))
      (setv self.alphaArray None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstanceOrCreate []
    (return (ImageModifierUtil)))
  (defn setColor [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ BasicColor basicColor]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn changeColor [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ BasicColor basicColor]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn setAlpha [self #^ Image originalImage #^ Image image #^ int imageIndex #^ int alpha]
    (import javax.microedition.lcdui.Image [Image])
    (setv alphaF (float alpha))
    (setv alphaFloat (/ alphaF 255.0))
    (self.setAlphaF originalImage image imageIndex alphaFloat)
    None)
  (defn setAlphaF [self #^ Image originalImage #^ Image image #^ int imageIndex #^ float alpha]
    (import javax.microedition.lcdui.Image [Image])
    (when (get self.alphaArray imageIndex)
      (setv (get self.alphaArray imageIndex) False)
      (self.setAlpha2 originalImage image imageIndex alpha))
    None)
  (defn setAlpha2 [self #^ Image originalImage #^ Image image #^ int imageIndex #^ float alpha]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynImage [PlaynImage])
    (import playn.core.CoreCanvas [CoreCanvas])
    (import playn.core.CanvasImage [CanvasImage])
    (import playn.core.CoreImage [CoreImage])
    (setv htmlImage image)
    (setv canvasImage (htmlImage.getImage))
    (setv originalPlaynImage (originalImage.getImage))
    (setv canvas (canvasImage.canvas))
    (canvas.clear)
    (canvas.setAlpha alpha)
    (canvas.drawImage originalPlaynImage 0 0)
    None)
  (defn setAlpha3 [self #^ Image image #^ float alpha]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynImage [PlaynImage])
    (import playn.core.CoreCanvas [CoreCanvas])
    (import playn.core.CanvasImage [CanvasImage])
    (setv alphaF alpha)
    (setv alphaFloat (/ alphaF 255.0))
    (setv htmlImage image)
    (setv canvasImage (htmlImage.getImage))
    (setv canvas (canvasImage.canvas))
    (canvas.setAlpha alphaFloat)
    None)
  (defn getImageArray [self #^ (get list Image) originalImageArray]
    (import javax.microedition.lcdui.Image [Image])
    (setv size (len originalImageArray))
    (setv self.alphaArray (* [False] size))
    (setv imageArray (* [None] size))
    (for [index (range 0 size)]
      (setv (get imageArray index) (get originalImageArray index))
      (self.handleImage imageArray index (get originalImageArray index)))
    (return imageArray))
  (defn handleImage [self #^ (get list Image) imageArray #^ int index #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.microemu.device.playn.PlaynImage [PlaynImage])
    (import playn.core.util.Callback [Callback])
    (import playn.core.CoreImage [CoreImage])
    (setv image3 (image.getImage))
    (if (is-not image3 None)
      (if (or (java_predicate image3 "isReady") (<= (+ (image3.width) (image3.height)) 0) (= (image.getName) self.resourceCallbackStrings.FROM_DATA))
        (self.copy imageArray index image image3)
        (do
          (setv _java_listener_owner self)
          (defclass _JavaListenerN68450 [Callback]
            (defn onSuccess [self #^ object resource]
              (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
              (setv logUtil (LogUtil.getInstance))
              (logUtil.putF (+ (if (is-not _java_listener_owner.resourceCallbackStrings.DONE None) _java_listener_owner.resourceCallbackStrings.DONE "null") (if (is-not (setx _js (image.getName)) None) _js "null")) self _java_listener_owner.resourceCallbackStrings.HANDLE_IMAGE)
              (. (if (hasattr self "copy") self _java_listener_owner) (copy imageArray index image image3))
              None)
            (defn onFailure [self #^ BaseException e]
              (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
              (import org.allbinary.logic.string.StringMaker [StringMaker])
              (setv logUtil (LogUtil.getInstance))
              (logUtil.putF (str (. (StringMaker) (append _java_listener_owner.commonStrings.EXCEPTION_LABEL) (append _java_listener_owner.resourceCallbackStrings.ERROR) (append (image.getName)))) self _java_listener_owner.resourceCallbackStrings.HANDLE_IMAGE)
              None))
          (setv callback (_JavaListenerN68450))
          (image3.addCallback callback)))
      (self.logUtil.putF (+ (if (is-not self.resourceCallbackStrings.NULL None) self.resourceCallbackStrings.NULL "null") (java_str (java_predicate image "isMutable"))) self self.resourceCallbackStrings.HANDLE_IMAGE))
    None)
  (defn copy [self #^ (get list Image) imageArray #^ int index #^ Image image #^ CoreImage image3]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.Anchor [Anchor])
    (import playn.core.CoreImage [CoreImage])
    (try
      (setv image2 (Image.createImage (image3.width) (image3.height)))
      (setv graphics (image2.getGraphics))
      (graphics.drawImage image 0 0 Anchor.TOP_LEFT)
      (setv (get imageArray index) image2)
      (except [e Exception]
        (self.logUtil.putF (+ (if (is-not self.commonStrings.EXCEPTION_LABEL None) self.commonStrings.EXCEPTION_LABEL "null") (if (is-not self.resourceCallbackStrings.DONE None) self.resourceCallbackStrings.DONE "null")) self self.resourceCallbackStrings.HANDLE_IMAGE)))
    None)
  (defn reset [self]
    (setv size (len self.alphaArray))
    (for [index (range 0 size)]
      (setv (get self.alphaArray index) True))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.microemu.device.playn.PlaynImage import PlaynImage
; from org.microemu.device.ResourceCallbackStrings import ResourceCallbackStrings
; from playn.core.CoreCanvas import CoreCanvas
; from playn.core.CanvasImage import CanvasImage
; from playn.core.util.Callback import Callback
; from playn.core.CoreImage import CoreImage

