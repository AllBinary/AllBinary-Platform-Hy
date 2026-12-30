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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StoreTagWorkFlowFactory []
  (setv #^ StoreTagWorkFlowFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return StoreTagWorkFlowFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j3 [self #^ AbeClientInformationInterface abeClientInformation #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.DynamicObjectData [DynamicObjectData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv workFlowClassName (propertiesHashMap.get DynamicObjectData.NAME))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Creating WorkFlow: ")
        (stringBuffer.append workFlowClassName)
        (stringBuffer.append "->")
        (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type StoreTagWorkFlowFactory.instance))))
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.putF (str stringBuffer) self commonStrings.GET_INSTANCE))
      (setv params (* [None] 2))
      (setv classes (* [None] 2))
      (setv (get classes 0) (type propertiesHashMap))
      (setv (get classes 1) (. (AbeFactory.getInstance) (getClass abeClientInformation "javax.servlet.jsp.PageContext")))
      (setv (get params 0) propertiesHashMap)
      (setv (get params 1) pageContext)
      (return (. (AbeFactory.getInstance) (getInstance abeClientInformation workFlowClassName classes params)))
      (except [e LicensingException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv workFlowClassName (propertiesHashMap.get DynamicObjectData.NAME))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Error Creating WorkFlow: ")
          (stringBuffer.append workFlowClassName)
          (stringBuffer.append "->")
          (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type StoreTagWorkFlowFactory.instance))))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put (str stringBuffer) self commonStrings.GET_INSTANCE e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv workFlowClassName (propertiesHashMap.get DynamicObjectData.NAME))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Error Creating WorkFlow: ")
          (stringBuffer.append workFlowClassName)
          (stringBuffer.append "->")
          (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type StoreTagWorkFlowFactory.instance))))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put (str stringBuffer) self commonStrings.GET_INSTANCE e))
        (raise e)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.DynamicObjectData import DynamicObjectData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.loader.AbeFactory import AbeFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _StoreTagWorkFlowFactory_instance []
  (return (StoreTagWorkFlowFactory)))

(lazy_static StoreTagWorkFlowFactory "instance" _StoreTagWorkFlowFactory_instance)

