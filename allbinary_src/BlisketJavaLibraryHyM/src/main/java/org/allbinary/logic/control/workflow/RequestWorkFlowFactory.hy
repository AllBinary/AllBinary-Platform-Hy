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
; package org.allbinary.logic.control.workflow
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass RequestWorkFlowFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance_j4 [#^ ServletRequest request #^ ServletResponse response #^ ServletConfig servletConfig #^ ServletContext servletContext]
    (import org.allbinary.data.tables.workflow.WorkFlowEntityFactory [WorkFlowEntityFactory])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (setv httpRequest request)
    (setv requestCommand (httpRequest.getPathInfo))
    (setv index (requestCommand.find (. (AbPathData.getInstance) SEPARATOR)))
    (setv storeName (java_substring requestCommand 0 index))
    (setv requestName (java_substring requestCommand index (len requestCommand)))
    (return (. (WorkFlowEntityFactory.getInstance) (create2) (get requestName storeName))))
  (defn [staticmethod] getInstance_j2 [#^ HashMap hashMap #^ PageContext pageContext]
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tables.workflow.WorkFlowEntityFactory [WorkFlowEntityFactory])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (setv workFlowName (. (pageContext.getRequest) (getParameter (. (WorkFlowData.getInstance) NAME))))
    (setv weblisketSession (WeblisketSession hashMap pageContext))
    (setv storeName (weblisketSession.getStoreName))
    (return (. (WorkFlowEntityFactory.getInstance) (create2) (get workFlowName storeName))))
  (defn [staticmethod] getInstance [#* args]
    (return ((getattr RequestWorkFlowFactory (+ "getInstance_j" (str (len args)))) #* args))))

; from java.util.HashMap import HashMap
; from javax.servlet.ServletConfig import ServletConfig
; from javax.servlet.ServletContext import ServletContext
; from javax.servlet.ServletRequest import ServletRequest
; from javax.servlet.ServletResponse import ServletResponse
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.data.tables.workflow.WorkFlowEntityFactory import WorkFlowEntityFactory
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException

