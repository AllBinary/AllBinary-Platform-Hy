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
; package org.allbinary.game.layer
(import __future__ [annotations])
(defclass VehicleProperties []
  (defn _init_fields [self]
    (when (not-in "velocityProperties" (vars self))
      (setv self.velocityProperties None))
    (when (not-in "vehicleFrictionProperties" (vars self))
      (setv self.vehicleFrictionProperties None))
    None)
  (defn __init__ [self velocityProperties vehicleFrictionProperties]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (__class__._init_fields self)
    (setv self.velocityProperties velocityProperties)
    (setv self.vehicleFrictionProperties vehicleFrictionProperties)
    None)
  (defn getVehicleFrictionProperties [self]
    (return self.vehicleFrictionProperties))
  (defn setVehicleFrictionProperties [self vehicleFrictionProperties]
    (setv self.vehicleFrictionProperties vehicleFrictionProperties)
    None)
  (defn getVelocityProperties [self]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (return self.velocityProperties)))

; from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties

