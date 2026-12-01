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
; package org.allbinary.time
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameTickTimeDelayHelperFactory []
  (setv #^ GameTickTimeDelayHelper instance None)
  (defn [staticmethod] getInstance []
    (return GameTickTimeDelayHelperFactory.instance))
  (defn __init__ [self]
    None))

(defn _GameTickTimeDelayHelperFactory_instance []
  (import org.allbinary.time.GameTickTimeDelayHelper [GameTickTimeDelayHelper])
  (return (GameTickTimeDelayHelper (- 1))))

(lazy_static GameTickTimeDelayHelperFactory "instance" _GameTickTimeDelayHelperFactory_instance)

