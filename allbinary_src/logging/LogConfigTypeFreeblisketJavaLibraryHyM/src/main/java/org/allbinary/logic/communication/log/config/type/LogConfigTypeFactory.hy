; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.logic.communication.log.config.type
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LogConfigTypeFactory []
  (setv #^ LogConfigTypeFactory instance None)
  (defn _init_fields [self]
    (setv self.NO_DESCRIPTION "No Description")
    (setv self.AUTHENTICATION (LogConfigType "Authentication" self.NO_DESCRIPTION))
    (setv self.AUTHENTICATIONERROR (LogConfigType "Authentication Error" self.NO_DESCRIPTION))
    (setv self.CATEGORY (LogConfigType "Category" self.NO_DESCRIPTION))
    (setv self.CATEGORYERROR (LogConfigType "Category Error" self.NO_DESCRIPTION))
    (setv self.CRYPT (LogConfigType "Crypt" self.NO_DESCRIPTION))
    (setv self.CRYPTERROR (LogConfigType "Crypt Error" self.NO_DESCRIPTION))
    (setv self.EMAILLOGGING (LogConfigType "Email" self.NO_DESCRIPTION))
    (setv self.EMAILLOGGINGERROR (LogConfigType "Email Error" self.NO_DESCRIPTION))
    (setv self.ENTITYFACTORYERROR (LogConfigType "Entity Factory Error" self.NO_DESCRIPTION))
    (setv self.NETBEANS_MODULE (LogConfigType "NetBeans Module" self.NO_DESCRIPTION))
    (setv self.NETBEANS_MODULE_ERROR (LogConfigType "NetBeans Module Error" self.NO_DESCRIPTION))
    (setv self.FACTORYERROR (LogConfigType "General Factory Error" self.NO_DESCRIPTION))
    (setv self.FILE (LogConfigType "File" self.NO_DESCRIPTION))
    (setv self.FILEERROR (LogConfigType "File Error" self.NO_DESCRIPTION))
    (setv self.HTTP (LogConfigType "HTTP" self.NO_DESCRIPTION))
    (setv self.HTTPERROR (LogConfigType "HTTP Error" self.NO_DESCRIPTION))
    (setv self.HTTPREQUEST (LogConfigType "Http Request" self.NO_DESCRIPTION))
    (setv self.HTTPREQUESTERROR (LogConfigType "Http Request Error" self.NO_DESCRIPTION))
    (setv self.IDLOGGING (LogConfigType "ID Logging" self.NO_DESCRIPTION))
    (setv self.JSPEXTRAOUTPUT (LogConfigType "JSP Extra Output" self.NO_DESCRIPTION))
    (setv self.JSPTAGEXTRAOUTPUT (LogConfigType "JSP Tag Extra Output" self.NO_DESCRIPTION))
    (setv self.JSPTAG (LogConfigType "JSP Tag" self.NO_DESCRIPTION))
    (setv self.JSPTAGERROR (LogConfigType "JSP Tag Error" self.NO_DESCRIPTION))
    (setv self.LICENSING (LogConfigType "Licensing" self.NO_DESCRIPTION))
    (setv self.LICENSINGERROR (LogConfigType "Licensing Error" self.NO_DESCRIPTION))
    (setv self.LOADER (LogConfigType "Loader" self.NO_DESCRIPTION))
    (setv self.LOADERERROR (LogConfigType "Loader Error" self.NO_DESCRIPTION))
    (setv self.OS (LogConfigType "OS" self.NO_DESCRIPTION))
    (setv self.OSERROR (LogConfigType "OS Error" self.NO_DESCRIPTION))
    (setv self.PAYMENT (LogConfigType "Payment" self.NO_DESCRIPTION))
    (setv self.PAYMENTERROR (LogConfigType "Payment Error" self.NO_DESCRIPTION))
    (setv self.PRELOADER (LogConfigType "PreLoader" self.NO_DESCRIPTION))
    (setv self.PRELOADERERROR (LogConfigType "PreLoader Error" self.NO_DESCRIPTION))
    (setv self.PRODUCTSEARCHLOGGING (LogConfigType "Product Search Logging" self.NO_DESCRIPTION))
    (setv self.PRODUCTSEARCHLOGGINGERROR (LogConfigType "Product Search Logging Error" self.NO_DESCRIPTION))
    (setv self.SERVLET (LogConfigType "Servlet" self.NO_DESCRIPTION))
    (setv self.SERVLETERROR (LogConfigType "Servlet Error" self.NO_DESCRIPTION))
    (setv self.SHIPPINGERROR (LogConfigType "Shipping Error" self.NO_DESCRIPTION))
    (setv self.SQLLOGGINGERROR (LogConfigType "SQL Error" self.NO_DESCRIPTION))
    (setv self.SQLLOGGING (LogConfigType "SQL Logging" self.NO_DESCRIPTION))
    (setv self.SQLTAGS (LogConfigType "SQL Tag Logging" self.NO_DESCRIPTION))
    (setv self.SQLTAGSERROR (LogConfigType "SQL Tag Error" self.NO_DESCRIPTION))
    (setv self.STYLE (LogConfigType "Style" self.NO_DESCRIPTION))
    (setv self.STYLEERROR (LogConfigType "Style Error" self.NO_DESCRIPTION))
    (setv self.TAGHELPER (LogConfigType "Tag Helper" self.NO_DESCRIPTION))
    (setv self.TAGHELPERERROR (LogConfigType "Tag Helper Error" self.NO_DESCRIPTION))
    (setv self.TAGHELPERFACTORY (LogConfigType "Tag Helper Factory" self.NO_DESCRIPTION))
    (setv self.TAGHELPERFACTORYERROR (LogConfigType "Tag Helper Factory Error" self.NO_DESCRIPTION))
    (setv self.TAX (LogConfigType "Tax" self.NO_DESCRIPTION))
    (setv self.TAXERROR (LogConfigType "Tax Error" self.NO_DESCRIPTION))
    (setv self.VALIDATION (LogConfigType "Validation" self.NO_DESCRIPTION))
    (setv self.VALIDATIONERROR (LogConfigType "Validation Error" self.NO_DESCRIPTION))
    (setv self.VIEW (LogConfigType "View" self.NO_DESCRIPTION))
    (setv self.VIEWERROR (LogConfigType "View Error" self.NO_DESCRIPTION))
    (setv self.VIEWFACTORYERROR (LogConfigType "View Factory Error" self.NO_DESCRIPTION))
    (setv self.WORKFLOW (LogConfigType "Workflow" self.NO_DESCRIPTION))
    (setv self.WORKFLOWERROR (LogConfigType "Workflow Error" self.NO_DESCRIPTION))
    (setv self.XMLLOGGING (LogConfigType "XML Logging" self.NO_DESCRIPTION))
    (setv self.XMLLOGGINGERROR (LogConfigType "XML Logging Error" self.NO_DESCRIPTION))
    (setv self.XSLLOGGING (LogConfigType "XSL Logging" self.NO_DESCRIPTION))
    (setv self.XSLLOGGINGERROR (LogConfigType "XSL Logging Error" self.NO_DESCRIPTION))
    (setv self.REPLACE (LogConfigType "Replace" self.NO_DESCRIPTION))
    (setv self.REPLACE_INFO (LogConfigType "Replace Info" self.NO_DESCRIPTION))
    (setv self.REPLACEERROR (LogConfigType "Replace Error" self.NO_DESCRIPTION))
    (setv self.SQLLOGGINGPOOL (LogConfigType "SQL Pool" self.NO_DESCRIPTION))
    (setv self.SQLLOGGINGPOOLERROR (LogConfigType "SQL Pool Error" self.NO_DESCRIPTION))
    (setv self.STATICPAGEGENERATIONLOGGING (LogConfigType "Static Page Generation Logging" self.NO_DESCRIPTION))
    (setv self.STATICPAGEGENERATIONLOGGINGERROR (LogConfigType "Static Page Generation Logging Error" self.NO_DESCRIPTION))
    None)
  (defn [staticmethod] getInstance []
    (return LogConfigTypeFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (PreLogUtil.put "FreeBlisket" self (. (CommonStrings.getInstance) CONSTRUCTOR))
    None))

; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.communication.log.config.type.LogConfigType [LogConfigType])
(defn _LogConfigTypeFactory_instance []
  (return (LogConfigTypeFactory)))

(lazy_static LogConfigTypeFactory "instance" _LogConfigTypeFactory_instance)

