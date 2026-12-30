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
; package org.allbinary.game.part
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MakeCountedPartsSingletonArrayFactory []
  (setv #^ MakeCountedPartsSingletonArrayFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.list_ (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return MakeCountedPartsSingletonArrayFactory.instance))
  (defn getUpdated [self #^ (get list PartInterface) partInterfaceArray]
    (import org.allbinary.game.part.CountedLayerInterfaceFactoryPart [CountedLayerInterfaceFactoryPart])
    (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
    (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool [CountedPickedUpLayerInterfaceFactoryPool])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    (for [index (range 0 (len partInterfaceArray))]
      (self.list_.add (get partInterfaceArray index)))
    (setv countedBasicArrayList (. (CountedPickedUpLayerInterfaceFactoryPool.getInstance) (getList)))
    (setv layerInterfaceFactoryInterface None)
    (setv size (countedBasicArrayList.size))
    (for [index (range 0 size)]
      (setv layerInterfaceFactoryInterface (get countedBasicArrayList.objectArray index))
      (self.list_.add (CountedLayerInterfaceFactoryPart 0 layerInterfaceFactoryInterface)))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Total Parts: ")
    (stringBuffer.appendint (self.list_.size))
    (stringBuffer.append " Counted: ")
    (stringBuffer.appendint (countedBasicArrayList.size))
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF (str stringBuffer) self commonStrings.GET_INSTANCE)
    (setv newPartInterfaceArray (* [None] (self.list_.size)))
    (setv newSize (len newPartInterfaceArray))
    (for [index (range 0 newSize)]
      (setv (get newPartInterfaceArray index) (self.list_.get index)))
    (return newPartInterfaceArray)))

; from org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory import CountedPickedUpLayerInterfaceFactory
; from org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool import CountedPickedUpLayerInterfaceFactoryPool
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _MakeCountedPartsSingletonArrayFactory_instance []
  (return (MakeCountedPartsSingletonArrayFactory)))

(lazy_static MakeCountedPartsSingletonArrayFactory "instance" _MakeCountedPartsSingletonArrayFactory_instance)

