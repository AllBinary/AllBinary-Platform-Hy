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
; package org.allbinary.logic.visual.transform.info.objectConfig
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig [TransformInfoObjectConfig])
(defclass [java_inherited_overloads] GenericStoreTransformInfoObjectConfig [TransformInfoObjectConfig]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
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
  (defn _constructor2 [self abeClientInformation transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    None)
  (defn _constructor3 [self abeClientInformation transformInfoInterface document]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Document [Document])
    (. (super) (__init__ transformInfoInterface document))
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    (self.setDocument (self.generate (self.toXmlDoc)))
    None)
  (defn _constructor4 [self abeClientInformation transformInfoInterface name type_]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface name type_))
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    (self.setDocument (self.generate (self.toXmlDoc)))
    None)
  (defn generate_j1 [self objectConfigDocument]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttp [TransformInfoHttp])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "TransformInfo: ")
      (if (is-not (self.getTransformInfoInterface) None)
        (stringBuffer.append (. (self.getTransformInfoInterface) (getName)))
        (stringBuffer.append "No Owner!?#@"))
      (self.logUtil.putF (str stringBuffer) self "generate()"))
    (setv transformInfoHttpStoreInterface (self.getTransformInfoInterface))
    (setv objectConfigDocumentString (XmlDocumentHelper.toString objectConfigDocument))
    (setv replaceHashMap (self.createReplaceHashMap transformInfoHttpStoreInterface objectConfigDocumentString))
    (return (self.generate objectConfigDocumentString replaceHashMap)))
  (defn createReplaceHashMap [self transformInfoHttpStoreInterface objectConfigDocumentString]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttp [TransformInfoHttp])
    (import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil [TransformTemplateCustomizerUtil])
    (setv storeName (transformInfoHttpStoreInterface.getStoreName))
    (setv hashMap (self.createHashMap transformInfoHttpStoreInterface objectConfigDocumentString))
    (setv transformInfoObjectConfigData (TransformInfoObjectConfigData.getInstance))
    (hashMap.put (+ transformInfoObjectConfigData.VARKEY (. (StoreFrontData.getInstance) NAME)) storeName)
    (setv pageName (. (TransformTemplateCustomizerUtil.getInstance) (getPageNameHack (. (self.getTransformInfoInterface) (getName)) storeName)))
    (hashMap.put (+ transformInfoObjectConfigData.VARKEY (. (TransformInfoData.getInstance) PARTIAL)) pageName)
    (return hashMap))
  (defn createHashMap [self transformInfoHttpStoreInterface objectConfigDocumentString]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.visual.transform.info.RootTransformInfoData [RootTransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttp [TransformInfoHttp])
    (import org.allbinary.logic.visual.transform.template.TransformTemplateFactory [TransformTemplateFactory])
    (import org.allbinary.logic.visual.transform.template.TransformTemplateInterface [TransformTemplateInterface])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv storeName (transformInfoHttpStoreInterface.getStoreName))
    (setv propertiesHashMap (transformInfoHttpStoreInterface.getPropertiesHashMap))
    (setv templateNameOverride (. (StringUtil.getInstance) (getNonNull (propertiesHashMap.get (. (TransformInfoData.getInstance) PARTIAL)))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "TemplateNameOverride: " templateNameOverride) self "generate()"))
    (setv templateNameStringBuffer (StringMaker))
    (templateNameStringBuffer.append storeName)
    (templateNameStringBuffer.append templateNameOverride)
    (templateNameStringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (templateNameStringBuffer.append RootTransformInfoData.NAME)
    (setv templateNameKey (+ (. (TransformInfoObjectConfigData.getInstance) VARKEY) (. (TransformInfoData.getInstance) OWNER)))
    (when (!= (objectConfigDocumentString.find templateNameKey) (- 1))
      (setv templateInterface (. (TransformTemplateFactory.getInstance) (getInstance self.abeClientInformation (str templateNameStringBuffer) (transformInfoHttpStoreInterface.getPropertiesHashMap) (transformInfoHttpStoreInterface.getPageContext))))
      (setv selectedTemplate (templateInterface.getName))
      (hashMap.put templateNameKey selectedTemplate))
    (return hashMap))
  (defn generate_j2 [self objectConfigDocumentString hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv replace (Replace hashMap))
    (setv newObjectConfigDocument (DomDocumentHelper.create (replace.all objectConfigDocumentString)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Final ObjectConfig: " (XmlDocumentHelper.toString newObjectConfigDocument)) self "generate()"))
    (return newObjectConfigDocument))
  (defn generate [self #* args]
    (setv implementation (__class__.__dict__.get (+ "generate_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (generate #* args)))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.RootTransformInfoData import RootTransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoHttp import TransformInfoHttp
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.template.TransformTemplateFactory import TransformTemplateFactory
; from org.allbinary.logic.visual.transform.template.TransformTemplateInterface import TransformTemplateInterface
; from org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil import TransformTemplateCustomizerUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.w3c.dom.Document import Document
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

