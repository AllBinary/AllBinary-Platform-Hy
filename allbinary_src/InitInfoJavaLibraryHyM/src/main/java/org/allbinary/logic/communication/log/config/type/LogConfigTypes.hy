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
; package org.allbinary.logic.communication.log.config.type
(import __future__ [annotations])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LogConfigTypes []
  (setv #^ str JSP_ERROR_NO_FUNCTION "in JSP Not In Function")
  (setv #^ BasicArrayList LOGGING None)
  (setv _lock (threading.RLock))
  (defn [staticmethod] _static_init []
    (LogConfigTypes.init)
    None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] init []
    (with [LogConfigTypes._lock]
      (return (LogConfigTypes._init_unlocked)))
    None)
  (defn [staticmethod] _init_unlocked []
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.LoggingInitInfo [LoggingInitInfo])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (PreLogUtil.put "Initialize LogconfigTypes" "LogConfigTypes" "init()")
      (LogConfigTypeFactory.getInstance)
      (setv loggingInitInfo (LoggingInitInfo))
      (setv logConfigTypeVector (loggingInitInfo.getTypeList))
      (PreLogUtil.put (+ "Number Of Log Configs: " (str (loggingInitInfo.getNumberOfLogConfigs))) "LogConfigTypes" "init()")
      (PreLogUtil.put (+ "Number Of Log Config Type Names: " (str (logConfigTypeVector.size))) "LogConfigTypes" "init()")
      (LogConfigTypes.LOGGING.addAllList logConfigTypeVector)
      (LogConfigTypes.LOGGING.add (. (LogConfigTypeFactory.getInstance) NETBEANS_MODULE))
      (except [e Exception]
        (PreLogUtil.putSE "Unable to initialize LogConfigTypes" "LogConfigTypes" "init()" e)))
    None)
  (defn [staticmethod] getInstance [node]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeData [LogConfigTypeData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeData [LogConfigTypeData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigType [LogConfigType])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.Node [Node])
    (setv nameValueNode (DomSearchHelper.getNode (. (LogConfigTypeData.getInstance) NAME) (node.getChildNodes)))
    (setv name (DomNodeHelper.getTextNodeValue nameValueNode))
    (setv descriptionValueNode (DomSearchHelper.getNodeNoThrow (. (LogConfigTypeData.getInstance) DESCRIPTION) (node.getChildNodes)))
    (when (is-not descriptionValueNode None)
      (setv description (DomNodeHelper.getTextNodeValue descriptionValueNode)))
    (setv availableLogConfigTypes LogConfigType.availableLogConfigTypes)
    (setv size (availableLogConfigTypes.size))
    (setv logConfigType None)
    (for [index (range 0 size)]
      (setv logConfigType (availableLogConfigTypes.get index))
      (when (= (. (logConfigType.getName) (compareTo name)) 0)
        (return logConfigType)))
    (raise (Exception (+ "No Such LogConfigType: " name)))))

; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.communication.log.config.LoggingInitInfo import LoggingInitInfo
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.w3c.dom.Node import Node
(defn _LogConfigTypes_LOGGING []
  (import org.allbinary.util.BasicArrayList [BasicArrayList])
  (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
  (return (BasicArrayListD)))

(lazy_static LogConfigTypes "LOGGING" _LogConfigTypes_LOGGING)
(LogConfigTypes._static_init)

