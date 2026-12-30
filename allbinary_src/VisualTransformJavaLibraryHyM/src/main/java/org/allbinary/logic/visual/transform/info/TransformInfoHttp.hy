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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
(import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
(defclass [java_inherited_overloads] TransformInfoHttp [#* (java_bases TransformInfo TransformInfoHttpInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abContext" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "abContext" (vars self))
      (setv self.abContext None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 3)
        (__class__.__jconstructor3 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn __jconstructor3 [self #* args]
    (cond
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HashMap")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "PageContext")))) (isinstance (get args 2) bool))
        (__class__._constructor3_1 self #* args)
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HttpServletRequest")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "HashMap")))) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "PageContext")))))
        (__class__._constructor3_2 self #* args)
      True
        (__class__._constructor3_3 self #* args))
    None)
  (defn _constructor3_1 [self #^ HashMap propertiesHashMap #^ PageContext pageContext #^ bool crud]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.AbContext [AbContext])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.abContext (AbContext propertiesHashMap pageContext))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Properties HashMap: " (if (is-not (setx _js (str propertiesHashMap)) None) _js "null")) self "Constructor(HashMap, PageContext, boolean)"))
    (self.override propertiesHashMap)
    None)
  (defn _constructor3_2 [self #^ HttpServletRequest request #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.AbContext [AbContext])
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.abContext (AbContext propertiesHashMap pageContext))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Properties HashMap: " (if (is-not (setx _js (str propertiesHashMap)) None) _js "null")) self "Constructor(HttpServletRequest, HashMap, PageContext)"))
    (self.set (. (RequestParams request) (toHashMap)))
    (self.override propertiesHashMap)
    None)
  (defn _constructor3_3 [self #^ HashMap databaseHashMap #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.AbContext [AbContext])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.abContext (AbContext propertiesHashMap pageContext))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Properties HashMap: " (if (is-not (setx _js (str propertiesHashMap)) None) _js "null")) self "Constructor(HashMap, HashMap, PageContext)"))
    (self.set databaseHashMap)
    None)
  (defn _constructor2 [self #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.AbContext [AbContext])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.abContext (AbContext propertiesHashMap pageContext))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Properties HashMap: " (if (is-not (setx _js (str propertiesHashMap)) None) _js "null")) self "Constructor(HashMap, PageContext)"))
    (self.set propertiesHashMap)
    None)
  (defn _constructor1 [self #^ TransformInfoHttp parentViewOfThisTransformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.context.AbContext [AbContext])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.abContext (AbContext (parentViewOfThisTransformInfoInterface.getPropertiesHashMap) (parentViewOfThisTransformInfoInterface.getPageContext)))
    None)
  (defn set [self #^ HashMap hashMap]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.communication.sql.AbSqlData [AbSqlData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig [TransformInfoObjectConfig])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Properties HashMap: " (if (is-not (setx _js (str hashMap)) None) _js "null")) self "set()"))
    (setv transformInfoData (TransformInfoData.getInstance))
    (self.setName (hashMap.get transformInfoData.NAME))
    (self.setStoreName (hashMap.get (. (StoreFrontData.getInstance) NAME)))
    (self.setObjectFile (hashMap.get transformInfoData.OBJECTFILENAME))
    (self.setObject (hashMap.get transformInfoData.OBJECT))
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (setv objectConfigString (hashMap.get transformInfoData.OBJECTCONFIG))
    (if (stringValidationUtil.isValidRequired objectConfigString 10 AbSqlData.MAXBLOB)
      (self.setObjectConfig objectConfigString)
      (self.setObjectConfig (str (TransformInfoObjectConfig self))))
    (when (not (stringValidationUtil.isEmpty (hashMap.get transformInfoData.OBJECTCONFIGFILENAME)))
      (self.setObjectConfigFile (hashMap.get transformInfoData.OBJECTCONFIGFILENAME)))
    (self.setTemplateFile (hashMap.get transformInfoData.TEMPLATEFILENAME))
    (self.setTemplate (hashMap.get transformInfoData.TEMPLATE))
    (self.setDataFile (hashMap.get transformInfoData.DATAFILENAME))
    (self.setData (hashMap.get transformInfoData.DATA))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
      (self.logUtil.putF (self.log) self "set()"))
    None)
  (defn getWeblisketSession [self]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (return (self.abContext.getWeblisketSession)))
  (defn getPageContext [self]
    (return (self.abContext.getPageContext)))
  (defn getPropertiesHashMap [self]
    (import java.util.HashMap [HashMap])
    (return (self.abContext.getPropertiesHashMap)))
  (defn getTemplateFilePath [self]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not (setx _js (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH)) None) _js "null")) (self.getTemplateFile))))
  (defn getObjectConfigFilePath [self]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not (setx _js (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH)) None) _js "null")) (self.getObjectConfigFile))))
  (defn getDataFilePath [self]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not (setx _js (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH)) None) _js "null")) (self.getDataFile)))))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.AbContext import AbContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface import WeblisketSessionInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlData import AbSqlData
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig import TransformInfoObjectConfig
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

