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
; package org.allbinary.servlet
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.servlet.http.HttpServlet import HttpServlet
(defclass [java_inherited_overloads] MagicalImageServlet [HttpServlet]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn processRequest [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (import org.allbinary.servlet.BlisketServletUtil [BlisketServletUtil])
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.CloudStreamUtil [CloudStreamUtil])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv inputStream None)
    (try
      (. (BlisketServletUtil.getInstance) (init request))
      (setv requestURI (request.getRequestURI))
      (setv file (AbFile.createAbFile (+ (if (is-not (setx _js (URLGLOBALS.getWebappPath)) None) _js "null") (if (is-not requestURI None) requestURI "null"))))
      (setv inputStream (. (CloudStreamUtil.getInstance) (getFileAnyWhere file)))
      (setv outputStream (ByteArrayOutputStream 8000))
      (setv byteArray (. (StreamUtil.getInstance) (getByteArray inputStream outputStream (* [0] 16384))))
      (response.setContentType "image/jpeg;charset=utf-8")
      (((fn [_jvr] (if (= (. (type _jvr) __name__) "ByteArrayOutputStream") (getattr _jvr "write_j1_2" _jvr.write) _jvr.write)) (response.getOutputStream)) byteArray)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "processRequest()" e)))
      (finally
        (. (StreamUtil.getInstance) (close (response.getOutputStream)))
        (when (not (. (StreamUtil.getInstance) (close inputStream)))
          (response.sendError HttpServletResponse.SC_NOT_FOUND))))
    None)
  (defn doGet [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (self.processRequest request response)
    None)
  (defn doPost [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (self.processRequest request response)
    None)
  (defn getServletInfo [self]
    (return "Serves Up Image From Local or Cloud")))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.IOException import IOException
; from java.io.InputStream import InputStream
; from javax.servlet.ServletException import ServletException
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.http.HttpServletResponse import HttpServletResponse
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.CloudStreamUtil import CloudStreamUtil
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

