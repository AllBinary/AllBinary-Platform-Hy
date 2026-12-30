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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(import org.allbinary.graphics.color.ColorCompositeInterface [ColorCompositeInterface])
(defclass [java_inherited_overloads] SpriteIndexedAnimation [#* (java_bases IndexedAnimation ColorCompositeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "sprite" None))
    (. (vars self) (setdefault "image" None))
    (. (vars self) (setdefault "basicColorArray" None))
    None)
  (defn _init_fields [self]
    (when (not-in "sprite" (vars self))
      (setv self.sprite None))
    (when (not-in "image" (vars self))
      (setv self.image None))
    (when (not-in "basicColorArray" (vars self))
      (setv self.basicColorArray None))
    None)
  (defn __init__ [self #^ Sprite sprite #^ Image image #^ (get list BasicColor) basicColorArray #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (setv self.sprite sprite)
    (setv self.image image)
    (setv self.basicColorArray basicColorArray)
    (when (and (!= (len self.basicColorArray) 0) (!= (self.getSize) (len self.basicColorArray)))
      (raise (Exception (str (. (StringMaker) (append (. (CommonLabels.getInstance) TOTAL_LABEL)) (appendint (self.getSize)) (append "!=") (appendint (len self.basicColorArray)))))))
    None)
  (defn getAnimationSize [self]
    (return (self.getSize)))
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (for [index (range 0 (len self.basicColorArray))]
      (when (is basicColor (get self.basicColorArray index))
        (self.setFrame index)
        (break)))
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (if (< (len self.basicColorArray) (self.getFrame))
      (return (get self.basicColorArray (self.getFrame)))
      (return (. (BasicColorFactory.getInstance) WHITE)))
    None)
  (defn paintFrame [self #^ Graphics graphics #^ int frame #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.setFrame frame)
    (self.sprite.setPosition x y)
    (self.sprite.paint graphics)
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.sprite.setPosition x y)
    (self.sprite.paint graphics)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.sprite.paint graphics)
    None)
  (defn nextFrame [self]
    (self.sprite.nextFrame)
    None)
  (defn previousFrame [self]
    (self.sprite.prevFrame)
    None)
  (defn getSize [self]
    (return (self.sprite.getRawFrameCount)))
  (defn setFrame [self #^ int frame]
    (self.sprite.setFrame frame)
    None)
  (defn getFrame [self]
    (return (self.sprite.getFrame)))
  (defn isLastFrame [self]
    (if (= (self.sprite.getFrame) (if (and (<= (setx _jw (- (self.getSize) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return True)
      (return False))
    None)
  (defn getLastFrame [self]
    (return (self.getSize)))
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn close [self]
    None)
  (defn finalize [self]
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels

