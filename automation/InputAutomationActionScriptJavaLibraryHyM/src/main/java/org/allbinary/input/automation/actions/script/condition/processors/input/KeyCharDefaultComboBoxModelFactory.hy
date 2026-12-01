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
(defclass KeyCharDefaultComboBoxModelFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (import abbot.tester.KeyStrokeMap [KeyStrokeMap])
    (import org.allbinary.input.KeySingletonFactory [KeySingletonFactory])
    (setv defaultComboBoxModel (DefaultComboBoxModel))
    (setv keyArray (KeySingletonFactory.getArray))
    (for [index (range 0 (len keyArray))]
      (setv nextKey (get keyArray index))
      (setv keyStroke (KeyStroke.getKeyStroke (int nextKey) 0))
      (setv keyChar (KeyStrokeMap.getChar keyStroke))
      (defaultComboBoxModel.addElement (str keyChar)))
    (return defaultComboBoxModel)))

; from javax.swing.DefaultComboBoxModel import DefaultComboBoxModel
; from javax.swing.KeyStroke import KeyStroke
; from abbot.tester.KeyStrokeMap import KeyStrokeMap
; from org.allbinary.input.KeySingletonFactory import KeySingletonFactory

