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
(import java.util.HashMap [HashMap])
(defclass [java_inherited_overloads] ABHashMap [HashMap]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn size [self]
    (return (java_super_call (super) "size")))
  (defn isEmpty [self]
    (return (java_super_call (super) "isEmpty")))
  (defn get [self key]
    (return (java_super_call (super) "get" key)))
  (defn containsKey [self key]
    (return (java_super_call (super) "containsKey" key)))
  (defn put [self key value]
    (return (java_super_call (super) "put" key value)))
  (defn putAll [self map]
    (import java.util.Map [Map])
    (java_super_call (super) "putAll" map)
    None)
  (defn remove [self key]
    (return (java_super_call (super) "remove" key)))
  (defn clear [self]
    (java_super_call (super) "clear")
    None)
  (defn containsValue [self value]
    (return (java_super_call (super) "containsValue" value)))
  (defn keySet [self]
    (import java.util.Set [Set])
    (return (java_super_call (super) "keySet")))
  (defn entrySet [self]
    (import java.util.Map [Map])
    (import java.util.Set [Set])
    (return (java_super_call (super) "entrySet")))
  (defn getOrDefault [self key defaultValue]
    (return (java_super_call (super) "getOrDefault" key defaultValue)))
  (defn putIfAbsent [self key value]
    (return (java_super_call (super) "putIfAbsent" key value)))
  (defn clone [self]
    (return (java_super_call (super) "clone"))))

; from java.util.Map import Map
; from java.util.Set import Set
; from jsinterop.annotations.JsType import JsType

