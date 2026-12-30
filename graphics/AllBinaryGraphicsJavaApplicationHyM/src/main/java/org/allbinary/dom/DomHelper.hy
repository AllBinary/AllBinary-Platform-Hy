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
; package org.allbinary.dom
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DomHelper []
  (setv #^ DomHelper instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return DomHelper.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn createDocument_j0 [self]
    (import org.w3c.dom.Document [Document])
    (try
      (setv factory (DocumentBuilderFactory.newInstance))
      (setv builder (factory.newDocumentBuilder))
      (setv document (builder.newDocument))
      (return document)
      (except [e Exception]
        (return None)))
    None)
  (defn createDocument_j1 [self #^ File xmlFile]
    (import java.io.File [File])
    (import org.w3c.dom.Document [Document])
    (try
      (setv factory (DocumentBuilderFactory.newInstance))
      (setv builder (factory.newDocumentBuilder))
      (setv document (builder.parse xmlFile))
      (return document)
      (except [e Exception]
        (raise e)))
    None)
  (defn createDocument [self #* args]
    (setv implementation (__class__.__dict__.get (+ "createDocument_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (createDocument #* args))))
  (defn toString [self #^ Document document]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import org.w3c.dom.Document [Document])
    (try
      (setv domSource (DOMSource document))
      (setv byteArrayOutputStream (ByteArrayOutputStream))
      (setv streamResult (StreamResult byteArrayOutputStream))
      (setv copyTransformerFactory (TransformerFactory.newInstance))
      (setv copyTransformer (copyTransformerFactory.newTransformer))
      (copyTransformer.transform domSource streamResult)
      (return (str byteArrayOutputStream))
      (except [e Exception]
        (raise e)))
    None)
  (defn save [self #^ File file #^ Document document]
    (import java.io.File [File])
    (import org.w3c.dom.Document [Document])
    (try
      (setv copyTransformerFactory (TransformerFactory.newInstance))
      (setv copyTransformer (copyTransformerFactory.newTransformer))
      (setv domSource (DOMSource document))
      (file.createNewFile)
      (setv streamResult (StreamResult file))
      (copyTransformer.transform domSource streamResult)
      (except [e Exception]
        (raise e)))
    None)
  (defn getChildNodeList [self #^ str nodeName #^ NodeList nodeList]
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv numberOfNodes (nodeList.getLength))
    (for [index (range 0 numberOfNodes)]
      (setv node (nodeList.item index))
      (when (= (java_compare_to (node.getNodeName) nodeName) 0)
        (return (node.getChildNodes))))
    (raise (Exception (+ (if (is-not nodeName None) nodeName "null") " Node Not Found"))))
  (defn getChildrenWithoutTextNodes [self #^ str nodeName #^ NodeList nodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv list_ (BasicArrayListD))
    (setv childNodeList (self.getChildNodeList nodeName nodeList))
    (setv numberOfChildren (childNodeList.getLength))
    (for [index (range 0 numberOfChildren)]
      (setv node (childNodeList.item index))
      (when (!= (node.getNodeType) Node.TEXT_NODE)
        (list_.add node)))
    (return list_))
  (defn getWithoutTextNodes [self #^ NodeList nodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv list_ (BasicArrayListD))
    (setv numberOfChildren (nodeList.getLength))
    (for [index (range 0 numberOfChildren)]
      (setv node (nodeList.item index))
      (when (!= (node.getNodeType) Node.TEXT_NODE)
        (list_.add node)))
    (return list_))
  (defn searchNodeList_j2_1 [self #^ str nodeName #^ NodeList nodeList]
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv numberOfNodes (nodeList.getLength))
    (for [index (range 0 numberOfNodes)]
      (setv node (nodeList.item index))
      (self.logUtil.putF (+ "NodeName: " (if (is-not (setx _js (node.getNodeName)) None) _js "null")) self "searchNodeList")
      (when (= (java_compare_to (node.getNodeName) nodeName) 0)
        (return node)))
    (raise (Exception (+ (if (is-not nodeName None) nodeName "null") " Node Not Found in search"))))
  (defn searchNodeList_j2_2 [self #^ str nodeName #^ BasicArrayList nodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.Node [Node])
    (setv numberOfNodes (nodeList.size))
    (for [index (range 0 numberOfNodes)]
      (setv node (nodeList.get index))
      (self.logUtil.putF (+ "NodeName: " (if (is-not (setx _js (node.getNodeName)) None) _js "null")) self "searchNodeList")
      (when (= (java_compare_to (node.getNodeName) nodeName) 0)
        (return node)))
    (raise (Exception (+ (if (is-not nodeName None) nodeName "null") " Node Not Found in search"))))
  (defn searchNodeList [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "NodeList")))))
      (return ((. (get __class__.__dict__ "searchNodeList_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "searchNodeList_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "searchNodeList_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (searchNodeList #* args)))))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.File import File
; from javax.xml.parsers.DocumentBuilder import DocumentBuilder
; from javax.xml.parsers.DocumentBuilderFactory import DocumentBuilderFactory
; from javax.xml.transform.Transformer import Transformer
; from javax.xml.transform.TransformerFactory import TransformerFactory
; from javax.xml.transform.dom.DOMSource import DOMSource
; from javax.xml.transform.stream.StreamResult import StreamResult
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
(defn _DomHelper_instance []
  (return (DomHelper)))

(lazy_static DomHelper "instance" _DomHelper_instance)

