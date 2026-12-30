; Generated Code Do Not Modify
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.input.Input [Input])
(defclass [java_inherited_overloads] AndroidGameKey [Input]
  (defn __init__ [self #^ int keyCode #^ str name]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (. (super) (__init__ keyCode name))
    (setv inputFactory (InputFactory.getInstance))
    (setv (get inputFactory.inputIntegerArray (self.getId)) self)
    None)
  (defn toString [self]
    (return (+ "AndroidGameKey: " (if (is-not (setx _js (java_super_call (super) "toString")) None) _js "null"))))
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

; from org.allbinary.logic.string.StringUtil import StringUtil

