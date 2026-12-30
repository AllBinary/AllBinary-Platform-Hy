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
; package tags.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import tags.ModifyTag [ModifyTag])
(defclass [java_inherited_overloads] TransformInfoTag [ModifyTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "storeName" None))
    (. (vars self) (setdefault "objectFile" None))
    (. (vars self) (setdefault "anyType" None))
    (. (vars self) (setdefault "objectConfigFile" None))
    (. (vars self) (setdefault "objectConfig" None))
    (. (vars self) (setdefault "templateFile" None))
    (. (vars self) (setdefault "template" None))
    (. (vars self) (setdefault "dataFile" None))
    (. (vars self) (setdefault "data" None))
    (. (vars self) (setdefault "type_" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    (when (not-in "objectFile" (vars self))
      (setv self.objectFile None))
    (when (not-in "anyType" (vars self))
      (setv self.anyType None))
    (when (not-in "objectConfigFile" (vars self))
      (setv self.objectConfigFile None))
    (when (not-in "objectConfig" (vars self))
      (setv self.objectConfig None))
    (when (not-in "templateFile" (vars self))
      (setv self.templateFile None))
    (when (not-in "template" (vars self))
      (setv self.template None))
    (when (not-in "dataFile" (vars self))
      (setv self.dataFile None))
    (when (not-in "data" (vars self))
      (setv self.data None))
    (when (not-in "type_" (vars self))
      (setv self.type_ None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import taghelpers.transform.info.TransformInfoRequestHelperFactory [TransformInfoRequestHelperFactory])
    (. (super) (__init__ (TransformInfoRequestHelperFactory)))
    (__class__._init_fields self)
    None)
  (defn _constructor1 [self #^ TagHelperFactoryInterface tagHelperFactoryInterface]
    (__class__._java_defaults self)
    (import admin.taghelpers.TagHelperFactoryInterface [TagHelperFactoryInterface])
    (. (super) (__init__ tagHelperFactoryInterface))
    (__class__._init_fields self)
    None)
  (defn setName [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv self.name value)
    (. (self.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) NAME) self.name))
    None)
  (defn setStoreName [self #^ str value]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (setv self.storeName value)
    (. (self.getPropertiesHashMap) (put (. (StoreFrontData.getInstance) NAME) self.storeName))
    None)
  (defn setObjectFile [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv self.objectFile value)
    (. (self.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) OBJECTFILENAME) self.objectFile))
    None)
  (defn setObject [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv self.anyType value)
    (. (self.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) OBJECT) self.anyType))
    None)
  (defn setTemplateFile [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv self.templateFile value)
    (. (self.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) TEMPLATEFILENAME) self.templateFile))
    None)
  (defn setTemplate [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv self.template value)
    (. (self.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) TEMPLATE) self.template))
    None)
  (defn setDataFile [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv self.dataFile value)
    (. (self.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) DATAFILENAME) self.dataFile))
    None)
  (defn setData [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv self.data value)
    (. (self.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) DATA) self.data))
    None)
  (defn setObjectConfigFile [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv self.objectConfigFile value)
    (. (self.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) OBJECTCONFIGFILENAME) self.objectConfigFile))
    None)
  (defn setObjectConfig [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv self.objectConfig value)
    (. (self.getPropertiesHashMap) (put (. (TransformInfoData.getInstance) OBJECTCONFIG) self.objectConfig))
    None)
  (defn setType [self #^ str value]
    (import org.allbinary.logic.io.OutputTypeData [OutputTypeData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv self.type_ value)
    (. (self.getPropertiesHashMap) (put (. (OutputTypeData.getInstance) NAME) self.type_))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
      (self.logUtil.putF (+ "TransformInfoTag type set: " (if (is-not self.type_ None) self.type_ "null")) self "setType"))
    None)
  (defn getName [self]
    (return self.name))
  (defn getObjectFile [self]
    (return self.objectFile))
  (defn doStartTag [self]
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (try
      (return (java_super_call (super) "doStartTag"))
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from javax.servlet.jsp.JspTagException import JspTagException
; from admin.taghelpers.TagHelperFactoryInterface import TagHelperFactoryInterface
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.OutputTypeData import OutputTypeData
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from taghelpers.transform.info.TransformInfoRequestHelperFactory import TransformInfoRequestHelperFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

