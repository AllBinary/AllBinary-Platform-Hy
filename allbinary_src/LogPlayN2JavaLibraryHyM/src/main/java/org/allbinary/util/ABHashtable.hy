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
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.util.Hashtable [Hashtable])
(defclass [java_inherited_overloads] ABHashtable [Hashtable]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn size [self]
    (return (java_super_call (super) "size")))
  (defn isEmpty [self]
    (return (java_super_call (super) "isEmpty")))
  (defn elements [self]
    (import java.util.Enumeration [Enumeration])
    (return (java_super_call (super) "elements")))
  (defn contains [self value]
    (return (java_super_call (super) "contains" value)))
  (defn containsValue [self value]
    (return (java_super_call (super) "containsValue" value)))
  (defn containsKey [self key]
    (return (java_super_call (super) "containsKey" key)))
  (defn get [self key]
    (return (java_super_call (super) "get" key)))
  (defn clear [self]
    (java_super_call (super) "clear")
    None)
  (defn clone [self]
    (return (java_super_call (super) "clone")))
  (defn toString [self]
    (return (java_super_call (super) "toString")))
  (defn __str__ [self]
    (return (self.toString)))
  (defn equals [self obj]
    (return (java_super_call (super) "equals" obj)))
  (defn __eq__ [self other]
    (return (self.equals other)))
  (defn hashCode [self]
    (return (java_super_call (super) "hashCode")))
  (defn __hash__ [self]
    (return (self.hashCode))))

; from java.util.Enumeration import Enumeration
; from jsinterop.annotations.JsType import JsType

