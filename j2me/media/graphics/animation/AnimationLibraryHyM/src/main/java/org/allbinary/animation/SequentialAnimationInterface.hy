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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.AnimationInterface [AnimationInterface])
(import org.allbinary.animation.SequenceInterface [SequenceInterface])
; Java interface
(defclass [java_inherited_overloads] SequentialAnimationInterface [#* (java_bases AnimationInterface SequenceInterface)]
  (defn getSize [self]
    (raise (NotImplementedError)))
  (defn previousFrame [self]
    (raise (NotImplementedError))))


