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
(import threading)
(import org.allbinary.data.generator.IdGeneratorInterface [IdGeneratorInterface])
(defclass UniqueIdGenerator [IdGeneratorInterface]
  (setv #^ str EXT ".unq")
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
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
  (defn initialize [self value]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv vector (BasicArrayListD))
      (vector.add self.name)
      (vector.add (str (str value)))
      (self.idGeneratorEntity.insert vector)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self "initialize" e))))
    None)
  (defn setFile [self filePathName name]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_setFile_unlocked") (__get__ self __class__)) filePathName name)))
    None)
  (defn _setFile_unlocked [self filePathName name]
    (setv self.name name)
    None)
  (defn getNext [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getNext_unlocked") (__get__ self __class__)))))
    None)
  (defn _getNext_unlocked [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv idLong (self.idGeneratorEntity.get self.name))
      (setv newValue (str (+ (int idLong) 1)))
      (self.idGeneratorEntity.update self.name newValue)
      (return (str idLong))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self "getNext" e))
        (return "Error")))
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

