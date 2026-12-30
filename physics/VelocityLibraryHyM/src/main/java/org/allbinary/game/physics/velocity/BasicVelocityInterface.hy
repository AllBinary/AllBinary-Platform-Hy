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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass BasicVelocityInterface []
  (defn getVelocityXBasicDecimalP [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (raise (NotImplementedError)))
  (defn getVelocityYBasicDecimalP [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (raise (NotImplementedError)))
  (defn zero [self]
    (raise (NotImplementedError)))
  (defn setVelocityWithBigDecimalAndDirection [self #^ BasicDecimal magnitudeBasicDecimal #^ Direction direction #^ Direction otherDirection]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (raise (NotImplementedError)))
  (defn addVelocityWithBigDecimalAndDirection [self #^ BasicDecimal magnitudeBasicDecimal #^ Direction direction #^ Direction otherDirection]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (raise (NotImplementedError)))
  (defn setVelocityWithDirection [self #^ long magnitude #^ Direction direction #^ Direction otherDirection]
    (import org.allbinary.direction.Direction [Direction])
    (raise (NotImplementedError)))
  (defn addVelocityWithDirection [self #^ long magnitude #^ Direction direction #^ Direction otherDirection]
    (import org.allbinary.direction.Direction [Direction])
    (raise (NotImplementedError)))
  (defn setVelocityWithBigDecimal [self #^ BasicDecimal magnitudeBasicDecimal #^ Angle angle #^ Angle otherAngle]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (import org.allbinary.math.Angle [Angle])
    (raise (NotImplementedError)))
  (defn addVelocityWithBigDecimal [self #^ BasicDecimal magnitudeBasicDecimal #^ Angle angle #^ Angle otherAngle]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (import org.allbinary.math.Angle [Angle])
    (raise (NotImplementedError)))
  (defn setVelocity [self #^ long magnitude #^ Angle angle #^ Angle otherAngle]
    (import org.allbinary.math.Angle [Angle])
    (raise (NotImplementedError)))
  (defn addVelocity [self #^ long magnitude #^ Angle angle #^ Angle otherAngle]
    (import org.allbinary.math.Angle [Angle])
    (raise (NotImplementedError)))
  (defn addVelocityi [self #^ long magnitude #^ int angle #^ int otherAngle]
    (raise (NotImplementedError))))

; from org.allbinary.direction.Direction import Direction
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
; from org.allbinary.math.Angle import Angle

