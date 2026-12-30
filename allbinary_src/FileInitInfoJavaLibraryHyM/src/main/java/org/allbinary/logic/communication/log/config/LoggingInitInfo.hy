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
; package org.allbinary.logic.communication.log.config
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LoggingInitInfo []
  (setv #^ object CLASS_LOCK_OBJECT None)
  (setv #^ str INITFILENAME "logConfig.xml")
  (setv #^ str PACKAGE None)
  (setv #^ BasicArrayList logConfigInfoList None)
  (setv #^ bool hasRead False)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] getDoc []
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.AbFileLocalInputStream [AbFileLocalInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.w3c.dom.Document [Document])
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (setv path (+ (if (is-not (setx _js (URLGLOBALS.getWebappPath)) None) _js "null") (if (is-not LoggingInitInfo.PACKAGE None) LoggingInitInfo.PACKAGE "null")))
      (setv FILEABPATH (AbPath path LoggingInitInfo.INITFILENAME))
      (setv file (AbFile.createAbFileFromAbPath FILEABPATH))
      (setv document ((getattr DomDocumentHelper "create_j1_1" DomDocumentHelper.create) (AbFileLocalInputStream file)))
      (return document))
    None)
  (defn [staticmethod] write []
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (try
        (setv LoggingInitInfo.hasRead False)
        (except [e Exception]
          (raise e))))
    None)
  (defn [staticmethod] read []
    (import org.allbinary.logic.communication.log.config.LogConfigsData [LogConfigsData])
    (import org.allbinary.logic.communication.log.config.LogConfigData [LogConfigData])
    (import org.allbinary.logic.communication.log.config.LogConfig [LogConfig])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (try
        (setv document (LoggingInitInfo.getDoc))
        (setv logConfigsNodeList (document.getElementsByTagName (. (LogConfigsData.getInstance) NAME)))
        (setv logConfigsNode (logConfigsNodeList.item 0))
        (setv logConfigNodeVector (DomSearchHelper.getAllNodes (. (LogConfigData.getInstance) NAME) (logConfigsNode.getChildNodes)))
        (setv LoggingInitInfo.logConfigInfoList (BasicArrayListD))
        (setv size (logConfigNodeVector.size))
        (for [i (range 0 size)]
          (setv node (logConfigNodeVector.get i))
          (setv logConfigInfo (LogConfig node))
          (LoggingInitInfo.logConfigInfoList.add logConfigInfo))
        (except [e Exception]
          (raise e))))
    None)
  (defn [staticmethod] setHasRead [#^ bool value]
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (setv LoggingInitInfo.hasRead value))
    None)
  (defn [staticmethod] updateIfNeeded []
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (when (not LoggingInitInfo.hasRead)
        (LoggingInitInfo.read)
        (setv LoggingInitInfo.hasRead True)
        (when (is LoggingInitInfo.logConfigInfoList None)
          (raise (Exception "Read Failed")))))
    None)
  (defn isValid [self]
    (try
      (return True)
      (except [e Exception]
        (return False)))
    None)
  (defn [staticmethod] set [#^ BasicArrayList logConfigInfoVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (setv LoggingInitInfo.logConfigInfoList logConfigInfoVector))
    None)
  (defn [staticmethod] get []
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (LoggingInitInfo.updateIfNeeded)
    (return LoggingInitInfo.logConfigInfoList))
  (defn [staticmethod] getTypeNameList []
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (LoggingInitInfo.updateIfNeeded)
    (setv allLogTypeVector (BasicArrayListD))
    (setv size (LoggingInitInfo.logConfigInfoList.size))
    (for [index (range 0 size)]
      (setv logConfigInfo (get LoggingInitInfo.logConfigInfoList.objectArray index))
      (setv logTypeVector (logConfigInfo.getTypeVector))
      (when (java_predicate logConfigInfo "isEnabled")
        (allLogTypeVector.addAllList logTypeVector)))
    (return allLogTypeVector))
  (defn [staticmethod] getTypeList []
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (LoggingInitInfo.updateIfNeeded)
    (setv allLogTypeVector (BasicArrayListD))
    (setv size (LoggingInitInfo.logConfigInfoList.size))
    (for [index (range 0 size)]
      (setv logConfigInfo (get LoggingInitInfo.logConfigInfoList.objectArray index))
      (setv logTypeVector (logConfigInfo.getTypeVector))
      (when (java_predicate logConfigInfo "isEnabled")
        (allLogTypeVector.addAllList logTypeVector)))
    (return allLogTypeVector))
  (defn getNumberOfLogConfigs [self]
    (return (LoggingInitInfo.logConfigInfoList.size)))
  (defn toString [self]
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (try
      (setv document (LoggingInitInfo.getDoc))
      (return (XmlDocumentHelper.toString document))
      (except [e Exception]
        (return "Error")))
    None)
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.globals.PATH_GLOBALS import PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.io.AbFileLocalInputStream import AbFileLocalInputStream
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
(defn _LoggingInitInfo_CLASS_LOCK_OBJECT []
  (return (object)))

(lazy_static LoggingInitInfo "CLASS_LOCK_OBJECT" _LoggingInitInfo_CLASS_LOCK_OBJECT)
(defn _LoggingInitInfo_PACKAGE []
  (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
  (return (. (PATH_GLOBALS.getInstance) INIT_PATH)))

(lazy_static LoggingInitInfo "PACKAGE" _LoggingInitInfo_PACKAGE)

