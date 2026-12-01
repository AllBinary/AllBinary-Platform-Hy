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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.util.BasicArrayListD [BasicArrayListD])
(import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
(defclass [java_inherited_overloads] BasicArrayListCacheable [#* (java_bases BasicArrayListD CacheableInterface)]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn getKey [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING))))

; from org.allbinary.logic.string.StringUtil import StringUtil

