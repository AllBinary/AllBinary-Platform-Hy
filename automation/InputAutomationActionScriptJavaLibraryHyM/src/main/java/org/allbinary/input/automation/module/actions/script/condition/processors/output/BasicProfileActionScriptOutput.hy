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
; package org.allbinary.input.automation.module.actions.script.condition.processors.output
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor [BasicProfileActionScriptProcessor])
(import org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputInterface [ProfileActionScriptOutputInterface])
(defclass [java_inherited_overloads] BasicProfileActionScriptOutput [#* (java_bases BasicProfileActionScriptProcessor ProfileActionScriptOutputInterface)]
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor2 [self label node]
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__ label node))
    None)
  (defn _constructor1 [self label]
    (. (super) (__init__ label))
    None)
  (defn toXmlNode [self document]
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData [GenericProfileActionScriptOutputData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement GenericProfileActionScriptOutputData.NAME))
    (return node)))

; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

