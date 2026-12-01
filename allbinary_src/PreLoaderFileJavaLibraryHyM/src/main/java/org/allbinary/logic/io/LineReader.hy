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
  (defn __init__ [self fileName]
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (__class__._init_fields self)
    (try
      (setv bytes (* [0] 100000))
      (setv self.fileName fileName)
      (setv self.idFile (AbFileInputStream fileName))
      (self.idFile.read bytes)
      (setv self.string (. (bytes bytes) (decode)))
      (except [e Exception]
        (self.logUtil.put (+ "File: " fileName) self "LineReader" e)
        (when True
          None)))
    None)
  (defn hasNext [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (try
      (setv nextIndex (self.string.find (. (CommonSeps.getInstance) NEW_LINE) self.index))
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
      (setv nextIndex (self.string.find (. (CommonSeps.getInstance) NEW_LINE) self.index))
      (when (= nextIndex (- 1))
        (raise (Exception "next() should have been called first")))
      (setv temp (cut self.string self.index nextIndex None))
      (setv self.index (+ nextIndex 1))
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

