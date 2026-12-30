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
(defclass BasicEmailInfo []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "subject" (vars self))
      (setv self.subject None))
    (when (not-in "textBody" (vars self))
      (setv self.textBody None))
    (when (not-in "emailServerConfigurationInterface" (vars self))
      (setv self.emailServerConfigurationInterface None))
    None)
  (defn __init__ [self #^ str subject #^ str textBody]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.START self commonStrings.CONSTRUCTOR))
    (setv self.subject subject)
    (setv self.textBody textBody)
    None)
  (defn getSubject [self]
    (return self.subject))
  (defn getTextBody [self]
    (return self.textBody))
  (defn getEmailServerConfigurationInterface [self]
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface [EmailServerConfigurationInterface])
    (return self.emailServerConfigurationInterface))
  (defn setEmailServerConfigurationInterface [self #^ EmailServerConfigurationInterface emailServerConfigurationInterface]
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface [EmailServerConfigurationInterface])
    (setv self.emailServerConfigurationInterface emailServerConfigurationInterface)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (str (self.getEmailServerConfigurationInterface)))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append "Subject: \n")
    (stringBuffer.append (self.getSubject))
    (stringBuffer.append "\nText Body: \n")
    (stringBuffer.append (self.getTextBody))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn init [self]
    (raise (RuntimeError))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface import EmailServerConfigurationInterface
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

