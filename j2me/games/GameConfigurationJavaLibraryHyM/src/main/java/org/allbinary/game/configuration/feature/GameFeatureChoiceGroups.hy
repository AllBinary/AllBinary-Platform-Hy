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
(defclass GameFeatureChoiceGroups []
  (setv #^ GameFeatureChoiceGroups gameFeatureChoiceGroupsExclusive None)
  (setv #^ GameFeatureChoiceGroups gameFeatureChoiceGroupsMultiple None)
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getExclusiveInstance []
    (return GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive))
  (defn [staticmethod] getMultipleInstance []
    (return GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple))
  (defn get [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return self.hashtable))
  (defn add [self #^ str name #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.hashtable.put name list_)
    None))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _GameFeatureChoiceGroups_gameFeatureChoiceGroupsExclusive []
  (return (GameFeatureChoiceGroups)))

(lazy_static GameFeatureChoiceGroups "gameFeatureChoiceGroupsExclusive" _GameFeatureChoiceGroups_gameFeatureChoiceGroupsExclusive)
(defn _GameFeatureChoiceGroups_gameFeatureChoiceGroupsMultiple []
  (return (GameFeatureChoiceGroups)))

(lazy_static GameFeatureChoiceGroups "gameFeatureChoiceGroupsMultiple" _GameFeatureChoiceGroups_gameFeatureChoiceGroupsMultiple)

