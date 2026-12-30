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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(defclass [java_inherited_overloads] ImageArrayAnimation [IndexedAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "imageArray" None))
    (. (vars self) (setdefault "totalFrames" 0))
    (. (vars self) (setdefault "circularIndexUtil" None))
    (. (vars self) (setdefault "anchor" 0))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.imageArray NullImage.NULL_IMAGE_ARRAY)
    (when (not-in "totalFrames" (vars self))
      (setv self.totalFrames 0))
    (setv self.circularIndexUtil CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL)
    (setv self.anchor Anchor.TOP_LEFT)
    None)
  (defn __init__ [self #^ (get list Image) imageArray #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (self.setImageArray imageArray)
    None)
  (defn getAnimationSize [self]
    (return (self.getSize)))
  (defn nextFrame [self]
    (self.circularIndexUtil.next)
    None)
  (defn previousFrame [self]
    (self.circularIndexUtil.previous)
    None)
  (defn setFrame [self #^ int index]
    (self.circularIndexUtil.setIndex index)
    None)
  (defn getFrame [self]
    (return (self.circularIndexUtil.getIndex)))
  (defn getSize [self]
    (return self.totalFrames))
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn getImage [self #^ int index]
    (import javax.microedition.lcdui.Image [Image])
    (return (get self.imageArray index)))
  (defn getImageArray [self]
    (import javax.microedition.lcdui.Image [Image])
    (return self.imageArray))
  (defn setImageArray [self #^ (get list Image) imageArray]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.imageArray imageArray)
    (setv self.totalFrames (len imageArray))
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance self.totalFrames))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.drawImage (get self.imageArray (self.circularIndexUtil.getIndex)) x y self.anchor)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

