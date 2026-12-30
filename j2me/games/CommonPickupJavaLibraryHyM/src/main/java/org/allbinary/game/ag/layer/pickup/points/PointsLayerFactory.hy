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
; package org.allbinary.game.ag.layer.pickup.points
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.layer.AllBinaryLayerFactoryInterface [AllBinaryLayerFactoryInterface])
(defclass PointsLayerFactory [AllBinaryLayerFactoryInterface]
  (defn _init_fields [self]
    (when (not-in "points" (vars self))
      (setv self.points 0))
    None)
  (defn __init__ [self #^ int points]
    (__class__._init_fields self)
    (setv self.points points)
    None)
  (defn getInstance [self]
    (import org.allbinary.game.ag.layer.pickup.points.PointsLayer [PointsLayer])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (PointsLayer self.points))))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

