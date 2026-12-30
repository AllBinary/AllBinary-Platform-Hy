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
; package org.allbinary.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LayerInterfaceFactory []
  (setv #^ LayerInterfaceFactory SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.list_ (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    (setv self.HASHTABLE_LABEL "Hashtable: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return LayerInterfaceFactory.SINGLETON))
  (defn init [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
  (defn getNexInstance [self #^ (get ABHashtable #(object object)) hashtable #^ int x #^ int y #^ int z]
    (import org.allbinary.layer.Layer [Layer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF (str (. (StringMaker) (append self.HASHTABLE_LABEL) (append (. (StringUtil.getInstance) (toString hashtable))))) self commonStrings.GET_INSTANCE)
    (setv typeInteger (hashtable.get Layer.ID))
    (setv layerInterfaceFactoryInterface (get self.list_.objectArray (- (int typeInteger) 1)))
    (return (layerInterfaceFactoryInterface.getNextInstance hashtable x y z)))
  (defn add [self #^ LayerInterfaceFactoryInterface layerInterfaceFactoryInterface]
    (self.list_.add layerInterfaceFactoryInterface)
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _LayerInterfaceFactory_SINGLETON []
  (return (LayerInterfaceFactory)))

(lazy_static LayerInterfaceFactory "SINGLETON" _LayerInterfaceFactory_SINGLETON)

