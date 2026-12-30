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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NewWorkFlowFactory []
  (setv #^ NewWorkFlowFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return NewWorkFlowFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j3 [self #^ AbeClientInformationInterface abeClientInformation #^ HashMap hashMap #^ PageContext pageContext]
    (import org.allbinary.logic.control.workflow.WorkFlowWrapper [WorkFlowWrapper])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.DynamicObjectData [DynamicObjectData])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv className (hashMap.get DynamicObjectData.NAME))
      (setv params (* [None] 2))
      (setv classes (* [None] 2))
      (setv (get classes 0) (type hashMap))
      (setv (get classes 1) (. (AbeFactory.getInstance) (getClass abeClientInformation "javax.servlet.jsp.PageContext")))
      (setv (get params 0) hashMap)
      (setv (get params 1) pageContext)
      (setv anyType (. (AbeFactory.getInstance) (getInstance abeClientInformation className classes params)))
      (return (WorkFlowWrapper anyType))
      (except [e LicensingException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self "getInstance(HashMap)" e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self "getInstance(HashMap)" e))
        (raise e)))
    None)
  (defn getInstance_j2 [self #^ AbeClientInformationInterface abeClientInformation #^ str className]
    (import org.allbinary.logic.control.workflow.WorkFlowWrapper [WorkFlowWrapper])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringUtil (StringUtil.getInstance))
      (if (and (is-not className None) (!= (java_compare_to className stringUtil.EMPTY_STRING) 0))
        (do
          (setv anyType (. (AbeFactory.getInstance) (getInstance abeClientInformation className None None)))
          (return (WorkFlowWrapper anyType)))
        (raise (Exception "No WorkFlow ClassName")))
      (except [e LicensingException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e))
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
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.loader.AbeFactory import AbeFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _NewWorkFlowFactory_instance []
  (return (NewWorkFlowFactory)))

(lazy_static NewWorkFlowFactory "instance" _NewWorkFlowFactory_instance)

