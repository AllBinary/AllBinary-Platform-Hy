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
(import org.allbinary.logic.util.cache.BaseBasicArrayListCache [BaseBasicArrayListCache])
(import org.allbinary.logic.util.cache.CacheInterface [CacheInterface])
(defclass [java_inherited_overloads] IndexedBasicArrayListCache [#* (java_bases BaseBasicArrayListCache CacheInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "size" 0))
    (. (vars self) (setdefault "index" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.size 0)
    (setv self.index 0)
    None)
  (defn [staticmethod] createCache [size]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv indexedBasicArrayListCache (IndexedBasicArrayListCache))
    (indexedBasicArrayListCache.init size)
    (return indexedBasicArrayListCache))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn init [self size]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (< self.size size)
      (self.list_.ensureCapacity size)
      (for [index (range (- size 1) (- self.size 1) (- 1))]
        (self.addDefault))
      (setv self.size size))
    None)
  (defn getAt [self index]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (get self.list_.objectArray index)))
  (defn addDefault [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    None)
  (defn addObject [self anyType]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.list_.add anyType)
    None)
  (defn add [self cacheableInterface]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.list_.add cacheableInterface)
    None)
  (defn addArray [self cacheableInterfaces]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (raise (Exception "No Imple")))
  (defn clear [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv self.index 0)
    None))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.string.CommonStrings import CommonStrings
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from jsinterop.annotations.JsProperty import JsProperty

