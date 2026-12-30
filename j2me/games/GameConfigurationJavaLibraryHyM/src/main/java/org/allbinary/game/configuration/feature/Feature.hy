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
(defclass Feature []
  (setv #^ (get ABHashtable #(object object)) hashtable None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self #^ str name]
    (import org.allbinary.game.configuration.event.ChangedGameFeatureListener [ChangedGameFeatureListener])
    (__class__._init_fields self)
    (setv self.name name)
    (Feature.add name self)
    (. (ChangedGameFeatureListener.getInstance) (add self))
    None)
  (defn [staticmethod] getInstance [#^ str name]
    (return (Feature.hashtable.get name)))
  (defn [staticmethod] add [#^ str name #^ Feature gameFeature]
    (Feature.hashtable.put name gameFeature)
    None)
  (defn toString [self]
    (return (self.getName)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getName [self]
    (return self.name)))

; from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _Feature_hashtable []
  (import org.allbinary.logic.StdUtil [StdUtil])
  (import org.allbinary.util.ABHashtable [ABHashtable])
  (return (. (StdUtil.getInstance) (createHashtable))))

(lazy_static Feature "hashtable" _Feature_hashtable)

