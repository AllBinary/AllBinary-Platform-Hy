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
; package org.allbinary.logic.java.characters
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CharacterSetData []
  (setv #^ CharacterSetData instance None)
  (defn _init_fields [self]
    (setv self.US_ASCII "US-ASCII")
    (setv self.ISO_8859_1 "ISO-8859-1")
    (setv self.UTF_8 "UTF-8")
    (setv self.UTF_16 "UTF-16")
    (setv self.UTF_16BE "UTF-16BE")
    (setv self.UTF_16LE "UTF-16LE")
    None)
  (defn [staticmethod] getInstance []
    (return CharacterSetData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _CharacterSetData_instance []
  (return (CharacterSetData)))

(lazy_static CharacterSetData "instance" _CharacterSetData_instance)

