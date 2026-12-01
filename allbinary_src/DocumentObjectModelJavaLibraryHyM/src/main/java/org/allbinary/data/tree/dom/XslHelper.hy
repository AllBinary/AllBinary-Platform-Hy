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
(import java.lang.JavaRuntimeStatic [lazy_static])
;import org.allbinary.data.tree.dom.document.DomDocumentHelper;
(defclass XslHelper []
  (setv #^ XslHelper instance None)
  (defn [staticmethod] getInstance []
    (return XslHelper.instance))
  (defn __init__ [self]
    None)
  (defn translate_j3_1 [self xsltStreamSource xmlStreamSource streamResult]
    (import java.io.OutputStream [OutputStream])
    (try
      (setv transformerFactory (TransformerFactory.newInstance))
      (setv transformer (transformerFactory.newTransformer xsltStreamSource))
      (transformer.transform xmlStreamSource streamResult)
      (return (streamResult.getOutputStream))
      (except [e Exception]
        (raise e)))
    None)
  (defn translate_j4 [self resolver xsltStreamSource xmlStreamSource streamResult]
    (import java.io.OutputStream [OutputStream])
    (try
      (setv tFactory (TransformerFactory.newInstance))
      (tFactory.setURIResolver resolver)
      (setv transformer (tFactory.newTransformer xsltStreamSource))
      (transformer.transform xmlStreamSource streamResult)
      (return (streamResult.getOutputStream))
      (except [e Exception]
        (raise e)))
    None)
  (defn translateTemplate [self templates xmlStreamSource]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (try
      (setv outputStream (ByteArrayOutputStream))
      (setv streamResult (StreamResult outputStream))
      (. (templates.newTransformer) (transform xmlStreamSource streamResult))
      (return (str (streamResult.getOutputStream)))
      (except [e Exception]
        (raise e)))
    None)
  (defn translate_j2_1 [self xsltStreamSource xmlDocument]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (try
      (setv outputStream (ByteArrayOutputStream))
      (return (str (self.translate xsltStreamSource (StreamSource (StringBufferInputStream (XmlDocumentHelper.toString xmlDocument))) (StreamResult outputStream))))
      (except [e Exception]
        (raise e)))
    None)
  (defn translate_j2_2 [self xsltStreamSource xmlStreamSource]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (try
      (setv outputStream (ByteArrayOutputStream))
      (return (str (self.translate xsltStreamSource xmlStreamSource (StreamResult outputStream))))
      (except [e Exception]
        (raise e)))
    None)
  (defn translate_j3_2 [self resolver xsltStreamSource xmlStreamSource]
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
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "StreamSource")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "Document")))))
      (return ((. (get __class__.__dict__ "translate_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "translate_j2_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "translate_j3_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "translate_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (translate #* args))))
  (defn export [self outputFile xsltFilePath xmlDocument]
    (import java.io.File [File])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (try
      (outputFile.createNewFile)
      (self.translate (StreamSource xsltFilePath) (StreamSource (StringBufferInputStream (XmlDocumentHelper.toString xmlDocument))) (StreamResult outputFile))
      (except [e Exception]
        (raise e)))
    None))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.File import File
; from java.io.OutputStream import OutputStream
; from java.io.StringBufferInputStream import StringBufferInputStream
; from javax.xml.transform.Templates import Templates
; from javax.xml.transform.Transformer import Transformer
; from javax.xml.transform.TransformerFactory import TransformerFactory
; from javax.xml.transform.URIResolver import URIResolver
; from javax.xml.transform.stream.StreamResult import StreamResult
; from javax.xml.transform.stream.StreamSource import StreamSource
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.w3c.dom.Document import Document
(defn _XslHelper_instance []
  (return (XslHelper)))

(lazy_static XslHelper "instance" _XslHelper_instance)

