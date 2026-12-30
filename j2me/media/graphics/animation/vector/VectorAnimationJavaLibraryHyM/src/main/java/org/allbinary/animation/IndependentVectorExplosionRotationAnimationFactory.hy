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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(defclass IndependentVectorExplosionRotationAnimationFactory [ProceduralAnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.framePoints (. (NullUtil.getInstance) NULL_INT_ARRAY_ARRAY_ARRAY))
    (when (not-in "vectorInfo" (vars self))
      (setv self.vectorInfo None))
    (when (not-in "basicColor" (vars self))
      (setv self.basicColor None))
    (when (not-in "vectorAnimationFactoryInterface" (vars self))
      (setv self.vectorAnimationFactoryInterface None))
    (setv self.vectorExplosionGenerator (VectorExplosionGenerator.getInstance))
    None)
  (defn __init__ [self #^ VectorInfo vectorInfo #^ BasicColor basicColor #^ VectorAnimationFactoryInterface vectorAnimationFactoryInterface]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.vector.VectorInfo [VectorInfo])
    (__class__._init_fields self)
    (setv self.vectorInfo vectorInfo)
    (setv self.basicColor basicColor)
    (setv self.vectorAnimationFactoryInterface vectorAnimationFactoryInterface)
    (self.init)
    None)
  (defn init [self]
    (import org.allbinary.animation.VectorRotationGenerator [VectorRotationGenerator])
    (setv self.framePoints (. (VectorRotationGenerator.getInstance) (getInstance self.vectorInfo)))
    None)
  (defn getInstanceAnimation [self #^ Animation animationInterface]
    (setv frame 0)
    (when (is-not animationInterface None)
      (setv rotationAnimationInterface animationInterface)
      (setv frame (rotationAnimationInterface.getFrame)))
    (setv points (self.vectorExplosionGenerator.getInstance (get self.framePoints frame) 6 self.vectorExplosionGenerator.ROTATION))
    (return (self.vectorAnimationFactoryInterface.getInstance points self.basicColor))))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.vector.VectorInfo import VectorInfo
(import org.allbinary.animation.VectorExplosionGenerator [VectorExplosionGenerator])

