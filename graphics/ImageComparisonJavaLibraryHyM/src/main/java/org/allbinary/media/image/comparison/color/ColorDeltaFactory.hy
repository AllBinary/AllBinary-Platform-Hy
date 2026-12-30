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
; package org.allbinary.media.image.comparison.color
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static_block])
(defclass ColorDeltaFactory []
  (setv #^ AutomaticCacheInterface cacheInterface None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] _static_init []
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.util.cache.AutomaticCacheInterface [AutomaticCacheInterface])
    (import org.allbinary.logic.util.cache.CacheInterfaceFactory [CacheInterfaceFactory])
    (import org.allbinary.logic.util.cache.CachePolicyFactory [CachePolicyFactory])
    (import org.allbinary.logic.util.cache.CacheTypeFactory [CacheTypeFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (setv STATIC_BLOCK "Static Block")
    (setv instance "ColorDeltaFactory")
    (try
      (logUtil.putF commonStrings.START instance STATIC_BLOCK)
      (setv ColorDeltaFactory.cacheInterface (CacheInterfaceFactory.getInstance (. (CacheTypeFactory.getInstance) CACHE) (. (CachePolicyFactory.getInstance) THIRTY_MINUTES_TEN_THOUSAND_MAX)))
      (logUtil.putF commonStrings.END instance STATIC_BLOCK)
      (except [e Exception]
        (logUtil.put commonStrings.EXCEPTION instance STATIC_BLOCK e)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance [#^ int rgb1 #^ int rgb2]
    (import org.allbinary.media.image.comparison.color.ColorDelta [ColorDelta])
    (import org.allbinary.media.image.comparison.color.ColorDelta [ColorDelta])
    (setv colorDelta (ColorDeltaFactory.cacheInterface.get (ColorDelta.getKey rgb1 rgb2)))
    (when (is colorDelta None)
      (setv colorDelta (ColorDelta rgb1 rgb2)))
    (return colorDelta)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.cache.AutomaticCacheInterface import AutomaticCacheInterface
; from org.allbinary.logic.util.cache.CacheInterfaceFactory import CacheInterfaceFactory
; from org.allbinary.logic.util.cache.CachePolicyFactory import CachePolicyFactory
; from org.allbinary.logic.util.cache.CacheTypeFactory import CacheTypeFactory
; from org.allbinary.string.CommonStrings import CommonStrings
(lazy_static_block ColorDeltaFactory #("cacheInterface") ColorDeltaFactory._static_init)

