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
; package org.allbinary.string
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CommonSeps []
  (setv #^ CommonSeps instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv self.NEW_LINE "\n")
    (setv self.SEMICOLON ";")
    (setv self.EQUALS "=")
    (setv self.SPACE " ")
    (setv self.COMMA ",")
    (setv self.COLON ":")
    (setv self.PERIOD ".")
    (setv self.UNDERSCORE "_")
    (setv self.COLON_SEP (str (. (StringMaker) (append self.COLON) (append self.SPACE))))
    (setv self.COMMA_SEP (str (. (StringMaker) (append self.COMMA) (append self.SPACE))))
    (setv self.PARENTHESIS_OPEN "(")
    (setv self.PARENTHESIS_CLOSE ")")
    (setv self.BRACE_OPEN "{")
    (setv self.BRACE_CLOSE "}")
    (setv self.BRACKET_OPEN "[")
    (setv self.BRACKET_CLOSE "]")
    (setv self.DASH "-")
    (setv self.PERCENT "%")
    (setv self.AMPERSAND "&")
    (setv self.FORWARD_SLASH "/")
    (setv self.BACK_SLASH "\\")
    (setv self.QUESTION "?")
    (setv self.QUOTE "\"")
    (setv self.QUOTE_END "\",")
    (setv self.COMMENT "//")
    (setv self.INDENT "    ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return CommonSeps.instance)))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.string.StringMaker import StringMaker
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsProperty import JsProperty
(defn _CommonSeps_instance []
  (return (CommonSeps)))

(lazy_static CommonSeps "instance" _CommonSeps_instance)

