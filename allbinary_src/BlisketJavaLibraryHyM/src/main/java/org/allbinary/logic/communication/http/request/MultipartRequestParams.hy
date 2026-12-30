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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
(defclass [java_inherited_overloads] MultipartRequestParams [RequestParams]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "special" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.special False)
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HttpServletRequest")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor1_1 [self #^ HttpServletRequest request]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.processMultipartRequest request)
    None)
  (defn _constructor1_2 [self #^ PageContext pageContext]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.processMultipartRequest (pageContext.getRequest))
    None)
  (defn setSpecial [self]
    (setv self.special True)
    None)
  (defn processMultipartRequest [self #^ HttpServletRequest request]
    (import java.util.HashMap [HashMap])
    (import java.util.List [List])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory [AbFileUploadFactory])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (import org.apache.commons.fileupload.FileUploadBase [FileUploadBase])
    (setv InvalidContentTypeException FileUploadBase.InvalidContentTypeException)
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv specialRequest (. (StdUtil.getInstance) (createHashMap)))
      (setv multipartRequestList (. (AbFileUploadFactory.getInstance) (getFileItemStreamList request)))
      (when (is-not multipartRequestList None)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
          (self.logUtil.putF (+ "FileItem List Size: " (str (multipartRequestList.size))) self "processMultipartRequest()"))
        (setv fileItemArray (multipartRequestList.toArray))
        (setv size (len fileItemArray))
        (for [index (range 0 size)]
          (setv fileItem (get fileItemArray index))
          (setv name (fileItem.getName))
          (if (. (StringValidationUtil.getInstance) (isEmpty name))
            (specialRequest.put (fileItem.getFieldName) (fileItem.getString))
            (specialRequest.put (fileItem.getFieldName) fileItem)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
          (self.logUtil.putF (+ "Special Request Data: " (if (is-not (setx _js (str specialRequest)) None) _js "null")) self "processMultipartRequest()"))
        (self.setSpecial)
        (self.setMap specialRequest))
      (except [e InvalidContentTypeException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
          (self.logUtil.putF "Using Normal RequestParams" self "processMultipartRequest()"))
        (java_super_call (super) "setMap" (request.getParameterMap)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUESTERROR))
          (self.logUtil.putF "Should Not Occur" self "processMultipartRequest()"))
        (java_super_call (super) "setMap" (request.getParameterMap))))
    None)
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (if self.special
      (return (self.getMap))
      (return (java_super_call (super) "toHashMap")))
    None))

; from java.util.HashMap import HashMap
; from java.util.List import List
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory import AbFileUploadFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.apache.commons.fileupload.FileItem import FileItem
; from org.apache.commons.fileupload.FileUploadBase.InvalidContentTypeException import InvalidContentTypeException
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

