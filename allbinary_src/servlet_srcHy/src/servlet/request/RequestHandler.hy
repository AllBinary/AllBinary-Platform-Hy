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
; package servlet.request
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import servlet.request.HttpServlet [HttpServlet])
(defclass [java_inherited_overloads] RequestHandler [HttpServlet]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn init [self #^ ServletConfig config]
    (java_super_call (super) "init" config)
    None)
  (defn destroy [self]
    None)
  (defn processRequest [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.control.workflow.WorkFlowInterface [WorkFlowInterface])
    (import org.allbinary.logic.control.workflow.RequestWorkFlowFactory [RequestWorkFlowFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import abcs.globals.URLGLOBALS [URLGLOBALS])
    (try
      (response.setContentType "text/html")
      (setv out (response.getWriter))
      (setv workflowInterface (RequestWorkFlowFactory.getInstance request response (self.getServletConfig) (self.getServletContext)))
      (when (is-not workflowInterface None)
        (out.print_ (workflowInterface.process)))
      (out.flush)
      (out.close)
      (except [e LicensingException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SERVLETERROR))
          (self.logUtil.put "Servlet LicensingException" self "processRequest()" e))
        (response.sendRedirect URLGLOBALS.LICENSEERRORPAGE))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SERVLETERROR))
          (self.logUtil.put "Servlet Exception" self "processRequest()" e))
        (response.sendRedirect URLGLOBALS.ERRORPAGE)))
    None)
  (defn doGet [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (self.processRequest request response)
    None)
  (defn doPost [self #^ HttpServletRequest request #^ HttpServletResponse response]
    (self.processRequest request response)
    None)
  (defn getServletInfo [self]
    (return "WorkFlow Request Handler")))

; from java.io.PrintWriter import PrintWriter
; from java.io.IOException import IOException
; from java.net import *
; from javax.servlet import *
; from javax.servlet.http import *
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.workflow.WorkFlowInterface import WorkFlowInterface
; from org.allbinary.logic.control.workflow.RequestWorkFlowFactory import RequestWorkFlowFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from abcs.globals.URLGLOBALS import URLGLOBALS

