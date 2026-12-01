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
; package org.allbinary.game.health
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(defclass HealthBarFactory []
  (defn getInstance [self layerInterface healthInterface location direction]
    (import org.allbinary.game.health.HealthBar [HealthBar])
    (import org.allbinary.game.health.HealthBarTwodAnimation [HealthBarTwodAnimation])
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.health.HealthBar [HealthBar])
    (import org.allbinary.graphics.opengles.OpenGLFeatureUtil [OpenGLFeatureUtil])
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (if (java_predicate (OpenGLFeatureUtil.getInstance) "isAnyThreed")
      (do
        (setv featuredAnimationInterfaceFactoryInterfaceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance))
        (setv healthBarAnimationInterfaceFactory (featuredAnimationInterfaceFactoryInterfaceFactory.get Health.NAME))
        (return (HealthBar layerInterface healthInterface (healthBarAnimationInterfaceFactory.getInstanceByLocation layerInterface location) direction)))
      (return (HealthBar layerInterface healthInterface (HealthBarTwodAnimation layerInterface location) direction)))
    None))

; from org.allbinary.graphics.opengles.OpenGLFeatureUtil import OpenGLFeatureUtil
; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

