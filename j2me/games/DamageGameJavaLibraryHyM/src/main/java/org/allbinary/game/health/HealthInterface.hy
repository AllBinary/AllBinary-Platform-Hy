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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass HealthInterface []
  (defn isAlive [self]
    (raise (NotImplementedError)))
  (defn damage [self #^ int ahealth]
    (raise (NotImplementedError)))
  (defn heal [self #^ int ahealth]
    (raise (NotImplementedError)))
  (defn healMax [self]
    (raise (NotImplementedError)))
  (defn getMaxHealth [self]
    (raise (NotImplementedError)))
  (defn setMaxHealth [self #^ int maxHealth]
    (raise (NotImplementedError)))
  (defn getHealth [self]
    (raise (NotImplementedError)))
  (defn addListener [self #^ HealthListenerInterface healthListenerInterface]
    (raise (NotImplementedError))))


