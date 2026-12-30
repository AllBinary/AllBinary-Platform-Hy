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
; package org.allbinary.logic.control.workflow.request
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import datetime)
(import java.util.Calendar [Calendar])
(defclass BasicWorkFlow []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "workFlowDoc" (vars self))
      (setv self.workFlowDoc None))
    (when (not-in "workFlowName" (vars self))
      (setv self.workFlowName None))
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv self.workFlowName (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.workFlowDoc (DomDocumentHelper.create))
    (setv workFlowNode (self.workFlowDoc.createElement (. (WorkFlowData.getInstance) WORKFLOW)))
    (self.workFlowDoc.appendChild workFlowNode)
    None)
  (defn _constructor2 [self #^ HashMap hashMap #^ PageContext pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (__class__._init_fields self)
    (setv weblisketSession (WeblisketSession hashMap pageContext))
    (setv self.storeName (weblisketSession.getStoreName))
    (setv requestHashMap (. (RequestParams pageContext) (toHashMap)))
    (setv self.workFlowName (requestHashMap.get (. (WorkFlowData.getInstance) NAME)))
    (setv self.workFlowDoc ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) (requestHashMap.get (. (WorkFlowData.getInstance) DATA))))
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (__class__._init_fields self)
    (setv self.workFlowName (hashMap.get (. (WorkFlowData.getInstance) NAME)))
    (setv self.storeName (hashMap.get (. (StoreFrontData.getInstance) NAME)))
    (setv self.workFlowDoc ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) (hashMap.get (. (WorkFlowData.getInstance) DATA))))
    None)
  (defn getName [self]
    (return self.workFlowName))
  (defn getStoreName [self]
    (return self.storeName))
  (defn getKey [self]
    (return (self.getName)))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (setv values (BasicArrayListD))
    (values.add self.workFlowName)
    (values.add self.storeName)
    (values.add (XmlDocumentHelper.toString self.workFlowDoc))
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (values.add time)
    (values.add time)
    (return values))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put (. (WorkFlowData.getInstance) NAME) self.workFlowName)
    (hashMap.put (. (StoreFrontData.getInstance) NAME) self.storeName)
    (hashMap.put (. (WorkFlowData.getInstance) DATA) (XmlDocumentHelper.toString self.workFlowDoc))
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (hashMap.put (. (EntryData.getInstance) LASTMODIFIED) time)
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv hashMap (self.toHashMap))
      (setv keySet (hashMap.keySet))
      (setv node (document.createElement (. (WorkFlowData.getInstance) WORKFLOW)))
      (setv nameArray (keySet.toArray))
      (setv size (len nameArray))
      (for [index (range 0 size)]
        (setv name (get nameArray index))
        (setv value (hashMap.get name))
        (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document name value)))
      (return node)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "toXmlNode()" e))
        (return None)))
    None)
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return self.workFlowDoc)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "toXmlDoc()" e))
        (return None)))
    None)
  (defn isValid [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv returnBoolean True)
      (when (is self.workFlowName None)
        (setv returnBoolean False))
      (return returnBoolean)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to validate" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (when (is self.workFlowName None)
        (stringBuffer.append "No WorkFlow name specified."))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Getting Validation Info")))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None)))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.workflow.WorkFlowData import WorkFlowData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

