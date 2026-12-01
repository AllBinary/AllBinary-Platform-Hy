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
(defclass SmallDelete []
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
  (defn deleteAtStart [self start end]
    (import java.io.DataOutputStream [DataOutputStream])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv beginIndex 0)
      (setv endIndex 0)
      (setv beginIndex (self.string.find start))
      (setv endIndex (self.string.find end))
      (when (and (> endIndex beginIndex) (>= beginIndex 0) (>= endIndex 0) (< beginIndex 10) (< endIndex 525))
        (setv text (cut self.string endIndex (len self.string) None))
        (setv idFile (FileOutputStream self.fileName))
        (setv idOutData (DataOutputStream idFile))
        (idOutData.writeBytes text)
        (return True))
      (return False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (self.logUtil.put self.commonStrings.EXCEPTION self "deleteAtStart" e))
        (return False)))
    None)
  (defn deleteBetween [self start end newText]
    (import java.io.DataOutputStream [DataOutputStream])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv beginIndex 0)
      (setv endIndex 0)
      (setv beginIndex (self.string.find start))
      (setv endIndex (self.string.find end))
      (when (and (> endIndex beginIndex) (>= beginIndex 0) (>= endIndex 0) (< beginIndex 50) (< endIndex 425))
        (setv newStart (cut self.string 0 beginIndex None))
        (setv text (cut self.string (+ endIndex (len end)) (len self.string) None))
        (setv idFile (FileOutputStream self.fileName))
        (setv idOutData (DataOutputStream idFile))
        (idOutData.writeBytes (+ newStart newText text))
        (return True))
      (return False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) IDLOGGING))
          (self.logUtil.put self.commonStrings.EXCEPTION self "deleteAtStart" e))
        (return False)))
    None))

; from java.io.DataOutputStream import DataOutputStream
; from java.io.FileOutputStream import FileOutputStream
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFileSystem import AbFileSystem
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

