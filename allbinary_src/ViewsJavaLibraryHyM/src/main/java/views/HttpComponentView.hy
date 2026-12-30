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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
(import org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite [TransformInfoHttpComposite])
(defclass [java_inherited_overloads] HttpComponentView [#* (java_bases TransformInfoHttpComposite TransformInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "domNodeInterfaceVector" None))
    (. (vars self) (setdefault "transformDocumentInterface" None))
    (. (vars self) (setdefault "NO_TYPE" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "domNodeInterfaceVector" (vars self))
      (setv self.domNodeInterfaceVector None))
    (when (not-in "transformDocumentInterface" (vars self))
      (setv self.transformDocumentInterface None))
    (setv self.NO_TYPE 0)
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory [TransformHttpRequestDocumentFactory])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self self.commonStrings.CONSTRUCTOR))
    (setv self.domNodeInterfaceVector (BasicArrayListD))
    (self.setTransformDocumentInterface (TransformHttpRequestDocumentFactory.getInstance (self.getPageContext) (self.getWeblisketSession)))
    None)
  (defn getTypeId [self]
    (return self.NO_TYPE))
  (defn getTransformDocumentInterface [self]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (return self.transformDocumentInterface))
  (defn setTransformDocumentInterface [self #^ TransformDocumentInterface transformDocumentInterface]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (setv self.transformDocumentInterface transformDocumentInterface)
    None)
  (defn addDomNodeInterface [self #^ DomNodeInterface domNodeInterface]
    (import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
    (self.domNodeInterfaceVector.add domNodeInterface)
    None)
  (defn toXmlDoc [self]
    (import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv size (self.domNodeInterfaceVector.size))
      (for [index (range 0 size)]
        (setv domNodeInterface (self.domNodeInterfaceVector.get index))
        (. (self.transformDocumentInterface.getBaseNode) (appendChild (domNodeInterface.toXmlNode (self.transformDocumentInterface.getDoc)))))
      (return (. (self.getTransformDocumentInterface) (getDoc)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "toXmlDoc()" e))
        (raise e)))
    None)
  (defn getDoc [self]
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv document (. (self.getTransformInfoInterface) (getDataDocument)))
    (setv node (DomNodeHelper.getFirstChildElement document))
    (when (is-not node None)
      (setv dataNode (. (self.getTransformDocumentInterface) (getDoc) (importNode node True)))
      (when (is-not dataNode None)
        (. (self.getTransformDocumentInterface) (getBaseNode) (appendChild dataNode))))
    (return (. (self.getTransformDocumentInterface) (getDoc))))
  (defn view [self]
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.visual.transform.BasicTransformer [BasicTransformer])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.toXmlDoc)
      (setv success (XmlDocumentHelper.toString (self.getDoc)))
      (setv result (. (BasicTransformer self.abeClientInformation (self.getTransformInfoInterface)) (translate success)))
      (return result)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None)
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomNodeInterface import DomNodeInterface
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.visual.transform.BasicTransformer import BasicTransformer
; from org.allbinary.logic.visual.transform.data.TransformDocumentInterface import TransformDocumentInterface
; from org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory import TransformHttpRequestDocumentFactory
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

