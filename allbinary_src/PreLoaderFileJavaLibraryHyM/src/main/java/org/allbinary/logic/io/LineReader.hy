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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass LineReader []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "fileName" (vars self))
      (setv self.fileName None))
    (when (not-in "string" (vars self))
      (setv self.string None))
    (setv self.index 0)
    (when (not-in "idFile" (vars self))
      (setv self.idFile None))
    (when (not-in "idData" (vars self))
      (setv self.idData None))
    None)
  (defn __init__ [self #^ str fileName]
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (__class__._init_fields self)
    (try
      (setv bytes (* [0] 100000))
      (setv self.fileName fileName)
      (setv self.idFile (AbFileInputStream fileName))
      (self.idFile.read bytes)
      (setv self.string (java_new_string bytes))
      (except [e Exception]
        (self.logUtil.put (+ "File: " (if (is-not fileName None) fileName "null")) self "LineReader" e)
        (when True
          None)))
    None)
  (defn hasNext [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (try
      (setv nextIndex (java_index_of self.string (. (CommonSeps.getInstance) NEW_LINE) self.index))
      (when (= nextIndex (- 1))
        (return False))
      (return True)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "hasNext" e)
        (when True
          None)
        (return False)))
    None)
  (defn next [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (try
      (setv nextIndex (java_index_of self.string (. (CommonSeps.getInstance) NEW_LINE) self.index))
      (when (= nextIndex (- 1))
        (raise (Exception "next() should have been called first")))
      (setv temp (java_substring self.string self.index nextIndex))
      (setv self.index (if (and (<= (setx _jw (+ nextIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return temp)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "next" e)
        (when True
          None)
        (raise e)))
    None))

; from java.io.DataInputStream import DataInputStream
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings

