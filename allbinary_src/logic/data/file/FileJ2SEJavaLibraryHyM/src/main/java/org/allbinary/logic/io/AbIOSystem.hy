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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbIOSystem []
  (setv #^ AbIOSystem instance None)
  (defn _init_fields [self]
    (setv self.type_ "java.io")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AbIOSystem.instance))
  (defn getType [self]
    (return self.type_))
  (defn isType [self #^ str type_]
    (if (= (java_compare_to self.type_ type_) 0)
      (return True)
      (return False))
    None))

(defn _AbIOSystem_instance []
  (return (AbIOSystem)))

(lazy_static AbIOSystem "instance" _AbIOSystem_instance)

