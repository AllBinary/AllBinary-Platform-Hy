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
; package org.allbinary.media.image.cache
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static_block])
(defclass BufferedImagePoolSingleton []
  (setv #^ PoolInterface poolInterface None)
  (defn [staticmethod] _static_init []
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.util.cache.CachePolicyFactory [CachePolicyFactory])
    (import org.allbinary.logic.util.cache.PoolInterfaceFactory [PoolInterfaceFactory])
    (import org.allbinary.logic.util.cache.PoolTypeFactory [PoolTypeFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (setv STATIC_BLOCK "Static Block")
    (setv instance "BufferedImagePoolSingleton")
    (try
      (logUtil.putF commonStrings.START instance STATIC_BLOCK)
      (setv BufferedImagePoolSingleton.poolInterface (PoolInterfaceFactory.getInstance (BufferedImageCacheableFactory) (. (PoolTypeFactory.getInstance) VECTOR_POOL) (. (CachePolicyFactory.getInstance) MAX_TIME_THOUSAND_MAX)))
      (logUtil.putF commonStrings.END instance STATIC_BLOCK)
      (except [e Exception]
        (logUtil.put commonStrings.EXCEPTION instance STATIC_BLOCK e)))
    None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.util.cache.PoolInterface [PoolInterface])
    (return BufferedImagePoolSingleton.poolInterface)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.cache.CachePolicyFactory import CachePolicyFactory
; from org.allbinary.logic.util.cache.PoolInterface import PoolInterface
; from org.allbinary.logic.util.cache.PoolInterfaceFactory import PoolInterfaceFactory
; from org.allbinary.logic.util.cache.PoolTypeFactory import PoolTypeFactory
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.media.image.cache.BufferedImageCacheableFactory [BufferedImageCacheableFactory])
(lazy_static_block BufferedImagePoolSingleton #("poolInterface") BufferedImagePoolSingleton._static_init)

