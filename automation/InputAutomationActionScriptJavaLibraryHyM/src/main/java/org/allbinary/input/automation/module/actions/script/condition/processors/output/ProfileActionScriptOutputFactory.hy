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
(defclass ProfileActionScriptOutputFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [node]
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput [ImageActionScriptOutput])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (setv profileActionScriptOutputInterface None)
    (if (is-not (DomSearchHelper.getNodeNoThrow ImageActionScriptOutputData.NAME (node.getChildNodes)) None)
      (setv profileActionScriptOutputInterface (ImageActionScriptOutput node))
      (raise (Exception "No Such ActionScript Output")))
    (return profileActionScriptOutputInterface)))

; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.w3c.dom.Node import Node

