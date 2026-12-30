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
; package org.allbinary.logic.communication.smtp.event.handler.factory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass UserEmailEventHandlerSingletons []
  (setv #^ UserEmailEventHandlerSingletons instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.userEmailEventHandlerHashMap (. (StdUtil.getInstance) (createHashMap)))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return UserEmailEventHandlerSingletons.instance))
  (defn __init__ [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR))
    None)
  (defn getInstance_j3 [self #^ AbeClientInformationInterface abeClientInformation #^ UserEmailEventNameData userEmailEventNameData #^ UserInterface userInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil [EmailEventHandlerUtil])
    (import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler [UserEmailEventHandler])
    (import org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule [LogUserEmailEventListenerModule])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.GET_INSTANCE))
    (setv userEmailEventHandler (self.userEmailEventHandlerHashMap.get userEmailEventNameData))
    (if (is userEmailEventHandler None)
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
          (self.logUtil.putF "Creating New Named UserEmailEventHandler" self self.commonStrings.GET_INSTANCE))
        (setv newUserEmailEventHandler (UserEmailEventHandler))
        (setv vector (EmailEventHandlerUtil.getUserEmailEventListenerVector abeClientInformation userEmailEventNameData userInterface))
        ((if (= (. (type newUserEmailEventHandler) __name__) "UserEmailEventHandler") (getattr newUserEmailEventHandler "addListener_j1_1" newUserEmailEventHandler.addListener) newUserEmailEventHandler.addListener) vector)
        ((if (= (. (type newUserEmailEventHandler) __name__) "UserEmailEventHandler") (getattr newUserEmailEventHandler "addListener_j1_2" newUserEmailEventHandler.addListener) newUserEmailEventHandler.addListener) (LogUserEmailEventListenerModule))
        (self.userEmailEventHandlerHashMap.put userEmailEventNameData newUserEmailEventHandler)
        (return newUserEmailEventHandler))
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
          (self.logUtil.putF "Returning existing UserEmailEventHandler" self self.commonStrings.GET_INSTANCE))
        (return userEmailEventHandler)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil import EmailEventHandlerUtil
; from org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler import UserEmailEventHandler
; from org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule import LogUserEmailEventListenerModule
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _UserEmailEventHandlerSingletons_instance []
  (return (UserEmailEventHandlerSingletons)))

(lazy_static UserEmailEventHandlerSingletons "instance" _UserEmailEventHandlerSingletons_instance)

