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
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass SmallInsert []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "fileName" (vars self))
      (setv self.fileName None))
    (when (not-in "string" (vars self))
      (setv self.string None))
    None)
  (defn __init__ [self #^ str fileName]
    (import org.allbinary.logic.io.file.AbFileSystem [AbFileSystem])
    (__class__._init_fields self)
    (setv self.fileName fileName)
    (setv self.string (. (AbFileSystem.getInstance) (readAsString fileName)))
    None)
  (defn atBeginning [self #^ str text]
    (import java.io.DataOutputStream [DataOutputStream])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv idFile (FileOutputStream self.fileName))
      (setv idOutData (DataOutputStream idFile))
      (idOutData.writeBytes (+ (if (is-not text None) text "null") (if (is-not self.string None) self.string "null")))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (self.logUtil.put self.commonStrings.EXCEPTION self "insertAtBeginning" e))
        (return False)))
    None)
  (defn after [self #^ str text #^ str after]
    (import java.io.DataOutputStream [DataOutputStream])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv index (self.string.find after))
      (when (< index 0)
        (print (+ "No such start: " (if (is-not after None) after "null") " in: " (if (is-not self.string None) self.string "null")))
        (return False))
      (setv index (if (and (<= (setx _jw (+ index (len after))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv start (java_substring self.string 0 index))
      (setv end (java_substring self.string (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (len self.string)))
      (setv idFile (FileOutputStream self.fileName))
      (setv idOutData (DataOutputStream idFile))
      (idOutData.writeBytes (+ (if (is-not start None) start "null") (if (is-not text None) text "null") (if (is-not end None) end "null")))
      (idOutData.close)
      (idFile.close)
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (self.logUtil.put self.commonStrings.EXCEPTION self "after" e))
        (return False)))
    None)
  (defn atEnd [self #^ str text]
    (import java.io.DataOutputStream [DataOutputStream])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv idFile (FileOutputStream self.fileName))
      (setv idOutData (DataOutputStream idFile))
      (idOutData.writeBytes (+ (if (is-not self.string None) self.string "null") (if (is-not text None) text "null")))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (self.logUtil.put self.commonStrings.EXCEPTION self "insertAtEnd" e))
        (return False)))
    None))

; from java.io.DataOutputStream import DataOutputStream
; from java.io.FileOutputStream import FileOutputStream
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFileSystem import AbFileSystem
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

