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
; package org.allbinary.logic.string.tokens
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass Tokenizer []
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (not-in "sep" (vars self))
      (setv self.sep None))
    (setv self.endSep (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self #^ str sep]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (when (= (- (> sep (. (StringUtil.getInstance) EMPTY_STRING)) (< sep (. (StringUtil.getInstance) EMPTY_STRING))) 0)
      (raise (Exception "Sep provided is not valid")))
    (setv self.sep sep)
    None)
  (defn setSep [self #^ str sep]
    (setv self.sep sep)
    None)
  (defn setEndSep [self #^ str endSep]
    (setv self.endSep endSep)
    None)
  (defn getInsideSep [self #^ str string]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv tokenList (BasicArrayListD))
    (setv index 0)
    (setv size (len string))
    (while (< index size)
      (setv index (java_index_of string self.sep index))
      (if (!= index (- 1))
        (do
          (setv end (java_index_of string self.endSep (if (and (<= (setx _jw (+ index (len self.sep))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
          (if (!= end (- 1))
            (do
              (tokenList.add (java_substring string (if (and (<= (setx _jw (+ index (len self.sep))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- end (- (len self.endSep) 1))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
              (setv index (if (and (<= (setx _jw (+ end (len self.endSep))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
            None))
        (break)))
    (return tokenList))
  (defn getTokensFromString [self #^ str string #^ BasicArrayList tokenVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv index 0)
    (setv end 0)
    (while (< index (len string))
      (setv end (java_index_of string self.sep index))
      (if (!= end (- 1))
        (do
          (tokenVector.add (java_substring string index end))
          (setv index (if (and (<= (setx _jw (+ end (len self.sep))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (do
          (tokenVector.add (java_substring string index (len string)))
          (break))))
    (return tokenVector))
  (defn getTokens [self #^ BasicArrayList stringVector]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv tokenHashtable (. (StdUtil.getInstance) (createHashtable)))
    (setv string (. (StringUtil.getInstance) EMPTY_STRING))
    (setv end 0)
    (setv size (stringVector.size))
    (for [index (range 0 size)]
      (setv string (get stringVector.objectArray index))
      (setv end (string.find self.sep))
      (when (>= end 0)
        (tokenHashtable.put (java_substring string 0 end) (java_substring string (if (and (<= (setx _jw (+ end 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (len string)))))
    (return tokenHashtable)))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

