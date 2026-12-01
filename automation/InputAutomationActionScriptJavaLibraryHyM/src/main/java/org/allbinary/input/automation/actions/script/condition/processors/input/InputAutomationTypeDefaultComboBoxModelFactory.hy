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
(defclass InputAutomationTypeDefaultComboBoxModelFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (import java.util.Set [Set])
    (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
    (setv defaultComboBoxModel (DefaultComboBoxModel))
    (setv set (. (InputRobotFactory.getInstance) (get) (keySet)))
    (setv nameArray (set.toArray))
    (setv size (len nameArray))
    (for [index (range 0 size)]
      (defaultComboBoxModel.addElement (get nameArray index)))
    (return defaultComboBoxModel)))

; from java.util.Set import Set
; from javax.swing.DefaultComboBoxModel import DefaultComboBoxModel
; from org.allbinary.input.automation.robot.InputRobotFactory import InputRobotFactory

