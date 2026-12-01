; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.data.tree.dom.document
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass XmlDocumentHelper []
  (setv #^ XmlDocumentHelper instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.INDENT_NUMBER "indent-number")
    (when (not-in "indent" (vars self))
      (setv self.indent 0))
    (when (not-in "ignoreDeclaration" (vars self))
      (setv self.ignoreDeclaration False))
    None)
  (defn [staticmethod] getInstance []
    (return XmlDocumentHelper.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    (self.init 4 True)
    None)
  (defn init [self indent ignoreDeclaration]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_init_unlocked") (__get__ self __class__)) indent ignoreDeclaration)))
    None)
  (defn _init_unlocked [self indent ignoreDeclaration]
    (setv self.indent indent)
    (setv self.ignoreDeclaration ignoreDeclaration)
    None)
  (defn createTransformer_j2 [self indent ignoreDeclaration]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.java.characters.CharacterSetData [CharacterSetData])
    (setv booleanFactory (BooleanFactory.getInstance))
    (setv transformerFactory (TransformerFactory.newInstance))
    (transformerFactory.setAttribute self.INDENT_NUMBER indent)
    (setv transformer (transformerFactory.newTransformer))
    (transformer.setOutputProperty OutputKeys.ENCODING (. (CharacterSetData.getInstance) UTF_8))
    (transformer.setOutputProperty OutputKeys.OMIT_XML_DECLARATION (if ignoreDeclaration booleanFactory.YES booleanFactory.NO))
    (transformer.setOutputProperty OutputKeys.INDENT booleanFactory.YES)
    (return transformer))
  (defn createTransformer_j0 [self]
    (setv currentIndent 0)
    (setv currentIgnoreDeclaration False)
    (with [(java_monitor self)]
      (setv currentIndent self.indent)
      (setv currentIgnoreDeclaration self.ignoreDeclaration))
    (return (self.createTransformer currentIndent currentIgnoreDeclaration)))
  (defn createTransformer [self #* args]
    (setv implementation (__class__.__dict__.get (+ "createTransformer_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (createTransformer #* args))))
  (defn format [self xmlString]
    (return (self.formatWithTransformer xmlString (self.createTransformer))))
  (defn formatWithTransformer [self xmlString transformer]
    (import java.io.StringReader [StringReader])
    (import java.io.Writer [Writer])
    (import org.w3c.dom.Document [Document])
    (import org.xml.sax.InputSource [InputSource])
    (setv src (InputSource (StringReader xmlString)))
    (setv document (. (DocumentBuilderFactory.newInstance) (newDocumentBuilder) (parse src)))
    (setv out (StringWriter))
    (transformer.transform (DOMSource document) (StreamResult out))
    (return (str out)))
  (defn [staticmethod] toString [document]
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
    None))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.StringReader import StringReader
; from java.io.StringWriter import StringWriter
; from java.io.Writer import Writer
; from javax.xml.parsers.DocumentBuilderFactory import DocumentBuilderFactory
; from javax.xml.transform.OutputKeys import OutputKeys
; from javax.xml.transform.Transformer import Transformer
; from javax.xml.transform.TransformerConfigurationException import TransformerConfigurationException
; from javax.xml.transform.TransformerFactory import TransformerFactory
; from javax.xml.transform.dom.DOMSource import DOMSource
; from javax.xml.transform.stream.StreamResult import StreamResult
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.java.characters.CharacterSetData import CharacterSetData
; from org.w3c.dom.Document import Document
; from org.xml.sax.InputSource import InputSource
(defn _XmlDocumentHelper_instance []
  (return (XmlDocumentHelper)))

(lazy_static XmlDocumentHelper "instance" _XmlDocumentHelper_instance)

