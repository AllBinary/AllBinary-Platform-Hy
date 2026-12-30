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
; package org.allbinary.input.automation.actions.script.condition.processors
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.actions.script.ProfileActionScriptItem [ProfileActionScriptItem])
(import org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface [ProfileActionScriptProcessorInterface])
(defclass [java_inherited_overloads] BasicProfileActionScriptProcessor [#* (java_bases ProfileActionScriptItem ProfileActionScriptProcessorInterface)]
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor2 [self #^ str label #^ Node node]
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__ label node))
    None)
  (defn _constructor1 [self #^ str label]
    (. (super) (__init__ label))
    None)
  (defn actionPerformed [self #^ ActionEvent actionEvent]
    (import org.allbinary.input.automation.actions.script.JTreeInterfaceFactory [JTreeInterfaceFactory])
    (import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface [ProfileActionScriptConditionInterface])
    (java_super_call (super) "actionPerformed" actionEvent)
    (when (= (java_compare_to (actionEvent.getActionCommand) self.DELETE) 0)
      (when (isinstance (self.getParent) ProfileActionScriptConditionInterface)
        (setv profileActionScriptConditionInterface (self.getParent))
        (profileActionScriptConditionInterface.removeProcessor self)
        (. (JTreeInterfaceFactory.getInstance) (getJTreeInterface) (updateJTree))))
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.input.automation.actions.script.condition.processors.GenericProfileActionScriptProcessorData [GenericProfileActionScriptProcessorData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement GenericProfileActionScriptProcessorData.NAME))
    (return node)))

; from java.awt.event.ActionEvent import ActionEvent
; from org.allbinary.input.automation.actions.script.JTreeInterfaceFactory import JTreeInterfaceFactory
; from org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface import ProfileActionScriptConditionInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

