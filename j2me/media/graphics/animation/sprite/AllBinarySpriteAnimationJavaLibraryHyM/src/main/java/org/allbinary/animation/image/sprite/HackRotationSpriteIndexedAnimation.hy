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
; package org.allbinary.animation.image.sprite
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.RotationAnimation [RotationAnimation])
(defclass [java_inherited_overloads] HackRotationSpriteIndexedAnimation [RotationAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "sprite" None))
    (. (vars self) (setdefault "image" None))
    None)
  (defn _init_fields [self]
    (when (not-in "sprite" (vars self))
      (setv self.sprite None))
    (when (not-in "image" (vars self))
      (setv self.image None))
    None)
  (defn __init__ [self #^ Sprite sprite #^ Image image #^ AngleInfo angleInfo #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ angleInfo (CircularIndexUtil.createInstance (java_divide 360 (. (angleInfo.getAngleIncrementInfo) (getAngleIncrement)))) animationBehavior))
    (__class__._init_fields self)
    (setv self.sprite sprite)
    (setv self.image image)
    None)
  (defn getAnimationSize [self]
    (return (self.getSize)))
  (defn paintFrame [self #^ Graphics g #^ int frame #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.setFrame frame)
    (self.paintXY g x y)
    None)
  (defn paintXY [self #^ Graphics g #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.sprite.setPosition x y)
    (self.paint g)
    None)
  (defn paint [self #^ Graphics g]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.sprite.paint g)
    None)
  (defn nextRotation [self]
    (self.sprite.nextFrame)
    None)
  (defn previousRotation [self]
    (self.sprite.prevFrame)
    None)
  (defn getSize [self]
    (return (self.sprite.getRawFrameCount)))
  (defn setFrame [self #^ int frame]
    (self.sprite.setFrame frame)
    None)
  (defn getFrame [self]
    (return (self.sprite.getFrame)))
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance))))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

