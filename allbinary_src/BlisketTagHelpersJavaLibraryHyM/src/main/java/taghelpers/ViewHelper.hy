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
; package taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
(defclass ViewHelper [TransformInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "componentInterface" (vars self))
      (setv self.componentInterface None))
    (setv self.NO_TYPE 0)
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.visual.transform.TransformFactory [TransformFactory])
    (__class__._init_fields self)
    (setv self.componentInterface (. (TransformFactory.getInstance) (getInstance self.abeClientInformation hashMap pageContext)))
    None)
  (defn getTypeId [self]
    (return self.NO_TYPE))
  (defn view [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return (self.componentInterface.view))
      (except [e Exception]
        (setv error "Failed to View: ")
        (if (is-not self.componentInterface None)
          (do
            (setv error (if (is-not error None) error "null"))
            (+= error (java_str (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self.componentInterface))))))
          (do
            (setv error (if (is-not error None) error "null"))
            (+= error "Unknown")))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None)
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (raise (Exception (+ "Hmm: " (java_str (. (self.componentInterface.getTransformDocumentInterface) (getDoc))))))
      (except [e Exception]
        (setv error "Failed to View: ")
        (if (is-not self.componentInterface None)
          (do
            (setv error (if (is-not error None) error "null"))
            (+= error (java_str (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self.componentInterface))))))
          (do
            (setv error (if (is-not error None) error "null"))
            (+= error "Unknown")))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None)
  (defn getViewObject [self]
    (return self.componentInterface))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (self.componentInterface.getTransformInfoInterface)))
  (defn getTransformDocumentInterface [self]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (return None))
  (defn setTransformDocumentInterface [self #^ TransformDocumentInterface viewDocumentInterface]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (return)))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.visual.transform.TransformFactory import TransformFactory
; from org.allbinary.logic.visual.transform.data.TransformDocumentInterface import TransformDocumentInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

