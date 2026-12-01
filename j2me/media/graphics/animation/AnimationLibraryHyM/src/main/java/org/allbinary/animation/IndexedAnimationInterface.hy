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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.animation.SequentialAnimationInterface [SequentialAnimationInterface])
; Java interface
(defclass [java_inherited_overloads] IndexedAnimationInterface [SequentialAnimationInterface]
  (defn reset [self]
    (raise (NotImplementedError)))
  (defn setFrame [self index]
    (raise (NotImplementedError)))
  (defn getFrame [self]
    (raise (NotImplementedError))))


