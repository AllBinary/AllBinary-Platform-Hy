; 
; AllBinary Open License Version 1 
; Copyright (c) 2007 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass PoolType []
  (defn _init_fields [self]
    (when (not-in "cacheType" (vars self))
      (setv self.cacheType None))
    None)
  (defn __init__ [self #^ CacheType cacheType]
    (__class__._init_fields self)
    (setv self.cacheType cacheType)
    None)
  (defn getCacheType [self]
    (return self.cacheType))
  (defn toString [self]
    (setv POOL_TYPE "PoolType: ")
    (return (+ (if (is-not POOL_TYPE None) POOL_TYPE "null") (if (is-not (setx _js (str (self.getCacheType))) None) _js "null"))))
  (defn __str__ [self]
    (return (self.toString))))


