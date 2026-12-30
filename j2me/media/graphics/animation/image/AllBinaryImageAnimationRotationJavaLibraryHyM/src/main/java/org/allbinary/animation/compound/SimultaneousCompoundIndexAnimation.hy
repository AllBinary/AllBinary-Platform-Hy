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
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(defclass [java_inherited_overloads] SimultaneousCompoundIndexAnimation [IndexedAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationInterfaceArray" None))
    None)
  (defn _init_fields [self]
    (when (not-in "animationInterfaceArray" (vars self))
      (setv self.animationInterfaceArray None))
    None)
  (defn __init__ [self #^ (get list IndexedAnimation) animationInterfaceArray #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (setv self.animationInterfaceArray animationInterfaceArray)
    None)
  (defn setFrame [self #^ int frameIndex]
    (setv index (len self.animationInterfaceArray))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (. (get self.animationInterfaceArray index) (setFrame frameIndex)))
    None)
  (defn getFrame [self]
    (return (. (get self.animationInterfaceArray 0) (getFrame))))
  (defn getAnimationSize [self]
    (return (. (get self.animationInterfaceArray 0) (getAnimationSize))))
  (defn getSize [self]
    (return (. (get self.animationInterfaceArray 0) (getSize))))
  (defn previousFrame [self]
    (setv index (len self.animationInterfaceArray))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (. (get self.animationInterfaceArray index) (previousFrame)))
    None)
  (defn nextFrame [self]
    (setv index (len self.animationInterfaceArray))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (. (get self.animationInterfaceArray index) (nextFrame)))
    None)
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv index (len self.animationInterfaceArray))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (. (get self.animationInterfaceArray index) (paintXY graphics x y)))
    None)
  (defn paintThreedXYZ [self #^ Graphics graphics #^ int x #^ int y #^ int z]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv index (len self.animationInterfaceArray))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (. (get self.animationInterfaceArray index) (paintThreedXYZ graphics x y z)))
    None)
  (defn set [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    (setv index (len self.animationInterfaceArray))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (. (get self.animationInterfaceArray index) (set gl)))
    None)
  (defn getAnimationInterfaceArray [self]
    (return self.animationInterfaceArray))
  (defn setAnimationInterfaceArray [self #^ (get list IndexedAnimation) animationInterfaceArray]
    (setv self.animationInterfaceArray animationInterfaceArray)
    None))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil

