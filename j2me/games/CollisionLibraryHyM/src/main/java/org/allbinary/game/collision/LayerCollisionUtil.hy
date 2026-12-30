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
; package org.allbinary.game.collision
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LayerCollisionUtil []
  (setv #^ LayerCollisionUtil instance None)
  (defn _init_fields [self]
    (when (not-in "collisionProcessor" (vars self))
      (setv self.collisionProcessor None))
    None)
  (defn [staticmethod] getInstance []
    (return LayerCollisionUtil.instance))
  (defn __init__ [self]
    (import org.allbinary.game.collision.Collision2DProcessor [Collision2DProcessor])
    (import org.allbinary.game.collision.CollisionThreedProcessor [CollisionThreedProcessor])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureUtil [OpenGLFeatureUtil])
    (__class__._init_fields self)
    (setv features (Features.getInstance))
    (setv gameFeatureFactory (GameFeatureFactory.getInstance))
    (if (and (java_predicate (OpenGLFeatureUtil.getInstance) "isAnyThreed") (not (features.isFeature gameFeatureFactory.COLLISIONS_FORCED_TWO_DIMENSIONAL)))
      (setv self.collisionProcessor (CollisionThreedProcessor))
      (setv self.collisionProcessor (Collision2DProcessor)))
    None)
  (defn isCollision [self #^ AllBinaryLayer myLayer #^ AllBinaryLayer myLayer2]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (self.collisionProcessor.isCollision myLayer myLayer2))))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.graphics.opengles.OpenGLFeatureUtil import OpenGLFeatureUtil
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
(defn _LayerCollisionUtil_instance []
  (return (LayerCollisionUtil)))

(lazy_static LayerCollisionUtil "instance" _LayerCollisionUtil_instance)

