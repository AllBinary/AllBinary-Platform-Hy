; Generated Code Do Not Modify
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.RotationAnimation [RotationAnimation])
(defclass [java_inherited_overloads] NullRotationAnimation [RotationAnimation]
  (defn [staticmethod] createTotalAngle [#^ AngleInfo angleInfo #^ int totalAngle #^ AnimationBehavior animationBehavior]
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (return (NullRotationAnimation angleInfo (CircularIndexUtil.createInstance (java_divide totalAngle (. (angleInfo.getAngleIncrementInfo) (getAngleIncrement)))) animationBehavior)))
  (defn [staticmethod] createQuarter [#^ AnimationBehavior animationBehavior]
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (return (NullRotationAnimation (AngleInfo.getInstance (. (AngleFactory.getInstance) QUARTER_TOTAL_ANGLE)) (CircularIndexUtil.createInstance 4) animationBehavior)))
  (defn __init__ [self #^ AngleInfo angleInfo #^ CircularIndexUtil circularIndexUtil #^ AnimationBehavior animationBehavior]
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ angleInfo circularIndexUtil animationBehavior))
    None)
  (defn getAnimationSize [self]
    (return 0)))

; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

