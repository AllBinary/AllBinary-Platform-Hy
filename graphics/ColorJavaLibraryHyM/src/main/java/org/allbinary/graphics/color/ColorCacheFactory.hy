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
; package org.allbinary.graphics.color
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static_block])
(defclass ColorCacheFactory []
  (setv #^ AutomaticCacheInterface cacheInterface None)
  (defn [staticmethod] _static_init []
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.util.cache.AutomaticCacheInterfaceFactory [AutomaticCacheInterfaceFactory])
    (import org.allbinary.logic.util.cache.CachePolicyFactory [CachePolicyFactory])
    (import org.allbinary.logic.util.cache.CacheTypeFactory [CacheTypeFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (setv STATIC_BLOCK "Static Block")
    (try
      (logUtil.putF commonStrings.START ColorCacheFactory STATIC_BLOCK)
      (setv ColorCacheFactory.cacheInterface (AutomaticCacheInterfaceFactory.getInstance (ColorCacheableFactory) (. (CacheTypeFactory.getInstance) CACHE) (. (CachePolicyFactory.getInstance) THIRTY_MINUTES_TEN_THOUSAND_MAX)))
      (logUtil.putF commonStrings.END ColorCacheFactory STATIC_BLOCK)
      (except [e Exception]
        (logUtil.put commonStrings.EXCEPTION ColorCacheFactory STATIC_BLOCK e)))
    None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.util.cache.AutomaticCacheInterface [AutomaticCacheInterface])
    (return ColorCacheFactory.cacheInterface)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.cache.AutomaticCacheInterface import AutomaticCacheInterface
; from org.allbinary.logic.util.cache.AutomaticCacheInterfaceFactory import AutomaticCacheInterfaceFactory
; from org.allbinary.logic.util.cache.CachePolicyFactory import CachePolicyFactory
; from org.allbinary.logic.util.cache.CacheTypeFactory import CacheTypeFactory
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.graphics.color.ColorCacheableFactory [ColorCacheableFactory])
(lazy_static_block ColorCacheFactory #("cacheInterface") ColorCacheFactory._static_init)

