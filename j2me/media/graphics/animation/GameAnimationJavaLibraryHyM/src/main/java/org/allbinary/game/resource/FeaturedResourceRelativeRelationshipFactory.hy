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
; package org.allbinary.game.resource
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.resource.FeaturedResourceFactory [FeaturedResourceFactory])
(defclass [java_inherited_overloads] FeaturedResourceRelativeRelationshipFactory [FeaturedResourceFactory]
  (setv #^ FeaturedResourceRelativeRelationshipFactory INSTANCE None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicArrayListUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return FeaturedResourceRelativeRelationshipFactory.INSTANCE))
  (defn getRelativeRelationshipList [self #^ str resource #^ AllBinaryLayer layer]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv featureReleaseList (self.getList))
    (setv size (. (self.getList) (size)))
    (for [index (range 0 size)]
      (setv featureInterface (get featureReleaseList.objectArray index))
      (when (java_predicate featureInterface "isFeature")
        (setv list_ (featureInterface.getResourceRelativeRelationshipList resource))
        (when (is-not list_ (self.basicArrayListUtil.getImmutableInstance))
          (return (self.duplicate list_ layer)))))
    (raise (Exception (str (. (StringMaker) (append "Not available for current feature selection or Resource: ") (append resource))))))
  (defn duplicate [self #^ BasicArrayList list_ #^ AllBinaryLayer layer]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.relationship.RelativeLayerRelationship [RelativeLayerRelationship])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv pointFactory (PointFactory.getInstance))
    (setv newList (BasicArrayListD))
    (setv size (list_.size))
    (for [index (range 0 size)]
      (setv relativeRelationship (get list_.objectArray index))
      (newList.add (RelativeLayerRelationship layer (pointFactory.createXY (relativeRelationship.getX) (relativeRelationship.getY)) (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))))
    (return newList)))

; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.RelativeRelationship import RelativeRelationship
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.relationship.RelativeLayerRelationship import RelativeLayerRelationship
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _FeaturedResourceRelativeRelationshipFactory_INSTANCE []
  (return (FeaturedResourceRelativeRelationshipFactory)))

(lazy_static FeaturedResourceRelativeRelationshipFactory "INSTANCE" _FeaturedResourceRelativeRelationshipFactory_INSTANCE)

