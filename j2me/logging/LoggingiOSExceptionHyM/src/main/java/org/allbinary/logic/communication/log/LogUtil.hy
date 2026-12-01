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
; package org.allbinary.logic.communication.log
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass LogUtil []
  (setv #^ LogUtil instance None)
  (defn _init_fields [self]
    (setv self.logFormatUtil (LogFormatUtil.getInstance))
    (setv self.LOG_SUCCESS "org.allbinary: ")
    None)
  (defn [staticmethod] getInstance []
    (return LogUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn putL [self log]
    (import org.allbinary.logic.communication.log.LogFactory [LogFactory])
    (when (= log LogFactory.LOG)
      (return))
    (setv exception (log.getThrowable))
    (when (is exception None)
      (return))
    (setv specialMessage (log.getSpecialMessage))
    (setv anyType (log.getObject))
    (setv functionName (log.getFunctionName))
    (self.put specialMessage anyType functionName exception)
    None)
  (defn putF [self specialMessage anyType functionName]
    None)
  (defn putFS [self specialMessage className functionName]
    None)
  (defn put [self specialMessage anyType functionName exception]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv className (. (CommonStrings.getInstance) EMPTY))
    (when (is-not (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))) None)
      (setv className (str (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))))
    (setv message (self.logFormatUtil.get className functionName specialMessage exception))
    (print self.LOG_SUCCESS :end "")
    (print message)
    None))

; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
(defn _LogUtil_instance []
  (return (LogUtil)))

(lazy_static LogUtil "instance" _LogUtil_instance)

