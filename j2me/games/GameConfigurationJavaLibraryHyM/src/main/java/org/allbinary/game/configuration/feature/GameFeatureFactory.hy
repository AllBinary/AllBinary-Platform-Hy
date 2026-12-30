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
; package org.allbinary.game.configuration.feature
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameFeatureFactory []
  (setv #^ GameFeatureFactory instance None)
  (defn _init_fields [self]
    (setv self.SOUND (GameFeature "Sound"))
    (setv self.MUSIC (GameFeature "Music"))
    (setv self.SCREEN_SHAKE (Feature "Screen Shake"))
    (setv self.POST_IMAGE_LOADING_MODIFICATION (Feature "Post Image Loading Modification (Scaling, Rotation, or Other)"))
    (setv self.HEALTH_BARS (GameFeature "Health Bars"))
    (setv self.DAMAGE_FLOATERS (GameFeature "Damage Floaters"))
    (setv self.GAME_INPUT_LAYER_PROCESSOR (GameFeature "Game Input Layer Processor"))
    (setv self.ARTIFICIAL_INTELLEGENCE_PROCESSOR (GameFeature "Artificial Intelligence Layer Processor"))
    (setv self.COLLIDABLE_INTERFACE_LAYER_PROCESSOR (GameFeature "Collidable Interface Layer Processor"))
    (setv self.TICKABLE_LAYER_PROCESSOR (GameFeature "Tickable Layer Processor"))
    (setv self.CHEATING (GameFeature "Cheating"))
    (setv self.DROPPED_ITEMS (GameFeature "Drops"))
    (setv self.DROPPED_ITEMS_FROM_DEATH (GameFeature "Drops from Dead"))
    (setv self.TEST_DESTROYED_LAYER_PROCESSOR (GameFeature "Destroyed Layer Processor"))
    (setv self.COLLISIONS_WITH_SOURCE (GameFeature "Allow Collisions With Source"))
    (setv self.COLLISIONS_FORCED_TWO_DIMENSIONAL (GameFeature "Collisions Forced Two Dimensional"))
    None)
  (defn [staticmethod] getInstance []
    (return GameFeatureFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(import org.allbinary.game.configuration.feature.GameFeature [GameFeature])
(import org.allbinary.game.configuration.feature.Feature [Feature])
(defn _GameFeatureFactory_instance []
  (return (GameFeatureFactory)))

(lazy_static GameFeatureFactory "instance" _GameFeatureFactory_instance)

