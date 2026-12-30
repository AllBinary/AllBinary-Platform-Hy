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
; package org.allbinary.game.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameConfigurationSingleton []
  (setv #^ GameConfigurationSingleton SINGLETON None)
  (defn _init_fields [self]
    (when (not-in "list_" (vars self))
      (setv self.list_ None))
    (when (not-in "hashtable" (vars self))
      (setv self.hashtable None))
    None)
  (defn [staticmethod] getInstance []
    (return GameConfigurationSingleton.SINGLETON))
  (defn __init__ [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.list_ (BasicArrayListD))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    None)
  (defn getInstanceByName [self #^ str name]
    (return (self.hashtable.get name)))
  (defn getOptionsBasicArrayList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_))
  (defn add [self #^ GameConfiguration gameConfiguration]
    (self.list_.add gameConfiguration)
    None)
  (defn getHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return self.hashtable)))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _GameConfigurationSingleton_SINGLETON []
  (return (GameConfigurationSingleton)))

(lazy_static GameConfigurationSingleton "SINGLETON" _GameConfigurationSingleton_SINGLETON)

