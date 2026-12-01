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
; package org.allbinary.business.init
(import __future__ [annotations])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LicenseInitInfoUtil []
  (setv #^ LicenseInitInfoUtil instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.INITFILENAME "licenseinitdata.dat")
    (setv self.ABOUT "about")
    (setv self.PRIVACY_POLICY "privacy_policy")
    (setv self.filePath self.stringUtil.EMPTY_STRING)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return LicenseInitInfoUtil.instance))
  (defn setFilePath [self filePath]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_setFilePath_unlocked") (__get__ self __class__)) filePath)))
    None)
  (defn _setFilePath_unlocked [self filePath]
    (setv self.filePath filePath)
    None)
  (defn write [self initData]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_write_unlocked") (__get__ self __class__)) initData)))
    None)
  (defn _write_unlocked [self initData]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.system.security.crypt.DatabaseEncoder [DatabaseEncoder])
    (import org.allbinary.logic.system.security.crypt.WeakCrypt [WeakCrypt])
    (when (= self.filePath self.stringUtil.EMPTY_STRING)
      (setv self.filePath (+ (URLGLOBALS.getMainPath) (. (PATH_GLOBALS.getInstance) INIT_PATH))))
    (try
      (setv tsUtil (TsUtil.getInstance))
      (setv dataOutputStream (. (DataOutputStreamFactory.getInstance) (getInstance self.filePath self.INITFILENAME)))
      (setv licenseIdCrypted (tsUtil.getByteArray (. (WeakCrypt 1) (encrypt (initData.getLicenseId)))))
      (dataOutputStream.writeUTF (DatabaseEncoder.encode licenseIdCrypted))
      (setv numberOfLicenseServers (initData.getNumberOfServers))
      (dataOutputStream.writeInt numberOfLicenseServers)
      (setv licenseServerCrypted None)
      (for [index (range 0 numberOfLicenseServers)]
        (setv licenseServerCrypted (tsUtil.getByteArray (. (WeakCrypt 3) (encrypt (initData.getServer index)))))
        (dataOutputStream.writeUTF (DatabaseEncoder.encode licenseServerCrypted)))
      (except [e Exception]
        (self.logUtil.put (+ "Command Failed: " self.INITFILENAME) self "write" e)
        (. (FileStreamFactory.getInstance) (delete self.filePath self.INITFILENAME))
        (raise e)))
    None)
  (defn read [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_read_unlocked") (__get__ self __class__)))))
    None)
  (defn _read_unlocked [self]
    (return (self.readAgain 0)))
  (defn readAgain [self initializeCounter]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_readAgain_unlocked") (__get__ self __class__)) initializeCounter)))
    None)
  (defn _readAgain_unlocked [self initializeCounter]
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.AbDataInputStream [AbDataInputStream])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.crypt.DatabaseEncoder [DatabaseEncoder])
    (import org.allbinary.logic.system.security.crypt.WeakCrypt [WeakCrypt])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv METHOD_NAME "readAgain")
    (when (= self.filePath self.stringUtil.EMPTY_STRING)
      (setv self.filePath (+ (URLGLOBALS.getMainPath) (. (PATH_GLOBALS.getInstance) INIT_PATH))))
    (try
      (self.logUtil.putF (+ "LicenseInitInfo File: " self.INITFILENAME) self METHOD_NAME)
      (setv fileStreamFactory (FileStreamFactory.getInstance))
      (setv iFile (fileStreamFactory.getFileInputStreamInstance self.filePath self.INITFILENAME))
      (if (is-not iFile None)
        (do
          (setv iData (AbDataInputStream iFile))
          (setv initInfo (LicenseInitInfo))
          (setv decodedByteArray (DatabaseEncoder.decode (iData.readUTF)))
          (setv licenseIdDecoded (. (bytes decodedByteArray) (decode)))
          (initInfo.setLicenseId (. (WeakCrypt 1) (decrypt licenseIdDecoded)))
          (setv numberOfLicenseServers (iData.readInt))
          (setv NEXT_FILE (str (. (StringMaker) (append (. (CommonLabels.getInstance) NEXT)) (append " License Server From File: "))))
          (setv licenseServerDecoded None)
          (for [index (range 0 numberOfLicenseServers)]
            (setv decodedByteArray (DatabaseEncoder.decode (iData.readUTF)))
            (setv licenseServerDecoded (. (bytes decodedByteArray) (decode)))
            (initInfo.setServer (. (WeakCrypt 3) (decrypt licenseServerDecoded)) index)
            (self.logUtil.putF (+ NEXT_FILE (str (initInfo.getServer index))) self METHOD_NAME))
          (return initInfo))
        (raise (Exception (+ "Could Not Load License InitInfo: " self.INITFILENAME))))
      (except [e Exception]
        (try
          (self.logUtil.put (+ "Command Failed: " self.INITFILENAME) self METHOD_NAME e)
          (except [e2 Exception]
            (self.logUtil.put (+ "LicenseInitInfo Read Retry: " self.INITFILENAME) self "readAgain()" e2)))
        (raise (Exception (+ "LicenseInitInfo Read Error: " self.INITFILENAME)))))
    None)
  (defn getFilePath [self]
    (return self.filePath)))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.globals.PATH_GLOBALS import PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbDataInputStream import AbDataInputStream
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.AbFileInputStream import AbFileInputStream
; from org.allbinary.logic.io.DataOutputStreamFactory import DataOutputStreamFactory
; from org.allbinary.logic.io.FileStreamFactory import FileStreamFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.crypt.DatabaseEncoder import DatabaseEncoder
; from org.allbinary.logic.system.security.crypt.WeakCrypt import WeakCrypt
; from org.allbinary.string.CommonLabels import CommonLabels
(defn _LicenseInitInfoUtil_instance []
  (return (LicenseInitInfoUtil)))

(lazy_static LicenseInitInfoUtil "instance" _LicenseInitInfoUtil_instance)

