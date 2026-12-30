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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InstallerInfo []
  (setv #^ object CLASS_LOCK_OBJECT None)
  (setv #^ InstallerInfo instance None)
  (setv #^ str INITFILENAME "installerdata.dat")
  (setv #^ str PACKAGE None)
  (setv #^ str userName None)
  (setv #^ str password None)
  (setv #^ bool hasRead False)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.lockObject (object))
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn write [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.system.security.crypt.DatabaseEncoder [DatabaseEncoder])
    (import org.allbinary.logic.system.security.crypt.WeakCrypt [WeakCrypt])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (setv FILEABPATH (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not InstallerInfo.PACKAGE None) InstallerInfo.PACKAGE "null")) InstallerInfo.INITFILENAME))
      (try
        (setv newFile (AbFile.createAbFileFromAbPath FILEABPATH))
        (newFile.createNewFile)
        (setv dataOutputStream (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile newFile)))
        (setv cryptedUserName (java_get_bytes (. (WeakCrypt 1) (encrypt (self.getUserName)))))
        (setv cryptedPassword (java_get_bytes (. (WeakCrypt 2) (encrypt (self.getPassword)))))
        (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedUserName))
        (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedPassword))
        (setv InstallerInfo.hasRead False)
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
            (self.logUtil.putF "Failed" self "write"))
          (raise e))))
    None)
  (defn read [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.AbDataInputStream [AbDataInputStream])
    (import org.allbinary.logic.io.AbFileLocalInputStream [AbFileLocalInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.system.security.crypt.DatabaseEncoder [DatabaseEncoder])
    (import org.allbinary.logic.system.security.crypt.WeakCrypt [WeakCrypt])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (setv FILEABPATH (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not InstallerInfo.PACKAGE None) InstallerInfo.PACKAGE "null")) InstallerInfo.INITFILENAME))
      (try
        (setv file (AbFile.createAbFileFromAbPath FILEABPATH))
        (if (java_predicate file "isFile")
          (do
            (setv iFile (AbFileLocalInputStream file))
            (setv iData (AbDataInputStream iFile))
            (setv decryptedUserName (java_new_string (DatabaseEncoder.decode (iData.readUTF))))
            (setv decryptedPassword (java_new_string (DatabaseEncoder.decode (iData.readUTF))))
            (self.setUserName (. (WeakCrypt 1) (decrypt decryptedUserName)))
            (self.setPassword (. (WeakCrypt 2) (decrypt decryptedPassword))))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
            (self.logUtil.putF (+ "Not a File - Failed Loading: " (if (is-not (setx _js (str FILEABPATH)) None) _js "null")) self "read")))
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
            (self.logUtil.putF "Failed" self "read")))))
    None)
  (defn [staticmethod] setHasRead [#^ bool value]
    (with [(java_monitor InstallerInfo.CLASS_LOCK_OBJECT)]
      (setv InstallerInfo.hasRead value))
    None)
  (defn setUserName [self #^ str userName]
    (setv InstallerInfo.userName userName)
    None)
  (defn setPassword [self #^ str password]
    (setv InstallerInfo.password password)
    None)
  (defn updateIfNeeded [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (when (not InstallerInfo.hasRead)
        (setv InstallerInfo.hasRead True)
        (self.read)
        (when (or (is InstallerInfo.userName None) (is InstallerInfo.password None))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
            (self.logUtil.putF "Failed" self "updateIfNeeded")))))
    None)
  (defn getUserName [self]
    (self.updateIfNeeded)
    (return InstallerInfo.userName))
  (defn getPassword [self]
    (self.updateIfNeeded)
    (return InstallerInfo.password))
  (defn isValid [self #^ str userName #^ str password]
    (self.updateIfNeeded)
    (when (and (is-not InstallerInfo.userName None) (= (java_compare_to InstallerInfo.userName userName) 0) (is-not InstallerInfo.password None) (= (java_compare_to InstallerInfo.password password) 0))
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
(defn _InstallerInfo_CLASS_LOCK_OBJECT []
  (return (object)))

(lazy_static InstallerInfo "CLASS_LOCK_OBJECT" _InstallerInfo_CLASS_LOCK_OBJECT)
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

