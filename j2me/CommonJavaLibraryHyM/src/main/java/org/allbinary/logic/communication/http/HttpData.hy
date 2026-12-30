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
; package org.allbinary.logic.communication.http
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HttpData []
  (setv #^ HttpData instance None)
  (defn _init_fields [self]
    (when (not-in "EQUALS" (vars self))
      (setv self.EQUALS None))
    (when (not-in "PARAM_SEP" (vars self))
      (setv self.PARAM_SEP None))
    (when (not-in "URL_PARAM_SEP" (vars self))
      (setv self.URL_PARAM_SEP None))
    (setv self.URL_LABEL "Url: ")
    None)
  (defn [staticmethod] getInstance []
    (return HttpData.instance))
  (defn __init__ [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (__class__._init_fields self)
    (setv commonSeps (CommonSeps.getInstance))
    (setv self.EQUALS commonSeps.EQUALS)
    (setv self.PARAM_SEP commonSeps.AMPERSAND)
    (setv self.URL_PARAM_SEP commonSeps.QUESTION)
    None))

; from org.allbinary.string.CommonSeps import CommonSeps
(defn _HttpData_instance []
  (return (HttpData)))

(lazy_static HttpData "instance" _HttpData_instance)

