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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LogConfigTypes []
  (setv #^ object CLASS_LOCK_OBJECT None)
  (setv #^ str JSP_ERROR_NO_FUNCTION "in JSP Not In Function")
  (setv #^ BasicArrayList LOGGING None)
  (setv _lock (threading.RLock))
  (defn [staticmethod] _static_init []
    (LogConfigTypes.init)
    None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] init []
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.LoggingInitInfo [LoggingInitInfo])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor LogConfigTypes.CLASS_LOCK_OBJECT)]
      (try
        (PreLogUtil.put "Initialize LogconfigTypes" "LogConfigTypes" "init()")
        (LogConfigTypeFactory.getInstance)
        (setv loggingInitInfo (LoggingInitInfo))
        (setv logConfigTypeVector (loggingInitInfo.getTypeList))
        (PreLogUtil.put (+ "Number Of Log Configs: " (java_str (loggingInitInfo.getNumberOfLogConfigs))) "LogConfigTypes" "init()")
        (PreLogUtil.put (+ "Number Of Log Config Type Names: " (str (logConfigTypeVector.size))) "LogConfigTypes" "init()")
        (LogConfigTypes.LOGGING.addAllList logConfigTypeVector)
        (LogConfigTypes.LOGGING.add (. (LogConfigTypeFactory.getInstance) NETBEANS_MODULE))
        (except [e Exception]
          (PreLogUtil.putSE "Unable to initialize LogConfigTypes" "LogConfigTypes" "init()" e))))
    None)
  (defn [staticmethod] getInstance [#^ Node node]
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
      (when (= (java_compare_to (logConfigType.getName) name) 0)
        (return logConfigType)))
    (raise (Exception (+ "No Such LogConfigType: " (if (is-not name None) name "null"))))))

; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.communication.log.config.LoggingInitInfo import LoggingInitInfo
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.w3c.dom.Node import Node
(defn _LogConfigTypes_CLASS_LOCK_OBJECT []
  (return (object)))

(lazy_static LogConfigTypes "CLASS_LOCK_OBJECT" _LogConfigTypes_CLASS_LOCK_OBJECT)
(defn _LogConfigTypes_LOGGING []
  (import org.allbinary.util.BasicArrayList [BasicArrayList])
  (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
  (return (BasicArrayListD)))

(lazy_static LogConfigTypes "LOGGING" _LogConfigTypes_LOGGING)
(LogConfigTypes._static_init)

