; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CacheTypeFactory []
  (setv #^ CacheTypeFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.NO_CACHE (CacheType (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv self.CACHE (CacheType (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv self.SET (CacheType (. (StringUtil.getInstance) EMPTY_STRING) "Set"))
    (setv self.CACHE_VECTOR (CacheType (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CacheTypeFactory.instance)))

; from org.allbinary.logic.string.StringUtil import StringUtil
(import org.allbinary.logic.util.cache.CacheType [CacheType])
(defn _CacheTypeFactory_instance []
  (return (CacheTypeFactory)))

(lazy_static CacheTypeFactory "instance" _CacheTypeFactory_instance)

