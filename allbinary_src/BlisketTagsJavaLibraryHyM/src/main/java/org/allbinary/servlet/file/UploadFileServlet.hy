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
; package org.allbinary.servlet.file
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
; from javax.servlet.http.HttpServlet import HttpServlet
(defclass [java_inherited_overloads] UploadFileServlet [HttpServlet]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "requestHashMap" None))
    (. (vars self) (setdefault "fileName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "requestHashMap" (vars self))
      (setv self.requestHashMap None))
    (when (not-in "fileName" (vars self))
      (setv self.fileName None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn processRequest [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (import java.io.InputStream [InputStream])
    (import java.util.HashMap [HashMap])
    (import admin.taghelpers.AuthenticationHelper [AuthenticationHelper])
    (import admin.taghelpers.AuthenticationHelperFactory [AuthenticationHelperFactory])
    (import admin.taghelpers.AuthenticationHelperUtil [AuthenticationHelperUtil])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.http.file.upload.FileUploadData [FileUploadData])
    (import org.allbinary.logic.communication.http.request.MultipartRequestParams [MultipartRequestParams])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.servlet.BlisketServletUtil [BlisketServletUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv isError False)
    (setv inputStream None)
    (try
      (. (BlisketServletUtil.getInstance) (init request))
      (setv self.requestHashMap (. (MultipartRequestParams request) (toHashMap)))
      (setv filePath (self.requestHashMap.get (. (FileUploadData.getInstance) UPLOAD_TO_FILE_PATH)))
      (when (is filePath None)
        (setv isError True)
        (response.sendError HttpServletResponse.SC_NOT_FOUND)
        (return))
      (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
      (setv authenticationHelper (. (AuthenticationHelperFactory) (getInstance hashMap request)))
      (if (java_predicate authenticationHelper "isAuthenticated")
        (if (. (AuthenticationHelperUtil.getInstance) (isAuthorized authenticationHelper filePath))
          (do
            (self.saveFile filePath)
            (response.setContentType "text/plain")
            (. (response.getOutputStream) (write (java_get_bytes "OK!"))))
          (do
            (setv isError True)
            (response.sendError HttpServletResponse.SC_UNAUTHORIZED "You are not Authorized")))
        (do
          (setv isError True)
          (response.sendError HttpServletResponse.SC_UNAUTHORIZED "Please Login")))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "processRequest()" e))
        (setv isError True)
        (response.sendError HttpServletResponse.SC_NOT_FOUND))
      (finally
        (when (not isError)
          (. (StreamUtil.getInstance) (close (response.getOutputStream))))
        (when (not (. (StreamUtil.getInstance) (close inputStream)))
          None)))
    None)
  (defn saveFile [self #^ str filePath]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.http.file.upload.FileUploadData [FileUploadData])
    (import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil [HttpFileUploadUtil])
    (import org.allbinary.logic.communication.http.request.HttpRequestUtil [HttpRequestUtil])
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv fileOutputStream None)
    (try
      (setv fileItem (self.requestHashMap.get (. (FileUploadData.getInstance) FILE_DATA)))
      (when (and (is-not fileItem None) (> (fileItem.getSize) 1))
        (setv self.fileName (. (HttpRequestUtil.getInstance) (generateFileName (fileItem.getName))))
        (when (or (filePath.endswith "/") (filePath.endswith "\\"))
          (setv filePath (+ (if (is-not filePath None) filePath "null") (if (is-not self.fileName None) self.fileName "null"))))
        (setv file (AbFile.createAbFile (+ (if (is-not (setx _js (URLGLOBALS.getWebappPath)) None) _js "null") (if (is-not filePath None) filePath "null"))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Uploaded File: ")
          (stringBuffer.append self.fileName)
          (stringBuffer.append " New File: ")
          (stringBuffer.append (file.getPath))
          (self.logUtil.putF (str stringBuffer) self "saveFile()"))
        ((getattr HttpFileUploadUtil "log_j1_2" HttpFileUploadUtil.log) fileItem)
        (setv byteArray (fileItem.get))
        (when (java_predicate file "isFile")
          (file.delete)
          (file.createNewFile))
        (setv fileOutputStream (AbFileOutputStream.createFromAbFile file))
        ((if (= (. (type fileOutputStream) __name__) "AbFileOutputStream") (getattr fileOutputStream "write_j1_1" fileOutputStream.write) fileOutputStream.write) byteArray))
      (finally
        (when (is-not fileOutputStream None)
          (fileOutputStream.close))))
    None)
  (defn doGet [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (self.processRequest request response)
    None)
  (defn doPost [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (self.processRequest request response)
    None)
  (defn getServletInfo [self]
    (return "Upload Cloud Files")))

; from java.io.IOException import IOException
; from java.io.InputStream import InputStream
; from java.util.HashMap import HashMap
; from javax.servlet.ServletException import ServletException
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.http.HttpServletResponse import HttpServletResponse
; from admin.taghelpers.AuthenticationHelper import AuthenticationHelper
; from admin.taghelpers.AuthenticationHelperFactory import AuthenticationHelperFactory
; from admin.taghelpers.AuthenticationHelperUtil import AuthenticationHelperUtil
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.file.upload.FileUploadData import FileUploadData
; from org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil import HttpFileUploadUtil
; from org.allbinary.logic.communication.http.request.HttpRequestUtil import HttpRequestUtil
; from org.allbinary.logic.communication.http.request.MultipartRequestParams import MultipartRequestParams
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbFileOutputStream import AbFileOutputStream
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.servlet.BlisketServletUtil import BlisketServletUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.apache.commons.fileupload.FileItem import FileItem
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

