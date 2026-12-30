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
; package org.allbinary.input.automation.actions.script.condition.processors.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ProfileActionScriptInputFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [#^ Node node]
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput [MouseActionScriptInput])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput [KeyboardActionScriptInput])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (setv profileActionScriptInputInterface None)
    (cond
      (is-not (DomSearchHelper.getNodeNoThrow KeyboardActionScriptInputData.NAME (node.getChildNodes)) None)
        (setv profileActionScriptInputInterface (KeyboardActionScriptInput node))
      (is-not (DomSearchHelper.getNodeNoThrow MouseActionScriptInputData.NAME (node.getChildNodes)) None)
        (setv profileActionScriptInputInterface (MouseActionScriptInput node))
      True
        (raise (Exception "No Such ActionScript Input")))
    (return profileActionScriptInputInterface)))

; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.w3c.dom.Node import Node

