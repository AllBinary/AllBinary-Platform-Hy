; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import org.allbinary.game.health.HealthListenerInterface [HealthListenerInterface])
(defclass NullHealthListener [HealthListenerInterface]
  (setv #^ NullHealthListener NULL_HEALTH_LISTENER None)
  (defn onHealthChange [self]
    None))

(defn _NullHealthListener_NULL_HEALTH_LISTENER []
  (return (NullHealthListener)))

(lazy_static NullHealthListener "NULL_HEALTH_LISTENER" _NullHealthListener_NULL_HEALTH_LISTENER)

