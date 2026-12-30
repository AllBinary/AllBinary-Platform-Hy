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
; package workflows.template.data
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.logic.control.workflow.WorkFlowInterface [WorkFlowInterface])
(defclass BasicWorkFlow [WorkFlowInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "validationDomNodeInterface" (vars self))
      (setv self.validationDomNodeInterface None))
    (when (not-in "propertiesHashMap" (vars self))
      (setv self.propertiesHashMap None))
    (when (not-in "pageContext" (vars self))
      (setv self.pageContext None))
    None)
  (defn __init__ [self #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
    (import org.allbinary.logic.visual.transform.TransformFactory [TransformFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) WORKFLOW))
      (self.logUtil.putF (+ "Properties: " (if (is-not (setx _js (str propertiesHashMap)) None) _js "null")) self "BasicWorkFlow()"))
    (setv self.propertiesHashMap propertiesHashMap)
    (setv self.pageContext pageContext)
    (setv self.validationDomNodeInterface (. (TransformFactory.getInstance) (getInstance self.abeClientInformation propertiesHashMap pageContext)))
    None)
  (defn getName [self]
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (return (. (self.getPropertiesHashMap) (get (. (WorkFlowData.getInstance) NAME)))))
  (defn getPropertiesHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.propertiesHashMap))
  (defn getPageContext [self]
    (return self.pageContext))
  (defn process [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) WORKFLOW))
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.PROCESS))
    (if (java_predicate self.validationDomNodeInterface "isValid")
      (do
        (. (self.pageContext.getOut) (print_ (self.validationDomNodeInterface.view)))
        (return (int TagSupport.EVAL_BODY_INCLUDE)))
      (do
        (. (self.pageContext.getOut) (print_ (self.validationDomNodeInterface.validationInfo)))
        (return (int TagSupport.SKIP_BODY))))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from javax.servlet.jsp.tagext.TagSupport import TagSupport
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.validate.ValidationComponentInterface import ValidationComponentInterface
; from org.allbinary.logic.control.workflow.WorkFlowData import WorkFlowData
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.visual.transform.TransformFactory import TransformFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

