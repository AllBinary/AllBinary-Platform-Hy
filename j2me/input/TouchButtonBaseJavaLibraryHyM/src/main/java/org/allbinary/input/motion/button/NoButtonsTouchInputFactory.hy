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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NoButtonsTouchInputFactory []
  (setv #^ BaseTouchInput instance None)
  (defn [staticmethod] getInstance []
    (return NoButtonsTouchInputFactory.instance)))

(defn _NoButtonsTouchInputFactory_instance []
  (import org.allbinary.input.motion.button.BaseTouchInput [BaseTouchInput])
  (return (BaseTouchInput)))

(lazy_static NoButtonsTouchInputFactory "instance" _NoButtonsTouchInputFactory_instance)

