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
; package org.allbinary.input.automation.module
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass InputAutomationModuleFactoryFactory []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "hashMap" (vars self))
      (setv self.hashMap None))
    (when (not-in "defaultListModelHelper" (vars self))
      (setv self.defaultListModelHelper None))
    (when (not-in "helpSetListenerInterface" (vars self))
      (setv self.helpSetListenerInterface None))
    None)
  (defn __init__ [self #^ InputAutomationModuleConfigurations inputAutomationModuleConfigurations #^ HelpSetListener helpSetListenerInterface]
    (import org.allbinary.input.automation.module.DefaultListModelHelper [DefaultListModelHelper])
    (import java.util.Collection [Collection])
    (import java.util.Iterator [Iterator])
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations [InputAutomationModuleConfigurations])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (__class__._init_fields self)
    (setv self.helpSetListenerInterface helpSetListenerInterface)
    (setv self.defaultListModelHelper (DefaultListModelHelper))
    (setv self.hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv collection (. (inputAutomationModuleConfigurations.getHashMap) (values)))
    (setv iterator (collection.iterator))
    (setv inputAutomationModuleConfiguration None)
    (while (java_predicate iterator "hasNext")
      (setv inputAutomationModuleConfiguration (iterator.next))
      (self.add inputAutomationModuleConfiguration))
    (self.defaultListModelHelper.initDefaultModelList)
    (self.logUtil.putF (+ "Loaded " (str (self.hashMap.size)) "/" (java_str (. (self.defaultListModelHelper.getListModel) (getSize))) " Input Automation Modules") self "Contructor")
    None)
  (defn add [self #^ InputAutomationModuleConfiguration inputAutomationModuleConfiguration]
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (import org.allbinary.logic.java.help.JavaHelpSetNotifier [JavaHelpSetNotifier])
    (setv inputAutomationModuleInterface (inputAutomationModuleConfiguration.getInputAutomationModuleInterface))
    (self.hashMap.put (inputAutomationModuleConfiguration.getName) inputAutomationModuleInterface)
    (self.defaultListModelHelper.add (inputAutomationModuleConfiguration.getName))
    (setv helpSet (inputAutomationModuleInterface.getHelpSet))
    (when (not (JavaHelpSetNotifier.isNotified helpSet))
      (setv helpSetEvent (HelpSetEvent self helpSet HelpSetEvent.HELPSET_ADDED))
      (self.helpSetListenerInterface.helpSetAdded helpSetEvent))
    None)
  (defn getListModel [self]
    (return (self.defaultListModelHelper.getListModel)))
  (defn getInstance [self #^ str moduleName]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF (+ "Getting Module: " (if (is-not moduleName None) moduleName "null")) self commonStrings.GET_INSTANCE)
    (setv inputAutomationModuleFactoryInterface (self.hashMap.get moduleName))
    (when (is inputAutomationModuleFactoryInterface None)
      (self.logUtil.putF (+ "Module: " (if (is-not moduleName None) moduleName "null") " was null") self commonStrings.GET_INSTANCE))
    (return inputAutomationModuleFactoryInterface)))

; from java.util.Collection import Collection
; from java.util.HashMap import HashMap
; from java.util.Iterator import Iterator
; from javax.help.HelpSet import HelpSet
; from javax.help.event.HelpSetEvent import HelpSetEvent
; from javax.help.event.HelpSetListener import HelpSetListener
; from javax.swing.ListModel import ListModel
; from org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration import InputAutomationModuleConfiguration
; from org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations import InputAutomationModuleConfigurations
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.help.JavaHelpSetNotifier import JavaHelpSetNotifier
; from org.allbinary.string.CommonStrings import CommonStrings

