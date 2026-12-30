; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.game.layer.pickup
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface [PickedUpLayerInterfaceFactoryInterface])
(defclass PickedUpLayerInterfaceFactoryBase [PickedUpLayerInterfaceFactoryInterface]
  (setv #^ PickedUpLayerInterfaceFactoryBase NULL_PICKED_UP_LAYER_FACTORY_BASE None)
  (defn getIconLayer [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (raise (RuntimeError)))
  (defn getAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (raise (RuntimeError)))
  (defn getPickedUpLayerType [self]
    (raise (RuntimeError))))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
(defn _PickedUpLayerInterfaceFactoryBase_NULL_PICKED_UP_LAYER_FACTORY_BASE []
  (return (PickedUpLayerInterfaceFactoryBase)))

(lazy_static PickedUpLayerInterfaceFactoryBase "NULL_PICKED_UP_LAYER_FACTORY_BASE" _PickedUpLayerInterfaceFactoryBase_NULL_PICKED_UP_LAYER_FACTORY_BASE)

