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
; package org.allbinary.business.init.db
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
(defclass [java_inherited_overloads] DbInitInfo [DbConnectionInfo]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "directory" None))
    (. (vars self) (setdefault "httpData" None))
    (. (vars self) (setdefault "GET_URL" None))
    (. (vars self) (setdefault "PACKAGE" None))
    (. (vars self) (setdefault "initFileName" None))
    (. (vars self) (setdefault "hasRead" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.logic.communication.http.HttpData [HttpData])
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.directory (Directory.getInstance))
    (setv self.httpData (HttpData.getInstance))
    (setv self.GET_URL "getUrl")
    (setv self.PACKAGE (. (FREEBLISKET_PATH_GLOBALS.getInstance) DBINITPATH))
    (when (not-in "initFileName" (vars self))
      (setv self.initFileName None))
    (setv self.hasRead False)
    None)
  (defn __init__ [self initFileName read]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.initFileName initFileName)
    (if read
      (self.updateIfNeeded)
      (self.setHasRead True))
    None)
  (defn getUrl [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv url (java_super_call (super) "getUrl"))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
      (PreLogUtil.put (+ (str self.httpData.URL_LABEL) url) self self.GET_URL))
    (return url))
  (defn write [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.crypt.DatabaseEncoder [DatabaseEncoder])
    (import org.allbinary.logic.system.security.crypt.WeakCrypt [WeakCrypt])
    (setv PATH (AbPath (+ (str (URLGLOBALS.getWebappPath)) self.PACKAGE) (. (StringUtil.getInstance) EMPTY_STRING)))
    (self.directory.create PATH)
    (setv FILEABPATH (AbPath (+ (str (URLGLOBALS.getWebappPath)) self.PACKAGE) self.initFileName))
    (try
      (setv newFile (AbFile.createAbFileFromAbPath FILEABPATH))
      (newFile.createNewFile)
      (setv dataOutputStream (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile newFile)))
      (try
        (setv cryptedJdbcDriver (. (WeakCrypt 1) (encrypt (self.getJdbcDriver)) (getBytes)))
        (setv cryptedName (. (WeakCrypt 2) (encrypt (self.getName)) (getBytes)))
        (setv cryptedUserName (. (WeakCrypt 3) (encrypt (self.getUserName)) (getBytes)))
        (setv cryptedPassword (. (WeakCrypt 4) (encrypt (self.getPassword)) (getBytes)))
        (setv cryptedSchema (. (WeakCrypt 5) (encrypt (self.getSchema)) (getBytes)))
        (setv cryptedServer (. (WeakCrypt 6) (encrypt (self.getServer)) (getBytes)))
        (setv cryptedPort (. (WeakCrypt 7) (encrypt (self.getPort)) (getBytes)))
        (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedJdbcDriver))
        (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedName))
        (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedUserName))
        (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedPassword))
        (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedSchema))
        (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedServer))
        (dataOutputStream.writeUTF (DatabaseEncoder.encode cryptedPort))
        (setv self.hasRead False)
        (finally
          (. (StreamUtil.getInstance) (close dataOutputStream))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE (+ "Failed Write: " (str FILEABPATH)) self "write" e))))
    None)
  (defn load [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.io.AbDataInputStream [AbDataInputStream])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.crypt.DatabaseEncoder [DatabaseEncoder])
    (import org.allbinary.logic.system.security.crypt.WeakCrypt [WeakCrypt])
    (setv FILEABPATH (AbPath (+ (str (URLGLOBALS.getWebappPath)) self.PACKAGE) self.initFileName))
    (try
      (setv file (AbFile.createAbFileFromAbPath FILEABPATH))
      (if (java_predicate file "isFile")
        (do
          (setv iFile (AbFileInputStream.createFromAbFile file))
          (setv iData (AbDataInputStream iFile))
          (try
            (setv decryptedJdbcDriver (str (DatabaseEncoder.decode (iData.readUTF))))
            (setv decryptedName (str (DatabaseEncoder.decode (iData.readUTF))))
            (setv decryptedUserName (str (DatabaseEncoder.decode (iData.readUTF))))
            (setv decryptedPassword (str (DatabaseEncoder.decode (iData.readUTF))))
            (setv decryptedSchema (str (DatabaseEncoder.decode (iData.readUTF))))
            (setv decryptedServer (str (DatabaseEncoder.decode (iData.readUTF))))
            (setv decryptedPort (str (DatabaseEncoder.decode (iData.readUTF))))
            (self.setJdbcDriver (. (WeakCrypt 1) (decrypt decryptedJdbcDriver)))
            (self.setName (. (WeakCrypt 2) (decrypt decryptedName)))
            (self.setUserName (. (WeakCrypt 3) (decrypt decryptedUserName)))
            (self.setPassword (. (WeakCrypt 4) (decrypt decryptedPassword)))
            (self.setSchema (. (WeakCrypt 5) (decrypt decryptedSchema)))
            (self.setServer (. (WeakCrypt 6) (decrypt decryptedServer)))
            (self.setPort (. (WeakCrypt 7) (decrypt decryptedPort)))
            (setv stringUtil (StringUtil.getInstance))
            (finally
              (. (StreamUtil.getInstance) (close iData)))))
        (do
          (setv self.hasRead False)
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
            (PreLogUtil.put (+ "Not a File - Failed Loading: " (str FILEABPATH)) self self.commonStrings.LOAD))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE (+ "Failed Loading: " (str FILEABPATH)) self self.commonStrings.LOAD e))))
    None)
  (defn setHasRead [self value]
    (setv self.hasRead value)
    None)
  (defn updateIfNeeded [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (not self.hasRead)
        (setv self.hasRead True)
        (self.load))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self "updateIfNeeded" e))))
    None)
  (defn getName [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (self.updateIfNeeded)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
      (PreLogUtil.put (+ "Name: " (java_super_call (super) "getName")) self "getName"))
    (return (java_super_call (super) "getName")))
  (defn getUserName [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (self.updateIfNeeded)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
      (PreLogUtil.put (+ "Name: " (str (java_super_call (super) "getUserName"))) self "getUserName"))
    (return (java_super_call (super) "getUserName")))
  (defn getPassword [self]
    (self.updateIfNeeded)
    (return (java_super_call (super) "getPassword")))
  (defn getSchema [self]
    (self.updateIfNeeded)
    (return (java_super_call (super) "getSchema")))
  (defn getServer [self]
    (self.updateIfNeeded)
    (return (java_super_call (super) "getServer")))
  (defn getPort [self]
    (self.updateIfNeeded)
    (return (java_super_call (super) "getPort"))))

; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.http.HttpData import HttpData
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.io.AbDataInputStream import AbDataInputStream
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.AbFileInputStream import AbFileInputStream
; from org.allbinary.logic.io.DataOutputStreamFactory import DataOutputStreamFactory
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.directory.Directory import Directory
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.crypt.DatabaseEncoder import DatabaseEncoder
; from org.allbinary.logic.system.security.crypt.WeakCrypt import WeakCrypt
; from org.allbinary.string.CommonStrings import CommonStrings

