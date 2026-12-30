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
(defclass BasicEmail [EmailInterface]
  (defn _init_fields [self]
    (when (not-in "email" (vars self))
      (setv self.email None))
    None)
  (defn __init__ [self #^ EmailInfo emailInfo #^ str to]
    (import org.allbinary.logic.communication.smtp.AbEmail [AbEmail])
    (import org.allbinary.logic.communication.smtp.info.BasicEmailInfo [BasicEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (__class__._init_fields self)
    (setv basicEmailInfo (emailInfo.getBasicEmailInfo))
    (setv self.email (AbEmail (. (basicEmailInfo.getEmailServerConfigurationInterface) (getSmtpServer)) (. (basicEmailInfo.getEmailServerConfigurationInterface) (getAccountName)) to (basicEmailInfo.getSubject) (basicEmailInfo.getTextBody) (emailInfo.getHtmlAttachment) (emailInfo.getContentBase)))
    None)
  (defn getEmail [self]
    (return (self.email.getEmail)))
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
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return (self.email.toXmlDoc))))

; from java.util.HashMap import HashMap
; from javax.mail.internet.MimeMessage import MimeMessage
; from org.allbinary.logic.communication.smtp.info.BasicEmailInfo import BasicEmailInfo
; from org.allbinary.logic.communication.smtp.info.EmailInfo import EmailInfo
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

