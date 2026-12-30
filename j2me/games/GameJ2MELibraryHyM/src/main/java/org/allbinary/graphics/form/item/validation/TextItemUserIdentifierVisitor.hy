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
; package org.allbinary.graphics.form.item.validation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.visitor.Visitor [Visitor])
(defclass [java_inherited_overloads] TextItemUserIdentifierVisitor [Visitor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn visit [self #^ object anyType]
    (import org.allbinary.game.input.TextNotificationUtil [TextNotificationUtil])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv value anyType)
    (if (< (len value) 2)
      (do
        (setv charValue (get value 0))
        (setv stringValidationUtil (StringValidationUtil.getInstance))
        (cond
          (stringValidationUtil.isNumber value)
            (return (. (BooleanFactory.getInstance) TRUE))
          (self.isLetter charValue)
            (return (. (BooleanFactory.getInstance) TRUE))
          True
            (do
              (try
                (. (TextNotificationUtil.getInstance) (fireError "Only Letters & Numbers Allowed"))
                (except [e Exception]
                  (setv commonStrings (CommonStrings.getInstance))
                  (self.logUtil.put commonStrings.EXCEPTION self commonStrings.VISIT e)))
              (return (. (BooleanFactory.getInstance) FALSE)))))
      (return (. (BooleanFactory.getInstance) FALSE)))
    None)
  (defn isLetter [self #^ str charValue]
    (setv value (ord charValue))
    (return (or (and (> value 64) (< value 91)) (and (> value 96) (< value 123))))))

; from org.allbinary.game.input.TextNotificationUtil import TextNotificationUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonStrings import CommonStrings

