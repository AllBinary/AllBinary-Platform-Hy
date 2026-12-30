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
; package org.allbinary.logic.util.cache
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.cache.PoolInterface [PoolInterface])
(defclass AbstractArrayListPool [PoolInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.buffers (BasicArrayListD))
    (when (not-in "cacheableInterfaceFactoryInterface" (vars self))
      (setv self.cacheableInterfaceFactoryInterface None))
    None)
  (defn __init__ [self #^ CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface]
    (__class__._init_fields self)
    (setv self.cacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface)
    None)
  (defn clear [self]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn remove [self #^ object key]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn add [self #^ CacheableInterface cacheableInterface]
    (self.buffers.add cacheableInterface)
    None)
  (defn addArray [self #^ (get list CacheableInterface) cacheableInterfaces]
    (for [index (range 0 (len cacheableInterfaces))]
      (self.buffers.add (get cacheableInterfaces index)))
    None))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

