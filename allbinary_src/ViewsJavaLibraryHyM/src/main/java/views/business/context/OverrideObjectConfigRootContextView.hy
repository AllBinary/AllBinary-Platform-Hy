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
; package views.business.context
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] OverrideObjectConfigRootContextView [HttpStoreComponentView]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (transformInfoInterface.getName)) self "OverrideObjectRootContextView()"))
    None)
  (defn view [self]
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.TransformFactory [TransformFactory])
    (import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
    (import org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData [GeneratorTransformInfoData])
    (import org.allbinary.logic.visual.transform.info.RootTransformInfoData [RootTransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttp [TransformInfoHttp])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory [TransformInfoObjectConfigAndManipulatorFactory])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (import org.allbinary.logic.visual.transform.template.TransformTemplateInterface [TransformTemplateInterface])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "View Name: " (. (self.getTransformInfoInterface) (getName))) self "view()"))
      (setv rootTransformInfoInterface (TransformInfoHttp (self.getTransformInfoInterface)))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (. (self.getTransformInfoInterface) (getStoreName)))
      (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
      (setv nameStart (str stringBuffer))
      (cond
        (> (. (self.getTransformInfoInterface) (getName) (indexOf GeneratorTransformInfoData.NAME)) 0)
          (rootTransformInfoInterface.setName (+ nameStart (str GeneratorTransformInfoData.NAME)))
        (> (. (self.getTransformInfoInterface) (getName) (indexOf RootTransformInfoData.NAME)) 0)
          (rootTransformInfoInterface.setName (+ nameStart (str RootTransformInfoData.NAME)))
        True
          (raise (Exception "Override Currently Not Supported")))
      (setv overrideObjectConfigDocument (. (self.getTransformInfoInterface) (getObjectConfigInterface) (toXmlDoc)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Retrieved OverrideObjectConfig: " (XmlDocumentHelper.toString overrideObjectConfigDocument)) self "view()"))
      (setv transformFactory (TransformFactory.getInstance))
      (setv rootComponentInterface (transformFactory.getInstance self.abeClientInformation (rootTransformInfoInterface.getName) rootTransformInfoInterface))
      (setv transformTemplateInterface rootComponentInterface)
      (setv componentInterface (transformFactory.getInstance self.abeClientInformation (transformTemplateInterface.getName) (rootComponentInterface.getTransformInfoInterface)))
      (setv transformInfoObjectConfigInterface (. (TransformInfoObjectConfigAndManipulatorFactory.getInstance) (getInstance self.abeClientInformation (componentInterface.getTransformInfoInterface) overrideObjectConfigDocument)))
      (. (componentInterface.getTransformInfoInterface) (setObjectConfigInterface transformInfoObjectConfigInterface))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Set OverrideObjectConfig: " (str (. (componentInterface.getTransformInfoInterface) (getObjectConfigInterface)))) self "view()"))
      (return (componentInterface.view))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None))

; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.TransformFactory import TransformFactory
; from org.allbinary.logic.visual.transform.TransformInterface import TransformInterface
; from org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData import GeneratorTransformInfoData
; from org.allbinary.logic.visual.transform.info.RootTransformInfoData import RootTransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoHttp import TransformInfoHttp
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory import TransformInfoObjectConfigAndManipulatorFactory
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface import TransformInfoObjectConfigInterface
; from org.allbinary.logic.visual.transform.template.TransformTemplateInterface import TransformTemplateInterface
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.w3c.dom.Document import Document
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

