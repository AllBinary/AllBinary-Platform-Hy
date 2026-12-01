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
; package org.allbinary.business.context
(import __future__ [annotations])
(defclass AbContext []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "propertiesHashMap" (vars self))
      (setv self.propertiesHashMap None))
    (when (not-in "pageContext" (vars self))
      (setv self.pageContext None))
    None)
  (defn __init__ [self propertiesHashMap pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Properties HashMap: " (str propertiesHashMap)) self self.commonStrings.CONSTRUCTOR))
    (setv self.propertiesHashMap propertiesHashMap)
    (setv self.pageContext pageContext)
    None)
  (defn getWeblisketSession [self]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (return (WeblisketSession self.propertiesHashMap self.pageContext)))
  (defn getPageContext [self]
    (return self.pageContext))
  (defn getPropertiesHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.propertiesHashMap)))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface import WeblisketSessionInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

