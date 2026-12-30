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
; package org.allbinary.data.tree.dom
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [JavaLambda])
(import os)
(import platform)
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
; from javax.xml.transform.TransformerFactory import TransformerFactory
;import org.allbinary.data.tree.dom.document.DomDocumentHelper;
(defclass XslHelper []
  (setv #^ XslHelper instance None)
  (setv _lock (threading.RLock))
  (defclass Processor []
    (setv #^ str QUIXSLT_FACTORY_PROPERTY "allbinary.xslt.quixslt.factory")
    (setv #^ Processor GAE None)
    (setv #^ Processor JAXP None)
    (setv #^ Processor JDK_XSLTC None)
    (setv #^ Processor SAXON None)
    (setv #^ Processor XALAN None)
    (setv #^ Processor QUIXSLT None)
    (defn _init_fields [self]
      (when (not-in "name" (vars self))
        (setv self.name None))
      (when (not-in "factory" (vars self))
        (setv self.factory None))
      None)
    (defn __init__ [self #^ str name #^ (get Supplier TransformerFactory) factory]
      (__class__._init_fields self)
      (setv self.name name)
      (setv self.factory factory)
      None)
    (defn [staticmethod] named [#^ str name #^ str factoryClass]
      (return (XslHelper.Processor name (JavaLambda (fn [[factoryClass factoryClass]] (XslHelper.loadFactory factoryClass))))))
    (defn [staticmethod] loadFactory [#^ str factoryClass]
      (return (TransformerFactory.newInstance factoryClass (. (threading.current_thread) (getContextClassLoader)))))
    (defn [staticmethod] newQuiXsltFactory []
      (setv factoryClass (java_trim (System.getProperty XslHelper.Processor.QUIXSLT_FACTORY_PROPERTY "")))
      (when (java_predicate factoryClass "isEmpty")
        (raise (TransformerFactoryConfigurationError (+ "QuiXSLT requires a JAXP adapter on the classpath. Set " (if (is-not XslHelper.Processor.QUIXSLT_FACTORY_PROPERTY None) XslHelper.Processor.QUIXSLT_FACTORY_PROPERTY "null") " to its TransformerFactory class name."))))
      (return (XslHelper.loadFactory factoryClass)))
    (defn newTransformerFactory [self]
      (return (self.factory.get)))
    (defn toString [self]
      (return self.name))
    (defn __str__ [self]
      (return (self.toString))))
  (defclass TemplatesCache []
    (setv _lock (threading.RLock))
    (defn _init_fields [self]
      (setv self.lockObject (object))
      (when (not-in "resolver" (vars self))
        (setv self.resolver None))
      (when (not-in "processor" (vars self))
        (setv self.processor None))
      (when (not-in "templates" (vars self))
        (setv self.templates None))
      None)
    (defn __init__ [self #^ URIResolver resolver]
      (__class__._init_fields self)
      (setv self.resolver resolver)
      None)
    (defn get [self #^ (get Callable object) stylesheet]
      (with [(java_monitor self.lockObject)]
        (setv selected (. (XslHelper.getInstance) (getProcessor)))
        (when (or (is self.templates None) (is-not self.processor selected))
          (setv factory (selected.newTransformerFactory))
          (factory.setURIResolver self.resolver)
          (setv self.templates (factory.newTemplates (stylesheet.call)))
          (setv self.processor selected))
        (return self.templates))
      None))
  (defn _init_fields [self]
    (setv self.processor XslHelper.Processor.JAXP)
    None)
  (defn getProcessor [self]
    (return self.processor))
  (defn setProcessor [self #^ Processor processor]
    (setv self.processor (Objects.requireNonNull processor))
    None)
  (defn newTransformerFactory [self]
    (return (self.processor.newTransformerFactory)))
  (defn [staticmethod] getInstance []
    (return XslHelper.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn translate_j3_1 [self #^ StreamSource xsltStreamSource #^ StreamSource xmlStreamSource #^ StreamResult streamResult]
    (import java.io.OutputStream [OutputStream])
    (try
      (setv transformerFactory (self.newTransformerFactory))
      (setv transformer (transformerFactory.newTransformer xsltStreamSource))
      (transformer.transform xmlStreamSource streamResult)
      (return (streamResult.getOutputStream))
      (except [e Exception]
        (raise e)))
    None)
  (defn translate_j4 [self #^ URIResolver resolver #^ StreamSource xsltStreamSource #^ StreamSource xmlStreamSource #^ StreamResult streamResult]
    (import java.io.OutputStream [OutputStream])
    (try
      (setv tFactory (self.newTransformerFactory))
      (tFactory.setURIResolver resolver)
      (setv transformer (tFactory.newTransformer xsltStreamSource))
      (transformer.transform xmlStreamSource streamResult)
      (return (streamResult.getOutputStream))
      (except [e Exception]
        (raise e)))
    None)
  (defn translateTemplate [self #^ Templates templates #^ StreamSource xmlStreamSource]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (try
      (setv outputStream (ByteArrayOutputStream))
      (setv streamResult (StreamResult outputStream))
      (. (templates.newTransformer) (transform xmlStreamSource streamResult))
      (return (str (streamResult.getOutputStream)))
      (except [e Exception]
        (raise e)))
    None)
  (defn translate_j2_1 [self #^ StreamSource xsltStreamSource #^ Document xmlDocument]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (try
      (setv outputStream (ByteArrayOutputStream))
      (return (str ((if (= (. (type self) __name__) "XslHelper") (getattr self "translate_j3_1" self.translate) self.translate) xsltStreamSource (StreamSource (StringBufferInputStream (XmlDocumentHelper.toString xmlDocument))) (StreamResult outputStream))))
      (except [e Exception]
        (raise e)))
    None)
  (defn translate_j2_2 [self #^ StreamSource xsltStreamSource #^ StreamSource xmlStreamSource]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (try
      (setv outputStream (ByteArrayOutputStream))
      (return (str ((if (= (. (type self) __name__) "XslHelper") (getattr self "translate_j3_1" self.translate) self.translate) xsltStreamSource xmlStreamSource (StreamResult outputStream))))
      (except [e Exception]
        (raise e)))
    None)
  (defn translate_j3_2 [self #^ URIResolver resolver #^ StreamSource xsltStreamSource #^ StreamSource xmlStreamSource]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (try
      (setv outputStream (ByteArrayOutputStream))
      (return (str (self.translate resolver xsltStreamSource xmlStreamSource (StreamResult outputStream))))
      (except [e Exception]
        (raise e)))
    None)
  (defn translate [self #* args]
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "StreamSource")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "StreamSource")))) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "StreamResult")))))
      (return ((. (get __class__.__dict__ "translate_j3_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "translate_j3_2") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "StreamSource")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "Document")))))
      (return ((. (get __class__.__dict__ "translate_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "translate_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "translate_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (translate #* args))))
  (defn export [self #^ File outputFile #^ str xsltFilePath #^ Document xmlDocument]
    (import java.io.File [File])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (try
      (outputFile.createNewFile)
      ((if (= (. (type self) __name__) "XslHelper") (getattr self "translate_j3_1" self.translate) self.translate) (StreamSource xsltFilePath) (StreamSource (StringBufferInputStream (XmlDocumentHelper.toString xmlDocument))) (StreamResult outputFile))
      (except [e Exception]
        (raise e)))
    None))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.File import File
; from java.io.OutputStream import OutputStream
; from java.io.StringBufferInputStream import StringBufferInputStream
; from java.util.Objects import Objects
; from java.util.concurrent.Callable import Callable
; from java.util.function.Supplier import Supplier
; from javax.xml.transform.Source import Source
; from javax.xml.transform.Templates import Templates
; from javax.xml.transform.Transformer import Transformer
; from javax.xml.transform.TransformerFactoryConfigurationError import TransformerFactoryConfigurationError
; from javax.xml.transform.URIResolver import URIResolver
; from javax.xml.transform.stream.StreamResult import StreamResult
; from javax.xml.transform.stream.StreamSource import StreamSource
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.w3c.dom.Document import Document
(defn _XslHelper_Processor_GAE []
  (return (XslHelper.named "GAE" "org.apache.xalan.processor.TransformerFactoryImpl")))

(lazy_static XslHelper.Processor "GAE" _XslHelper_Processor_GAE)
(defn _XslHelper_Processor_JAXP []
  (return (XslHelper.Processor "JAXP" (JavaLambda TransformerFactory.newInstance))))

(lazy_static XslHelper.Processor "JAXP" _XslHelper_Processor_JAXP)
(defn _XslHelper_Processor_JDK_XSLTC []
  (return (XslHelper.named "JDK_XSLTC" "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl")))

(lazy_static XslHelper.Processor "JDK_XSLTC" _XslHelper_Processor_JDK_XSLTC)
(defn _XslHelper_Processor_SAXON []
  (return (XslHelper.named "SAXON" "net.sf.saxon.TransformerFactoryImpl")))

(lazy_static XslHelper.Processor "SAXON" _XslHelper_Processor_SAXON)
(defn _XslHelper_Processor_XALAN []
  (return (XslHelper.named "XALAN" "org.apache.xalan.xsltc.trax.TransformerFactoryImpl")))

(lazy_static XslHelper.Processor "XALAN" _XslHelper_Processor_XALAN)
(defn _XslHelper_Processor_QUIXSLT []
  (return (XslHelper.Processor "QUIXSLT" (JavaLambda XslHelper.Processor.newQuiXsltFactory))))

(lazy_static XslHelper.Processor "QUIXSLT" _XslHelper_Processor_QUIXSLT)
(defn _XslHelper_instance []
  (return (XslHelper)))

(lazy_static XslHelper "instance" _XslHelper_instance)

