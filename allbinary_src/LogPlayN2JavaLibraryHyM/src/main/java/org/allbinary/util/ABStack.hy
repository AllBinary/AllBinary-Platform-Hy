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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.util.Stack [Stack])
(defclass [java_inherited_overloads] ABStack [Stack]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn push [self #^ E item]
    (return (java_super_call (super) "push" item)))
  (defn pop [self]
    (return (java_super_call (super) "pop")))
  (defn peek [self]
    (return (java_super_call (super) "peek")))
  (defn empty [self]
    (return (java_super_call (super) "empty")))
  (defn search [self #^ object obj]
    (return (java_super_call (super) "search" obj)))
  (defn removeElement [self #^ object obj]
    (return (java_super_call (super) "removeElement" obj))))

; from jsinterop.annotations.JsType import JsType

