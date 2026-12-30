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
; package org.allbinary.animation.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.image.ImageBaseRotationAnimation [ImageBaseRotationAnimation])
(defclass [java_inherited_overloads] AllBinaryHTMLImageRotationAnimation [ImageBaseRotationAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "imageRotationUtil" None))
    (. (vars self) (setdefault "imageModifierUtil" None))
    (. (vars self) (setdefault "originalImage" None))
    (. (vars self) (setdefault "twoImages" None))
    (. (vars self) (setdefault "canvasSurfaceArray" None))
    (. (vars self) (setdefault "imageToShow" None))
    (. (vars self) (setdefault "bufferedImageIndex" 0))
    (. (vars self) (setdefault "alphaProcessor" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.media.image.ImageModifierUtil [ImageModifierUtil])
    (import org.allbinary.media.image.ImageRotationUtil [ImageRotationUtil])
    (import playn.core.CoreCanvas [CoreCanvas])
    (setv self.imageRotationUtil (ImageRotationUtil.getInstance))
    (setv self.imageModifierUtil (ImageModifierUtil.getInstanceOrCreate))
    (when (not-in "originalImage" (vars self))
      (setv self.originalImage None))
    (setv self.twoImages (* [None] 2))
    (setv self.canvasSurfaceArray (* [None] 2))
    (when (not-in "imageToShow" (vars self))
      (setv self.imageToShow None))
    (when (not-in "bufferedImageIndex" (vars self))
      (setv self.bufferedImageIndex 0))
    (setv self.alphaProcessor (AlphaBaseProcessor.getInstance))
    None)
  (defn __init__ [self #^ Image originalImage #^ Image image #^ AngleInfo angleInfo #^ int totalAngle #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
    (. (super) (__init__ image angleInfo totalAngle animationBehavior))
    (__class__._init_fields self)
    (setv self.originalImage originalImage)
    (setv self.imageToShow image)
    (setv (get self.twoImages 0) image)
    (self.twoImages.__setitem__ 1 (. (ImageCopyUtil.getInstance) (createImage image)))
    (self.canvasSurfaceArray.__setitem__ 0 (self.getCanvasSurface (get self.twoImages 0)))
    (self.canvasSurfaceArray.__setitem__ 1 (self.getCanvasSurface (get self.twoImages 1)))
    None)
  (defn getCanvasSurface [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.playn.PlaynMutableImage [PlaynMutableImage])
    (import playn.core.CoreCanvas [CoreCanvas])
    (import playn.core.ImageImpl [ImageImpl])
    (import playn.core.PlayN [PlayN])
    (import playn.html.HtmlGraphics [HtmlGraphics])
    (import playn.html.HtmlImage [HtmlImage])
    (setv htmlImage image)
    (setv canvasImage (htmlImage.getImage))
    (setv playN (PlayN.getInstance))
    (setv htmlGraphics (playN.graphics))
    (setv canvas (htmlGraphics.get canvasImage))
    (canvas.translate (java_divide (self.originalImage.getWidth) 2) (java_divide (self.originalImage.getHeight) 2))
    (return canvas))
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv changed False)
    (when (or (is (self.getBasicColorP) None) (!= (int (self.getBasicColorP)) (int basicColor)))
      (setv changed True))
    (java_super_call (super) "setBasicColorP" basicColor)
    (when changed
      (self.updateImage))
    None)
  (defn setAlpha [self #^ int alpha]
    (import org.allbinary.animation.image.AlphaProcessor [AlphaProcessor])
    (setv changed False)
    (when (!= self.alphaP alpha)
      (setv changed True))
    (java_super_call (super) "setAlpha" alpha)
    (when changed
      (setv self.alphaProcessor (AlphaProcessor.getInstance))
      (self.updateImage))
    None)
  (defn nextRotation [self]
    (java_super_call (super) "nextRotation")
    (self.updateImage)
    None)
  (defn previousRotation [self]
    (java_super_call (super) "previousRotation")
    (self.updateImage)
    None)
  (defn updateImage [self]
    (import playn.core.CoreCanvas [CoreCanvas])
    (setv canvasSurface (get self.canvasSurfaceArray self.bufferedImageIndex))
    (canvasSurface.save)
    (self.imageRotationUtil.rotateImageCanvasSurfaceClear self.originalImage (get self.twoImages self.bufferedImageIndex) canvasSurface (+ (self.angleInfo.getAngle) 90))
    (self.alphaProcessor.setAlpha self.imageModifierUtil self.originalImage (get self.twoImages self.bufferedImageIndex) self.alphaP)
    (self.imageRotationUtil.drawImage self.originalImage self.imageToShow canvasSurface)
    (canvasSurface.restore)
    (self.swap)
    None)
  (defn setFrame [self #^ int index]
    (java_super_call (super) "setFrame" index)
    (self.updateImage)
    None)
  (defn swap [self]
    (setv self.imageToShow (get self.twoImages self.bufferedImageIndex))
    (if (= self.bufferedImageIndex 0)
      (setv self.bufferedImageIndex 1)
      (setv self.bufferedImageIndex 0))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.drawImage self.imageToShow x y self.anchor)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
; from org.allbinary.media.image.ImageModifierUtil import ImageModifierUtil
; from org.allbinary.media.image.ImageRotationUtil import ImageRotationUtil
; from org.microemu.device.playn.PlaynMutableImage import PlaynMutableImage
; from playn.core.CoreCanvas import CoreCanvas
; from playn.core.ImageImpl import ImageImpl
; from playn.core.PlayN import PlayN
; from playn.html.HtmlGraphics import HtmlGraphics
; from playn.html.HtmlImage import HtmlImage
(import org.allbinary.animation.image.AlphaBaseProcessor [AlphaBaseProcessor])

