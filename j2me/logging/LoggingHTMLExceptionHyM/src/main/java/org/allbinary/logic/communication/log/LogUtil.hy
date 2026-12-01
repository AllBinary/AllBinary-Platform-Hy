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
    (when (is log None)
      (return))
    (setv specialMessage (log.getSpecialMessage))
    (setv anyType (log.getObject))
    (setv functionName (log.getFunctionName))
    (setv exception (log.getThrowable))
    (self.put specialMessage anyType functionName exception)
    None)
  (defn putF [self specialMessage anyType functionName]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import playn.core.PlayN [PlayN])
    (setv className (PreLogUtil.getClassName anyType))
    (when (is className None)
      (setv className (. (CommonStrings.getInstance) EMPTY)))
    (setv message (self.logFormatUtil.getS className functionName specialMessage))
    (. (PlayN.log) (debug (+ self.LOG_SUCCESS message)))
    None)
  (defn putFS [self specialMessage className functionName]
    (import playn.core.PlayN [PlayN])
    (setv message (self.logFormatUtil.getS className functionName specialMessage))
    (. (PlayN.log) (debug (+ self.LOG_SUCCESS message)))
    None)
  (defn put [self specialMessage anyType functionName exception]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import playn.core.PlayN [PlayN])
    (setv className (PreLogUtil.getClassName anyType))
    (when (is className None)
      (setv className (. (CommonStrings.getInstance) EMPTY)))
    (setv message (self.logFormatUtil.get className functionName specialMessage exception))
    (if (is-not exception None)
      (. (PlayN.log) (error (+ self.LOG_SUCCESS message) exception))
      (. (PlayN.log) (debug (+ self.LOG_SUCCESS message))))
    None))

; from org.allbinary.string.CommonStrings import CommonStrings
; from playn.core.PlayN import PlayN
(import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
(defn _LogUtil_instance []
  (return (LogUtil)))

(lazy_static LogUtil "instance" _LogUtil_instance)

