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
; package org.allbinary.game.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ArtificialIntelligenceInterfaceFactoryInterfaceFactory []
  (setv #^ ArtificialIntelligenceInterfaceFactoryInterfaceFactory SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.list_ (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn clear [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (return ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON))
  (defn getInstanceFromCollection [self #^ (get ABHashtable #(object object)) hashtable]
    (import org.allbinary.game.ai.BasicAI [BasicAI])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv typeInteger (hashtable.get BasicAI.ID))
    (setv type_ (int typeInteger))
    (setv artificialIntelligenceInterfaceFactoryInterface (get self.list_.objectArray (- type_ 1)))
    (return artificialIntelligenceInterfaceFactoryInterface))
  (defn add [self #^ ArtificialIntelligenceInterfaceFactoryInterface artificialIntelligenceInterfaceFactoryInterface]
    (self.list_.add artificialIntelligenceInterfaceFactoryInterface)
    None))

; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _ArtificialIntelligenceInterfaceFactoryInterfaceFactory_SINGLETON []
  (return (ArtificialIntelligenceInterfaceFactoryInterfaceFactory)))

(lazy_static ArtificialIntelligenceInterfaceFactoryInterfaceFactory "SINGLETON" _ArtificialIntelligenceInterfaceFactoryInterfaceFactory_SINGLETON)

