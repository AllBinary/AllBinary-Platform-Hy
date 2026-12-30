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
; package org.allbinary.input.automation.module.osgi
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.osgi.OSGIServiceVisitorInterface [OSGIServiceVisitorInterface])
(defclass InputAutomationModuleOSGIServiceVisitor [OSGIServiceVisitorInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn visit_j1_1 [self #^ object anyType]
    (import org.allbinary.osgi.OSGIServiceInterface [OSGIServiceInterface])
    (return ((if (= (. (type self) __name__) "InputAutomationModuleOSGIServiceVisitor") (getattr self "visit_j1_2" self.visit) self.visit) anyType)))
  (defn visit_j1_2 [self #^ OSGIServiceInterface osgiServiceInterface]
    (import bundle.input.automation.module.InputAutomationModuleService [InputAutomationModuleService])
    (import org.allbinary.input.automation.InputAutomationJFrame [InputAutomationJFrame])
    (import org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil [InputAutomationConfigurationUtil])
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (import org.allbinary.osgi.OSGIServiceInterface [OSGIServiceInterface])
    (try
      (setv inputAutomationModuleService osgiServiceInterface)
      (setv inputAutomationModuleInterfaceArray (inputAutomationModuleService.getInputAutomationModuleInterfaceArray))
      (for [index (range 0 (len inputAutomationModuleInterfaceArray))]
        (. (InputAutomationJFrame.getInstance) (onAdd (InputAutomationConfigurationUtil.getChangeEvent (get inputAutomationModuleInterfaceArray index)))))
      (return True)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "visit" e)
        (return False)))
    None)
  (defn visit [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "OSGIServiceInterface")))))
      (return ((. (get __class__.__dict__ "visit_j1_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "visit_j1_1") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "visit_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (visit #* args)))))

; from bundle.input.automation.module.InputAutomationModuleService import InputAutomationModuleService
; from org.allbinary.input.automation.InputAutomationJFrame import InputAutomationJFrame
; from org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil import InputAutomationConfigurationUtil
; from org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface import InputAutomationModuleFactoryInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.osgi.OSGIServiceInterface import OSGIServiceInterface
; from org.allbinary.string.CommonStrings import CommonStrings

