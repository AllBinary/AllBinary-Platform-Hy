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
(defclass Aggression []
  (defn _init_fields [self]
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (setv self.ram (. (SmallIntegerSingletonFactory.getInstance) (getAt 0)))
    (setv self.projectile (. (SmallIntegerSingletonFactory.getInstance) (getAt 0)))
    (setv self.drops (. (SmallIntegerSingletonFactory.getInstance) (getAt 0)))
    None)
  (defn __init__ [self ram projectile drops]
    (__class__._init_fields self)
    (self.setRam ram)
    (self.setProjectile projectile)
    (self.setDrops drops)
    None)
  (defn getRam [self]
    (return self.ram))
  (defn setRam [self ram]
    (setv self.ram ram)
    None)
  (defn getProjectile [self]
    (return self.projectile))
  (defn setProjectile [self projectile]
    (setv self.projectile projectile)
    None)
  (defn getDrops [self]
    (return self.drops))
  (defn setDrops [self drops]
    (setv self.drops drops)
    None))

; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory

