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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BasicLayerPlacement []
  (defn _init_fields [self]
    (when (not-in "layerType" (vars self))
      (setv self.layerType None))
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    None)
  (defn __init__ [self #^ LayerPlacementType layerType #^ int width #^ int height]
    (__class__._init_fields self)
    (setv self.layerType layerType)
    (setv self.width width)
    (setv self.height height)
    None)
  (defn getWidth [self]
    (return self.width))
  (defn getHeight [self]
    (return self.height))
  (defn getLayerType [self]
    (return self.layerType))
  (defn setLayerType [self #^ LayerPlacementType layerType]
    (setv self.layerType layerType)
    None))


