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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LoggingInitInfo []
  (setv #^ str INITFILENAME "logConfig.xml")
  (setv #^ str PACKAGE None)
  (setv #^ BasicArrayList logConfigInfoList None)
  (setv #^ bool hasRead False)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] getDoc []
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._getDoc_unlocked)))
    None)
  (defn [staticmethod] _getDoc_unlocked []
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.AbFileLocalInputStream [AbFileLocalInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.w3c.dom.Document [Document])
    (setv path (+ (URLGLOBALS.getWebappPath) LoggingInitInfo.PACKAGE))
    (setv FILEABPATH (AbPath path LoggingInitInfo.INITFILENAME))
    (setv file (AbFile.createAbFileFromAbPath FILEABPATH))
    (setv document (DomDocumentHelper.create (AbFileLocalInputStream file)))
    (return document))
  (defn [staticmethod] write []
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._write_unlocked)))
    None)
  (defn [staticmethod] _write_unlocked []
    (try
      (setv LoggingInitInfo.hasRead False)
      (except [e Exception]
        (raise e)))
    None)
  (defn [staticmethod] read []
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._read_unlocked)))
    None)
  (defn [staticmethod] _read_unlocked []
    (import org.allbinary.logic.communication.log.config.LogConfigsData [LogConfigsData])
    (import org.allbinary.logic.communication.log.config.LogConfigData [LogConfigData])
    (import org.allbinary.logic.communication.log.config.LogConfig [LogConfig])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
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
        (raise e)))
    None)
  (defn [staticmethod] setHasRead [value]
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._setHasRead_unlocked value)))
    None)
  (defn [staticmethod] _setHasRead_unlocked [value]
    (setv LoggingInitInfo.hasRead value)
    None)
  (defn [staticmethod] updateIfNeeded []
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._updateIfNeeded_unlocked)))
    None)
  (defn [staticmethod] _updateIfNeeded_unlocked []
    (when (not LoggingInitInfo.hasRead)
      (LoggingInitInfo.read)
      (setv LoggingInitInfo.hasRead True)
      (when (is LoggingInitInfo.logConfigInfoList None)
        (raise (Exception "Read Failed"))))
    None)
  (defn isValid [self]
    (try
      (return True)
      (except [e Exception]
        (return False)))
    None)
  (defn [staticmethod] set [logConfigInfoVector]
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._set_unlocked logConfigInfoVector)))
    None)
  (defn [staticmethod] _set_unlocked [logConfigInfoVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv LoggingInitInfo.logConfigInfoList logConfigInfoVector)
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
(defn _LoggingInitInfo_PACKAGE []
  (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
  (return (. (PATH_GLOBALS.getInstance) INIT_PATH)))

(lazy_static LoggingInitInfo "PACKAGE" _LoggingInitInfo_PACKAGE)

