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
(defclass KeyNameDefaultComboBoxModelFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.input.KeySingletonFactory [KeySingletonFactory])
    (setv defaultComboBoxModel (DefaultComboBoxModel))
    (setv keyArray (KeySingletonFactory.getArray))
    (for [index (range 0 (len keyArray))]
      (setv keyAsString (KeyEvent.getKeyText (get keyArray index)))
      (defaultComboBoxModel.addElement keyAsString))
    (return defaultComboBoxModel)))

; from java.awt.event.KeyEvent import KeyEvent
; from javax.swing.DefaultComboBoxModel import DefaultComboBoxModel
; from org.allbinary.input.KeySingletonFactory import KeySingletonFactory

