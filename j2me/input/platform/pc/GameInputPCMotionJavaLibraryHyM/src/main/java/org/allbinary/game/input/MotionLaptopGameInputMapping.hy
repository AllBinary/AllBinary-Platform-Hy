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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.input.PCGameInputMapping [PCGameInputMapping])
(defclass [java_inherited_overloads] MotionLaptopGameInputMapping [PCGameInputMapping]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn getDefault [self]
    (import org.allbinary.game.input.MotionLaptopDefaultGameInputMapping [MotionLaptopDefaultGameInputMapping])
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (return (. (MotionLaptopDefaultGameInputMapping) (getInputMapping)))))

; from org.allbinary.game.input.mapping.InputToGameKeyMapping import InputToGameKeyMapping

