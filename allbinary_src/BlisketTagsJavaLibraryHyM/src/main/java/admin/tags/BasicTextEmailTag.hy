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
; package admin.tags
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import tags.CustomTagSupport [CustomTagSupport])
(defclass [java_inherited_overloads] BasicTextEmailTag [CustomTagSupport]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "subject" None))
    (. (vars self) (setdefault "body" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "subject" (vars self))
      (setv self.subject None))
    (when (not-in "body" (vars self))
      (setv self.body None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn setSubject [self #^ str value]
    (setv self.subject value)
    None)
  (defn setBody [self #^ str value]
    (setv self.body value)
    None)
  (defn send [self]
    (import java.util.HashMap [HashMap])
    (import admin.taghelpers.BasicTextEmailHelperFactory [BasicTextEmailHelperFactory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv propertiesHashMap (. (StdUtil.getInstance) (createHashMap)))
      (propertiesHashMap.put "Subject" self.subject)
      (propertiesHashMap.put "Body" self.body)
      (setv anyType (. (BasicTextEmailHelperFactory) (getInstance propertiesHashMap self.pageContext)))
      (setv method (. (type anyType) (getMethod "send" None)))
      (method.invoke anyType None)
      (return "Email Sent")
      (except [e Exception]
        (setv error "Failed to Send Email.")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "send()" e))
        (return error)))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (try
      (. (self.pageContext.getOut) (print_ (self.send)))
      (return self.SKIP_BODY)
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from java.lang.reflect.Method import Method
; from java.util.HashMap import HashMap
; from javax.servlet.jsp.JspTagException import JspTagException
; from admin.taghelpers.BasicTextEmailHelperFactory import BasicTextEmailHelperFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

