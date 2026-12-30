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
; package org.allbinary.data
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CamelCaseUtil []
  (setv #^ CamelCaseUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.commonSeps (CommonSeps.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CamelCaseUtil.instance))
  (defn getAsCamelCase [self #^ str string #^ StringMaker stringBuilder]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.string.tokens.Tokenizer [Tokenizer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (stringBuilder.delete 0 (stringBuilder.length))
    (setv list_ (BasicArrayListD))
    (setv tokenizer (Tokenizer self.commonSeps.UNDERSCORE))
    (tokenizer.getTokensFromString string list_)
    (setv size (list_.size))
    (setv word None)
    (for [i (range 0 size)]
      (setv word (list_.get i))
      (setv word (if (stringValidationUtil.isEmpty word) word (str (. (StringMaker) (appendchar (. (get word 0) (upper))) (append (. (java_substring word 1) (lower)))))))
      (stringBuilder.append word))
    (return (str stringBuilder))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.string.tokens.Tokenizer import Tokenizer
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _CamelCaseUtil_instance []
  (return (CamelCaseUtil)))

(lazy_static CamelCaseUtil "instance" _CamelCaseUtil_instance)

