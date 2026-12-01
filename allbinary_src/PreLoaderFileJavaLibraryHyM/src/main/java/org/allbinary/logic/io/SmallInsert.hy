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
  (defn __init__ [self fileName]
    (import org.allbinary.logic.io.file.AbFileSystem [AbFileSystem])
    (__class__._init_fields self)
    (setv self.fileName fileName)
    (setv self.string (. (AbFileSystem.getInstance) (readAsString fileName)))
    None)
  (defn atBeginning [self text]
    (import java.io.DataOutputStream [DataOutputStream])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv idFile (FileOutputStream self.fileName))
      (setv idOutData (DataOutputStream idFile))
      (idOutData.writeBytes (+ text self.string))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (self.logUtil.put self.commonStrings.EXCEPTION self "insertAtBeginning" e))
        (return False)))
    None)
  (defn after [self text after]
    (import java.io.DataOutputStream [DataOutputStream])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv index (self.string.find after))
      (when (< index 0)
        (print (+ "No such start: " after " in: " self.string))
        (return False))
      (setv index (+ index (len after)))
      (setv start (cut self.string 0 index None))
      (setv end (cut self.string (+ index 1) (len self.string) None))
      (setv idFile (FileOutputStream self.fileName))
      (setv idOutData (DataOutputStream idFile))
      (idOutData.writeBytes (+ start text end))
      (idOutData.close)
      (idFile.close)
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (self.logUtil.put self.commonStrings.EXCEPTION self "after" e))
        (return False)))
    None)
  (defn atEnd [self text]
    (import java.io.DataOutputStream [DataOutputStream])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv idFile (FileOutputStream self.fileName))
      (setv idOutData (DataOutputStream idFile))
      (idOutData.writeBytes (+ self.string text))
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

