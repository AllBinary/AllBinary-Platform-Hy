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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
(defclass [java_inherited_overloads] AbstractInputAutomationFactory [InputAutomationModuleFactoryInterface]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "jPanel" None))
    (. (vars self) (setdefault "helpSet" None))
    None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "jPanel" (vars self))
      (setv self.jPanel None))
    (when (not-in "helpSet" (vars self))
      (setv self.helpSet None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 3)
        (__class__._constructor3 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args))
    None)
  (defn _constructor3 [self #^ str name #^ JPanel jPanel #^ HelpSet helpSet]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.jPanel jPanel)
    (setv self.helpSet helpSet)
    None)
  (defn _constructor2 [self #^ str name #^ JPanel jPanel]
    (__class__._java_defaults self)
    (import java.net.URL [URL])
    (import org.allbinary.logic.java.help.JavaHelpUtil [JavaHelpUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.jPanel jPanel)
    (setv url (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type self) "/help/Help.hs" False)))
    (setv self.helpSet (. (JavaHelpUtil.getInstance) (getHelpSet url)))
    None)
  (defn getName [self]
    (return self.name))
  (defn getConfigurationJPanel [self]
    (return self.jPanel))
  (defn getHelpSet [self]
    (return self.helpSet)))

; from java.net.URL import URL
; from javax.help.HelpSet import HelpSet
; from javax.swing.JPanel import JPanel
; from org.allbinary.logic.java.help.JavaHelpUtil import JavaHelpUtil

