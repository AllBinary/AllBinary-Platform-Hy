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
; package org.allbinary.logic.visual.transform
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TransformFactory []
  (setv #^ TransformFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return TransformFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j3_1 [self #^ AbeClientInformationInterface abeClientInformation #^ str viewName #^ TransformInfoInterface ownerTransformInfoInterface]
    (import org.allbinary.data.tables.transform.info.TransformInfoEntity [TransformInfoEntity])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory [TransformInfoObjectFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (self.logUtil.putF (+ "Creating Transform: " (if (is-not viewName None) viewName "null")) self self.commonStrings.GET_INSTANCE))
      (setv ownerTransformInfoHttpInterface ownerTransformInfoInterface)
      (setv transformInfoEntity (TransformInfoEntityBuilder.getInstance))
      (setv transformInfoInterface (transformInfoEntity.get viewName (ownerTransformInfoHttpInterface.getPropertiesHashMap) (ownerTransformInfoHttpInterface.getPageContext)))
      (when (is transformInfoInterface None)
        (raise (Exception (+ "No Such View In DB: " (if (is-not viewName None) viewName "null")))))
      (transformInfoInterface.setChild)
      (setv anyType (. (TransformInfoObjectFactory.getInstance) (getInstance abeClientInformation transformInfoInterface)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (self.logUtil.putF (+ "Created Transform: " (if (is-not viewName None) viewName "null")) self self.commonStrings.GET_INSTANCE))
      (return anyType)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.GET_INSTANCE e))
        (raise e)))
    None)
  (defn getInstance_j3_2 [self #^ AbeClientInformationInterface abeClientInformation #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntity [TransformInfoEntity])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory [TransformInfoHttpFactory])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory [TransformInfoObjectFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv transformInfoData (TransformInfoData.getInstance))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (self.logUtil.putF (+ "Creating Transform: " (java_str (propertiesHashMap.get transformInfoData.NAME))) self self.commonStrings.GET_INSTANCE))
      (setv transformInfoEntity (TransformInfoEntityBuilder.getInstance))
      (setv transformInfoInterface (transformInfoEntity.get (propertiesHashMap.get transformInfoData.NAME) propertiesHashMap pageContext))
      (if (is-not transformInfoInterface None)
        (transformInfoInterface.override propertiesHashMap)
        (setv transformInfoInterface (TransformInfoHttpFactory.getInstance propertiesHashMap pageContext)))
      (setv anyType (. (TransformInfoObjectFactory.getInstance) (getInstance abeClientInformation transformInfoInterface)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (self.logUtil.putF (+ "Created Transform: " (java_str (propertiesHashMap.get transformInfoData.NAME))) self self.commonStrings.GET_INSTANCE))
      (return anyType)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Failed To Get Instance: ")
          (stringBuffer.append (propertiesHashMap.get (. (TransformInfoData.getInstance) NAME)))
          (stringBuffer.append "->TransformFactory")
          (self.logUtil.put (str stringBuffer) self self.commonStrings.GET_INSTANCE e))
        (raise e)))
    None)
  (defn getInstance_j2 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory [TransformInfoObjectFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (self.logUtil.putF (+ "Creating Transform: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self "getInstance(TransformInfoInterface)"))
      (setv anyType (. (TransformInfoObjectFactory.getInstance) (getInstance abeClientInformation transformInfoInterface)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (self.logUtil.putF (+ "Created Transform: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self "getInstance(TransformInfoInterface)"))
      (return anyType)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(TransformInfoInterface)" e))
        (raise e)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbeClientInformationInterface")))) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "TransformInfoInterface")))))
      (return ((. (get __class__.__dict__ "getInstance_j3_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "getInstance_j3_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.data.tables.transform.info.TransformInfoEntity import TransformInfoEntity
; from org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder import TransformInfoEntityBuilder
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory import TransformInfoHttpFactory
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory import TransformInfoObjectFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _TransformFactory_instance []
  (return (TransformFactory)))

(lazy_static TransformFactory "instance" _TransformFactory_instance)

