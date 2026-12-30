; 
; To change this license header, choose License Headers in Project Properties. 
; To change this template file, choose Tools | Templates 
; and open the template in the editor.  
; Generated Code Do Not Modify
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass TouchButtonResource []
  (defn _init_fields [self]
    (when (not-in "RESOURCE" (vars self))
      (setv self.RESOURCE None))
    (when (not-in "HINT" (vars self))
      (setv self.HINT None))
    None)
  (defn __init__ [self #^ str resource #^ str hint]
    (__class__._init_fields self)
    (setv self.RESOURCE resource)
    (setv self.HINT hint)
    None))


