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
; package org.allbinary.logic.communication.http.request
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
;containing string values and other hashmaps of the like
(defclass [java_inherited_overloads] NameSpaceRequestParams [RequestParams]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HttpServletRequest")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF "Constructing empty" self self.commonStrings.CONSTRUCTOR))
    None)
  (defn _constructor1_1 [self httpServletRequest]
    (__class__._java_defaults self)
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ httpServletRequest))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF "Constructing from HttpServletRequest" self self.commonStrings.CONSTRUCTOR))
    None)
  (defn _constructor1_2 [self pageContext]
    (__class__._java_defaults self)
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ pageContext))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF "Constructing from PageContext" self self.commonStrings.CONSTRUCTOR))
    None)
  (defn createPackageNode [self document packageName packagePropertiesHashMap]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement packageName))
    (setv propertyKeySet (packagePropertiesHashMap.keySet))
    (setv propertyKeySetArray (propertyKeySet.toArray))
    (setv size (len propertyKeySetArray))
    (for [index (range 0 size)]
      (setv propertyName (get propertyKeySetArray index))
      (setv propertyValue (packagePropertiesHashMap.get propertyName))
      (setv propertyNode (ModDomHelper.createTextNode document propertyName propertyValue))
      (node.appendChild propertyNode))
    (return node))
  (defn createPackageMultiNode [self document nameSpaceRequestParam packageName packagePropertiesHashMap]
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData [NameSpaceRequestParamData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv beginIndex (packageName.find "["))
    (setv indexValue (cut packageName (+ beginIndex 1) (- (len packageName) 1) None))
    (setv multiElementPackage (cut packageName 0 beginIndex None))
    (setv selectedValue (nameSpaceRequestParam.getValue))
    (setv propertyValue (packagePropertiesHashMap.get DomData.VALUE))
    (when (!= (- (> propertyValue NameSpaceRequestParamData.VALUE) (< propertyValue NameSpaceRequestParamData.VALUE)) 0)
      (setv selectedValue propertyValue))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "\nAppending Multinode Element: " multiElementPackage "[" indexValue "] " selectedValue) self "createPackageMultiNode"))
    (setv nextNode (ModDomHelper.createNameValueNodes document multiElementPackage selectedValue))
    (setv indexNode (ModDomHelper.createTextNode document DomData.INDEX indexValue))
    (nextNode.appendChild indexNode)
    (return nextNode))
  (defn getRootNode [self rootElementPackage packagePropertiesHashMap document]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv rootNode (DomSearchHelper.getNodeNoThrow rootElementPackage (document.getChildNodes)))
    (if (is rootNode None)
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
          (self.logUtil.putF (+ "\nAppending Document Root: " "\nElementName: " rootElementPackage "\nProperties: " (str packagePropertiesHashMap)) self "getRootNode"))
        (setv node (self.createPackageNode document rootElementPackage packagePropertiesHashMap))
        (document.appendChild node)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
          (self.logUtil.putF (+ "\nAppended Document Created: " (XmlDocumentHelper.toString document)) self "getRootNode"))
        (return node))
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
          (self.logUtil.putF "\nUsing Existing Root Node" self "getRootNode"))
        (return rootNode)))
    None)
  (defn addNewProperties [self document node nextPackagePropertiesHashMap]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (str (. (StringMaker) (append "\nAdding Any New Properties: ") (append (str nextPackagePropertiesHashMap)) (append "\nto node: ") (append (node.getNodeName)))) self "addNewProperties"))
    (setv propertyNameSet (nextPackagePropertiesHashMap.keySet))
    (setv propertyNameSetArray (propertyNameSet.toArray))
    (setv size (len propertyNameSetArray))
    (for [index (range 0 size)]
      (setv nextPropertyName (get propertyNameSetArray index))
      (setv propertyValue (. (StringUtil.getInstance) (getNonNull (nextPackagePropertiesHashMap.get nextPropertyName))))
      (setv valueNode (DomSearchHelper.getNodeNoThrow nextPropertyName (node.getChildNodes)))
      (if (is-not valueNode None)
        (do
          (setv existingElementNodeTextNodeValue (DomNodeHelper.getTextNodeValue valueNode))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
            (self.logUtil.putF (+ "\nIf property: \"" nextPropertyName " is the same as:\n" "Node: " (str (node.getNodeName)) " then: " propertyValue "==" existingElementNodeTextNodeValue) self "addNewProperties"))
          (when (!= (- (> propertyValue existingElementNodeTextNodeValue) (< propertyValue existingElementNodeTextNodeValue)) 0)
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
              (self.logUtil.putF "At least one Property from NameSpaceRequest Package was different from Node" self "addNewProperties"))
            (raise (Exception "Property Modifications Should Not Occur"))))
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
            (self.logUtil.putF (+ "Adding a new Property: " nextPropertyName "=" propertyValue) self "addNewProperties"))
          (setv newPropertyNode (ModDomHelper.createTextNode document nextPropertyName propertyValue))
          (node.appendChild newPropertyNode))))
    (return node))
  (defn isElementValueTextNodeEqual [self nextPackagePropertiesHashMap node]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "\nComparing the value property in: " (str nextPackagePropertiesHashMap) "\nto node child leaves of node: " (str (node.getNodeName))) self "isElementValueTextNodeEqual"))
    (setv propertyValue (nextPackagePropertiesHashMap.get DomData.VALUE))
    (setv valueNode (DomSearchHelper.getNodeNoThrow DomData.VALUE (node.getChildNodes)))
    (if (is-not valueNode None)
      (do
        (setv existingElementNodeTextNodeValue (DomNodeHelper.getTextNodeValue valueNode))
        (when (= (- (> propertyValue existingElementNodeTextNodeValue) (< propertyValue existingElementNodeTextNodeValue)) 0)
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
            (self.logUtil.putF "Value Node is the same" self "isElementValueTextNodeEqual"))
          (return True)))
      (return True))
    (return False))
  (defn isElementValueTextNodeUnique [self nextPackagePropertiesHashMap elementNodeVector]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "\nComparing Properties of: " (str (elementNodeVector.size)) " Nodes") self "isElementValueTextNodeUnique"))
    (setv size (elementNodeVector.size))
    (for [index (range 0 size)]
      (setv existingElementNode (elementNodeVector.get index))
      (when (self.isElementValueTextNodeEqual nextPackagePropertiesHashMap existingElementNode)
        (return index)))
    (return (- 1)))
  (defn addChildren [self document rootNode nameSpaceRequestParam]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv node rootNode)
    (setv packageVector (nameSpaceRequestParam.getPackages))
    (setv size (packageVector.size))
    (for [index (range 1 size)]
      (setv nextPackageName (packageVector.get index))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
        (self.logUtil.putF (str (. (StringMaker) (append "\nTrying to Add Child to Node: ") (append (node.getNodeName)) (append "\nwith new PackageName: ") (append nextPackageName))) self "addChildren"))
      (setv nextPackagePropertiesHashMap (nameSpaceRequestParam.getPackageProperties index))
      (setv elementNodeVector (DomSearchHelper.getAllNodesNoThrow nextPackageName (node.getChildNodes)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
        (self.logUtil.putF (+ "\nDocument Contains " (str (elementNodeVector.size)) " Node(s) With Same Name") self "addChildren"))
      (setv isElementValueTextNodeUniqueIndex (self.isElementValueTextNodeUnique nextPackagePropertiesHashMap elementNodeVector))
      (cond
        (and (or (= (elementNodeVector.size) 0) (= isElementValueTextNodeUniqueIndex (- 1))) (not (nextPackageName.endswith (. (CommonSeps.getInstance) BRACKET_CLOSE))))
          (do
            (setv nextNode (self.createPackageNode document nextPackageName nextPackagePropertiesHashMap))
            (node.appendChild nextNode)
            (setv node nextNode)
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
              (self.logUtil.putF (+ "\nAppended Package: " (str (node.getNodeName))) self "addChildren")
              (self.logUtil.putF (+ "\nAppended Document Created: " (XmlDocumentHelper.toString document)) self "addChildren")))
        (nextPackageName.endswith (. (CommonSeps.getInstance) BRACKET_CLOSE))
          (do
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
              (self.logUtil.putF "Package is MultiNode: just append" self "addChildren"))
            (setv nextNode (self.createPackageMultiNode document nameSpaceRequestParam nextPackageName nextPackagePropertiesHashMap))
            (node.appendChild nextNode)
            (setv node nextNode)
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
              (self.logUtil.putF (+ "\nAppended Multinode Element: " (XmlDocumentHelper.toString document)) self "addChildren")))
        True
          (do
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
              (self.logUtil.putF "Value Node already exists: Now compare (properties to leaf nodes)" self "addChildren"))
            (setv nodeNameDuplicateNode (elementNodeVector.get isElementValueTextNodeUniqueIndex))
            (setv node (self.addNewProperties document nodeNameDuplicateNode nextPackagePropertiesHashMap))
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
              (self.logUtil.putF "\nDuplicate Node Found: Moving to next child ^" self "addChildre")))))
    (return document))
  (defn addNameSpace [self key value document]
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParam [NameSpaceRequestParam])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (str (. (StringMaker) (append "NameSpace key: ") (append key) (append " Value: ") (append value))) self "addNameSpace"))
    (setv nameSpaceRequestParam (NameSpaceRequestParam key value))
    (setv packageVector (nameSpaceRequestParam.getPackages))
    (setv size (packageVector.size))
    (for [index (range 0 size)]
      (setv packageName (packageVector.get index))
      (setv packagePropertiesHashMap (nameSpaceRequestParam.getPackageProperties (packageVector.indexOf packageName)))
      (setv rootNode (self.getRootNode packageName packagePropertiesHashMap document))
      (when (< index (- size 1))
        (return (self.addChildren document rootNode nameSpaceRequestParam))))
    (return document))
  (defn toHashMap [self]
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData [NameSpaceRequestParamData])
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData [NameSpaceRequestParamData])
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData [NameSpaceRequestParamData])
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv document (DomDocumentHelper.create))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv keys (. (self.getMap) (keySet)))
    (setv keyArray (keys.toArray))
    (setv keySize (len keyArray))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "NameSpace Request Size: " (str (keys.size))) self "toHashMap"))
    (for [i (range 0 keySize)]
      (setv key (get keyArray i))
      (setv anyType (. (self.getMap) (get key)))
      (setv className (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
        (self.logUtil.putF (+ "Request Param Class: " className) self "toHashMap"))
      (cond
        (isinstance (. (self.getMap) (get key)) str)
          (do
            (setv value (. (self.getMap) (get key)))
            (if (< (key.find NameSpaceRequestParamData.NAME) 0)
              (do
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
                  (self.logUtil.putF (+ "Not NameSpace key: " key " Value: " value) self "toHashMap()"))
                (hashMap.put (str key) (str value)))
              (setv document (self.addNameSpace (str key) (str value) document))))
        (isinstance (. (self.getMap) (get key)) list)
          (do
            (setv values (. (self.getMap) (get key)))
            (if (< (key.find NameSpaceRequestParamData.NAME) 0)
              (do
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
                  (self.logUtil.putF (+ "Not NameSpace key: " key " Value: " (str (get values 0))) self "toHashMap()"))
                (hashMap.put (str key) (str (get values 0))))
              (setv document (self.addNameSpace (str key) (str (get values 0)) document))))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "NameSpaceRequestParams: " (str (self.getMap)) "\ntoHashMap(): " (str hashMap) "\nDocument Created: " (XmlDocumentHelper.toString document)) self "toHashMap()"))
    (hashMap.put NameSpaceRequestParamData.DOCUMENT document)
    (return hashMap)))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.data.tree.dom.DomData import DomData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import typing [Any])

