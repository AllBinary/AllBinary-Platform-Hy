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
; package org.allbinary.logic.visual.transform.info.dom
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass TransformInfoPropertiesDocument []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "document" (vars self))
      (setv self.document None))
    None)
  (defn __init__ [self #^ str filePath]
    (import org.allbinary.data.tree.dom.document.DomDocumentFileHelper [DomDocumentFileHelper])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (__class__._init_fields self)
    (setv xmlFile (AbFile.createAbFile filePath))
    (setv self.document (DomDocumentFileHelper.createDocument xmlFile))
    None)
  (defn toTransformInfoPropertiesHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoProperties [TransformInfoProperties])
    (import org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory [TransformInfoPropertiesFactory])
    (import org.allbinary.logic.visual.transform.info.TransformInfosData [TransformInfosData])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv transformInfoPropertiesHashMap (. (StdUtil.getInstance) (createHashMap)))
      (setv transformInfosNode (. (self.document.getElementsByTagName (. (TransformInfosData.getInstance) NAME)) (item 0)))
      (setv transformInfosChildNodeList (transformInfosNode.getChildNodes))
      (setv transformInfoNodeVector (DomSearchHelper.getAllNodes (. (TransformInfoData.getInstance) NAME) transformInfosChildNodeList))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Size: " (str (transformInfoNodeVector.size))) self "toTransformInfoPropertiesHashMap()"))
      (setv size (transformInfoNodeVector.size))
      (setv node None)
      (setv transformInfoProperties None)
      (for [index (range 0 size)]
        (setv node (transformInfoNodeVector.get index))
        (setv transformInfoProperties (. (TransformInfoPropertiesFactory.getInstance) (getInstance node)))
        (transformInfoPropertiesHashMap.put (transformInfoProperties.getName) transformInfoProperties))
      (return transformInfoPropertiesHashMap)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self "toTransformInfoPropertiesHashMap()" e))
        (return None)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentFileHelper import DomDocumentFileHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoProperties import TransformInfoProperties
; from org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory import TransformInfoPropertiesFactory
; from org.allbinary.logic.visual.transform.info.TransformInfosData import TransformInfosData
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

