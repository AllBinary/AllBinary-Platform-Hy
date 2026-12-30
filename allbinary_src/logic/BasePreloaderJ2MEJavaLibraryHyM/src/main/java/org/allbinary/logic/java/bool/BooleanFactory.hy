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
; package org.allbinary.logic.java.bool
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BooleanFactory []
  (setv #^ BooleanFactory instance None)
  (defn _init_fields [self]
    (setv self.TRUE True)
    (setv self.FALSE False)
    (setv self.TRUE_STRING (str self.TRUE))
    (setv self.FALSE_STRING (str self.FALSE))
    (setv self.YES "yes")
    (setv self.NO "no")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BooleanFactory.instance))
  (defn toStringb [self #^ bool bool]
    (if bool
      (return self.TRUE_STRING)
      (return self.FALSE_STRING))
    None))

(defn _BooleanFactory_instance []
  (return (BooleanFactory)))

(lazy_static BooleanFactory "instance" _BooleanFactory_instance)

