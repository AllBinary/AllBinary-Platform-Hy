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
(import org.allbinary.animation.RotationAnimation [RotationAnimation])
(import org.allbinary.animation.compound.CompoundAnimationInterface [CompoundAnimationInterface])
(defclass [java_inherited_overloads] AutoCompoundRotationAnimation [#* (java_bases RotationAnimation CompoundAnimationInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationInterfaceArray" None))
    None)
  (defn _init_fields [self]
    (when (not-in "animationInterfaceArray" (vars self))
      (setv self.animationInterfaceArray None))
    None)
  (defn __init__ [self #^ (get list RotationAnimation) animationInterfaceArray #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ (AngleInfo.getInstance (. (AngleFactory.getInstance) QUARTER_TOTAL_ANGLE)) (CircularIndexUtil.createInstance 4) animationBehavior))
    (__class__._init_fields self)
    (setv self.animationInterfaceArray animationInterfaceArray)
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance (len self.animationInterfaceArray)))
    None)
  (defn setFrame [self #^ int index]
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (setFrame index))
    None)
  (defn getFrame [self]
    (return (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (getFrame))))
  (defn getAnimationSize [self]
    (return (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (getAnimationSize))))
  (defn getSize [self]
    (return (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (getSize))))
  (defn previousFrame [self]
    (self.circularIndexUtil.previous)
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (previousFrame))
    None)
  (defn nextFrame [self]
    (self.circularIndexUtil.next)
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (nextFrame))
    None)
  (defn previousRotation [self]
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (previousRotation))
    None)
  (defn nextRotation [self]
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (nextRotation))
    None)
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (paintXY graphics x y))
    None)
  (defn paintThreedXYZ [self #^ Graphics graphics #^ int x #^ int y #^ int z]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (paintThreedXYZ graphics x y z))
    None)
  (defn getCurrentAnimation [self]
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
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
  (defn setFrameByDirection [self #^ Direction direction]
    (import org.allbinary.direction.Direction [Direction])
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (setFrameByDirection direction))
    None)
  (defn setFrameToAngle [self #^ Angle angle]
    (import org.allbinary.math.Angle [Angle])
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (setFrameToAngle angle))
    None)
  (defn adjustFrameToAngle [self #^ Angle newAngle]
    (import org.allbinary.math.Angle [Angle])
    (self.adjustFrame (newAngle.getValue))
    None)
  (defn adjustFrame [self #^ int angle]
    (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (adjustFrame angle))
    None)
  (defn getAngleInfoP [self]
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (return (. (get self.animationInterfaceArray (self.circularIndexUtil.getIndex)) (getAngleInfoP))))
  (defn getAnimationInterfaceArray [self]
    (return self.animationInterfaceArray))
  (defn setAnimationInterfaceArray [self #^ (get list RotationAnimation) animationInterfaceArray]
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
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.math.Angle import Angle
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

