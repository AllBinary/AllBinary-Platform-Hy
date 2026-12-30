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
; package views.business.context.modules.storefront.customizer.template.objectConfig
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig [NoTemplateTransformInfoObjectConfig])
(defclass [java_inherited_overloads] InsertTemplateCustomizerTransformInfoObjectConfig [NoTemplateTransformInfoObjectConfig]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args))
    None)
  (defn _constructor1 [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    None)
  (defn _constructor2 [self #^ TransformInfoInterface transformInfoInterface #^ Document document]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Document [Document])
    (. (super) (__init__ transformInfoInterface document))
    (__class__._init_fields self)
    (self.setDocument (self.generate (self.toXmlDoc)))
    None)
  (defn _constructor3 [self #^ TransformInfoInterface transformInfoInterface #^ str name #^ str type_]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface name type_))
    (__class__._init_fields self)
    (self.setDocument (self.generate (self.toXmlDoc)))
    None)
  (defn set [self #^ str aParentViewName]
    (import org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView [TransformInfoDomNodeView])
    (import org.allbinary.logic.visual.transform.info.TransformInfosData [TransformInfosData])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Setting: " (if (is-not aParentViewName None) aParentViewName "null")) self "set()"))
    (setv document (self.toXmlDoc))
    (setv parentComponentsNodeList (document.getElementsByTagName (. (TransformInfosData.getInstance) NAME)))
    (if (and (is-not parentComponentsNodeList None) (> (parentComponentsNodeList.getLength) 0))
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Replacing" self "set()"))
        (setv componentNode (. (parentComponentsNodeList.item 0) (getChildNodes) (item 0)))
        (when (is-not componentNode None)
          (document.removeChild componentNode))
        (. (parentComponentsNodeList.item 0) (appendChild (. (TransformInfoDomNodeView aParentViewName) (toXmlNode document)))))
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Setting" self "set()"))
        (setv objectConfigNode (. (document.getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) NAME)) (item 0)))
        (setv parentComponentsNode (document.createElement (. (TransformInfosData.getInstance) NAME)))
        (objectConfigNode.appendChild parentComponentsNode)
        (setv transformInfoDomNodeView (TransformInfoDomNodeView aParentViewName))
        (parentComponentsNode.appendChild (transformInfoDomNodeView.toXmlNode document))))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView import TransformInfoDomNodeView
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.TransformInfosData import TransformInfosData
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData import TransformInfoObjectConfigData
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

