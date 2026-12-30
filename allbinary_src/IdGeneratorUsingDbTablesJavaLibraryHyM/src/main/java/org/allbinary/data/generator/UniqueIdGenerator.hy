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
; package org.allbinary.data.generator
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import threading)
(import org.allbinary.data.generator.IdGeneratorInterface [IdGeneratorInterface])
(defclass UniqueIdGenerator [IdGeneratorInterface]
  (setv #^ str EXT ".unq")
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.lockObject (object))
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "idGeneratorEntity" (vars self))
      (setv self.idGeneratorEntity None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self]
    (import org.allbinary.data.tables.generator.IdGeneratorEntity [IdGeneratorEntity])
    (import org.allbinary.data.tables.generator.IdGeneratorEntityFactory [IdGeneratorEntityFactory])
    (__class__._init_fields self)
    (setv self.idGeneratorEntity (IdGeneratorEntityFactory.getInstance))
    None)
  (defn initialize [self #^ int value]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv vector (BasicArrayListD))
      (vector.add self.name)
      (vector.add (str value))
      (self.idGeneratorEntity.insert vector)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self "initialize" e))))
    None)
  (defn setFile [self #^ str filePathName #^ str name]
    (with [(java_monitor self.lockObject)]
      (setv self.name name))
    None)
  (defn getNext [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (try
        (setv idLong (self.idGeneratorEntity.get self.name))
        (setv newValue (if (and (<= (setx _jw (+ (int idLong) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
        (self.idGeneratorEntity.update self.name newValue)
        (return (str idLong))
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
            (setv commonStrings (CommonStrings.getInstance))
            (self.logUtil.put commonStrings.EXCEPTION self "getNext" e))
          (return "Error"))))
    None))

; from java.io.IOException import IOException
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tables.generator.IdGeneratorEntity import IdGeneratorEntity
; from org.allbinary.data.tables.generator.IdGeneratorEntityFactory import IdGeneratorEntityFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

