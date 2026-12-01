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
; package org.allbinary.input.motion.gesture
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.input.Input [Input])
(defclass [java_inherited_overloads] MotionGestureInput [Input]
  (defn __init__ [self id name]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (. (super) (__init__ id name))
    (setv inputFactory (InputFactory.getInstance))
    (inputFactory.add (self.getId) self)
    None))

; from org.allbinary.game.input.InputFactory import InputFactory

