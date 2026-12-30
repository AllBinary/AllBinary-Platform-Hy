; 
; To change this license header, choose License Headers in Project Properties. 
; To change this template file, choose Tools | Templates 
; and open the template in the editor.  
; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass JTreeInterfaceFactory []
  (setv #^ JTreeInterfaceFactory instance None)
  (defn _init_fields [self]
    (when (not-in "jTreeInterface" (vars self))
      (setv self.jTreeInterface None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return JTreeInterfaceFactory.instance))
  (defn set [self #^ JTreeInterface jTreeInterface]
    (setv self.jTreeInterface jTreeInterface)
    None)
  (defn getJTreeInterface [self]
    (return self.jTreeInterface)))

(defn _JTreeInterfaceFactory_instance []
  (return (JTreeInterfaceFactory)))

(lazy_static JTreeInterfaceFactory "instance" _JTreeInterfaceFactory_instance)

