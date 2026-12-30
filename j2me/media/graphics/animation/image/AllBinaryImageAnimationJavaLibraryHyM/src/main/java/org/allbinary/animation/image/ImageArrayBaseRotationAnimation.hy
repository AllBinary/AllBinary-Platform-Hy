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
(import org.allbinary.animation.RotationAnimation [RotationAnimation])
(defclass [java_inherited_overloads] ImageArrayBaseRotationAnimation [RotationAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "imageModifierUtil" None))
    (. (vars self) (setdefault "originalImageArray" None))
    (. (vars self) (setdefault "imageArray" None))
    (. (vars self) (setdefault "currentImage" None))
    (. (vars self) (setdefault "totalFrames" 0))
    (. (vars self) (setdefault "anchor" 0))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.media.image.ImageModifierUtil [ImageModifierUtil])
    (setv self.imageModifierUtil (ImageModifierUtil.getInstanceOrCreate))
    (when (not-in "originalImageArray" (vars self))
      (setv self.originalImageArray None))
    (setv self.imageArray NullImage.NULL_IMAGE_ARRAY)
    (when (not-in "currentImage" (vars self))
      (setv self.currentImage None))
    (when (not-in "totalFrames" (vars self))
      (setv self.totalFrames 0))
    (setv self.anchor Anchor.TOP_LEFT)
    None)
  (defn __init__ [self #^ (get list Image) originalImageArray #^ AngleInfo angleInfo #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ angleInfo (CircularIndexUtil.createInstance (java_divide 360 (. (angleInfo.getAngleIncrementInfo) (getAngleIncrement)))) animationBehavior))
    (__class__._init_fields self)
    (setv self.originalImageArray originalImageArray)
    (self.setImageArray (self.imageModifierUtil.getImageArray originalImageArray))
    (setv self.currentImage (get self.imageArray (self.circularIndexUtil.getIndex)))
    None)
  (defn getAnimationSize [self]
    (return (self.getSize)))
  (defn setAlpha [self #^ int alpha]
    (when (!= self.alphaP alpha)
      (java_super_call (super) "setAlpha" alpha)
      (self.imageModifierUtil.reset)
      (setv index (self.circularIndexUtil.getIndex))
      (self.imageModifierUtil.setAlpha (get self.originalImageArray index) (get self.imageArray index) index self.alphaP))
    None)
  (defn nextRotation [self]
    (java_super_call (super) "nextRotation")
    (setv index (self.circularIndexUtil.getIndex))
    (self.imageModifierUtil.setAlpha (get self.originalImageArray index) (get self.imageArray index) index self.alphaP)
    (setv self.currentImage (get self.imageArray index))
    None)
  (defn previousRotation [self]
    (java_super_call (super) "previousRotation")
    (setv index (self.circularIndexUtil.getIndex))
    (self.imageModifierUtil.setAlpha (get self.originalImageArray index) (get self.imageArray index) index self.alphaP)
    (setv self.currentImage (get self.imageArray index))
    None)
  (defn setFrame [self #^ int index2]
    (java_super_call (super) "setFrame" index2)
    (setv index (self.circularIndexUtil.getIndex))
    (self.imageModifierUtil.setAlpha (get self.originalImageArray index) (get self.imageArray index) index self.alphaP)
    (setv self.currentImage (get self.imageArray index))
    None)
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn setImageArray [self #^ (get list Image) imageArray]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.imageArray imageArray)
    (setv self.totalFrames (len imageArray))
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance self.totalFrames))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.drawImage self.currentImage x y self.anchor)
    None)
  (defn close [self]
    (import org.allbinary.DisposalUtil [DisposalUtil])
    (setv disposalUtil (DisposalUtil.getInstance))
    (setv size2 (len self.imageArray))
    (for [index (range 0 size2)]
      (disposalUtil.disposeImage (get self.imageArray index)))
    (setv size (len self.originalImageArray))
    (for [index (range 0 size)]
      (disposalUtil.disposeImage (get self.originalImageArray index)))
    (disposalUtil.disposeImage self.currentImage)
    None)
  (defn finalize [self]
    (import org.allbinary.DisposalUtil [DisposalUtil])
    (setv disposalUtil (DisposalUtil.getInstance))
    (setv size2 (len self.imageArray))
    (for [index (range 0 size2)]
      (disposalUtil.disposeImage (get self.imageArray index)))
    (setv size (len self.originalImageArray))
    (for [index (range 0 size)]
      (disposalUtil.disposeImage (get self.originalImageArray index)))
    (disposalUtil.disposeImage self.currentImage)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.DisposalUtil import DisposalUtil
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.media.image.ImageModifierUtil import ImageModifierUtil
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

