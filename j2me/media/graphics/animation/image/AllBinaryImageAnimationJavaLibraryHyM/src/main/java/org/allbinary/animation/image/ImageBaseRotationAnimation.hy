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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.RotationAnimation [RotationAnimation])
(defclass [java_inherited_overloads] ImageBaseRotationAnimation [RotationAnimation]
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
  (defn __init__ [self #^ Image image #^ AngleInfo angleInfo #^ int totalAngle #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ angleInfo (CircularIndexUtil.createInstance (java_divide totalAngle (. (angleInfo.getAngleIncrementInfo) (getAngleIncrement)))) animationBehavior))
    (__class__._init_fields self)
    (setv self.image image)
    None)
  (defn getAnimationSize [self]
    (return (self.getSize)))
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
  (defn getWidth [self]
    (return (self.image.getWidth)))
  (defn getHeight [self]
    (return (self.image.getHeight)))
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
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

