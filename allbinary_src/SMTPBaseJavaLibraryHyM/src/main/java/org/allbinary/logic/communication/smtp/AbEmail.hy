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
; package org.allbinary.logic.communication.smtp
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
(defclass AbEmail [EmailInterface]
  (defn _init_fields [self]
    (when (not-in "email" (vars self))
      (setv self.email None))
    None)
  (defn __init__ [self #^ str server #^ str from_ #^ str to #^ str subject #^ str textBody #^ str htmlAttachment #^ str contentBase]
    (import org.allbinary.logic.communication.smtp.Email [Email])
    (import org.allbinary.logic.communication.smtp.Email [Email])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (if (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
      (setv self.email (Email from_ to subject server textBody htmlAttachment contentBase True))
      (setv self.email (Email from_ to subject server textBody htmlAttachment contentBase)))
    None)
  (defn getMimeMessage [self]
    (return (self.email.getMimeMessage)))
  (defn getDebugInfo [self]
    (return (self.email.getDebugInfo)))
  (defn log [self]
    (return (self.email.log)))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (return (self.email.toHashMap)))
  (defn toXmlNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return (self.email.toXmlNode document)))
  (defn getEmail [self]
    (return self.email))
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return (self.email.toXmlDoc))))

; from java.util.HashMap import HashMap
; from javax.mail.internet.MimeMessage import MimeMessage
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

