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
; package org.allbinary.vector
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass VectorInfo []
  (defn _init_fields [self]
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    (when (not-in "points" (vars self))
      (setv self.points None))
    (when (not-in "totalFrames" (vars self))
      (setv self.totalFrames 0))
    None)
  (defn __init__ [self #^ int width #^ int height #^ (get list (get list int)) points #^ int totalFrames]
    (__class__._init_fields self)
    (setv self.width width)
    (setv self.height height)
    (setv self.points points)
    (setv self.totalFrames totalFrames)
    None)
  (defn getWidth [self]
    (return self.width))
  (defn setWidth [self #^ int width]
    (setv self.width width)
    None)
  (defn getHeight [self]
    (return self.height))
  (defn setHeight [self #^ int height]
    (setv self.height height)
    None)
  (defn getPoints [self]
    (return self.points))
  (defn setPoints [self #^ (get list (get list int)) points]
    (setv self.points points)
    None)
  (defn getTotalFrames [self]
    (return self.totalFrames))
  (defn setTotalFrames [self #^ int totalFrames]
    (setv self.totalFrames totalFrames)
    None))


