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
; package org.allbinary.input.automation.module.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.input.automation.module.InputAutomationActionInterface [InputAutomationActionInterface])
; Java interface
(defclass [java_inherited_overloads] BasicGameInputAutomationActionInterface [InputAutomationActionInterface]
  (defn attack [self rectangle]
    (raise (NotImplementedError)))
  (defn target [self rectangle]
    (raise (NotImplementedError))))

; from java.awt.Rectangle import Rectangle

