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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CachePolicyFactory []
  (setv #^ CachePolicyFactory instance None)
  (defn _init_fields [self]
    (setv self.NAME "lru")
    (setv self.MAX_TIME_THOUSAND_MAX (CachePolicy self.NAME 9223372036854775807 1000))
    (setv self.THIRTY_MINUTES_TEN_THOUSAND_MAX (CachePolicy self.NAME (* 1000 60 30) 10000))
    (setv self.THIRTY_MINUTES_FIFTY_THOUSAND_MAX (CachePolicy self.NAME (* 1000 60 30) 100000))
    (setv self.ONE_MINUTE_FIVE_MAX (CachePolicy self.NAME (* 1000 60 1) 5))
    (setv self.ONE_MINUTE_TEN_MAX (CachePolicy self.NAME (* 1000 60 1) 10))
    (setv self.ONE_MINUTE_ONE_HUNDRED_MAX (CachePolicy self.NAME (* 1000 60 1) 100))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CachePolicyFactory.instance)))

(import org.allbinary.logic.util.cache.CachePolicy [CachePolicy])
(defn _CachePolicyFactory_instance []
  (return (CachePolicyFactory)))

(lazy_static CachePolicyFactory "instance" _CachePolicyFactory_instance)

