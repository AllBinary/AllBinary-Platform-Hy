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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.image.ImageBaseRotationAnimation [ImageBaseRotationAnimation])
(defclass [java_inherited_overloads] AllBinaryJ2SEImageRotationAnimation [ImageBaseRotationAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "imageRotationUtil" None))
    (. (vars self) (setdefault "imageModifierUtil" None))
    (. (vars self) (setdefault "realOriginalImage" None))
    (. (vars self) (setdefault "originalImageArray" None))
    (. (vars self) (setdefault "twoImages" None))
    (. (vars self) (setdefault "imageToShow" None))
    (. (vars self) (setdefault "bufferedImageIndex" 0))
    (. (vars self) (setdefault "lastScaleX" 0.0))
    (. (vars self) (setdefault "lastScaleY" 0.0))
    (. (vars self) (setdefault "scaleX" 0.0))
    (. (vars self) (setdefault "scaleY" 0.0))
    (. (vars self) (setdefault "maxScaleX" 0.0))
    (. (vars self) (setdefault "maxScaleY" 0.0))
    (. (vars self) (setdefault "alphaProcessor" None))
    (. (vars self) (setdefault "setColorProcessor" None))
    (. (vars self) (setdefault "changeColorProcessor" None))
    (. (vars self) (setdefault "scaleProcessor" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.media.image.ImageModifierUtil [ImageModifierUtil])
    (import org.allbinary.media.image.ImageRotationUtil [ImageRotationUtil])
    (setv self.imageRotationUtil (ImageRotationUtil.getInstance))
    (setv self.imageModifierUtil (ImageModifierUtil.getInstanceOrCreate))
    (when (not-in "realOriginalImage" (vars self))
      (setv self.realOriginalImage None))
    (setv self.originalImageArray (* [None] 1))
    (setv self.twoImages (* [None] 2))
    (when (not-in "imageToShow" (vars self))
      (setv self.imageToShow None))
    (when (not-in "bufferedImageIndex" (vars self))
      (setv self.bufferedImageIndex 0))
    (setv self.lastScaleX 1.0)
    (setv self.lastScaleY 1.0)
    (setv self.scaleX 1.0)
    (setv self.scaleY 1.0)
    (when (not-in "maxScaleX" (vars self))
      (setv self.maxScaleX 0.0))
    (when (not-in "maxScaleY" (vars self))
      (setv self.maxScaleY 0.0))
    (setv self.alphaProcessor (ModifierBaseProcessor.getInstance))
    (setv self.setColorProcessor (ModifierBaseProcessor.getInstance))
    (setv self.changeColorProcessor (ModifierBaseProcessor.getInstance))
    (setv self.scaleProcessor (ScaleProcessor.getInstance))
    None)
  (defn __init__ [self #^ Image originalImage #^ Image image #^ AngleInfo angleInfo #^ int totalAngle #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
    (. (super) (__init__ image angleInfo totalAngle animationBehavior))
    (__class__._init_fields self)
    (setv self.realOriginalImage originalImage)
    (setv (get self.originalImageArray 0) originalImage)
    (setv self.imageToShow image)
    (setv (get self.twoImages 0) image)
    (self.twoImages.__setitem__ 1 (. (ImageCopyUtil.getInstance) (createImageForRotation image)))
    None)
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.animation.image.SetColorProcessor [SetColorProcessor])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv changed False)
    (when (or (is (self.getBasicColorP) None) (!= (int (self.getBasicColorP)) (int basicColor)))
      (setv changed True))
    (java_super_call (super) "setBasicColorP" basicColor)
    (when changed
      (setv self.setColorProcessor (SetColorProcessor.getInstance))
      (self.updateImage))
    None)
  (defn changeBasicColor [self #^ BasicColor basicColor]
    (import org.allbinary.animation.image.ChangeColorProcessor [ChangeColorProcessor])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv changed False)
    (when (or (is (self.getChangeBasicColor) None) (!= (int (self.getChangeBasicColor)) (int basicColor)))
      (setv changed True))
    (java_super_call (super) "changeBasicColor" basicColor)
    (when changed
      (setv self.changeColorProcessor (ChangeColorProcessor.getInstance))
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
  (defn setScale [self #^ float scaleX #^ float scaleY]
    (setv self.scaleX scaleX)
    (setv self.scaleY scaleY)
    (when (or (!= self.scaleX self.lastScaleX) (!= self.scaleY self.lastScaleY))
      (self.scaleProcessor.update self.realOriginalImage self.originalImageArray self.twoImages self.bufferedImageIndex self.scaleX self.scaleY self.maxScaleX self.maxScaleY)
      (self.updateImage))
    (setv self.lastScaleX self.scaleX)
    (setv self.lastScaleY self.scaleY)
    None)
  (defn setMaxScale [self #^ float maxScaleX #^ float maxScaleY]
    (setv self.maxScaleX maxScaleX)
    (setv self.maxScaleY maxScaleY)
    (self.scaleProcessor.update self.realOriginalImage self.originalImageArray self.twoImages self.bufferedImageIndex self.scaleX self.scaleY self.maxScaleX self.maxScaleY)
    (self.updateImage)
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
    (import javax.microedition.lcdui.NullImage [NullImage])
    (self.imageRotationUtil.rotateImage (get self.originalImageArray 0) (get self.twoImages self.bufferedImageIndex) (+ (self.angleInfo.getAngle) 90))
    (self.alphaProcessor.updateAlpha self.imageModifierUtil NullImage.NULL_IMAGE (get self.twoImages self.bufferedImageIndex) 0 self.alphaP)
    (self.setColorProcessor.updateColor self.imageModifierUtil NullImage.NULL_IMAGE (get self.twoImages self.bufferedImageIndex) 0 self.basicColor)
    (self.changeColorProcessor.updateColor self.imageModifierUtil NullImage.NULL_IMAGE (get self.twoImages self.bufferedImageIndex) 0 self.changeBasicColorP)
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
    None)
  (defn close [self]
    (import org.allbinary.DisposalUtil [DisposalUtil])
    (java_super_call (super) "close")
    (setv disposalUtil (DisposalUtil.getInstance))
    (setv size2 (len self.twoImages))
    (for [index (range 0 size2)]
      (disposalUtil.disposeImage (get self.twoImages index)))
    (setv size (len self.originalImageArray))
    (for [index (range 0 size)]
      (disposalUtil.disposeImage (get self.originalImageArray index)))
    (disposalUtil.disposeImage self.realOriginalImage)
    (disposalUtil.disposeImage self.imageToShow)
    None)
  (defn finalize [self]
    (import org.allbinary.DisposalUtil [DisposalUtil])
    (java_super_call (super) "finalize")
    (setv disposalUtil (DisposalUtil.getInstance))
    (setv size2 (len self.twoImages))
    (for [index (range 0 size2)]
      (disposalUtil.disposeImage (get self.twoImages index)))
    (setv size (len self.originalImageArray))
    (for [index (range 0 size)]
      (disposalUtil.disposeImage (get self.originalImageArray index)))
    (disposalUtil.disposeImage self.realOriginalImage)
    (disposalUtil.disposeImage self.imageToShow)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.DisposalUtil import DisposalUtil
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
; from org.allbinary.media.image.ImageModifierUtil import ImageModifierUtil
; from org.allbinary.media.image.ImageRotationUtil import ImageRotationUtil
(import org.allbinary.animation.image.ModifierBaseProcessor [ModifierBaseProcessor])
(import org.allbinary.animation.image.ScaleProcessor [ScaleProcessor])

