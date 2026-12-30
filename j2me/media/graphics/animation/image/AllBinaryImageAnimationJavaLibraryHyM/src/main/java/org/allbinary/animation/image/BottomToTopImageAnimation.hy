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
(import org.allbinary.animation.image.ImageSegmentAnimation [ImageSegmentAnimation])
(defclass [java_inherited_overloads] BottomToTopImageAnimation [ImageSegmentAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "startHeight" 0))
    (. (vars self) (setdefault "currentHeight" 0))
    (. (vars self) (setdefault "anchor_pBottomToTopImageAnimation" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (when (not-in "startHeight" (vars self))
      (setv self.startHeight 0))
    (when (not-in "currentHeight" (vars self))
      (setv self.currentHeight 0))
    (setv self.anchor_pBottomToTopImageAnimation Anchor.TOP_LEFT)
    None)
  (defn __init__ [self #^ Image image #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (. (super) (__init__ image (PrimitiveIntUtil.getArrayInstance) animationBehavior))
    (__class__._init_fields self)
    (self.setFrame (- (self.getSize) 1))
    None)
  (defn nextFrame [self]
    (java_super_call (super) "previousFrame")
    (self.update)
    None)
  (defn previousFrame [self]
    (java_super_call (super) "nextFrame")
    (self.update)
    None)
  (defn setFrame [self #^ int index]
    (java_super_call (super) "setFrame" index)
    (self.update)
    None)
  (defn update [self]
    (setv self.startHeight (java_divide (* (self.getDrawHeight) (self.getFrame)) (self.getSize)))
    (setv self.currentHeight (- (self.getDrawHeight) self.startHeight))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (graphics.drawRegion (self.getImage) (self.getStartX) self.startHeight (self.getDrawWidth) self.currentHeight Sprite.TRANS_NONE x (if (and (<= (setx _jw (+ y self.startHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.anchor_pBottomToTopImageAnimation)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil

