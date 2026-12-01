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
; package org.allbinary.game.layer.resources
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OnDemandResources []
  (setv #^ OnDemandResources NULL_ON_DEMAND_RESOURCES None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn waitFor [self]
    None)
  (defn init [self]
    None)
  (defn initAt [self imageCache resourceAnimationInterfaceFactoryInterfaceFactory portion loadingString index]
    (import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory [BaseResourceAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.image.ImageCache [ImageCache])
    (return 0)))

; from org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory import BaseResourceAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _OnDemandResources_NULL_ON_DEMAND_RESOURCES []
  (return (OnDemandResources)))

(lazy_static OnDemandResources "NULL_ON_DEMAND_RESOURCES" _OnDemandResources_NULL_ON_DEMAND_RESOURCES)

