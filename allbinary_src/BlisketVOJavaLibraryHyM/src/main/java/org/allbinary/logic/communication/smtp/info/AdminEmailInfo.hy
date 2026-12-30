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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.communication.smtp.info.BasicEmailInfo [BasicEmailInfo])
(defclass [java_inherited_overloads] AdminEmailInfo [BasicEmailInfo]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ str subject #^ str textBody]
    (__class__._java_defaults self)
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ subject textBody))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.START self commonStrings.CONSTRUCTOR))
    (self.init)
    None)
  (defn init [self]
    (import org.allbinary.business.context.configuration.ContextConfigurationInterface [ContextConfigurationInterface])
    (import org.allbinary.business.user.modules.admin.configuration.AdminConfiguration [AdminConfiguration])
    (import org.allbinary.business.user.modules.admin.configuration.AdminConfigurationInterface [AdminConfigurationInterface])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface [EmailServerConfigurationInterface])
    (setv adminConfigurationInterface (AdminConfiguration))
    (setv contextConfigurationInterface (adminConfigurationInterface.getContextConfigurationInterface))
    (setv emailServerConfigurationInterface (contextConfigurationInterface.getEmailServerConfigurationInterface))
    (self.setEmailServerConfigurationInterface emailServerConfigurationInterface)
    None))

; from org.allbinary.business.context.configuration.ContextConfigurationInterface import ContextConfigurationInterface
; from org.allbinary.business.user.modules.admin.configuration.AdminConfiguration import AdminConfiguration
; from org.allbinary.business.user.modules.admin.configuration.AdminConfigurationInterface import AdminConfigurationInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface import EmailServerConfigurationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

