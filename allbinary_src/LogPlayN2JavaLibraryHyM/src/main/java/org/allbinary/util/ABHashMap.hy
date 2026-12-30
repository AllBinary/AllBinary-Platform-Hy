; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
; package org.allbinary.util
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.util.HashMap [HashMap])
(defclass [java_inherited_overloads] ABHashMap [HashMap]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn size [self]
    (return (java_super_call (super) "size")))
  (defn isEmpty [self]
    (return (java_super_call (super) "isEmpty")))
  (defn get [self #^ object key]
    (return (java_super_call (super) "get" key)))
  (defn containsKey [self #^ object key]
    (return (java_super_call (super) "containsKey" key)))
  (defn put [self #^ K key #^ V value]
    (return (java_super_call (super) "put" key value)))
  (defn putAll [self #^ (get Map #(object object)) map]
    (import java.util.Map [Map])
    (java_super_call (super) "putAll" map)
    None)
  (defn remove [self #^ object key]
    (return (java_super_call (super) "remove" key)))
  (defn clear [self]
    (java_super_call (super) "clear")
    None)
  (defn containsValue [self #^ object value]
    (return (java_super_call (super) "containsValue" value)))
  (defn keySet [self]
    (import java.util.Set [Set])
    (return (java_super_call (super) "keySet")))
  (defn entrySet [self]
    (import java.util.Map [Map])
    (import java.util.Set [Set])
    (return (java_super_call (super) "entrySet")))
  (defn getOrDefault [self #^ object key #^ V defaultValue]
    (return (java_super_call (super) "getOrDefault" key defaultValue)))
  (defn putIfAbsent [self #^ K key #^ V value]
    (return (java_super_call (super) "putIfAbsent" key value)))
  (defn clone [self]
    (return (java_super_call (super) "clone"))))

; from java.util.Map import Map
; from java.util.Set import Set
; from jsinterop.annotations.JsType import JsType

