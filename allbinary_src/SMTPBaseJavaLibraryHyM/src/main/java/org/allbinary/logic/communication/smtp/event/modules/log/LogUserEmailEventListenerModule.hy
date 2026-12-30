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
; package org.allbinary.logic.communication.smtp.event.modules.log
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface [UserEmailEventListenerInterface])
(defclass LogUserEmailEventListenerModule [UserEmailEventListenerInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn onEmailSendRequest [self #^ EmailEvent userEmailInfoEvent]
    (import org.allbinary.logic.communication.smtp.event.EmailEvent [EmailEvent])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (setv message (+ "Logging EmailEvent - Temporary Listener for debugging.\n\n" (if (is-not (setx _js (str userEmailInfoEvent)) None) _js "null")))
      (self.logUtil.putF message self "onEmailSendRequest"))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.event.EmailEvent import EmailEvent
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

