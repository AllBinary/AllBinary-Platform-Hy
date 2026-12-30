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
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import playn.core.Callback [Callback])
(defclass ImageModifierUtil []
  (defclass ImageCopyCallback [Callback]
    (defn _init_fields [self]
      (when (not-in "imageModifierUtil" (vars self))
        (setv self.imageModifierUtil None))
      (when (not-in "imageArray" (vars self))
        (setv self.imageArray None))
      (when (not-in "index" (vars self))
        (setv self.index 0))
      (when (not-in "image" (vars self))
        (setv self.image None))
      (when (not-in "image3" (vars self))
        (setv self.image3 None))
      None)
    (defn __init__ [self #^ ImageModifierUtil imageModifierUtil #^ (get list Image) imageArray #^ int index #^ Image image #^ CoreImage image3]
      (import javax.microedition.lcdui.Image [Image])
      (import playn.core.CoreImage [CoreImage])
      (__class__._init_fields self)
      (setv self.imageModifierUtil imageModifierUtil)
      (setv self.imageArray imageArray)
      (setv self.index index)
      (setv self.image image)
      (setv self.image3 image3)
      None)
    (defn onSuccess [self #^ object resource]
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.microemu.device.ResourceCallbackStrings [ResourceCallbackStrings])
      (setv logUtil (LogUtil.getInstance))
      (setv resourceCallbackStrings self.imageModifierUtil.resourceCallbackStrings)
      (logUtil.putF (+ (if (is-not resourceCallbackStrings.DONE None) resourceCallbackStrings.DONE "null") (if (is-not (setx _js (self.image.getName)) None) _js "null")) self resourceCallbackStrings.HANDLE_IMAGE)
      (self.imageModifierUtil.copy self.imageArray self.index self.image self.image3)
      None)
    (defn onFailure [self #^ BaseException e]
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.logic.string.StringMaker [StringMaker])
      (import org.microemu.device.ResourceCallbackStrings [ResourceCallbackStrings])
      (setv logUtil (LogUtil.getInstance))
      (setv resourceCallbackStrings self.imageModifierUtil.resourceCallbackStrings)
      (logUtil.put (str (. (StringMaker) (append self.imageModifierUtil.commonStrings.EXCEPTION_LABEL) (append resourceCallbackStrings.ERROR) (append (self.image.getName)))) self resourceCallbackStrings.HANDLE_IMAGE e)
      None))
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.microemu.device.ResourceCallbackStrings [ResourceCallbackStrings])
    (import playn.html.HTMLPlaynUtil [HTMLPlaynUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.resourceCallbackStrings (ResourceCallbackStrings.getInstance))
    (setv self.playnUtil (HTMLPlaynUtil.getInstance))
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
    (import playn.core.CoreImage [CoreImage])
    (import playn.core.ImageImpl [ImageImpl])
    (setv htmlImage image)
    (setv canvasImage (htmlImage.getImage))
    (setv originalPlaynImage (originalImage.getImage))
    (setv canvas (self.playnUtil.getCanvas canvasImage))
    (canvas.clear)
    (canvas.setAlpha alpha)
    (canvas.draw originalPlaynImage 0.0 0.0)
    None)
  (defn setAlpha3 [self #^ Image image #^ float alpha]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynImage [PlaynImage])
    (import playn.core.CoreCanvas [CoreCanvas])
    (import playn.core.ImageImpl [ImageImpl])
    (setv alphaF alpha)
    (setv alphaFloat (/ alphaF 255.0))
    (setv htmlImage image)
    (setv canvasImage (htmlImage.getImage))
    (setv canvas (self.playnUtil.getCanvas canvasImage))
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
    (import org.microemu.device.playn.PlaynImage [PlaynImage])
    (import playn.core.CoreImage [CoreImage])
    (setv image3 (image.getImage))
    (if (is-not image3 None)
      (if (or (java_predicate image3 "isReady") (<= (+ (image3.width) (image3.height)) 0) (= (image.getName) self.resourceCallbackStrings.FROM_DATA))
        (self.copy imageArray index image image3)
        (do
          (setv callback (java_new_inner self ImageModifierUtil.ImageCopyCallback self imageArray index image image3))
          (image3.addCallback callback)))
      (self.logUtil.putF (+ (if (is-not self.resourceCallbackStrings.NULL None) self.resourceCallbackStrings.NULL "null") (java_str (java_predicate image "isMutable"))) self self.resourceCallbackStrings.HANDLE_IMAGE))
    None)
  (defn copy [self #^ (get list Image) imageArray #^ int index #^ Image image #^ CoreImage image3]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.Anchor [Anchor])
    (import playn.core.CoreImage [CoreImage])
    (try
      (setv image2 (Image.createImageWH (int (image3.width)) (int (image3.height))))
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
; from playn.core.CoreImage import CoreImage
; from playn.core.ImageImpl import ImageImpl
; from playn.html.HTMLPlaynUtil import HTMLPlaynUtil

