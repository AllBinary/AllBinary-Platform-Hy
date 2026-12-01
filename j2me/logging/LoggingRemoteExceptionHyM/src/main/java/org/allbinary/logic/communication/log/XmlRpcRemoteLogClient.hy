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
; package org.allbinary.logic.communication.log
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient [XmlRpcAbeClient])
(defclass [java_inherited_overloads] XmlRpcRemoteLogClient [XmlRpcAbeClient]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "noCrypt" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt [NoCrypt])
    (setv self.noCrypt (NoCrypt))
    None)
  (defn __init__ [self clientInfo]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (. (super) (__init__ clientInfo "SSLLogServ.logUtil"))
    (__class__._init_fields self)
    None)
  (defn get [self anyType]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.apache.xmlrpc.XmlRpcClient [XmlRpcClient])
    (import org.apache.xmlrpc.XmlRpcException [XmlRpcException])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (try
      (setv param (BasicArrayListD))
      (setv serverUrl (. (self.getClientInfo) (getLicenseServer (self.getServer))))
      (setv index (serverUrl.rfind "/"))
      (setv serverUrl (+ (cut serverUrl 0 (+ index 1) None) "logservssl.php"))
      (setv xmlRpcClient (XmlRpcClient serverUrl))
      (self.setClient xmlRpcClient)
      (xmlRpcClient.setBasicAuthentication (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING))
      (setv hashtable anyType)
      (param.add hashtable)
      (setv result (xmlRpcClient.executeWithCrypt (self.getRemoteMethod) param self.noCrypt))
      (print (+ (str (+ (. (CommonLabels.getInstance) RESULT_) (. (CommonSeps.getInstance) NEW_LINE))) (str result)))
      (return result)
      (except [e OSError]
        (print "IOException Trying Other Servers")
        (if (not (. (str e) (startsWith self.HOST_NOT_RESOLVED)))
          (return (self.tryAnother anyType))
          (raise (Exception self.HOST_NOT_RESOLVED_MSG))))
      (except [e XmlRpcException]
        (return (self.tryAnother anyType)))
      (except [e Exception]
        (return (self.tryAnother anyType))))
    None))

; from org.allbinary.logic.string.StringUtil import StringUtil
; from java.io.IOException import IOException
; from org.apache.xmlrpc.XmlRpcClient import XmlRpcClient
; from org.apache.xmlrpc.XmlRpcException import XmlRpcException
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt import NoCrypt
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.ABHashtable import ABHashtable

