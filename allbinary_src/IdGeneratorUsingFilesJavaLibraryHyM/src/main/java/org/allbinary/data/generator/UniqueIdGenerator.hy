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
(import threading)
(import org.allbinary.data.generator.IdGeneratorInterface [IdGeneratorInterface])
(defclass UniqueIdGenerator [IdGeneratorInterface]
  (setv #^ str EXT ".unq")
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.lockObject (object))
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "newFile" (vars self))
      (setv self.newFile None))
    (setv self.id 0)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn initialize [self #^ int value]
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.newFile.createNewFile)
      (setv idData (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile self.newFile)))
      (idData.writeLong value)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self "initialize" e))))
    None)
  (defn setFile [self #^ str filePathName #^ str name]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (with [(java_monitor self.lockObject)]
      (setv self.newFile (AbFile.createAbFile filePathName)))
    None)
  (defn getNext [self]
    (import org.allbinary.logic.io.AbDataInputStream [AbDataInputStream])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (setv idData None)
      (setv idOutData None)
      (try
        (setv idFile (AbFileInputStream.createFromAbFile self.newFile))
        (setv idData (AbDataInputStream idFile))
        (setv self.id (idData.readLong))
        (setv idOutFile (AbFileOutputStream.createFromAbFile self.newFile))
        (setv idOutData (AbDataOutputStream idOutFile))
        (idOutData.writeLong (if (and (<= (setx _jw (+ self.id 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
        (setv idLong (int self.id))
        (return (str idLong))
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
            (setv commonStrings (CommonStrings.getInstance))
            (self.logUtil.put commonStrings.EXCEPTION self "getNext" e))
          (return "Error"))
        (finally
          (. (StreamUtil.getInstance) (close idData))
          (. (StreamUtil.getInstance) (close idOutData)))))
    None))

; from java.io.IOException import IOException
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbDataInputStream import AbDataInputStream
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.AbFileInputStream import AbFileInputStream
; from org.allbinary.logic.io.AbFileOutputStream import AbFileOutputStream
; from org.allbinary.logic.io.DataOutputStreamFactory import DataOutputStreamFactory
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

