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
; package org.allbinary.data.tree.dom.document
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass DomDocumentHelper []
  (defn __init__ [self]
    None)
  (defn [staticmethod] init []
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv commonPhoneStrings (CommonPhoneStrings.getInstance))
    (System.setProperty "jdk.xml.maxElementDepth" commonPhoneStrings.ZERO)
    (System.setProperty "jdk.xml.xpathExprOpLimit" commonPhoneStrings.ZERO)
    (System.setProperty "jdk.xml.xpathTotalOpLimit" commonPhoneStrings.ZERO)
    (setv LIMIT "500000")
    (System.setProperty "jdk.xml.maxGeneralEntitySizeLimit" LIMIT)
    (System.setProperty "jdk.xml.totalEntitySizeLimit" LIMIT)
    None)
  (defn [staticmethod] create_j0 []
    (import org.w3c.dom.Document [Document])
    (try
      (setv factory (DocumentBuilderFactory.newInstance))
      (setv builder (factory.newDocumentBuilder))
      (setv document (builder.newDocument))
      (return document)
      (except [e Exception]
        (return None)))
    None)
  (defn [staticmethod] create_j1_1 [#^ InputStream inputStream]
    (import java.io.InputStream [InputStream])
    (import org.w3c.dom.Document [Document])
    (try
      (setv factory (DocumentBuilderFactory.newInstance))
      (setv builder (factory.newDocumentBuilder))
      (setv document (builder.parse inputStream))
      (return document)
      (except [e Exception]
        (raise e)))
    None)
  (defn [staticmethod] create_j1_2 [#^ str xmlString]
    (import org.w3c.dom.Document [Document])
    (try
      (setv factory (DocumentBuilderFactory.newInstance))
      (setv builder (factory.newDocumentBuilder))
      (setv document (builder.parse (StringBufferInputStream xmlString)))
      (return document)
      (except [e Exception]
        (raise e)))
    None)
  (defn [staticmethod] create [#* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "InputStream")))))
      (return (DomDocumentHelper.create_j1_1 #* args)))
    (when (= (len args) 1)
      (return (DomDocumentHelper.create_j1_2 #* args)))
    (return ((getattr DomDocumentHelper (+ "create_j" (str (len args)))) #* args))))

; from java.io.InputStream import InputStream
; from java.io.StringBufferInputStream import StringBufferInputStream
; from javax.xml.parsers.DocumentBuilder import DocumentBuilder
; from javax.xml.parsers.DocumentBuilderFactory import DocumentBuilderFactory
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.w3c.dom.Document import Document

