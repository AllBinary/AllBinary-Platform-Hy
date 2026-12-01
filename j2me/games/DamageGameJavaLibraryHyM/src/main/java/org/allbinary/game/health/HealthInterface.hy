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
; Java interface
(import __future__ [annotations])
(defclass HealthInterface []
  (defn isAlive [self]
    (raise (NotImplementedError)))
  (defn damage [self ahealth]
    (raise (NotImplementedError)))
  (defn heal [self ahealth]
    (raise (NotImplementedError)))
  (defn healMax [self]
    (raise (NotImplementedError)))
  (defn getMaxHealth [self]
    (raise (NotImplementedError)))
  (defn setMaxHealth [self maxHealth]
    (raise (NotImplementedError)))
  (defn getHealth [self]
    (raise (NotImplementedError)))
  (defn addListener [self healthListenerInterface]
    (raise (NotImplementedError))))


