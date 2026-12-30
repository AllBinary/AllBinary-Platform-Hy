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
; package views
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
(defclass CustomUriTransformView [TransformInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    (when (not-in "transformDocumentInterface" (vars self))
      (setv self.transformDocumentInterface None))
    (setv self.NO_TYPE 0)
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentFactory [TransformDocumentFactory])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self self.commonStrings.CONSTRUCTOR))
    (self.setTransformInfoInterface transformInfoInterface)
    (self.setTransformDocumentInterface (TransformDocumentFactory.getInstance))
    None)
  (defn getTypeId [self]
    (return self.NO_TYPE))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return self.transformInfoInterface))
  (defn setTransformInfoInterface [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (setv self.transformInfoInterface transformInfoInterface)
    None)
  (defn getTransformDocumentInterface [self]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (return self.transformDocumentInterface))
  (defn setTransformDocumentInterface [self #^ TransformDocumentInterface transformDocumentInterface]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (setv self.transformDocumentInterface transformDocumentInterface)
    None)
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return (self.transformDocumentInterface.getDoc)))
  (defn getDoc [self]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv document (. (self.getTransformInfoInterface) (getDataDocument)))
    (setv dataNode (. (self.getTransformDocumentInterface) (getDoc) (importNode (document.getFirstChild) True)))
    (when (is-not dataNode None)
      (. (self.getTransformDocumentInterface) (getBaseNode) (appendChild dataNode)))
    (return (. (self.getTransformDocumentInterface) (getDoc))))
  (defn view [self]
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.visual.transform.TransformInfoCustomUriTransformer [TransformInfoCustomUriTransformer])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (XmlDocumentHelper.toString (self.getDoc)))
      (setv result (. (TransformInfoCustomUriTransformer self.abeClientInformation (self.getTransformInfoInterface)) (translate success)))
      (return result)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None))

; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.visual.transform.TransformInfoCustomUriTransformer import TransformInfoCustomUriTransformer
; from org.allbinary.logic.visual.transform.data.TransformDocumentFactory import TransformDocumentFactory
; from org.allbinary.logic.visual.transform.data.TransformDocumentInterface import TransformDocumentInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

