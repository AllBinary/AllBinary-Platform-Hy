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
; package org.allbinary.logic.visual.transform.data
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
(defclass TransformHttpRequestDocument [TransformDocumentInterface]
  (setv #^ str language "en")
  (setv #^ str local "US")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "baseNode" (vars self))
      (setv self.baseNode None))
    (when (not-in "document" (vars self))
      (setv self.document None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor2 [self #^ PageContext pageContext #^ WeblisketSession weblisketSession]
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.communication.http.AcceptableResponseGenerator [AcceptableResponseGenerator])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (try
      (setv contentType (. (AcceptableResponseGenerator.getInstance) (get (pageContext.getRequest))))
      (setv self.document (DomDocumentHelper.create))
      (setv contentTypeNode (self.document.createElement contentType))
      (setv languageTypeNode (self.document.createElement TransformHttpRequestDocument.language))
      (setv localTypeNode (self.document.createElement TransformHttpRequestDocument.local))
      (setv self.baseNode localTypeNode)
      (languageTypeNode.appendChild localTypeNode)
      (contentTypeNode.appendChild languageTypeNode)
      (self.document.appendChild contentTypeNode)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
        (self.logUtil.putF (self.log) self self.commonStrings.CONSTRUCTOR))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e))
        (raise e)))
    None)
  (defn _constructor1 [self #^ SearchRequest searchRequest]
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (try
      (setv contentType (searchRequest.getContentType))
      (setv self.document (DomDocumentHelper.create))
      (setv contentTypeNode (self.document.createElement contentType))
      (setv languageTypeNode (self.document.createElement TransformHttpRequestDocument.language))
      (setv localTypeNode (self.document.createElement TransformHttpRequestDocument.local))
      (setv self.baseNode localTypeNode)
      (languageTypeNode.appendChild localTypeNode)
      (contentTypeNode.appendChild languageTypeNode)
      (self.document.appendChild contentTypeNode)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e))
        (raise e)))
    None)
  (defn getBaseNode [self]
    (import org.w3c.dom.Node [Node])
    (return self.baseNode))
  (defn getDoc [self]
    (import org.w3c.dom.Document [Document])
    (return self.document))
  (defn log [self]
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (if (is-not self.baseNode None)
      (do
        (stringBuffer.append "BaseNode: ")
        (stringBuffer.append (self.baseNode.getNodeName)))
      (stringBuffer.append "Log-Error: BaseNode is Null"))
    (stringBuffer.append "\nDocument: ")
    (stringBuffer.append (XmlDocumentHelper.toString self.document))
    (return (str stringBuffer))))

; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.communication.http.AcceptableResponseGenerator import AcceptableResponseGenerator
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

