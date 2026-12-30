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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass LogUtil []
  (setv #^ LogUtil instance None)
  (defn _init_fields [self]
    (setv self.logFormatUtil (LogFormatUtil.getInstance))
    (setv self.LOG_SUCCESS "org.allbinary: ")
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return LogUtil.instance))
  (defn __init__ [self]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    None)
  (defn putL [self #^ Log log]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (is log None)
      (return))
    (setv specialMessage (log.getSpecialMessage))
    (setv anyType (log.getObject))
    (setv functionName (log.getFunctionName))
    (setv exception (log.getThrowable))
    (self.put specialMessage anyType functionName exception)
    None)
  (defn putF [self #^ str specialMessage #^ object anyType #^ str functionName]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import playn.core.PlayN [PlayN])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv className (PreLogUtil.getClassName anyType))
    (when (is className None)
      (setv className (. (CommonStrings.getInstance) EMPTY)))
    (setv message (self.logFormatUtil.getS className functionName specialMessage))
    (setv playN (PlayN.getInstance))
    (. (playN.log) (debug (+ (if (is-not self.LOG_SUCCESS None) self.LOG_SUCCESS "null") (if (is-not message None) message "null"))))
    None)
  (defn putFS [self #^ str specialMessage #^ str className #^ str functionName]
    (import playn.core.PlayN [PlayN])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv message (self.logFormatUtil.getS className functionName specialMessage))
    (setv playN (PlayN.getInstance))
    (. (playN.log) (debug (+ (if (is-not self.LOG_SUCCESS None) self.LOG_SUCCESS "null") (if (is-not message None) message "null"))))
    None)
  (defn put [self #^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import playn.core.PlayN [PlayN])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv className (PreLogUtil.getClassName anyType))
    (when (is className None)
      (setv className (. (CommonStrings.getInstance) EMPTY)))
    (setv message (self.logFormatUtil.get className functionName specialMessage exception))
    (setv playN (PlayN.getInstance))
    (if (is-not exception None)
      (. (playN.log) (error (+ (if (is-not self.LOG_SUCCESS None) self.LOG_SUCCESS "null") (if (is-not message None) message "null")) exception))
      (. (playN.log) (debug (+ (if (is-not self.LOG_SUCCESS None) self.LOG_SUCCESS "null") (if (is-not message None) message "null")))))
    None))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.string.CommonStrings import CommonStrings
; from playn.core.PlayN import PlayN
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
(import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
(defn _LogUtil_instance []
  (return (LogUtil)))

(lazy_static LogUtil "instance" _LogUtil_instance)

