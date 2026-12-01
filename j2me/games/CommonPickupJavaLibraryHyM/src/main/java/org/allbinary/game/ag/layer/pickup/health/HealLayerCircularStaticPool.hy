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
; package org.allbinary.game.ag.layer.pickup.health
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.layer.AllBinaryLayerCircularPool [AllBinaryLayerCircularPool])
(defclass [java_inherited_overloads] HealLayerCircularStaticPool [AllBinaryLayerCircularPool]
  (defn __init__ [self allbinaryLayerFactoryInterface total]
    (import org.allbinary.layer.AllBinaryLayerFactoryInterface [AllBinaryLayerFactoryInterface])
    (. (super) (__init__))
    (java_super_call (super) "initAllBinaryLayerCircularPool" allbinaryLayerFactoryInterface total)
    None)
  (defn visit [self sourceLayerInterface]
    (import org.allbinary.game.health.HealthInterface [HealthInterface])
    (import org.allbinary.game.health.HealthInterfaceCompositeInterface [HealthInterfaceCompositeInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv healLayer (self.getNextInstance))
    (setv healthInterfaceCompositeInterface sourceLayerInterface)
    (setv healthInterface (healthInterfaceCompositeInterface.getHealthInterface))
    (healLayer.visit healthInterface)
    None))

; from org.allbinary.game.health.HealthInterface import HealthInterface
; from org.allbinary.game.health.HealthInterfaceCompositeInterface import HealthInterfaceCompositeInterface
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerFactoryInterface import AllBinaryLayerFactoryInterface

