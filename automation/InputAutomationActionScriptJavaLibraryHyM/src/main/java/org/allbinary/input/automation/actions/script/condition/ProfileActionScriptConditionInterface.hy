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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.actions.script.ProfileActionScriptItemInterface [ProfileActionScriptItemInterface])
(import org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface [ProfileActionScriptNodeInterface])
(import org.allbinary.input.automation.actions.script.condition.CustomTreeNodeInterface [CustomTreeNodeInterface])
; Java interface
(defclass [java_inherited_overloads] ProfileActionScriptConditionInterface [#* (java_bases ProfileActionScriptNodeInterface CustomTreeNodeInterface ProfileActionScriptItemInterface)]
  (defn addProcessor [self profileActionProcessorInterface]
    (import org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface [ProfileActionScriptProcessorInterface])
    (raise (NotImplementedError)))
  (defn removeProcessor [self profileActionProcessorInterface]
    (import org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface [ProfileActionScriptProcessorInterface])
    (raise (NotImplementedError)))
  (defn shouldProcess [self frame]
    (raise (NotImplementedError))))

; from org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface import ProfileActionScriptProcessorInterface

