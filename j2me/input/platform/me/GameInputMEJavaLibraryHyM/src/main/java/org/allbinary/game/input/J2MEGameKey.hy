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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.input.Input [Input])
(defclass [java_inherited_overloads] J2MEGameKey [Input]
  (defn __init__ [self #^ int key #^ str keyName]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (. (super) (__init__ key keyName))
    (setv id (self.getId))
    (when (>= id 0)
      (setv inputFactory (InputFactory.getInstance))
      (inputFactory.add id self))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append "J2MEGameKey: ") (append (java_super_call (super) "toString"))))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn [staticmethod] getString [#^ int keyCode]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv input (. (InputFactory.getInstance) (getInstanceById keyCode)))
    (if (is-not input None)
      (return (input.getName))
      (return (. (StringUtil.getInstance) EMPTY_STRING)))
    None))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil

