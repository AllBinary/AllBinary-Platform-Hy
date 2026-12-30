; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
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
; package org.allbinary.game.layer.geological.resources
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.resources.BasicGameResources [BasicGameResources])
(defclass [java_inherited_overloads] GeologicalGameResources [BasicGameResources]
  (setv #^ object instance None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is GeologicalGameResources.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GeologicalGameResources.instance (GeologicalGameResources)))
    (return GeologicalGameResources.instance))
  (defn __init__ [self]
    (. (super) (__init__))
    (setv ROOT "/resource")
    (setv SMALL "_20_by_20.png")
    (setv MEDIUM SMALL)
    (setv SIZE_FOUR SMALL)
    (setv SIZE_FIVE SMALL)
    (setv SIZE_SIX SMALL)
    (setv SIZE [SMALL MEDIUM SIZE_FOUR SIZE_FIVE SIZE_SIX])
    (java_super_call (super) "init" ROOT SIZE)
    None)
  (defn append [self #^ str ROOT #^ str sizeString]
    (java_super_call (super) "append" ROOT sizeString)
    None)
  (defn getString [self]
    (import org.allbinary.game.layer.resources.GameGraphicsResourceUtil [GameGraphicsResourceUtil])
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (import org.allbinary.game.configuration.feature.GraphicsFeatureFactory [GraphicsFeatureFactory])
    (if (java_predicate AndroidUtil "isAndroid")
      (return (. (GameGraphicsResourceUtil.getInstance) (getStringForFeature (. (GraphicsFeatureFactory.getInstance) SPRITE_QUARTER_ROTATION_GRAPHICS))))
      (return (java_super_call (super) "getString")))
    None))

; from org.allbinary.game.layer.resources.GameGraphicsResourceUtil import GameGraphicsResourceUtil
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
; from org.allbinary.logic.NullUtil import NullUtil
(defn _GeologicalGameResources_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GeologicalGameResources "instance" _GeologicalGameResources_instance)

