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
; package org.allbinary.logic.communication.log.config.type
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass LogConfigType []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "description" (vars self))
      (setv self.description None))
    None)
  (defn __init__ [self #^ str name #^ str description]
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.description description)
    None)
  (defn getName [self]
    (return self.name))
  (defn getDescription [self]
    (return self.description))
  (defn setName [self #^ str value]
    (setv self.name value)
    None)
  (defn setDescription [self #^ str value]
    (setv self.description value)
    None))


