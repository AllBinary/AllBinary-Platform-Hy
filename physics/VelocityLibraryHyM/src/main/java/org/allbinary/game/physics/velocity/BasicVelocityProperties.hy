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
; package org.allbinary.game.physics.velocity
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.physics.velocity.BasicVelocityInterface [BasicVelocityInterface])
(defclass BasicVelocityProperties [BasicVelocityInterface]
  (defn _init_fields [self]
    (import org.allbinary.direction.DirectionUtil [DirectionUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.math.vector.AxisMathVectorUtil [AxisMathVectorUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "velocityXBasicDecimal" (vars self))
      (setv self.velocityXBasicDecimal None))
    (when (not-in "velocityYBasicDecimal" (vars self))
      (setv self.velocityYBasicDecimal None))
    (when (not-in "velocityZBasicDecimal" (vars self))
      (setv self.velocityZBasicDecimal None))
    (setv self.axisMathVectorUtil (AxisMathVectorUtil.getInstance))
    (setv self.directionUtil (DirectionUtil.getInstance))
    None)
  (defn __init__ [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (__class__._init_fields self)
    (setv self.velocityXBasicDecimal (BasicDecimal 0))
    (setv self.velocityYBasicDecimal (BasicDecimal 0))
    (setv self.velocityZBasicDecimal (BasicDecimal 0))
    None)
  (defn zero [self]
    (self.velocityXBasicDecimal.setint 0)
    (self.velocityYBasicDecimal.setint 0)
    (self.velocityZBasicDecimal.setint 0)
    None)
  (defn getVelocityXBasicDecimalP [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (return self.velocityXBasicDecimal))
  (defn getVelocityYBasicDecimalP [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (return self.velocityYBasicDecimal))
  (defn getVelocityZBasicDecimalP [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (return self.velocityZBasicDecimal))
  (defn setVelocityWithBigDecimalAndDirection [self #^ BasicDecimal magnitudeBasicDecimal #^ Direction direction #^ Direction otherDirection]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (import org.allbinary.math.Angle [Angle])
    (setv angle (self.directionUtil.getAngle direction))
    (setv otherAngle (self.directionUtil.getAngle otherDirection))
    (self.setVelocityWithBigDecimal magnitudeBasicDecimal angle otherAngle)
    None)
  (defn setVelocityWithDirection [self #^ long magnitude #^ Direction direction #^ Direction otherDirection]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.math.Angle [Angle])
    (setv angle (self.directionUtil.getAngle direction))
    (setv otherAngle (self.directionUtil.getAngle otherDirection))
    (self.setVelocity magnitude angle otherAngle)
    None)
  (defn addVelocityWithBigDecimalAndDirection [self #^ BasicDecimal magnitudeBasicDecimal #^ Direction direction #^ Direction otherDirection]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (import org.allbinary.math.Angle [Angle])
    (setv angle (self.directionUtil.getAngle direction))
    (setv otherAngle (self.directionUtil.getAngle otherDirection))
    (self.addVelocityWithBigDecimal magnitudeBasicDecimal angle otherAngle)
    None)
  (defn addVelocityWithDirection [self #^ long magnitude #^ Direction direction #^ Direction otherDirection]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.math.Angle [Angle])
    (setv angle (self.directionUtil.getAngle direction))
    (setv otherAngle (self.directionUtil.getAngle otherDirection))
    (self.addVelocity magnitude angle otherAngle)
    None)
  (defn setVelocityWithBigDecimal [self #^ BasicDecimal magnitudeBasicDecimal #^ Angle angle #^ Angle otherAngle]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (import org.allbinary.math.Angle [Angle])
    (setv magnitude (magnitudeBasicDecimal.getUnscaled))
    (self.setVelocity magnitude angle otherAngle)
    None)
  (defn addVelocityWithBigDecimal [self #^ BasicDecimal magnitudeBasicDecimal #^ Angle angle #^ Angle otherAngle]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (import org.allbinary.math.Angle [Angle])
    (setv magnitude (magnitudeBasicDecimal.getUnscaled))
    (self.addVelocity magnitude angle otherAngle)
    None)
  (defn setVelocity [self #^ long magnitude #^ Angle angle #^ Angle otherAngle]
    (import org.allbinary.math.Angle [Angle])
    (self.setVelocityi magnitude (int (angle.getValue)) (int (otherAngle.getValue)))
    None)
  (defn addVelocity [self #^ long magnitude #^ Angle angle #^ Angle otherAngle]
    (import org.allbinary.math.Angle [Angle])
    (self.addVelocityi magnitude (int (angle.getValue)) (int (otherAngle.getValue)))
    None)
  (defn setVelocityi [self #^ long magnitude #^ int angle #^ int otherAngle]
    (setv xVector (java_divide (self.axisMathVectorUtil.calculateX magnitude angle) (self.velocityXBasicDecimal.getScaledFactorValue)))
    (setv yVector (java_divide (self.axisMathVectorUtil.calculateY magnitude angle) (self.velocityYBasicDecimal.getScaledFactorValue)))
    (setv zVector (java_divide (self.axisMathVectorUtil.calculateZ magnitude otherAngle) (self.velocityZBasicDecimal.getScaledFactorValue)))
    (self.velocityXBasicDecimal.setlong xVector)
    (self.velocityYBasicDecimal.setlong yVector)
    (self.velocityZBasicDecimal.setlong zVector)
    None)
  (defn addVelocityi [self #^ long magnitude #^ int angle #^ int otherAngle]
    (setv xVector (java_divide (self.axisMathVectorUtil.calculateX magnitude angle) (self.velocityXBasicDecimal.getScaledFactorValue)))
    (setv yVector (java_divide (self.axisMathVectorUtil.calculateY magnitude angle) (self.velocityYBasicDecimal.getScaledFactorValue)))
    (setv zVector (java_divide (self.axisMathVectorUtil.calculateZ magnitude otherAngle) (self.velocityZBasicDecimal.getScaledFactorValue)))
    (self.velocityXBasicDecimal.addlong xVector)
    (self.velocityYBasicDecimal.addlong yVector)
    (self.velocityZBasicDecimal.addlong zVector)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv positionStrings (PositionStrings.getInstance))
    (setv stringBuffer (StringMaker))
    (setv stringUtil (StringUtil.getInstance))
    (stringBuffer.append "Velocity ")
    (stringBuffer.append positionStrings.X_LABEL)
    (stringBuffer.append (stringUtil.toString self.velocityXBasicDecimal))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append positionStrings.Y_LABEL)
    (stringBuffer.append (stringUtil.toString self.velocityYBasicDecimal))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append positionStrings.Z_LABEL)
    (stringBuffer.append (stringUtil.toString self.velocityZBasicDecimal))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionUtil import DirectionUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
; from org.allbinary.logic.math.vector.AxisMathVectorUtil import AxisMathVectorUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.math.Angle import Angle
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.string.CommonSeps import CommonSeps

