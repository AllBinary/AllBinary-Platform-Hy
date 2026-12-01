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
; package org.allbinary.game.tracking
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.layer.AllBinaryLayerCircularPool [AllBinaryLayerCircularPool])
(defclass [java_inherited_overloads] GenericTrackingLayerCircularStaticPool [AllBinaryLayerCircularPool]
  (setv #^ GenericTrackingLayerCircularStaticPool SINGLETON None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return GenericTrackingLayerCircularStaticPool.SINGLETON)))

(defn _GenericTrackingLayerCircularStaticPool_SINGLETON []
  (return (GenericTrackingLayerCircularStaticPool)))

(lazy_static GenericTrackingLayerCircularStaticPool "SINGLETON" _GenericTrackingLayerCircularStaticPool_SINGLETON)

