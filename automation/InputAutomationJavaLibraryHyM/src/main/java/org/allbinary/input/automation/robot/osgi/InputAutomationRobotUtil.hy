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
; package org.allbinary.input.automation.robot.osgi
(import __future__ [annotations])
(defclass InputAutomationRobotUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getChangeEvent [inputRobotInterface]
    (import org.allbinary.input.automation.robot.osgi.InputAutomationRobotInterfaceWrapper [InputAutomationRobotInterfaceWrapper])
    (import org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent [InputAutomationRobotChangeEvent])
    (import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
    (setv inputAutomationRobotInterfaceWrapper (InputAutomationRobotInterfaceWrapper inputRobotInterface))
    (setv inputAutomationRobotChangeEvent (InputAutomationRobotChangeEvent inputAutomationRobotInterfaceWrapper))
    (return inputAutomationRobotChangeEvent)))

; from org.allbinary.input.automation.robot.InputRobotInterface import InputRobotInterface

