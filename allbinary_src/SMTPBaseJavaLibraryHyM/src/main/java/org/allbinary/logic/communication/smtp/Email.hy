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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
(defclass Email [EmailInterface]
  (setv #^ str DEBUG "mail.debug")
  (setv #^ str SMTP_HOST "mail.smtp.host")
  (setv #^ str SMTP_PORT "mail.smtp.port")
  (setv #^ str SMTP_USER "mail.smtp.user")
  (setv #^ str SMTP_RETURN_ADDRESS "mail.from")
  (setv #^ str SMTP_LOCAL_HOST "mail.smtp.localhost")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "msg" (vars self))
      (setv self.msg None))
    (when (not-in "properties" (vars self))
      (setv self.properties None))
    (when (not-in "bs" (vars self))
      (setv self.bs None))
    (when (not-in "isDebug" (vars self))
      (setv self.isDebug False))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 7)
        (__class__._constructor7 self #* args)
      (= (len args) 8)
        (__class__._constructor8 self #* args))
    None)
  (defn _constructor7 [self #^ str from_ #^ str to #^ str subject #^ str server #^ str textBody #^ str htmlAttachment #^ str contentBase]
    (__class__._init_fields self)
    (setv self.isDebug False)
    (self.init from_ to subject server textBody htmlAttachment contentBase)
    None)
  (defn _constructor8 [self #^ str from_ #^ str to #^ str subject #^ str server #^ str textBody #^ str htmlAttachment #^ str contentBase #^ bool isDebug]
    (__class__._init_fields self)
    (setv self.isDebug isDebug)
    (self.init from_ to subject server textBody htmlAttachment contentBase)
    None)
  (defn init_j7 [self #^ str from_ #^ str to #^ str subject #^ str server #^ str textBody #^ str htmlAttachment #^ str contentBase]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringValidationUtil (StringValidationUtil.getInstance))
      (setv mimeBodyParts (* [None] (if (not (stringValidationUtil.isEmpty htmlAttachment)) 2 1)))
      (setv (get mimeBodyParts 0) (MimeBodyPart))
      (. (get mimeBodyParts 0) (setText textBody))
      (when (not (stringValidationUtil.isEmpty htmlAttachment))
        (setv internetHeaders (InternetHeaders))
        (internetHeaders.addHeader "Content-Type" "text/html")
        (when (not (stringValidationUtil.isEmpty contentBase))
          (internetHeaders.addHeader "Content-Base" contentBase))
        (setv (get mimeBodyParts 1) (MimeBodyPart internetHeaders (java_get_bytes htmlAttachment))))
      (self.init server None [(InternetAddress from_)] [(InternetAddress to)] None None subject mimeBodyParts)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self "emailConstructor" e))
        (raise e)))
    None)
  (defn init_j8 [self #^ str server #^ Authenticator authenticator #^ (get list InternetAddress) addresses_from #^ (get list InternetAddress) addresses_to #^ (get list InternetAddress) addresses_cc #^ (get list InternetAddress) addresses_bcc #^ str subject #^ (get list MimeBodyPart) mimeBodyParts]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.PrintStream [PrintStream])
    (import java.util.Properties [Properties])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv self.properties (Properties))
    (self.properties.put Email.SMTP_HOST server)
    (try
      (setv hostName (. (StringUtil.getInstance) EMPTY_STRING))
      (when (. (StringValidationUtil.getInstance) (isEmpty hostName))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
          (self.logUtil.putF "Unable to get HostName so using fake" self "init()"))
        (self.properties.put Email.SMTP_LOCAL_HOST "FakeHostName"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
          (self.logUtil.put "Continuing on Exception: Unable to get HostName" self "init()" e))
        (self.properties.put Email.SMTP_LOCAL_HOST "FakeHostName")))
    (when self.isDebug
      (self.properties.put Email.DEBUG "true"))
    (setv session (Session.getInstance self.properties authenticator))
    (when self.isDebug
      (session.setDebug True)
      (setv self.bs (ByteArrayOutputStream))
      (setv printStream (PrintStream self.bs))
      (session.setDebugOut printStream))
    (setv self.msg (MimeMessage session))
    (self.msg.addFrom addresses_from)
    (self.msg.setRecipients Message.RecipientType.TO addresses_to)
    (self.msg.setRecipients Message.RecipientType.CC addresses_cc)
    (self.msg.setRecipients Message.RecipientType.BCC addresses_bcc)
    (self.msg.setSubject subject)
    (setv mimeMultipart (MimeMultipart))
    (for [i (range 0 (len mimeBodyParts))]
      (mimeMultipart.addBodyPart (get mimeBodyParts i)))
    (self.msg.setContent mimeMultipart)
    None)
  (defn init [self #* args]
    (setv implementation (__class__.__dict__.get (+ "init_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (init #* args))))
  (defn getMimeMessage [self]
    (return self.msg))
  (defn getDebugInfo [self]
    (if self.isDebug
      (return (+ "More Logging Before This To Standard Out: " (java_str (java_new_string (str self.bs)))))
      (return "Debugging Is Off"))
    None)
  (defn log [self]
    (return (+ "\nHashMap: " (if (is-not (setx _js (str (self.toHashMap))) None) _js "null"))))
  (defn toHashMap [self]
    (import org.allbinary.logic.communication.smtp.EmailData [EmailData])
    (import org.allbinary.logic.communication.smtp.EmailData [EmailData])
    (import org.allbinary.logic.communication.smtp.EmailData [EmailData])
    (import org.allbinary.logic.communication.smtp.EmailData [EmailData])
    (import org.allbinary.logic.communication.smtp.EmailData [EmailData])
    (import org.allbinary.logic.communication.smtp.EmailData [EmailData])
    (import org.allbinary.logic.communication.smtp.EmailData [EmailData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
      (hashMap.put EmailData.SERVER (self.properties.get Email.SMTP_HOST))
      (setv addresses (self.msg.getFrom))
      (when (is-not addresses None)
        (for [index (range 0 (len addresses))]
          (hashMap.put EmailData.FROM (str (get addresses index)))))
      (setv addresses (self.msg.getRecipients Message.RecipientType.TO))
      (when (is-not addresses None)
        (for [index (range 0 (len addresses))]
          (hashMap.put EmailData.TO (str (get addresses index)))))
      (setv addresses (self.msg.getRecipients Message.RecipientType.CC))
      (when (is-not addresses None)
        (for [index (range 0 (len addresses))]
          (hashMap.put EmailData.CC (str (get addresses index)))))
      (setv addresses (self.msg.getRecipients Message.RecipientType.BCC))
      (when (is-not addresses None)
        (for [index (range 0 (len addresses))]
          (hashMap.put EmailData.BCC (str (get addresses index)))))
      (hashMap.put EmailData.SUBJECT (self.msg.getSubject))
      (setv mimeMultipart (self.msg.getContent))
      (when (is-not mimeMultipart None)
        (setv index 0)
        (while (< index (mimeMultipart.getCount))
          (setv content (. (mimeMultipart.getBodyPart index) (getContent)))
          (hashMap.put EmailData.CONTENT content)
          (+= index 1)))
      (return hashMap)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "toHashMap()" e))
        (raise e)))
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.communication.smtp.EmailData [EmailData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document EmailData.NAME (self.toHashMap)))
    (return node))
  (defn toXmlDoc [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.w3c.dom.Document [Document])
    (raise (Exception (. (CommonStrings.getInstance) NOT_IMPLEMENTED)))))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.PrintStream import PrintStream
; from java.util.HashMap import HashMap
; from java.util.Properties import Properties
; from javax.mail.Address import Address
; from javax.mail.Authenticator import Authenticator
; from javax.mail.Message import Message
; from javax.mail.MessagingException import MessagingException
; from javax.mail.Session import Session
; from javax.mail.internet.InternetAddress import InternetAddress
; from javax.mail.internet.InternetHeaders import InternetHeaders
; from javax.mail.internet.MimeBodyPart import MimeBodyPart
; from javax.mail.internet.MimeMessage import MimeMessage
; from javax.mail.internet.MimeMultipart import MimeMultipart
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

