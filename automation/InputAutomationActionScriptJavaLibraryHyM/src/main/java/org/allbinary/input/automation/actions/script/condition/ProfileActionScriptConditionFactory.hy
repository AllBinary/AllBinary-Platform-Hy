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
; package org.allbinary.input.automation.actions.script.condition
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ProfileActionScriptConditionFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [#^ Node node]
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionData [TimeIntervalActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionData [AlwaysActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition [AlwaysActionScriptCondition])
    (import org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition [TimeIntervalActionScriptCondition])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition [ColorAtActionScriptCondition])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (setv profileActionScriptConditionInterface None)
    (cond
      (is-not (DomSearchHelper.getNodeNoThrow ColorAtActionScriptConditionData.NAME (node.getChildNodes)) None)
        (setv profileActionScriptConditionInterface (ColorAtActionScriptCondition node))
      (is-not (DomSearchHelper.getNodeNoThrow TimeIntervalActionScriptConditionData.NAME (node.getChildNodes)) None)
        (setv profileActionScriptConditionInterface (TimeIntervalActionScriptCondition node))
      (is-not (DomSearchHelper.getNodeNoThrow AlwaysActionScriptConditionData.NAME (node.getChildNodes)) None)
        (setv profileActionScriptConditionInterface (AlwaysActionScriptCondition node)))
    (return profileActionScriptConditionInterface)))

; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.w3c.dom.Node import Node

