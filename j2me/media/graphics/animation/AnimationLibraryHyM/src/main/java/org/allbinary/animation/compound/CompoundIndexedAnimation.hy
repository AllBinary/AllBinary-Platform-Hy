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
; package org.allbinary.animation.compound
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(import org.allbinary.animation.compound.CompoundAnimationInterface [CompoundAnimationInterface])
(defclass [java_inherited_overloads] CompoundIndexedAnimation [#* (java_bases IndexedAnimation CompoundAnimationInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "circularIndexUtil" None))
    (. (vars self) (setdefault "animationInterfaceArray" None))
    None)
  (defn _init_fields [self]
    (when (not-in "circularIndexUtil" (vars self))
      (setv self.circularIndexUtil None))
    (when (not-in "animationInterfaceArray" (vars self))
      (setv self.animationInterfaceArray None))
    None)
  (defn __init__ [self #^ (get list Animation) animationInterfaceArray #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (setv self.animationInterfaceArray animationInterfaceArray)
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance (len self.animationInterfaceArray)))
    None)
  (defn setFrame [self #^ int index]
    (setv indexedAnimation (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)))
    (indexedAnimation.setFrame index)
    None)
  (defn getFrame [self]
    (setv indexedAnimation (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)))
    (return (indexedAnimation.getFrame)))
  (defn getSize [self]
    (setv indexedAnimation (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)))
    (return (indexedAnimation.getSize)))
  (defn previousFrame [self]
    (setv indexedAnimation (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)))
    (indexedAnimation.previousFrame)
    None)
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn nextFrame [self]
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (nextFrame))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (paintXY graphics x y))
    None)
  (defn paintThreedXYZ [self #^ Graphics graphics #^ int x #^ int y #^ int z]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (paintThreedXYZ graphics x y z))
    None)
  (defn getCurrentAnimation [self]
    (return (get self.animationInterfaceArray (self.circularIndexUtil.getIndex))))
  (defn nextAnimation [self]
    (setv frame (self.getFrame))
    (self.circularIndexUtil.next)
    (self.setFrame frame)
    None)
  (defn previousAnimation [self]
    (setv frame (self.getFrame))
    (self.circularIndexUtil.previous)
    (self.setFrame frame)
    None)
  (defn setAnimation [self #^ int index]
    (setv frame (self.getFrame))
    (self.circularIndexUtil.setIndex index)
    (self.setFrame frame)
    None)
  (defn getAnimationInterfaceArray [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.animationInterfaceArray))
  (defn setAnimationInterfaceArray [self #^ (get list Animation) animationInterfaceArray]
    (import org.allbinary.animation.Animation [Animation])
    (setv self.animationInterfaceArray animationInterfaceArray)
    None)
  (defn set [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    (setv index (len self.animationInterfaceArray))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (. (get self.animationInterfaceArray index) (set gl)))
    None))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

