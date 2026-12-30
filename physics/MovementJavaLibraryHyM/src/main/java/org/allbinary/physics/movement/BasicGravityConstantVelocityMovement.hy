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
(defclass [java_inherited_overloads] BasicGravityConstantVelocityMovement [BasicConstantVelocityMovement]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gravityUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.physics.acceleration.GravityUtil [GravityUtil])
    (setv self.gravityUtil (GravityUtil.getInstance))
    None)
  (defn __init__ [self #^ BasicDecimal speedBasicDecimal]
    (__class__._java_defaults self)
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (. (super) (__init__ speedBasicDecimal (VelocityProperties (int (speedBasicDecimal.getUnscaled)) (int (speedBasicDecimal.getUnscaled)))))
    (__class__._init_fields self)
    None)
  (defn process [self #^ AllBinaryGameLayer layer]
    (import org.allbinary.game.layer.AllBinaryGameLayer [AllBinaryGameLayer])
    (java_super_call (super) "process" layer)
    (self.gravityUtil.process (self.getVelocityProperties) self.gravityUtil.GAME_GRAVITY_VELOCITY)
    None))

; from org.allbinary.game.layer.AllBinaryGameLayer import AllBinaryGameLayer
; from org.allbinary.game.physics.acceleration.GravityUtil import GravityUtil
; from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal

