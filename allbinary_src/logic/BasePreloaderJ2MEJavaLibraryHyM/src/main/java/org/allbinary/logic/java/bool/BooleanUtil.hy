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
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BooleanUtil []
  (setv #^ BooleanUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (setv self.tsUtil (TsUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return BooleanUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getFromString [self #^ str booleanString]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (setv booleanFactory (BooleanFactory.getInstance))
    (when (stringValidationUtil.isEmpty booleanString)
      (return False))
    (setv booleanStringLowerCase (booleanString.lower))
    (cond
      (= (- (> booleanStringLowerCase booleanFactory.TRUE_STRING) (< booleanStringLowerCase booleanFactory.TRUE_STRING)) 0)
        (return True)
      (= (- (> booleanStringLowerCase booleanFactory.FALSE_STRING) (< booleanStringLowerCase booleanFactory.FALSE_STRING)) 0)
        (return False)
      True
        (raise (Exception "Invalid booleanString - Must be true or false")))
    None)
  (defn isStringBoolean [self #^ str booleanString]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (setv booleanFactory (BooleanFactory.getInstance))
    (setv booleanStringLowerCase (booleanString.lower))
    (when (or (= (java_compare_to booleanStringLowerCase booleanFactory.TRUE_STRING) 0) (= (java_compare_to booleanStringLowerCase booleanFactory.FALSE_STRING) 0))
      (return True))
    (return False))
  (defn toStringFromBooleanArray [self #^ (get list bool) booleanArray]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringMaker (StringMaker))
    (setv size (len booleanArray))
    (for [index (range 0 size)]
      (stringMaker.appendboolean (get booleanArray index)))
    (return (str stringMaker))))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
(defn _BooleanUtil_instance []
  (return (BooleanUtil)))

(lazy_static BooleanUtil "instance" _BooleanUtil_instance)

