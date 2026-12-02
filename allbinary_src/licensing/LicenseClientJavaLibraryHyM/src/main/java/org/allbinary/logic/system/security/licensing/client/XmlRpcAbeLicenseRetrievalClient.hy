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
; package org.allbinary.logic.system.security.licensing.client
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient [XmlRpcAbeClient])
(defclass [java_inherited_overloads] XmlRpcAbeLicenseRetrievalClient [XmlRpcAbeClient]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self clientInfo]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (. (super) (__init__ clientInfo "LicServ.getLicense"))
    (__class__._init_fields self)
    None)
  (defn get [self anyType cryptInterface]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.init.crypt.jcehelper.CryptInterface [CryptInterface])
    (import org.allbinary.logic.java.exception.ExceptionUtil [ExceptionUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientLicense [AbeClientLicense])
    (import org.allbinary.logic.system.security.licensing.AbeLicenseInterface [AbeLicenseInterface])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.apache.xmlrpc.XmlRpcClient [XmlRpcClient])
    (import org.apache.xmlrpc.XmlRpcException [XmlRpcException])
    (try
      (setv server (. (self.getClientInfo) (getLicenseServer (self.getServer))))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append self.TRYING)
      (stringBuffer.appendint (int (self.getServer)))
      (stringBuffer.append self.SEP)
      (stringBuffer.append server)
      (self.logUtil.putF (+ (str (. (CommonLabels.getInstance) START_LABEL)) (str stringBuffer)) self self.commonStrings.GET)
      (setv param (BasicArrayListD))
      (setv xmlRpcClient (XmlRpcClient server))
      (self.setClient xmlRpcClient)
      (xmlRpcClient.setBasicAuthentication (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING))
      (setv hashtable (. (self.getClientInfo) (toHashtable)))
      (self.logUtil.putF (+ (str self.CLIENT_INFO) (str hashtable)) self self.commonStrings.GET)
      (param.add hashtable)
      (setv result (xmlRpcClient.executeWithCrypt (self.getRemoteMethod) param cryptInterface))
      (self.logUtil.putF (+ (str self.RESULT) (str result)) self self.commonStrings.GET)
      (setv resultHashtable result)
      (when (not (AbeClientLicense.hasRequiredKeys resultHashtable))
        (self.logUtil.putF self.INVALID self self.commonStrings.GET)
        (return (self.tryAnother anyType)))
      (setv abeLicenseInterface (AbeClientLicense resultHashtable))
      (self.logUtil.putF (+ (str self.commonStrings.END) (str stringBuffer)) self self.commonStrings.GET)
      (setv self.isOnline True)
      (return abeLicenseInterface)
      (except [e OSError]
        (self.logUtil.put self.EXCEPTION_IN_CLIENT self self.commonStrings.GET e)
        (self.logUtil.putF (+ self.TRYING_OTHER_SERVERS (. (ExceptionUtil.getInstance) (getStackTrace e))) self self.commonStrings.GET)
        (if (not (. (str e) (startsWith self.HOST_NOT_RESOLVED)))
          (return (self.tryAnother anyType))
          (do
            (setv self.isOnline False)
            (raise (Exception self.HOST_NOT_RESOLVED_MSG)))))
      (except [e XmlRpcException]
        (self.logUtil.put self.SERVER_REPORTED_ERROR self self.commonStrings.GET e)
        (return (self.tryAnother anyType)))
      (except [e Exception]
        (self.logUtil.put self.UNKNOWN_ERROR self self.commonStrings.GET e)
        (return (self.tryAnother anyType))))
    None))

; from org.allbinary.logic.string.StringUtil import StringUtil
; from java.io.IOException import IOException
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.init.crypt.jcehelper.CryptInterface import CryptInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.exception.ExceptionUtil import ExceptionUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.AbeClientLicense import AbeClientLicense
; from org.allbinary.logic.system.security.licensing.AbeLicenseInterface import AbeLicenseInterface
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.apache.xmlrpc.XmlRpcClient import XmlRpcClient
; from org.apache.xmlrpc.XmlRpcException import XmlRpcException

