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
(defclass [java_inherited_overloads] DownloadFileServlet [HttpServlet]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "DOWNLOAD" None))
    (. (vars self) (setdefault "DEFAULT_BUFFER_SIZE" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.DOWNLOAD "download")
    (setv self.DEFAULT_BUFFER_SIZE 16384)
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
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.io.CloudStreamUtil [CloudStreamUtil])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.servlet.BlisketServletUtil [BlisketServletUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv inputStream None)
    (try
      (. (BlisketServletUtil.getInstance) (init request))
      (setv requestPath (request.getRequestURI))
      (when (is requestPath None)
        (response.sendError HttpServletResponse.SC_NOT_FOUND)
        (return))
      (setv beginIndex (requestPath.find self.DOWNLOAD))
      (setv filePath (. (StringUtil.getInstance) EMPTY_STRING))
      (if (>= beginIndex 0)
        (setv filePath (java_substring requestPath (if (and (<= (setx _jw (+ beginIndex (len self.DOWNLOAD))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (response.sendError HttpServletResponse.SC_NOT_FOUND))
      (setv file (AbFile.createAbFile (+ (if (is-not (setx _js (URLGLOBALS.getWebappPath)) None) _js "null") (if (is-not filePath None) filePath "null"))))
      (when (not (file.exists))
        (response.sendError HttpServletResponse.SC_NOT_FOUND)
        (return))
      (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
      (setv authenticationHelper (. (AuthenticationHelperFactory) (getInstance hashMap request)))
      (if (java_predicate authenticationHelper "isAuthenticated")
        (if (. (AuthenticationHelperUtil.getInstance) (isAuthorized authenticationHelper filePath))
          (do
            (setv inputStream (. (CloudStreamUtil.getInstance) (getFile file)))
            (setv contentType (. (self.getServletContext) (getMimeType (file.getName))))
            (when (is contentType None)
              (setv contentType "application/octet-stream"))
            (response.reset)
            (response.setBufferSize self.DEFAULT_BUFFER_SIZE)
            (response.setContentType contentType)
            (response.setHeader "Content-Length" (str (file.length)))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append "attachment; filename=\"")
            (stringBuffer.append (file.getName))
            (stringBuffer.append (. (CommonSeps.getInstance) QUOTE))
            (response.setHeader "Content-Disposition" (str stringBuffer))
            (. (StreamUtil.getInstance) (get inputStream (response.getOutputStream) (* [0] 16348))))
          (response.sendError HttpServletResponse.SC_UNAUTHORIZED "You are not Authorized"))
        (response.sendError HttpServletResponse.SC_UNAUTHORIZED "Please Login"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "processRequest()" e))
        (response.sendError HttpServletResponse.SC_NOT_FOUND))
      (finally
        (. (StreamUtil.getInstance) (close (response.getOutputStream)))
        (when (not (. (StreamUtil.getInstance) (close inputStream)))
          None)))
    None)
  (defn doGet [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (self.processRequest request response)
    None)
  (defn doPost [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (self.processRequest request response)
    None)
  (defn getServletInfo [self]
    (return "Serves Up Cloud Files")))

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
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.CloudStreamUtil import CloudStreamUtil
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.servlet.BlisketServletUtil import BlisketServletUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

