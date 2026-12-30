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
; package views
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
;Replace when validation node is added
(defclass ValidationOnlyTempUtil []
  (setv #^ ValidationOnlyTempUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ValidationOnlyTempUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn view [self #^ ValidationComponentInterface validationComponentInterface]
    (import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (. (validationComponentInterface.getTransformInfoInterface) (getName))) None) _js "null")) self "view()"))
      (return (. (StringUtil.getInstance) EMPTY_STRING))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.validate.ValidationComponentInterface import ValidationComponentInterface
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _ValidationOnlyTempUtil_instance []
  (return (ValidationOnlyTempUtil)))

(lazy_static ValidationOnlyTempUtil "instance" _ValidationOnlyTempUtil_instance)

