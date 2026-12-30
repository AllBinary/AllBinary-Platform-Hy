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
(defclass AbResponseHandler []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] sendJspTagRedirect [#^ PageContext pageContext #^ Exception e]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
        (logUtil.put "Jsp Tag Exception" "AbResponseHandler" "sendJspRedirect()" e))
      (AbResponseHandler.sendRedirect pageContext (. (FREEBLISKET_PATH_GLOBALS.getInstance) ERRORPAGE))
      (except [e2 Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LICENSINGERROR))
          (logUtil.put "Exception in Redirect Handling" "AbResponseHandler" "sendJspRedirect" e))
        (raise (JspTagException))))
    None)
  (defn [staticmethod] sendServletRedirect [#^ PageContext pageContext #^ Exception e]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
        (logUtil.put "Jsp Tag Exception" "AbResponseHandler" "sendJspRedirect()" e))
      (AbResponseHandler.sendRedirect pageContext (. (FREEBLISKET_PATH_GLOBALS.getInstance) ERRORPAGE))
      (except [e2 Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LICENSINGERROR))
          (logUtil.put "Exception in Redirect Handling" "AbResponseHandler" "sendJspRedirect" e))
        (raise (ServletException))))
    None)
  (defn [staticmethod] sendJspTagLicensingRedirect [#^ PageContext pageContext #^ Exception e]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
        (logUtil.put "Licensing Exception" "AbResponseHandler" "sendJspTagLicensingRedirect()" e))
      (AbResponseHandler.sendRedirect pageContext (. (FREEBLISKET_PATH_GLOBALS.getInstance) LICENSEERRORPAGE))
      (except [e2 Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LICENSINGERROR))
          (logUtil.put "Exception in Redirect Handling" "AbResponseHandler" "sendJspTagLicensingRedirect" e))
        (raise (JspTagException))))
    None)
  (defn [staticmethod] sendServletLicensingRedirect [#^ PageContext pageContext #^ Exception e]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
        (logUtil.put "Licensing Exception" "AbResponseHandler" "sendServletLicensingRedirect()" e))
      (AbResponseHandler.sendRedirect pageContext (. (FREEBLISKET_PATH_GLOBALS.getInstance) LICENSEERRORPAGE))
      (except [e2 Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) LICENSINGERROR))
          (logUtil.put "Exception in Redirect Handling" "AbResponseHandler" "sendServletLicensingRedirect" e))
        (raise (ServletException))))
    None)
  (defn [staticmethod] sendRedirect [#^ PageContext pageContext #^ str page]
    (setv request (pageContext.getRequest))
    (setv response (pageContext.getResponse))
    (setv requestDispatcher (request.getRequestDispatcher page))
    (if (java_predicate response "isCommitted")
      (response.sendRedirect page)
      (try
        (requestDispatcher.forward request response)
        (except [e Exception]
          (. (pageContext.getOut) (print_ (+ "Error: " (if (is-not page None) page "null")))))))
    None))

; from javax.servlet.RequestDispatcher import RequestDispatcher
; from javax.servlet.ServletException import ServletException
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.http.HttpServletResponse import HttpServletResponse
; from javax.servlet.jsp.JspTagException import JspTagException
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

