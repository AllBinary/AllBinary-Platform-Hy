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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
(defclass TransformInfoObjectConfig [TransformInfoObjectConfigInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "ownerTransformInfoInterface" (vars self))
      (setv self.ownerTransformInfoInterface None))
    (when (not-in "document" (vars self))
      (setv self.document None))
    (when (not-in "outputTypeName" (vars self))
      (setv self.outputTypeName None))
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
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv self.ownerTransformInfoInterface transformInfoInterface)
    (self.createDocument)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "TransformInfo: ")
      (if (is-not self.ownerTransformInfoInterface None)
        (stringBuffer.append (self.ownerTransformInfoInterface.getName))
        (stringBuffer.append "No Owner!?#@"))
      (stringBuffer.append "\nConstructed with document: ")
      (stringBuffer.append (str self))
      (self.logUtil.putF (str stringBuffer) self "Constructor(TransformInfoInterface)"))
    None)
  (defn _constructor2 [self #^ TransformInfoInterface transformInfoInterface #^ Document document]
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.io.OutputTypeData [OutputTypeData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv self.ownerTransformInfoInterface transformInfoInterface)
    (setv self.document document)
    (setv node (DomSearchHelper.getNodeNoThrow (. (OutputTypeData.getInstance) NAME) (. (self.getRootNode) (getChildNodes))))
    (when (is-not node None)
      (self.setOutputTypeName (DomNodeHelper.getTextNodeValue node)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "TransformInfo: ")
      (if (is-not self.ownerTransformInfoInterface None)
        (stringBuffer.append (self.ownerTransformInfoInterface.getName))
        (stringBuffer.append "No Owner!?#@"))
      (stringBuffer.append "\nConstructed with document: ")
      (stringBuffer.append (str self))
      (self.logUtil.putF (str stringBuffer) self "Constructor(TransformInfoInterface, Document)"))
    None)
  (defn _constructor3 [self #^ TransformInfoInterface transformInfoInterface #^ str name #^ str type_]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Attr [Attr])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv self.ownerTransformInfoInterface transformInfoInterface)
    (self.createDocument)
    (setv configNameAttr (self.document.createAttribute (. (TransformInfoObjectConfigData.getInstance) NAME)))
    (configNameAttr.setValue name)
    (setv objectConfigNode (. (self.document.getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) NAME)) (item 0)))
    (objectConfigNode.appendChild configNameAttr)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "TransformInfo: ")
      (if (is-not self.ownerTransformInfoInterface None)
        (stringBuffer.append (self.ownerTransformInfoInterface.getName))
        (stringBuffer.append "No Owner!?#@"))
      (stringBuffer.append "\nConstructed with document: ")
      (stringBuffer.append (str self))
      (self.logUtil.putF (str stringBuffer) self "Constructor(TransformInfoInterface, name, type)"))
    None)
  (defn createDocument [self]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.w3c.dom.Node [Node])
    (setv self.document (DomDocumentHelper.create))
    (setv objectConfigNode (self.document.createElement (. (TransformInfoObjectConfigData.getInstance) NAME)))
    (self.document.appendChild objectConfigNode)
    None)
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return self.ownerTransformInfoInterface))
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return self.document))
  (defn setDocument [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (setv self.document document)
    None)
  (defn containsView [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Attr [Attr])
    (import org.w3c.dom.NamedNodeMap [NamedNodeMap])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv objectConfigNode (. (self.document.getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) NAME)) (item 0)))
    (setv viewNodeList (objectConfigNode.getChildNodes))
    (setv numberOfViews (viewNodeList.getLength))
    (for [index (range 0 numberOfViews)]
      (setv viewNode (viewNodeList.item index))
      (setv viewAttributes (viewNode.getAttributes))
      (setv attrNode (viewAttributes.getNamedItem (. (TransformInfoData.getInstance) NAME)))
      (when (= (java_compare_to (transformInfoInterface.getName) (attrNode.getValue)) 0)
        (return True)))
    (return False))
  (defn getTemplateAttributes [self]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.w3c.dom.NamedNodeMap [NamedNodeMap])
    (import org.w3c.dom.Node [Node])
    (setv componentNode (. (self.document.getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) NAME)) (item 0)))
    (return (componentNode.getAttributes)))
  (defn getName [self]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.w3c.dom.Attr [Attr])
    (setv attrNode (. (self.getTemplateAttributes) (getNamedItem (. (TransformInfoObjectConfigData.getInstance) NAME))))
    (return (attrNode.getValue)))
  (defn setName [self #^ str name]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.w3c.dom.Attr [Attr])
    (setv attrNode (. (self.getTemplateAttributes) (getNamedItem (. (TransformInfoObjectConfigData.getInstance) NAME))))
    (attrNode.setValue name)
    None)
  (defn getNodeVector [self #^ str nodeName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv componentsNodeList (self.document.getElementsByTagName nodeName))
    (when (and (is-not componentsNodeList None) (> (componentsNodeList.getLength) 0))
      (setv viewNodeVector (DomSearchHelper.getAllNodes (. (TransformInfoData.getInstance) NAME) (. (componentsNodeList.item 0) (getChildNodes))))
      (setv numberOfViews (viewNodeVector.size))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Number Of ")
        (stringBuffer.append nodeName)
        (stringBuffer.append " Nodes: ")
        (stringBuffer.appendint numberOfViews)
        (self.logUtil.putF (str stringBuffer) self "getNodeVector(nodename)"))
      (return viewNodeVector))
    (return (BasicArrayListD)))
  (defn getTransformDomNodes_j1 [self #^ str nodeName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.visual.transform.info.TransformInfoDomNode [TransformInfoDomNode])
    (import org.w3c.dom.Node [Node])
    (setv viewVector (BasicArrayListD))
    (setv viewNodeVector (self.getNodeVector nodeName))
    (setv size (viewNodeVector.size))
    (for [index (range 0 size)]
      (setv viewNode (viewNodeVector.get index))
      (viewVector.add (TransformInfoDomNode viewNode)))
    (return viewVector))
  (defn getTransforms_j1 [self #^ str nodeName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.visual.transform.info.TransformInfoDomNode [TransformInfoDomNode])
    (import org.w3c.dom.Node [Node])
    (setv viewVector (BasicArrayListD))
    (setv viewNodeVector (self.getNodeVector nodeName))
    (setv size (viewNodeVector.size))
    (for [index (range 0 size)]
      (setv viewNode (viewNodeVector.get index))
      (viewVector.add (. (TransformInfoDomNode viewNode) (getTransformInfoInterface))))
    (return viewVector))
  (defn getTransformsGroup [self #^ str group]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoDomNode [TransformInfoDomNode])
    (import org.allbinary.logic.visual.transform.info.TransformInfosData [TransformInfosData])
    (import org.w3c.dom.Attr [Attr])
    (import org.w3c.dom.NamedNodeMap [NamedNodeMap])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Started: " (if (is-not group None) group "null")) self "getTransformsGroup()"))
    (setv viewVector (BasicArrayListD))
    (setv GROUP (. (TransformInfosData.getInstance) GROUP))
    (setv componentsNodeList (self.document.getElementsByTagName GROUP))
    (if (and (is-not componentsNodeList None) (> (componentsNodeList.getLength) 0))
      (do
        (setv componentsNode (componentsNodeList.item 0))
        (setv length (componentsNodeList.getLength))
        (for [index (range 0 length)]
          (setv node (componentsNodeList.item index))
          (setv attributes (node.getAttributes))
          (setv attrNode (attributes.getNamedItem GROUP))
          (setv value (attrNode.getValue))
          (when (= (java_compare_to value group) 0)
            (setv componentsNode node)
            (break)))
        (setv viewNodeVector (DomSearchHelper.getAllNodes (. (TransformInfoData.getInstance) NAME) (componentsNode.getChildNodes)))
        (setv numberOfViews (viewNodeVector.size))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF (+ "Number Of Nodes: " (str numberOfViews)) self "getTransformsGroup()"))
        (setv size (viewNodeVector.size))
        (for [index (range 0 size)]
          (setv viewNode (viewNodeVector.get index))
          (viewVector.add (TransformInfoDomNode viewNode))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (if (is componentsNodeList None)
          (self.logUtil.putF "Number Of Nodes: NULL" self "getTransformsGroup()")
          (self.logUtil.putF "Number Of Nodes: 0" self "getTransformsGroup()"))))
    (return viewVector))
  (defn getTransformDomNodes_j0 [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.visual.transform.info.TransformInfosData [TransformInfosData])
    (return (self.getTransformDomNodes (. (TransformInfosData.getInstance) GROUP))))
  (defn getTransformDomNodes [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getTransformDomNodes_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getTransformDomNodes #* args))))
  (defn getTransforms_j0 [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.visual.transform.info.TransformInfosData [TransformInfosData])
    (return (self.getTransforms (. (TransformInfosData.getInstance) NAME))))
  (defn getTransforms [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getTransforms_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getTransforms #* args))))
  (defn getGroupTransforms [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.visual.transform.info.TransformInfosData [TransformInfosData])
    (return (self.getTransforms (. (TransformInfosData.getInstance) GROUP))))
  (defn getParentTransforms [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (return (self.getTransforms (. (TransformInfoData.getInstance) PARENT))))
  (defn getRootNode [self]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.w3c.dom.Node [Node])
    (return (. (self.document.getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) NAME)) (item 0))))
  (defn setOutputTypeName [self #^ str outputTypeName]
    (setv self.outputTypeName outputTypeName)
    None)
  (defn getOutputTypeName [self]
    (return self.outputTypeName))
  (defn getInputOutputTypeName [self]
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.io.InputOutputTypeData [InputOutputTypeData])
    (import org.w3c.dom.Node [Node])
    (setv node (DomSearchHelper.getNode (. (InputOutputTypeData.getInstance) NAME) (. (self.getRootNode) (getChildNodes))))
    (return (DomNodeHelper.getTextNodeValue node)))
  (defn getInputOutputTypeFile [self]
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.io.InputOutputTypeData [InputOutputTypeData])
    (import org.w3c.dom.Node [Node])
    (setv node (DomSearchHelper.getNode (. (InputOutputTypeData.getInstance) FILE) (. (self.getRootNode) (getChildNodes))))
    (return (DomNodeHelper.getTextNodeValue node)))
  (defn getImportUriPath [self]
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.visual.transform.template.XslData [XslData])
    (import org.w3c.dom.Node [Node])
    (setv node (DomSearchHelper.getNode (. (XslData.getInstance) ROOT_IMPORT_URI) (. (self.getRootNode) (getChildNodes))))
    (return (DomNodeHelper.getTextNodeValue node)))
  (defn toString [self]
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (if (is-not self.document None)
        (return (XmlDocumentHelper.toString self.document))
        (return None))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.putF "DOM Document error" self self.commonStrings.TOSTRING))
        (return None)))
    None)
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.InputOutputTypeData import InputOutputTypeData
; from org.allbinary.logic.io.OutputTypeData import OutputTypeData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoDomNode import TransformInfoDomNode
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.TransformInfosData import TransformInfosData
; from org.allbinary.logic.visual.transform.template.XslData import XslData
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Attr import Attr
; from org.w3c.dom.Document import Document
; from org.w3c.dom.NamedNodeMap import NamedNodeMap
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

