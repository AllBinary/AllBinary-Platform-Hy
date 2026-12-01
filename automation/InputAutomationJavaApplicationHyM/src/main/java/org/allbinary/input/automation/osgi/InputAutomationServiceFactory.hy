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
; package org.allbinary.input.automation.osgi
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.osgi.framework.ServiceFactory [ServiceFactory])
(defclass InputAutomationServiceFactory [ServiceFactory]
  (setv #^ InputAutomationServiceFactory inputAutomationServiceFactory None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return InputAutomationServiceFactory.inputAutomationServiceFactory))
  (defn getService [self bundle registration]
    (import org.osgi.framework.Bundle [Bundle])
    (import org.osgi.framework.ServiceRegistration [ServiceRegistration])
    (import org.allbinary.input.automation.InputAutomationJFrame [InputAutomationJFrame])
    (self.logUtil.putF self.commonStrings.START self "getService")
    (return (InputAutomationJFrame.getInstance)))
  (defn ungetService [self bundle registration service]
    (import org.osgi.framework.Bundle [Bundle])
    (import org.osgi.framework.ServiceRegistration [ServiceRegistration])
    None))

; from org.osgi.framework.Bundle import Bundle
; from org.osgi.framework.ServiceRegistration import ServiceRegistration
; from org.allbinary.input.automation.InputAutomationJFrame import InputAutomationJFrame
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _InputAutomationServiceFactory_inputAutomationServiceFactory []
  (return (InputAutomationServiceFactory)))

(lazy_static InputAutomationServiceFactory "inputAutomationServiceFactory" _InputAutomationServiceFactory_inputAutomationServiceFactory)

