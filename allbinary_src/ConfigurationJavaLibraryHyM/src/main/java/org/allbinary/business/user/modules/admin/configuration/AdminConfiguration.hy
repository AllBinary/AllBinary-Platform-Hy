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
; package org.allbinary.business.user.modules.admin.configuration
(import __future__ [annotations])
(import threading)
(import org.allbinary.business.user.modules.admin.configuration.AdminConfigurationInterface [AdminConfigurationInterface])
(defclass AdminConfiguration [AdminConfigurationInterface]
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "contextConfigurationInterface" (vars self))
      (setv self.contextConfigurationInterface None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HttpServletRequest")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.business.user.modules.admin.configuration.AdminConfigurationData [AdminConfigurationData])
    (import org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory [ContextConfigurationInterfaceFactory])
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv self.contextConfigurationInterface (. (ContextConfigurationInterfaceFactory.getInstance) (getInstance AdminConfigurationData.CONTEXTNAME)))
    None)
  (defn _constructor1_1 [self request]
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.getFormData (. (RequestParams request) (toHashMap)))
    None)
  (defn _constructor1_2 [self storeHashMap]
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.getFormData storeHashMap)
    None)
  (defn getFormData [self storeHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.configuration.ContextConfiguration [ContextConfiguration])
    (import org.allbinary.business.context.configuration.ContextConfigurationInterface [ContextConfigurationInterface])
    (self.logUtil.putF self.commonStrings.START self "getFormData")
    (self.setContextConfigurationInterface (ContextConfiguration storeHashMap))
    None)
  (defn write [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_write_unlocked") (__get__ self __class__)))))
    None)
  (defn _write_unlocked [self]
    (import org.allbinary.business.user.modules.admin.configuration.AdminConfigurationData [AdminConfigurationData])
    (import org.allbinary.business.context.configuration.ContextConfigurationData [ContextConfigurationData])
    (import org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping [ContextConfigurationDomDocumentMapping])
    (import org.allbinary.business.context.configuration.ContextConfigurationPathUtil [ContextConfigurationPathUtil])
    (import org.allbinary.logic.control.crypt.file.CryptFileWriter [CryptFileWriter])
    (setv contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping (self.getContextConfigurationInterface)))
    (setv cryptFileWriter (CryptFileWriter (. (ContextConfigurationData.getInstance) UNCRYPTED_EXTENSION) (. (ContextConfigurationData.getInstance) ENCRYPTED_EXTENSION)))
    (cryptFileWriter.write (ContextConfigurationPathUtil.getAbPath AdminConfigurationData.CONTEXTNAME) (contextConfigurationDomDocumentMapping.toXmlDoc))
    None)
  (defn getContextConfigurationInterface [self]
    (import org.allbinary.business.context.configuration.ContextConfigurationInterface [ContextConfigurationInterface])
    (return self.contextConfigurationInterface))
  (defn setContextConfigurationInterface [self contextConfigurationInterface]
    (import org.allbinary.business.context.configuration.ContextConfigurationInterface [ContextConfigurationInterface])
    (setv self.contextConfigurationInterface contextConfigurationInterface)
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.context.configuration.ContextConfiguration import ContextConfiguration
; from org.allbinary.business.context.configuration.ContextConfigurationData import ContextConfigurationData
; from org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping import ContextConfigurationDomDocumentMapping
; from org.allbinary.business.context.configuration.ContextConfigurationInterface import ContextConfigurationInterface
; from org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory import ContextConfigurationInterfaceFactory
; from org.allbinary.business.context.configuration.ContextConfigurationPathUtil import ContextConfigurationPathUtil
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.file.CryptFileWriter import CryptFileWriter
; from org.allbinary.string.CommonStrings import CommonStrings

