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
(defclass [java_inherited_overloads] CustomLoaderTag [CustomTagSupport]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "command" None))
    (. (vars self) (setdefault "webappPath" None))
    (. (vars self) (setdefault "propertiesHashMap" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "command" (vars self))
      (setv self.command None))
    (when (not-in "webappPath" (vars self))
      (setv self.webappPath None))
    (when (not-in "propertiesHashMap" (vars self))
      (setv self.propertiesHashMap None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn setCommand [self #^ str command]
    (setv self.command command)
    None)
  (defn setWebappPath [self #^ str value]
    (setv self.webappPath value)
    None)
  (defn setCustomLoaderWebappPath [self]
    (import admin.taghelpers.CustomLoaderHelperFactory [CustomLoaderHelperFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv anyType (. (CustomLoaderHelperFactory) (getInstance self.propertiesHashMap self.pageContext)))
      (setv helperClass (type anyType))
      (setv methodParams [(type self.webappPath)])
      (setv methodArgs [self.webappPath])
      (setv setMethod (helperClass.getMethod "setWebappPath" methodParams))
      (setMethod.invoke anyType methodArgs)
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "setCustomLoaderWebappPath()" e))))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
        (self.logUtil.putF self.commonStrings.START self self.tagStrings.DO_START_TAG))
      (when (is-not self.command None)
        (setv self.propertiesHashMap (. (StdUtil.getInstance) (createHashMap)))
        (when (= (java_compare_to self.command GLOBALS2.SET) 0)
          (self.setCustomLoaderWebappPath)))
      (return self.SKIP_BODY)
      (except [e LicensingException]
        (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
        (return self.SKIP_BODY))
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from java.lang.reflect.Method import Method
; from java.util.HashMap import HashMap
; from javax.servlet.jsp.JspTagException import JspTagException
; from admin.taghelpers.CustomLoaderHelperFactory import CustomLoaderHelperFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

