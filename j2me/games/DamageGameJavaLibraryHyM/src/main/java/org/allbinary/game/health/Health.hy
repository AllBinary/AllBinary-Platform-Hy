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
; package org.allbinary.game.health
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.health.HealthInterface [HealthInterface])
(defclass Health [HealthInterface]
  (setv #^ Health NULL_HEALTH None)
  (setv #^ str NAME "Health Resource")
  (setv #^ str HEALTH_LABEL "Health: ")
  (setv #^ str MAX_HEALTH_LABEL " Max: ")
  (defn _init_fields [self]
    (when (not-in "health" (vars self))
      (setv self.health 0))
    (when (not-in "maxHealth" (vars self))
      (setv self.maxHealth 0))
    (setv self.healthListenerInterface NullHealthListener.NULL_HEALTH_LISTENER)
    None)
  (defn __init__ [self maxHealth]
    (__class__._init_fields self)
    (self.setMaxHealth maxHealth)
    (self.setHealth maxHealth)
    None)
  (defn heal [self ahealth]
    (setv newHealth (+ (self.getHealth) ahealth))
    (if (> newHealth (self.getMaxHealth))
      (self.setHealth (self.getMaxHealth))
      (self.setHealth newHealth))
    None)
  (defn healMax [self]
    (self.setHealth (self.getMaxHealth))
    None)
  (defn isDamaged [self]
    (if (!= (self.getHealth) (self.getMaxHealth))
      (return True)
      (return False))
    None)
  (defn damage [self ahealth]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (when (< ahealth 0)
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "******* Trying to heal when damaging. Damage: ")
      (stringBuffer.appendint ahealth)
      (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
      (stringBuffer.append (str self))
      (ForcedLogUtil.log (str stringBuffer) self)
      (return))
    (setv health (- (self.getHealth) ahealth))
    (self.setHealth health)
    None)
  (defn isAlive [self]
    (if (<= (self.getHealth) 0)
      (return False)
      (return True))
    None)
  (defn getMaxHealth [self]
    (return self.maxHealth))
  (defn setMaxHealth [self maxHealth]
    (setv self.maxHealth maxHealth)
    None)
  (defn setHealth [self health]
    (cond
      (> health (self.getMaxHealth))
        (setv self.health (self.getMaxHealth))
      (< health 0)
        (setv self.health 0)
      True
        (setv self.health health))
    (when (is-not self.healthListenerInterface None)
      (self.healthListenerInterface.onHealthChange))
    None)
  (defn getHealth [self]
    (return self.health))
  (defn addListener [self healthGraphic]
    (setv self.healthListenerInterface healthGraphic)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append Health.HEALTH_LABEL)
    (stringBuffer.appendint self.health)
    (stringBuffer.append Health.MAX_HEALTH_LABEL)
    (stringBuffer.appendint self.maxHealth)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
(import org.allbinary.game.health.NullHealthListener [NullHealthListener])
(defn _Health_NULL_HEALTH []
  (return (Health 0)))

(lazy_static Health "NULL_HEALTH" _Health_NULL_HEALTH)

