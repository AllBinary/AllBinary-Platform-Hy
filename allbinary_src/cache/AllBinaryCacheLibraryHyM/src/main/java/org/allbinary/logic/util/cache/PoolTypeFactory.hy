; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PoolTypeFactory []
  (setv #^ PoolTypeFactory instance None)
  (defn _init_fields [self]
    (setv self.VECTOR_POOL (PoolType (. (CacheTypeFactory.getInstance) NO_CACHE)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PoolTypeFactory.instance)))

(import org.allbinary.logic.util.cache.PoolType [PoolType])
(import org.allbinary.logic.util.cache.CacheTypeFactory [CacheTypeFactory])
(defn _PoolTypeFactory_instance []
  (return (PoolTypeFactory)))

(lazy_static PoolTypeFactory "instance" _PoolTypeFactory_instance)

