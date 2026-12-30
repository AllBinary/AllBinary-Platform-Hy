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
; package org.allbinary.logic.control.search
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass TableSearchRequest []
  (defn _init_fields [self]
    (when (not-in "xslFile" (vars self))
      (setv self.xslFile None))
    (when (not-in "pageName" (vars self))
      (setv self.pageName None))
    (when (not-in "contentType" (vars self))
      (setv self.contentType None))
    (when (not-in "keywords" (vars self))
      (setv self.keywords None))
    (when (not-in "searchParams" (vars self))
      (setv self.searchParams None))
    None)
  (defn __init__ [self #^ str keywords #^ SearchParams searchParams #^ str xslFile #^ str contentType]
    (__class__._init_fields self)
    (setv self.keywords keywords)
    (setv self.searchParams searchParams)
    (setv self.xslFile xslFile)
    (setv self.pageName self.pageName)
    (setv self.contentType contentType)
    None)
  (defn setKeywords [self #^ str value]
    (setv self.keywords value)
    None)
  (defn setParams [self #^ SearchParams searchParams]
    (setv self.searchParams searchParams)
    None)
  (defn setXslFile [self #^ str value]
    (setv self.xslFile value)
    None)
  (defn setFileBaseName [self #^ str value]
    (setv self.pageName value)
    None)
  (defn setContentType [self #^ str value]
    (setv self.contentType value)
    None)
  (defn getKeywords [self]
    (return self.keywords))
  (defn getParams [self]
    (return self.searchParams))
  (defn getXslFile [self]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (setv path (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not (setx _js (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH)) None) _js "null") (if (is-not self.xslFile None) self.xslFile "null")))
    (return path))
  (defn getFileBaseName [self]
    (return self.pageName))
  (defn getContentType [self]
    (return self.contentType))
  (defn getFileBaseNameNode [self #^ Document document]
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document SearchData.FILENAME (self.getFileBaseName)))))

; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

