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
(defclass BasicProfileActionScriptOutputNode []
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn _constructor1 [self node]
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData [GenericProfileActionScriptOutputData])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (setv actionNode (DomSearchHelper.getNode GenericProfileActionScriptOutputData.NAME (node.getChildNodes)))
    None)
  (defn _constructor0 [self]
    None)
  (defn toXmlNode [self document]
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData [GenericProfileActionScriptOutputData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement GenericProfileActionScriptOutputData.NAME))
    (return node)))

; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

