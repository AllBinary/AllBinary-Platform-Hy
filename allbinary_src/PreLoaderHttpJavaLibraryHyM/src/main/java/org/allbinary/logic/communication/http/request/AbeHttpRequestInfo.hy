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
; package org.allbinary.logic.communication.http.request
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass AbeHttpRequestInfo []
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.NAME "AbeHttpRequestInfo")
    (setv self.abeHttpRequestInfoData (AbeHttpRequestInfoData.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (when (not-in "httpUserAgent" (vars self))
      (setv self.httpUserAgent None))
    (when (not-in "remoteAddress" (vars self))
      (setv self.remoteAddress None))
    (when (not-in "remoteHost" (vars self))
      (setv self.remoteHost None))
    (when (not-in "remoteHostByAddr" (vars self))
      (setv self.remoteHostByAddr None))
    (when (not-in "remotePort" (vars self))
      (setv self.remotePort None))
    (when (not-in "requestedFilePath" (vars self))
      (setv self.requestedFilePath None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HashMap")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor1_1 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (setv stringUtil (StringUtil.getInstance))
    (setv self.httpUserAgent (stringUtil.getNonNull (hashMap.get self.abeHttpRequestInfoData.HTTP_USER_AGENT)))
    (setv self.remoteAddress (stringUtil.getNonNull (hashMap.get self.abeHttpRequestInfoData.REMOTE_ADDRESS)))
    (setv self.remoteHost (stringUtil.getNonNull (hashMap.get self.abeHttpRequestInfoData.REMOTE_HOST)))
    (setv self.remoteHostByAddr (stringUtil.getNonNull (hashMap.get self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS)))
    (setv self.remotePort (stringUtil.getNonNull (hashMap.get self.abeHttpRequestInfoData.REMOTE_PORT)))
    (setv self.requestedFilePath (stringUtil.getNonNull (hashMap.get self.abeHttpRequestInfoData.REQUEST_FILE_PATH)))
    None)
  (defn _constructor1_2 [self #^ HttpServletRequest httpServletRequest]
    (import java.util.Enumeration [Enumeration])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (setv stringUtil (StringUtil.getInstance))
    (setv self.httpUserAgent stringUtil.EMPTY_STRING)
    (setv enumuration (httpServletRequest.getHeaderNames))
    (while (java_predicate enumuration "hasMoreElements")
      (setv key (enumuration.nextElement))
      (setv value (httpServletRequest.getHeader key))
      (when (>= (key.find "user") 0)
        (setv self.httpUserAgent (+ "key: " (if (is-not key None) key "null") " value: " (if (is-not value None) value "null")))))
    (setv self.remoteHostByAddr stringUtil.EMPTY_STRING)
    (setv self.remoteAddress (httpServletRequest.getRemoteAddr))
    (setv self.remoteHost (httpServletRequest.getRemoteHost))
    (setv self.requestedFilePath (httpServletRequest.getServletPath))
    (setv self.remotePort (java_str (httpServletRequest.getRemotePort)))
    None)
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put self.abeHttpRequestInfoData.HTTP_USER_AGENT self.httpUserAgent)
    (hashMap.put self.abeHttpRequestInfoData.REMOTE_ADDRESS self.remoteAddress)
    (hashMap.put self.abeHttpRequestInfoData.REMOTE_HOST self.remoteHost)
    (hashMap.put self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS self.remoteHostByAddr)
    (hashMap.put self.abeHttpRequestInfoData.REMOTE_PORT self.remotePort)
    (hashMap.put self.abeHttpRequestInfoData.REQUEST_FILE_PATH self.requestedFilePath)
    (return hashMap))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (vector.add self.httpUserAgent)
    (vector.add self.remoteAddress)
    (vector.add self.remoteHost)
    (vector.add self.remoteHostByAddr)
    (vector.add self.remotePort)
    (vector.add self.requestedFilePath)
    (return vector))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append self.NAME) (append self.commonSeps.COLON_SEP) (append self.abeHttpRequestInfoData.HTTP_USER_AGENT) (append self.commonSeps.COLON_SEP) (append self.httpUserAgent) (append self.commonSeps.SPACE) (append self.abeHttpRequestInfoData.REMOTE_ADDRESS) (append self.commonSeps.COLON_SEP) (append self.remoteAddress) (append self.commonSeps.SPACE) (append self.abeHttpRequestInfoData.REMOTE_HOST) (append self.commonSeps.COLON_SEP) (append self.remoteHost) (append self.commonSeps.SPACE) (append self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS) (append self.commonSeps.COLON_SEP) (append self.remoteHostByAddr) (append self.commonSeps.SPACE) (append self.abeHttpRequestInfoData.REMOTE_PORT) (append self.commonSeps.COLON_SEP) (append self.remotePort) (append self.commonSeps.SPACE) (append self.abeHttpRequestInfoData.REQUEST_FILE_PATH) (append self.commonSeps.COLON_SEP) (append self.requestedFilePath)))))
  (defn __str__ [self]
    (return (self.toString))))

; from java.util.Enumeration import Enumeration
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
(import org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData [AbeHttpRequestInfoData])

