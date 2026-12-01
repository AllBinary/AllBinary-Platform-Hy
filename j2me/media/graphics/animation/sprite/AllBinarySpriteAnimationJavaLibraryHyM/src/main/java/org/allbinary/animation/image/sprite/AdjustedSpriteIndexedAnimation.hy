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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.animation.image.sprite.SpriteIndexedAnimation [SpriteIndexedAnimation])
(defclass [java_inherited_overloads] AdjustedSpriteIndexedAnimation [SpriteIndexedAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "dx" 0))
    (. (vars self) (setdefault "dy" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "dx" (vars self))
      (setv self.dx 0))
    (when (not-in "dy" (vars self))
      (setv self.dy 0))
    None)
  (defn __init__ [self sprite image basicColorArray dx dy animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ sprite image basicColorArray animationBehavior))
    (__class__._init_fields self)
    (setv self.dx dx)
    (setv self.dy dy)
    None)
  (defn paintFrame [self graphics frame x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.setFrame frame)
    (self.sprite.setPosition (+ x self.dx) (+ y self.dy))
    (java_super_call (super) "paint" graphics)
    None)
  (defn paintXY [self g x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.sprite.setPosition (+ x self.dx) (+ y self.dy))
    (java_super_call (super) "paint" g)
    None)
  (defn paint [self g]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.sprite.setPosition self.dx self.dy)
    (java_super_call (super) "paint" g)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil

