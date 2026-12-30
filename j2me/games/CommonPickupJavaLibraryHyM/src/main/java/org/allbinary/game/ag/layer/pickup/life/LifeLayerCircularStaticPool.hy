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
; package org.allbinary.game.ag.layer.pickup.life
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.layer.AllBinaryLayerCircularPool [AllBinaryLayerCircularPool])
(defclass [java_inherited_overloads] LifeLayerCircularStaticPool [AllBinaryLayerCircularPool]
  (defn __init__ [self #^ AllBinaryLayerFactoryInterface allbinaryLayerFactoryInterface #^ int total]
    (import org.allbinary.layer.AllBinaryLayerFactoryInterface [AllBinaryLayerFactoryInterface])
    (. (super) (__init__))
    (java_super_call (super) "initAllBinaryLayerCircularPool" allbinaryLayerFactoryInterface total)
    None)
  (defn visit [self #^ AllBinaryLayer sourceLayerInterface]
    (import org.allbinary.game.ag.life.Life [Life])
    (import org.allbinary.game.ag.life.LifeInterfaceCompositeInterface [LifeInterfaceCompositeInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv lifeLayer (self.getNextInstance))
    (setv lifeInterfaceCompositeInterface sourceLayerInterface)
    (setv lifeInterface (lifeInterfaceCompositeInterface.getLifeInterface))
    (lifeLayer.visit lifeInterface)
    None))

; from org.allbinary.game.ag.life.Life import Life
; from org.allbinary.game.ag.life.LifeInterfaceCompositeInterface import LifeInterfaceCompositeInterface
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerFactoryInterface import AllBinaryLayerFactoryInterface

