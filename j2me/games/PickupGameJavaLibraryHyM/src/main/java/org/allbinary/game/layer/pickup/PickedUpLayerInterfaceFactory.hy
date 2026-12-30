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
; package org.allbinary.game.layer.pickup
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryBase [PickedUpLayerInterfaceFactoryBase])
(defclass [java_inherited_overloads] PickedUpLayerInterfaceFactory [PickedUpLayerInterfaceFactoryBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "pickedUpLayerType" None))
    (. (vars self) (setdefault "iconLayer" None))
    (. (vars self) (setdefault "animationInterface" None))
    None)
  (defn _init_fields [self]
    (when (not-in "pickedUpLayerType" (vars self))
      (setv self.pickedUpLayerType None))
    (when (not-in "iconLayer" (vars self))
      (setv self.iconLayer None))
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    None)
  (defn __init__ [self #^ PickedUpLayerType pickeUpLayerType #^ IconLayer iconLayer #^ Animation animationInterface]
    (__class__._java_defaults self)
    (import org.allbinary.animation.Animation [Animation])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.pickedUpLayerType pickeUpLayerType)
    (setv self.animationInterface animationInterface)
    (setv self.iconLayer iconLayer)
    None)
  (defn getIconLayer [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return self.iconLayer))
  (defn getAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.animationInterface))
  (defn getPickedUpLayerType [self]
    (return self.pickedUpLayerType)))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

