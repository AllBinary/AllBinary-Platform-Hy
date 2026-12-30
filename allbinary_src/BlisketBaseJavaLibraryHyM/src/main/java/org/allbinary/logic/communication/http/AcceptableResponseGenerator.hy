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
; package org.allbinary.logic.communication.http
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AcceptableResponseGenerator []
  (setv #^ AcceptableResponseGenerator instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return AcceptableResponseGenerator.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn get [self #^ HttpServletRequest httpServletRequest]
    (import org.allbinary.logic.communication.http.AcceptableResponseUtil [AcceptableResponseUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (setv acceptableResponseUtil (AcceptableResponseUtil.getInstance))
      (setv acceptable (httpServletRequest.getHeader "accept"))
      (setv result (acceptableResponseUtil.getTagName 0))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTP))
        (self.logUtil.putF (+ "Request Type: " (if (is-not acceptable None) acceptable "null")) self commonStrings.GET))
      (when (is-not acceptable None)
        (setv size (acceptableResponseUtil.size))
        (for [index (range 0 size)]
          (when (= (java_compare_to acceptable (acceptableResponseUtil.get index)) 0)
            (setv result (acceptableResponseUtil.getTagName index)))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTP))
        (self.logUtil.putF (+ "Response Type: " (if (is-not result None) result "null")) self commonStrings.GET))
      (return result)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPERROR))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET e))
        (raise e)))
    None))

; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _AcceptableResponseGenerator_instance []
  (return (AcceptableResponseGenerator)))

(lazy_static AcceptableResponseGenerator "instance" _AcceptableResponseGenerator_instance)

