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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(import org.allbinary.animation.RotationAnimationInterface [RotationAnimationInterface])
(defclass [java_inherited_overloads] RotationAnimation [#* (java_bases IndexedAnimation RotationAnimationInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "frameUtil" None))
    (. (vars self) (setdefault "directionUtil" None))
    (. (vars self) (setdefault "angleInfo" None))
    (. (vars self) (setdefault "circularIndexUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.direction.DirectionUtil [DirectionUtil])
    (import org.allbinary.math.FrameUtil [FrameUtil])
    (setv self.frameUtil (FrameUtil.getInstance))
    (setv self.directionUtil (DirectionUtil.getInstance))
    (when (not-in "angleInfo" (vars self))
      (setv self.angleInfo None))
    (when (not-in "circularIndexUtil" (vars self))
      (setv self.circularIndexUtil None))
    None)
  (defn __init__ [self #^ AngleInfo angleInfo #^ CircularIndexUtil circularIndexUtil #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (setv self.angleInfo angleInfo)
    (setv self.circularIndexUtil circularIndexUtil)
    None)
  (defn nextRotationX [self]
    None)
  (defn previousRotationX [self]
    None)
  (defn nextRotation [self]
    (self.angleInfo.adjustAngle (self.circularIndexUtil.next))
    None)
  (defn previousRotation [self]
    (self.angleInfo.adjustAngle (self.circularIndexUtil.previous))
    None)
  (defn nextRotationZ [self]
    None)
  (defn previousRotationZ [self]
    None)
  (defn setFrame [self #^ int index]
    (self.circularIndexUtil.setIndex index)
    (setv newFrame (self.circularIndexUtil.getIndex))
    (self.angleInfo.adjustAngle newFrame)
    None)
  (defn setFrameByDirection [self #^ Direction direction]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.math.Angle [Angle])
    (setv angle (self.directionUtil.getFrameAngle direction))
    (self.adjustFrameToAngle angle)
    None)
  (defn setFrameToAngle [self #^ Angle angle]
    (import org.allbinary.math.Angle [Angle])
    (self.adjustFrameToAngle angle)
    None)
  (defn adjustFrameToAngle [self #^ Angle angle]
    (import org.allbinary.math.Angle [Angle])
    (self.adjustFrame (angle.getValue))
    None)
  (defn adjustFrame [self #^ int angle]
    (self.setFrame (self.frameUtil.getFrameForAngle angle (int (. (self.angleInfo.getAngleIncrementInfo) (getAngleIncrement)))))
    None)
  (defn getFrame [self]
    (return (self.circularIndexUtil.getIndex)))
  (defn getSize [self]
    (return (self.circularIndexUtil.getSize)))
  (defn getAngleInfoP [self]
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (return self.angleInfo))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append (java_super_call (super) "toString")) (append "circularIndexUtil: ") (append (str self.circularIndexUtil)) (append "angleInfo: ") (append (str self.angleInfo))))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionUtil import DirectionUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.math.Angle import Angle
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.math.FrameUtil import FrameUtil
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

