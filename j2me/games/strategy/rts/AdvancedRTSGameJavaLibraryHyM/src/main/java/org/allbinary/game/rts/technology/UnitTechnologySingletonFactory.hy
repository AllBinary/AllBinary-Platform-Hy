; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.rts.technology
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass UnitTechnologySingletonFactory []
  (setv #^ UnitTechnologySingletonFactory instance None)
  (defn _init_fields [self]
    (when (not-in "damage" (vars self))
      (setv self.damage 0))
    (when (not-in "health" (vars self))
      (setv self.health 0))
    (when (not-in "reload" (vars self))
      (setv self.reload 0))
    (when (not-in "repair" (vars self))
      (setv self.repair 0))
    (when (not-in "speed" (vars self))
      (setv self.speed 0))
    None)
  (defn [staticmethod] getInstance []
    (return UnitTechnologySingletonFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self]
    (self.setDamage 0)
    (self.setHealth 0)
    (self.setReload 0)
    (self.setRepair 0)
    (self.setSpeed 0)
    None)
  (defn getDamage [self]
    (return self.damage))
  (defn setDamage [self damage]
    (setv self.damage damage)
    None)
  (defn getHealth [self]
    (return self.health))
  (defn setHealth [self health]
    (setv self.health health)
    None)
  (defn getReload [self]
    (return self.reload))
  (defn setReload [self reload]
    (setv self.reload reload)
    None)
  (defn getRepair [self]
    (return self.repair))
  (defn setRepair [self repair]
    (setv self.repair repair)
    None)
  (defn getSpeed [self]
    (return self.speed))
  (defn setSpeed [self speed]
    (setv self.speed speed)
    None))

(defn _UnitTechnologySingletonFactory_instance []
  (return (UnitTechnologySingletonFactory)))

(lazy_static UnitTechnologySingletonFactory "instance" _UnitTechnologySingletonFactory_instance)

