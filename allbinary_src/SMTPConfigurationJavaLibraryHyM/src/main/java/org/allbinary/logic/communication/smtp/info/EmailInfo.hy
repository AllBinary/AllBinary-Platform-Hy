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
; package org.allbinary.logic.communication.smtp.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass EmailInfo []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "basicEmailInfo" (vars self))
      (setv self.basicEmailInfo None))
    (when (not-in "htmlAttachment" (vars self))
      (setv self.htmlAttachment None))
    (when (not-in "contentBase" (vars self))
      (setv self.contentBase None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args))
    None)
  (defn _constructor1 [self #^ BasicEmailInfo basicEmailInfo]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.START self commonStrings.CONSTRUCTOR))
    (self.init basicEmailInfo None None)
    None)
  (defn _constructor3 [self #^ BasicEmailInfo basicEmailInfo #^ str htmlAttachment #^ str contentBase]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.START self commonStrings.CONSTRUCTOR))
    (self.init basicEmailInfo None None)
    None)
  (defn init [self #^ BasicEmailInfo basicEmailInfo #^ str htmlAttachment #^ str contentBase]
    (setv self.basicEmailInfo basicEmailInfo)
    (setv self.htmlAttachment htmlAttachment)
    (setv self.contentBase contentBase)
    None)
  (defn getBasicEmailInfo [self]
    (return self.basicEmailInfo))
  (defn getHtmlAttachment [self]
    (return self.htmlAttachment))
  (defn getContentBase [self]
    (return self.contentBase))
  (defn toString [self]
    (return (+ "Email Info: \n " (if (is-not (setx _js (str (self.getBasicEmailInfo))) None) _js "null"))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

