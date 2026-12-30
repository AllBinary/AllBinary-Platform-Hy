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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient [XmlRpcAbeClient])
(defclass [java_inherited_overloads] XmlRpcRemoteLogClient [XmlRpcAbeClient]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "noCrypt" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt [NoCrypt])
    (setv self.noCrypt (NoCrypt))
    None)
  (defn __init__ [self #^ AbeClientInformationInterface clientInfo]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (. (super) (__init__ clientInfo "SSLLogServ.logUtil"))
    (__class__._init_fields self)
    None)
  (defn get [self #^ object anyType]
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
      (setv serverUrl (+ (if (is-not (setx _js (java_substring serverUrl 0 (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))) None) _js "null") "logservssl.php"))
      (setv xmlRpcClient (XmlRpcClient serverUrl))
      (self.setClient xmlRpcClient)
      (xmlRpcClient.setBasicAuthentication (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING))
      (setv hashtable anyType)
      (param.add hashtable)
      (setv result (xmlRpcClient.executeWithCrypt (self.getRemoteMethod) param self.noCrypt))
      (print (+ (if (is-not (setx _js (. (CommonLabels.getInstance) RESULT_)) None) _js "null") (if (is-not (setx _js (. (CommonSeps.getInstance) NEW_LINE)) None) _js "null") (if (is-not (setx _js (str result)) None) _js "null")))
      (return result)
      (except [e OSError]
        (print "IOException Trying Other Servers")
        (if (not (. (str e) (startswith self.HOST_NOT_RESOLVED)))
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

