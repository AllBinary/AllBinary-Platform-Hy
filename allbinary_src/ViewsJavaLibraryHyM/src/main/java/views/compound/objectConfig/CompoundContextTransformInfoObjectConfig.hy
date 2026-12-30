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
; package views.compound.objectConfig
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig [GenericStoreTransformInfoObjectConfig])
(defclass [java_inherited_overloads] CompoundContextTransformInfoObjectConfig [GenericStoreTransformInfoObjectConfig]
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
        (__class__._constructor3 self #* args)
      (= (len args) 4)
        (__class__._constructor4 self #* args))
    None)
  (defn _constructor2 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ abeClientInformation transformInfoInterface))
    (__class__._init_fields self)
    None)
  (defn _constructor3 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ Document document]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Document [Document])
    (. (super) (__init__ abeClientInformation transformInfoInterface document))
    (__class__._init_fields self)
    (self.setDocument (self.generate (self.toXmlDoc)))
    None)
  (defn _constructor4 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ str name #^ str type_]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ abeClientInformation transformInfoInterface name type_))
    (__class__._init_fields self)
    (self.setDocument (self.generate (self.toXmlDoc)))
    None)
  (defn get [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tree.dom.document.DocumentToNode [DocumentToNode])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.allbinary.logic.visual.transform.TransformFactory [TransformFactory])
    (import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
    (import org.allbinary.logic.visual.transform.info.RootTransformInfoData [RootTransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoDomNode [TransformInfoDomNode])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv storeName (. (self.getTransformInfoInterface) (getStoreName)))
    (setv httpTransformInfoInterface (self.getTransformInfoInterface))
    (setv templateNameOverride (. (StringUtil.getInstance) (getNonNull (. (httpTransformInfoInterface.getPropertiesHashMap) (get (. (TransformInfoData.getInstance) PARTIAL))))))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append storeName)
    (stringBuffer.append templateNameOverride)
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append RootTransformInfoData.NAME)
    (setv rootComponentInterface (. (TransformFactory.getInstance) (getInstance self.abeClientInformation (str stringBuffer) (self.getTransformInfoInterface))))
    (setv viewVector (self.getTransformDomNodes))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Root View Called with: " (str (viewVector.size))) self "get(transformInfoInterface)"))
    (setv rootView (rootComponentInterface.view))
    (setv startXMLHeader "<xsl:text disable-output-escaping=\"yes\" ><![CDATA[")
    (setv endXMLHeader "]]></xsl:text>")
    (setv size (viewVector.size))
    (for [index (range 0 size)]
      (setv objectConfigTransformInfoDomNode (viewVector.get index))
      (setv templateKey (objectConfigTransformInfoDomNode.getReplaceKey))
      (setv componentInterface (. (TransformFactory.getInstance) (getInstance self.abeClientInformation (. (objectConfigTransformInfoDomNode.getTransformInfoInterface) (getName)) (self.getTransformInfoInterface))))
      (setv replacementViewString (componentInterface.view))
      (setv replacementViewString (DocumentToNode.convertDocumentToNodeString replacementViewString))
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append startXMLHeader)
      (stringBuffer.append replacementViewString)
      (stringBuffer.append endXMLHeader)
      (setv templateValue (str stringBuffer))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append "Replacing: ")
        (stringBuffer.append templateKey)
        (stringBuffer.append " with ")
        (stringBuffer.append templateValue)
        (self.logUtil.putF (str stringBuffer) self "get()"))
      (setv replace (Replace templateKey templateValue))
      (setv rootView (replace.all rootView)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "End: Result of a compound view: " (if (is-not rootView None) rootView "null")) self "get()"))
    (return rootView))
  (defn createInputStream [self]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv completeTemplateViewBytes (java_get_bytes (self.get)))
    (setv bais (ByteArrayInputStream completeTemplateViewBytes))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Template: " (if (is-not (setx _js (java_new_string completeTemplateViewBytes)) None) _js "null")) self "createInputStream()"))
    (return bais)))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.InputStream import InputStream
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.document.DocumentToNode import DocumentToNode
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.TransformFactory import TransformFactory
; from org.allbinary.logic.visual.transform.TransformInterface import TransformInterface
; from org.allbinary.logic.visual.transform.info.RootTransformInfoData import RootTransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoDomNode import TransformInfoDomNode
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.w3c.dom.Document import Document
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

