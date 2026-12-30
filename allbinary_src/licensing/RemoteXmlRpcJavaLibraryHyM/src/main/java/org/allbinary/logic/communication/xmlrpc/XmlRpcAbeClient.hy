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
; package org.allbinary.logic.communication.xmlrpc
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass XmlRpcAbeClient []
  (setv #^ bool isOnline True)
  (defn _init_fields [self]
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.apache.xmlrpc.NullXmlRpcHandler [NullXmlRpcHandler])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "remoteMethod" (vars self))
      (setv self.remoteMethod None))
    (when (not-in "clientInfo" (vars self))
      (setv self.clientInfo None))
    (setv self.client NullXmlRpcHandler.NULL_XML_RPC_HANDLER)
    (when (not-in "server" (vars self))
      (setv self.server 0))
    (when (not-in "start" (vars self))
      (setv self.start 0))
    (when (not-in "maxServers" (vars self))
      (setv self.maxServers 0))
    (when (not-in "isDone" (vars self))
      (setv self.isDone False))
    (setv self.START_SERVER "Start With Server #")
    (setv self.TRYING "Trying Server #")
    (setv self.SEP (. (CommonLabels.getInstance) COLON_SEP))
    (setv self.CLIENT_INFO "Client Info: \n")
    (setv self.RESULT (+ (java_str (. (CommonLabels.getInstance) RESULT_)) (java_str (. (CommonSeps.getInstance) NEW_LINE))))
    (setv self.INVALID "License data is Invalid Trying Other Servers")
    (setv self.EXCEPTION_IN_CLIENT "Exception in client")
    (setv self.SERVER_REPORTED_ERROR "Server reported error")
    (setv self.UNKNOWN_ERROR "Unknown License Retrieval Failure")
    (setv self.TRYING_OTHER_SERVERS "IOException Trying Other Servers")
    (setv self.HOST_NOT_RESOLVED_MSG "Not Trying Again Since Host Unresolved")
    (setv self.HOST_NOT_RESOLVED "Host is unresolved")
    (setv self.myRandomFactory (MyRandomFactory.getInstance))
    None)
  (defn __init__ [self #^ AbeClientInformationInterface clientInfo #^ str remoteMethod]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (__class__._init_fields self)
    (setv self.remoteMethod remoteMethod)
    (setv self.clientInfo clientInfo)
    (cond
      (> (clientInfo.getNumberOfLicenseServers) 1)
        (do
          (setv self.maxServers (- (clientInfo.getNumberOfLicenseServers) 2))
          (setv self.start (+ (self.myRandomFactory.getAbsoluteNextInt self.maxServers) 1)))
      (= (clientInfo.getNumberOfLicenseServers) 1)
        (do
          (setv self.maxServers 0)
          (setv self.start 0)))
    (setv self.isDone False)
    (setv self.server self.start)
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.START_SERVER)
    (stringBuffer.appendint (self.getServer))
    (stringBuffer.append self.SEP)
    (stringBuffer.append (clientInfo.getLicenseServer (self.getServer)))
    (self.logUtil.putF (str stringBuffer) self self.commonStrings.CONSTRUCTOR)
    None)
  (defn get [self #^ object anyType]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
    (return (. (NullUtil.getInstance) NULL_OBJECT)))
  (defn tryAnother [self #^ object anyType]
    (if (< (self.getServer) (self.getMaxServers))
      (self.setServer (if (and (<= (setx _jw (+ (self.getServer) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.setServer 0))
    (if (and (!= (self.getServer) (self.getStart)) (not (self.isIsDone)))
      (return (self.get anyType))
      (self.setIsDone True))
    (raise (Exception "Tried All Servers But Still Failed")))
  (defn getClientInfo [self]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (return self.clientInfo))
  (defn getClient [self]
    (import org.apache.xmlrpc.XmlRpcHandler [XmlRpcHandler])
    (return self.client))
  (defn setClient [self #^ XmlRpcClient client]
    (import org.apache.xmlrpc.XmlRpcClient [XmlRpcClient])
    (setv self.client client)
    None)
  (defn getServer [self]
    (return self.server))
  (defn setServer [self #^ int server]
    (setv self.server server)
    None)
  (defn getStart [self]
    (return self.start))
  (defn setStart [self #^ int start]
    (setv self.start start)
    None)
  (defn getMaxServers [self]
    (return self.maxServers))
  (defn setMaxServers [self #^ int maxServers]
    (setv self.maxServers maxServers)
    None)
  (defn isIsDone [self]
    (return self.isDone))
  (defn setIsDone [self #^ bool isDone]
    (setv self.isDone isDone)
    None)
  (defn getRemoteMethod [self]
    (return self.remoteMethod)))

; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.apache.xmlrpc.NullXmlRpcHandler import NullXmlRpcHandler
; from org.apache.xmlrpc.XmlRpcClient import XmlRpcClient
; from org.apache.xmlrpc.XmlRpcHandler import XmlRpcHandler

