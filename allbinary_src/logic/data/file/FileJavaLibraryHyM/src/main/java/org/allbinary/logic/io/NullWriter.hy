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
(import java.io.Writer [Writer])
(defclass [java_inherited_overloads] NullWriter [Writer]
  (setv #^ NullWriter NULL_WRITER None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn write_j1_1 [self #^ int c]
    None)
  (defn write_j3_1 [self #^ (get list str) cbuf #^ int off #^ int len_]
    None)
  (defn write_j1_2 [self #^ str str_]
    None)
  (defn write_j3_2 [self #^ str str_ #^ int off #^ int len_]
    None)
  (defn write [self #* args]
    (when (and (= (len args) 1) True (isinstance (get args 0) int) (not (isinstance (get args 0) bool)))
      (return ((. (get __class__.__dict__ "write_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "write_j1_2") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 3) True (or (is (get args 0) None) (and (isinstance (get args 0) list) (or (= (len (get args 0)) 0) (isinstance (get (get args 0) 0) str)))) (isinstance (get args 1) int) (not (isinstance (get args 1) bool)) (isinstance (get args 2) int) (not (isinstance (get args 2) bool)))
      (return ((. (get __class__.__dict__ "write_j3_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "write_j3_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "write_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (write #* args))))
  (defn flush [self]
    None)
  (defn close [self]
    None))

; from java.io.IOException import IOException
(defn _NullWriter_NULL_WRITER []
  (return (NullWriter)))

(lazy_static NullWriter "NULL_WRITER" _NullWriter_NULL_WRITER)

