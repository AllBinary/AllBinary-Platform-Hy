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
(import org.allbinary.animation.image.ImageBaseRotationAnimation [ImageBaseRotationAnimation])
(defclass [java_inherited_overloads] AllBinaryNoFlickerAndroidImageRotationAnimation [ImageBaseRotationAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "imageModifierUtil" None))
    (. (vars self) (setdefault "androidImageUtil" None))
    (. (vars self) (setdefault "matrix" None))
    (. (vars self) (setdefault "halfWidth" 0))
    (. (vars self) (setdefault "halfHeight" 0))
    (. (vars self) (setdefault "increment" 0))
    (. (vars self) (setdefault "originalImage" None))
    (. (vars self) (setdefault "twoImages" None))
    (. (vars self) (setdefault "imageToShow" None))
    (. (vars self) (setdefault "bufferedImageIndex" 0))
    None)
  (defn _init_fields [self]
    (import android.graphics.Matrix [Matrix])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.media.image.AndroidImageUtil [AndroidImageUtil])
    (import org.allbinary.media.image.ImageModifierUtil [ImageModifierUtil])
    (setv self.imageModifierUtil (ImageModifierUtil.getInstanceOrCreate))
    (setv self.androidImageUtil (AndroidImageUtil.getInstance))
    (setv self.matrix (Matrix))
    (when (not-in "halfWidth" (vars self))
      (setv self.halfWidth 0))
    (when (not-in "halfHeight" (vars self))
      (setv self.halfHeight 0))
    (when (not-in "increment" (vars self))
      (setv self.increment 0))
    (when (not-in "originalImage" (vars self))
      (setv self.originalImage None))
    (setv self.twoImages (* [None] 2))
    (when (not-in "imageToShow" (vars self))
      (setv self.imageToShow None))
    (when (not-in "bufferedImageIndex" (vars self))
      (setv self.bufferedImageIndex 0))
    None)
  (defn __init__ [self originalImage image angleInfo totalAngle animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
    (. (super) (__init__ image angleInfo totalAngle animationBehavior))
    (__class__._init_fields self)
    (setv self.originalImage originalImage)
    (setv self.halfWidth (>> (image.getWidth) 1))
    (setv self.halfHeight (>> (image.getHeight) 1))
    (setv self.increment (- (% (+ (int (. (self.angleInfo.getAngleIncrementInfo) (getAngleIncrement))) 32768) 65536) 32768))
    (setv self.imageToShow image)
    (setv (get self.twoImages 0) image)
    (setv (get self.twoImages 1) (. (ImageCopyUtil.getInstance) (createImage image)))
    None)
  (defn setBasicColorP [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv changed False)
    (when (or (is (self.getBasicColorP) None) (!= (int (self.getBasicColorP)) (int basicColor)))
      (self.imageModifierUtil.setColor self.originalImage self.imageToShow 0 basicColor)
      (setv changed True))
    (java_super_call (super) "setBasicColorP" basicColor)
    (when changed
      (self.matrix.setRotate 0.0 (float self.halfWidth) (float self.halfHeight))
      (self.updateImage))
    None)
  (defn changeBasicColor [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (self.setBasicColorP basicColor)
    None)
  (defn setAlpha [self alpha]
    (setv changed False)
    (when (!= self.alphaP alpha)
      (setv changed True))
    (java_super_call (super) "setAlpha" alpha)
    (self.imageModifierUtil.setAlpha self.originalImage self.imageToShow 0 self.alphaP)
    (when changed
      (self.matrix.setRotate 0.0 (float self.halfWidth) (float self.halfHeight))
      (self.updateImage))
    None)
  (defn nextRotation [self]
    (java_super_call (super) "nextRotation")
    (self.matrix.setRotate (float self.increment) (float self.halfWidth) (float self.halfHeight))
    (self.updateImage)
    None)
  (defn previousRotation [self]
    (java_super_call (super) "previousRotation")
    (self.matrix.setRotate (float (- self.increment)) (float self.halfWidth) (float self.halfHeight))
    (self.updateImage)
    None)
  (defn updateImage [self]
    (self.androidImageUtil.rotate (get self.twoImages self.bufferedImageIndex) self.originalImage self.matrix self.imageModifierUtil.paint)
    (self.swap)
    None)
  (defn setFrame [self index]
    (setv currentFrame (self.circularIndexUtil.getIndex))
    (self.circularIndexUtil.setIndex index)
    (setv newFrame (self.circularIndexUtil.getIndex))
    (self.angleInfo.adjustAngle newFrame)
    (self.matrix.setRotate (* (float (- newFrame currentFrame)) (float self.increment)) (float self.halfWidth) (float self.halfHeight))
    (self.updateImage)
    None)
  (defn swap [self]
    (setv self.imageToShow (get self.twoImages self.bufferedImageIndex))
    (if (= self.bufferedImageIndex 0)
      (setv self.bufferedImageIndex 1)
      (setv self.bufferedImageIndex 0))
    None)
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.drawImage self.imageToShow x y self.anchor)
    None))

; from android.graphics.Matrix import Matrix
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.media.image.AndroidImageUtil import AndroidImageUtil
; from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
; from org.allbinary.media.image.ImageModifierUtil import ImageModifierUtil

