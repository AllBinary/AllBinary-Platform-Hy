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
; package org.allbinary.animation.compound
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.animation.AnimationInterface [AnimationInterface])
; Java interface
(defclass [java_inherited_overloads] CompoundAnimationInterface [AnimationInterface]
  (defn nextAnimation [self]
    (raise (NotImplementedError)))
  (defn previousAnimation [self]
    (raise (NotImplementedError)))
  (defn setAnimation [self index]
    (raise (NotImplementedError)))
  (defn getCurrentAnimation [self]
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (raise (NotImplementedError))))

; from org.allbinary.animation.IndexedAnimation import IndexedAnimation

