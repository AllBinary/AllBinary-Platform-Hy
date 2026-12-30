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
; package org.allbinary.logic.string
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StringValidationUtil []
  (setv #^ StringValidationUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return StringValidationUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn containsSpaces [self #^ str value]
    (when (>= (value.find " ") 0)
      (return True))
    (return False))
  (defn isNumber [self #^ str value]
    (setv numberOfDecimalPoints 0)
    (for [index (range 0 (len value))]
      (setv digit (get value index))
      (when (and (not (self.isNumberFromChar digit)) (!= digit "."))
        (return False))
      (when (= digit ".")
        (setv numberOfDecimalPoints (if (!= numberOfDecimalPoints 2147483647) (+ numberOfDecimalPoints 1) (- 2147483648)))
        (when (> numberOfDecimalPoints 1)
          (return False))))
    (return True))
  (defn isNumberFromChar [self #^ str digit]
    (when (and (!= digit "0") (!= digit "1") (!= digit "2") (!= digit "3") (!= digit "4") (!= digit "5") (!= digit "6") (!= digit "7") (!= digit "8") (!= digit "9"))
      (return False))
    (return True))
  (defn isValidRequired [self #^ str value #^ int min #^ int max]
    (when (or (< (len value) min) (> (len value) max))
      (return False))
    (return True))
  (defn isValidRequiredNumber [self #^ str value #^ int min #^ int max]
    (when (or (self.isEmpty value) (< (len value) min) (> (len value) max))
      (return False))
    (when (not (self.isNumber value))
      (return False))
    (return True))
  (defn isValidNotRequired [self #^ str value #^ int min #^ int max]
    (when (> (len value) 0)
      (when (or (< (len value) min) (> (len value) max))
        (return False)))
    (return True))
  (defn isValidNotRequiredNumber [self #^ str value #^ int min #^ int max]
    (when (> (len value) 0)
      (when (or (= (- (> value self.stringUtil.NULL_STRING) (< value self.stringUtil.NULL_STRING)) 0) (< (len value) min) (> (len value) max))
        (return False))
      (when (not (self.isNumber value))
        (return False)))
    (return True))
  (defn isEmpty [self #^ str string]
    (if (and (!= (- (> string self.stringUtil.NULL_STRING) (< string self.stringUtil.NULL_STRING)) 0) (!= (- (> string self.stringUtil.EMPTY_STRING) (< string self.stringUtil.EMPTY_STRING)) 0))
      (return False)
      (return True))
    None))

; from org.allbinary.TsUtil import TsUtil
(import org.allbinary.logic.string.StringUtil [StringUtil])
(defn _StringValidationUtil_instance []
  (return (StringValidationUtil)))

(lazy_static StringValidationUtil "instance" _StringValidationUtil_instance)

