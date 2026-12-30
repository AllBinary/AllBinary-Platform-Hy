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
; package org.allbinary.logic.communication.http.request
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HttpRequestUtil []
  (setv #^ HttpRequestUtil instance None)
  (defn [staticmethod] getInstance []
    (return HttpRequestUtil.instance))
  (defn __init__ [self]
    None)
  (defn getLastSeparatorIndex [self #^ str requestPath]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (setv beginIndex (requestPath.rfind (. (AbPathData.getInstance) SEPARATOR)))
    (when (< beginIndex 0)
      (setv beginIndex (requestPath.rfind "\\")))
    (return beginIndex))
  (defn generateFileName [self #^ str requestPath]
    (setv beginIndex (self.getLastSeparatorIndex requestPath))
    (if (< beginIndex 0)
      (return requestPath)
      (return (java_substring requestPath (if (and (<= (setx _jw (+ beginIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    None))

; from org.allbinary.logic.io.path.AbPathData import AbPathData
(defn _HttpRequestUtil_instance []
  (return (HttpRequestUtil)))

(lazy_static HttpRequestUtil "instance" _HttpRequestUtil_instance)

