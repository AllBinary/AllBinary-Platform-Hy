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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.VectorAnimation [VectorAnimation])
(defclass [java_inherited_overloads] TimedVectorAnimation [VectorAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "timeElapsedHelper" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.timeElapsedHelper (TimeDelayHelper 200))
    None)
  (defn __init__ [self #^ (get list (get list (get list int))) currentPoints #^ BasicColor basicColor #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ currentPoints basicColor animationBehavior))
    (__class__._init_fields self)
    None)
  (defn nextFrame [self]
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (when (self.timeElapsedHelper.isTime (. (GameTickTimeDelayHelperFactory.getInstance) startTime))
      (java_super_call (super) "nextFrame"))
    None))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

