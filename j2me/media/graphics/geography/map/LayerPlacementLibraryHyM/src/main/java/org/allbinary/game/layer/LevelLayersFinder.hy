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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LevelLayersFinder []
  (setv #^ LevelLayersFinder instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.EnumerationUtil [EnumerationUtil])
    (setv self.enumerationUtil (EnumerationUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return LevelLayersFinder.instance))
  (defn get [self #^ (get ABHashtable #(object object)) hashtable]
    (import java.util.Enumeration [Enumeration])
    (import org.allbinary.layer.Layer [Layer])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv list_ (BasicArrayListD))
    (setv enumeration (hashtable.keys))
    (setv layerHashtableCanBeNull None)
    (setv integerCanBeNull None)
    (setv cachedIntegerCanBeNull None)
    (while (self.enumerationUtil.hasMoreElements enumeration)
      (setv layerHashtableCanBeNull (hashtable.get (self.enumerationUtil.nextElement enumeration)))
      (setv integerCanBeNull (layerHashtableCanBeNull.get Layer.ID))
      (setv cachedIntegerCanBeNull (smallIntegerSingletonFactory.getAt (int integerCanBeNull)))
      (when (not (list_.contains cachedIntegerCanBeNull))
        (list_.add cachedIntegerCanBeNull)))
    (return list_)))

; from java.util.Enumeration import Enumeration
; from org.allbinary.layer.Layer import Layer
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.EnumerationUtil import EnumerationUtil
(defn _LevelLayersFinder_instance []
  (return (LevelLayersFinder)))

(lazy_static LevelLayersFinder "instance" _LevelLayersFinder_instance)

