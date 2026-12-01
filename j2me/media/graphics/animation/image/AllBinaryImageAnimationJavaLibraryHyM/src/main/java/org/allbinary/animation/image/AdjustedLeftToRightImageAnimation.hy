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
(import org.allbinary.animation.image.LeftToRightImageAnimation [LeftToRightImageAnimation])
(defclass [java_inherited_overloads] AdjustedLeftToRightImageAnimation [LeftToRightImageAnimation]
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
  (defn __init__ [self image sequenceArray dx dy animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ image sequenceArray animationBehavior))
    (__class__._init_fields self)
    (self.init dx dy)
    None)
  (defn init [self dx dy]
    (setv self.dx dx)
    (setv self.dy dy)
    None)
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintXY" graphics (+ x self.dx) (+ y self.dy))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior

