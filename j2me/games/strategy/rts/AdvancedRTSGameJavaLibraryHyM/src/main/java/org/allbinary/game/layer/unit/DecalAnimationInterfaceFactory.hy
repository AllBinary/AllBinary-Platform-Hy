; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer.unit
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DecalAnimationInterfaceFactory []
  (setv #^ DecalAnimationInterfaceFactory instance None)
  (defn [staticmethod] getInstance []
    (return DecalAnimationInterfaceFactory.instance))
  (defn getAnimationFactory [self #^ BasicGameResources basicGameResources #^ BasicColor basicColor]
    (import org.allbinary.game.layer.resources.BasicGameResources [BasicGameResources])
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.animation.NullRotationAnimationFactory [NullRotationAnimationFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (setv animationInterfaceFactoryInterface None)
    (if (is basicColor (. (BasicColorFactory.getInstance) RED))
      (setv animationInterfaceFactoryInterface (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get basicGameResources.RESOURCE)))
      (setv animationInterfaceFactoryInterface (NullRotationAnimationFactory.getFactoryInstance)))
    (return animationInterfaceFactoryInterface)))

; from org.allbinary.game.layer.resources.BasicGameResources import BasicGameResources
; from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
(defn _DecalAnimationInterfaceFactory_instance []
  (return (DecalAnimationInterfaceFactory)))

(lazy_static DecalAnimationInterfaceFactory "instance" _DecalAnimationInterfaceFactory_instance)

