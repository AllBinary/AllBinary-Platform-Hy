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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import admin.taghelpers.TagHelper [TagHelper])
(defclass [java_inherited_overloads] BasicTextEmailHelper [TagHelper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "hashMap" None))
    (. (vars self) (setdefault "pageContext" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "hashMap" (vars self))
      (setv self.hashMap None))
    (when (not-in "pageContext" (vars self))
      (setv self.pageContext None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.pageContext pageContext)
    (setv self.hashMap hashMap)
    None)
  (defn send [self]
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler [UserEmailEventHandler])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons [AdminUserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.info.AdminEmailInfo [AdminEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.BasicEmailInfo [BasicEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (setv adminEmailSubject (self.hashMap.get "Subject"))
    (setv adminEmailTextBody (self.hashMap.get "Body"))
    (setv adminBasicEmailInfo (AdminEmailInfo adminEmailSubject adminEmailTextBody))
    (setv adminEmailInfo (EmailInfo adminBasicEmailInfo))
    (setv adminUserEmailEventHandler (. (AdminUserEmailEventHandlerSingletons.getInstance) (getInstance self.abeClientInformation UserEmailEventNameData.INSTALLER)))
    (adminUserEmailEventHandler.receiveEmailInfo UserEmailEventNameData.INSTALLER adminEmailInfo)
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler import UserEmailEventHandler
; from org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons import AdminUserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.info.AdminEmailInfo import AdminEmailInfo
; from org.allbinary.logic.communication.smtp.info.BasicEmailInfo import BasicEmailInfo
; from org.allbinary.logic.communication.smtp.info.EmailInfo import EmailInfo
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory

