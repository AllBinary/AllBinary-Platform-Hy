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
; package org.allbinary.media.image.comparison.pixel
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static_block])
(defclass PixelDeltaFactory []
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
    (setv instance "PixelDeltaFactory")
    (try
      (logUtil.putF commonStrings.START instance STATIC_BLOCK)
      (setv PixelDeltaFactory.cacheInterface (CacheInterfaceFactory.getInstance (. (CacheTypeFactory.getInstance) CACHE) (. (CachePolicyFactory.getInstance) THIRTY_MINUTES_TEN_THOUSAND_MAX)))
      (logUtil.putF commonStrings.END instance STATIC_BLOCK)
      (except [e Exception]
        (logUtil.put commonStrings.EXCEPTION instance STATIC_BLOCK e)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance [#^ int x #^ int y #^ int rgb1 #^ int rgb2]
    (import org.allbinary.media.image.comparison.pixel.PixelDelta [PixelDelta])
    (import org.allbinary.media.image.comparison.pixel.PixelDelta [PixelDelta])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.media.image.comparison.color.ColorDelta [ColorDelta])
    (import org.allbinary.media.image.comparison.color.ColorDeltaFactory [ColorDeltaFactory])
    (setv point (. (PointFactory.getInstance) (createXY x y)))
    (setv colorDelta (ColorDeltaFactory.getInstance rgb1 rgb2))
    (setv pixelDelta (PixelDeltaFactory.cacheInterface.get (PixelDelta.getKey point colorDelta)))
    (when (is pixelDelta None)
      (setv pixelDelta (PixelDelta point colorDelta)))
    (return pixelDelta)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.cache.AutomaticCacheInterface import AutomaticCacheInterface
; from org.allbinary.logic.util.cache.CacheInterfaceFactory import CacheInterfaceFactory
; from org.allbinary.logic.util.cache.CachePolicyFactory import CachePolicyFactory
; from org.allbinary.logic.util.cache.CacheTypeFactory import CacheTypeFactory
; from org.allbinary.media.image.comparison.color.ColorDelta import ColorDelta
; from org.allbinary.media.image.comparison.color.ColorDeltaFactory import ColorDeltaFactory
; from org.allbinary.string.CommonStrings import CommonStrings
(lazy_static_block PixelDeltaFactory #("cacheInterface") PixelDeltaFactory._static_init)

