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
(defclass [java_inherited_overloads] ImageAnimation [IndexedAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "image" None))
    (. (vars self) (setdefault "anchor" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (when (not-in "image" (vars self))
      (setv self.image None))
    (setv self.anchor Anchor.TOP_LEFT)
    None)
  (defn __init__ [self #^ Image image #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (setv self.image image)
    None)
  (defn getAnimationSize [self]
    (return (self.getSize)))
  (defn nextFrame [self]
    None)
  (defn previousFrame [self]
    None)
  (defn setFrame [self #^ int index]
    None)
  (defn getFrame [self]
    (return 0))
  (defn getSize [self]
    (return 1))
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.drawImage self.image x y self.anchor)
    None)
  (defn getImage [self]
    (import javax.microedition.lcdui.Image [Image])
    (return self.image))
  (defn close [self]
    (import org.allbinary.DisposalUtil [DisposalUtil])
    (. (DisposalUtil.getInstance) (disposeImage self.image))
    None)
  (defn finalize [self]
    (import org.allbinary.DisposalUtil [DisposalUtil])
    (. (DisposalUtil.getInstance) (disposeImage self.image))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.DisposalUtil import DisposalUtil
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil

