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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.physics.movement.BasicConstantVelocityMovement [BasicConstantVelocityMovement])
(defclass [java_inherited_overloads] XYOscillateVelocityMovement [BasicConstantVelocityMovement]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "oscillateMin" 0))
    (. (vars self) (setdefault "oscillateMax" 0))
    (. (vars self) (setdefault "oscillate" 0))
    (. (vars self) (setdefault "oscillatePositive" False))
    None)
  (defn _init_fields [self]
    (when (not-in "oscillateMin" (vars self))
      (setv self.oscillateMin 0))
    (when (not-in "oscillateMax" (vars self))
      (setv self.oscillateMax 0))
    (when (not-in "oscillate" (vars self))
      (setv self.oscillate 0))
    (when (not-in "oscillatePositive" (vars self))
      (setv self.oscillatePositive False))
    None)
  (defn __init__ [self #^ BasicDecimal speedBasicDecimal #^ int oscillateMin #^ int oscillateMax]
    (__class__._java_defaults self)
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (. (super) (__init__ speedBasicDecimal (VelocityProperties (int (speedBasicDecimal.getUnscaled)) (int (speedBasicDecimal.getUnscaled)))))
    (__class__._init_fields self)
    (setv self.oscillateMin oscillateMin)
    (setv self.oscillateMax oscillateMax)
    None)
  (defn process [self #^ AllBinaryGameLayer layer]
    (import org.allbinary.game.layer.AllBinaryGameLayer [AllBinaryGameLayer])
    (java_super_call (super) "process" layer)
    (cond
      (< self.oscillate self.oscillateMin)
        (do
          (setv self.oscillatePositive True)
          (. (self.getVelocityProperties) (getVelocityYBasicDecimalP) (addint 3000)))
      (> self.oscillate self.oscillateMax)
        (do
          (setv self.oscillatePositive False)
          (. (self.getVelocityProperties) (getVelocityYBasicDecimalP) (subtractint 3000))))
    (if self.oscillatePositive
      (do
        (setv self.oscillate (if (!= self.oscillate 2147483647) (+ self.oscillate 1) (- 2147483648)))
        (. (self.getVelocityProperties) (getVelocityXBasicDecimalP) (addint 5000)))
      (do
        (setv self.oscillate (if (!= self.oscillate (- 2147483648)) (- self.oscillate 1) 2147483647))
        (. (self.getVelocityProperties) (getVelocityXBasicDecimalP) (subtractint 5000))))
    None))

; from org.allbinary.game.layer.AllBinaryGameLayer import AllBinaryGameLayer
; from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal

