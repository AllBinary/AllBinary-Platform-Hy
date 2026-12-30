; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.io.OutputStream [OutputStream])
(defclass [java_inherited_overloads] NullOutputStream [OutputStream]
  (setv #^ NullOutputStream NULL_OUTPUT_STREAM None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn write_j1 [self #^ int b]
    None)
  (defn write_j3 [self #^ (get list int) b #^ int off #^ int len_]
    None)
  (defn write [self #* args]
    (setv implementation (__class__.__dict__.get (+ "write_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (write #* args))))
  (defn close [self]
    None))

; from java.io.IOException import IOException
(defn _NullOutputStream_NULL_OUTPUT_STREAM []
  (return (NullOutputStream)))

(lazy_static NullOutputStream "NULL_OUTPUT_STREAM" _NullOutputStream_NULL_OUTPUT_STREAM)

