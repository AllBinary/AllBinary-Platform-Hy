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
; package org.allbinary.physics.movement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface [VelocityInterfaceCompositeInterface])
(import org.allbinary.physics.movement.Movement [Movement])
(defclass [java_inherited_overloads] BasicConstantVelocityMovement [#* (java_bases Movement VelocityInterfaceCompositeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "velocityProperties" None))
    (. (vars self) (setdefault "speedBasicDecimal" None))
    (. (vars self) (setdefault "axisMathVectorUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (import org.allbinary.logic.math.vector.AxisMathVectorUtil [AxisMathVectorUtil])
    (when (not-in "velocityProperties" (vars self))
      (setv self.velocityProperties None))
    (setv self.speedBasicDecimal BasicDecimal.ZERO_BIGDECIMAL)
    (setv self.axisMathVectorUtil (AxisMathVectorUtil.getInstance))
    None)
  (defn __init__ [self #^ BasicDecimal basicDecimal #^ BasicVelocityProperties velocityProperties]
    (__class__._java_defaults self)
    (import org.allbinary.game.physics.velocity.BasicVelocityProperties [BasicVelocityProperties])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setSpeedBasicDecimal basicDecimal)
    (setv self.velocityProperties velocityProperties)
    None)
  (defn init [self #^ BasicDecimal speedBasicDecimal #^ int angle #^ int otherAngle]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv self.speedBasicDecimal speedBasicDecimal)
    (setv angleFactory (AngleFactory.getInstance))
    (self.velocityProperties.setVelocityWithBigDecimal speedBasicDecimal (angleFactory.getAt angle) (angleFactory.getAt otherAngle))
    None)
  (defn moveOutsideRadius [self #^ AllBinaryLayer layer #^ long radius #^ int angle #^ int otherAngle]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv scaleFactorValue (self.speedBasicDecimal.getScaledFactorValue))
    (setv xVector (int (java_divide (self.axisMathVectorUtil.calculateX radius angle) scaleFactorValue)))
    (setv yVector (int (java_divide (self.axisMathVectorUtil.calculateY radius angle) scaleFactorValue)))
    (setv zVector (int (java_divide (self.axisMathVectorUtil.calculateZ radius otherAngle) scaleFactorValue)))
    (layer.moveDXYZ xVector yVector zVector)
    None)
  (defn process [self #^ AllBinaryGameLayer layer]
    (import org.allbinary.game.layer.AllBinaryGameLayer [AllBinaryGameLayer])
    (layer.moveDXYZ (. (self.velocityProperties.getVelocityXBasicDecimalP) (getScaled)) (. (self.velocityProperties.getVelocityYBasicDecimalP) (getScaled)) (. (self.velocityProperties.getVelocityZBasicDecimalP) (getScaled)))
    None)
  (defn toString [self]
    (return (str self.velocityProperties)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn stop [self]
    (self.velocityProperties.zero)
    None)
  (defn getVelocityProperties [self]
    (import org.allbinary.game.physics.velocity.BasicVelocityProperties [BasicVelocityProperties])
    (return self.velocityProperties))
  (defn setVelocityProperties [self #^ BasicVelocityProperties velocityProperties]
    (import org.allbinary.game.physics.velocity.BasicVelocityProperties [BasicVelocityProperties])
    (setv self.velocityProperties velocityProperties)
    None)
  (defn setSpeedBasicDecimal [self #^ BasicDecimal speedBasicDecimal]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (setv self.speedBasicDecimal speedBasicDecimal)
    None)
  (defn getSpeedBasicDecimal [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (return self.speedBasicDecimal)))

; from org.allbinary.game.layer.AllBinaryGameLayer import AllBinaryGameLayer
; from org.allbinary.game.physics.velocity.BasicVelocityProperties import BasicVelocityProperties
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
; from org.allbinary.logic.math.vector.AxisMathVectorUtil import AxisMathVectorUtil
; from org.allbinary.math.AngleFactory import AngleFactory

