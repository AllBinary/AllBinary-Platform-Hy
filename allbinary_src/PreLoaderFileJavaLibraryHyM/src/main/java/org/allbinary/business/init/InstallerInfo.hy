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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InstallerInfo []
  (setv #^ InstallerInfo instance None)
  (setv #^ str INITFILENAME "installerdata.dat")
  (setv #^ str PACKAGE None)
  (setv #^ str userName None)
  (setv #^ str password None)
  (setv #^ bool hasRead False)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn write [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_write_unlocked") (__get__ self __class__)))))
    None)
  (defn _write_unlocked [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.system.security.crypt.DatabaseEncoder [DatabaseEncoder])
    (import org.allbinary.logic.system.security.crypt.WeakCrypt [WeakCrypt])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv FILEABPATH (AbPath (+ (URLGLOBALS.getMainPath) InstallerInfo.PACKAGE) InstallerInfo.INITFILENAME))
    (try
      (setv newFile (AbFile.createAbFileFromAbPath FILEABPATH))
      (newFile.createNewFile)
      (setv dataOutputStream (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile newFile)))
      (setv cryptedUserName (. (WeakCrypt 1) (encrypt (self.getUserName)) (getBytes)))
      (setv cryptedPassword (. (WeakCrypt 2) (encrypt (self.getPassword)) (getBytes)))
      (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedUserName))
      (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedPassword))
      (setv InstallerInfo.hasRead False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (self.logUtil.putF "Failed" self "write"))
        (raise e)))
    None)
  (defn read [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_read_unlocked") (__get__ self __class__)))))
    None)
  (defn _read_unlocked [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.AbDataInputStream [AbDataInputStream])
    (import org.allbinary.logic.io.AbFileLocalInputStream [AbFileLocalInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.system.security.crypt.DatabaseEncoder [DatabaseEncoder])
    (import org.allbinary.logic.system.security.crypt.WeakCrypt [WeakCrypt])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv FILEABPATH (AbPath (+ (URLGLOBALS.getMainPath) InstallerInfo.PACKAGE) InstallerInfo.INITFILENAME))
    (try
      (setv file (AbFile.createAbFileFromAbPath FILEABPATH))
      (if (java_predicate file "isFile")
        (do
          (setv iFile (AbFileLocalInputStream file))
          (setv iData (AbDataInputStream iFile))
          (setv decryptedUserName (str (DatabaseEncoder.decode (iData.readUTF))))
          (setv decryptedPassword (str (DatabaseEncoder.decode (iData.readUTF))))
          (self.setUserName (. (WeakCrypt 1) (decrypt decryptedUserName)))
          (self.setPassword (. (WeakCrypt 2) (decrypt decryptedPassword))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
          (self.logUtil.putF (+ "Not a File - Failed Loading: " (str FILEABPATH)) self "read")))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (self.logUtil.putF "Failed" self "read"))))
    None)
  (defn [staticmethod] setHasRead [value]
    (with [InstallerInfo._lock]
      (return (InstallerInfo._setHasRead_unlocked value)))
    None)
  (defn [staticmethod] _setHasRead_unlocked [value]
    (setv InstallerInfo.hasRead value)
    None)
  (defn setUserName [self userName]
    (setv InstallerInfo.userName userName)
    None)
  (defn setPassword [self password]
    (setv InstallerInfo.password password)
    None)
  (defn updateIfNeeded [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_updateIfNeeded_unlocked") (__get__ self __class__)))))
    None)
  (defn _updateIfNeeded_unlocked [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (not InstallerInfo.hasRead)
      (setv InstallerInfo.hasRead True)
      (self.read)
      (when (or (is InstallerInfo.userName None) (is InstallerInfo.password None))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
          (self.logUtil.putF "Failed" self "updateIfNeeded"))))
    None)
  (defn getUserName [self]
    (self.updateIfNeeded)
    (return InstallerInfo.userName))
  (defn getPassword [self]
    (self.updateIfNeeded)
    (return InstallerInfo.password))
  (defn isValid [self userName password]
    (self.updateIfNeeded)
    (when (and (is-not InstallerInfo.userName None) (= (- (> InstallerInfo.userName userName) (< InstallerInfo.userName userName)) 0) (is-not InstallerInfo.password None) (= (- (> InstallerInfo.password password) (< InstallerInfo.password password)) 0))
      (return True))
    (return False)))

; from org.allbinary.globals.PATH_GLOBALS import PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbDataInputStream import AbDataInputStream
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.AbFileLocalInputStream import AbFileLocalInputStream
; from org.allbinary.logic.io.DataOutputStreamFactory import DataOutputStreamFactory
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.crypt.DatabaseEncoder import DatabaseEncoder
; from org.allbinary.logic.system.security.crypt.WeakCrypt import WeakCrypt
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _InstallerInfo_instance []
  (return (InstallerInfo)))

(lazy_static InstallerInfo "instance" _InstallerInfo_instance)
(defn _InstallerInfo_PACKAGE []
  (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
  (return (. (PATH_GLOBALS.getInstance) INIT_PATH)))

(lazy_static InstallerInfo "PACKAGE" _InstallerInfo_PACKAGE)
(defn _InstallerInfo_userName []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (. (StringUtil.getInstance) EMPTY_STRING)))

(lazy_static InstallerInfo "userName" _InstallerInfo_userName)
(defn _InstallerInfo_password []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (. (StringUtil.getInstance) EMPTY_STRING)))

(lazy_static InstallerInfo "password" _InstallerInfo_password)

