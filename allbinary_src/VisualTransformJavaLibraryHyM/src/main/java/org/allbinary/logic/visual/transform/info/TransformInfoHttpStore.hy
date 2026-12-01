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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.visual.transform.info.TransformInfoHttp [TransformInfoHttp])
(import org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface [TransformInfoHttpStoreInterface])
(defclass [java_inherited_overloads] TransformInfoHttpStore [#* (java_bases TransformInfoHttp TransformInfoHttpStoreInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 3)
        (__class__.__jconstructor3 self #* args))
    None)
  (defn __jconstructor3 [self #* args]
    (if (and True (not (isinstance (get args 0) #(str list int float))) (not (isinstance (get args 1) #(str list int float))) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "PageContext")))))
      (__class__._constructor3_1 self #* args)
      (__class__._constructor3_2 self #* args))
    None)
  (defn _constructor2 [self propertiesHashMap pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ propertiesHashMap pageContext True))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Properties HashMap: " (str propertiesHashMap)) self self.commonStrings.CONSTRUCTOR))
    None)
  (defn _constructor3_1 [self databaseHashMap propertiesHashMap pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ databaseHashMap propertiesHashMap pageContext))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Database HashMap: ")
      (stringBuffer.append (str databaseHashMap))
      (stringBuffer.append "\nProperties HashMap: ")
      (stringBuffer.append (str propertiesHashMap))
      (self.logUtil.putF (str stringBuffer) self "Constructor(HashMap, HashMap , PageContext)"))
    (self.setStoreName (databaseHashMap.get (. (StoreFrontData.getInstance) NAME)))
    None)
  (defn _constructor3_2 [self storeFrontInterface propertiesHashMap pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ propertiesHashMap pageContext))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Properties HashMap: " (str propertiesHashMap)) self self.commonStrings.CONSTRUCTOR))
    (self.setStoreName (storeFrontInterface.getName))
    None)
  (defn getPath [self]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (URLGLOBALS.getMainPath))
    (stringBuffer.append (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH))
    (stringBuffer.append (self.getStoreName))
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (return (str stringBuffer)))
  (defn getTemplateFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath (self.getPath) (self.getTemplateFile))))
  (defn getObjectConfigFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath (self.getPath) (self.getObjectConfigFile))))
  (defn getDataFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath (self.getPath) (self.getDataFile))))
  (defn setStoreName [self value]
    (java_super_call (super) "setStoreName" value)
    None)
  (defn getStoreName [self]
    (return (java_super_call (super) "getStoreName"))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

