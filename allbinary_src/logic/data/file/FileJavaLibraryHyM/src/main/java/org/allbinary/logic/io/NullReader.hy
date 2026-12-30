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
(import java.io.Reader [Reader])
(defclass [java_inherited_overloads] NullReader [Reader]
  (setv #^ NullReader NULL_READER None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn read_j0 [self]
    (return (- 1)))
  (defn read_j3 [self #^ (get list str) cbuf #^ int off #^ int len_]
    (return (- 1)))
  (defn read [self #* args]
    (setv implementation (__class__.__dict__.get (+ "read_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (read #* args))))
  (defn ready [self]
    (return False))
  (defn skip [self #^ long n]
    (return 0))
  (defn close [self]
    None))

; from java.io.IOException import IOException
(defn _NullReader_NULL_READER []
  (return (NullReader)))

(lazy_static NullReader "NULL_READER" _NullReader_NULL_READER)

