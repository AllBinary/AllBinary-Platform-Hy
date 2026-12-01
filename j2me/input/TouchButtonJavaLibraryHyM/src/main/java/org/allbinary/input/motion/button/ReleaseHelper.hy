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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(defclass ReleaseHelper []
  (defn _init_fields [self]
    (when (not-in "touchButtonRecognizer" (vars self))
      (setv self.touchButtonRecognizer None))
    None)
  (defn __init__ [self touchButtonRecognizer]
    (__class__._init_fields self)
    (setv self.touchButtonRecognizer touchButtonRecognizer)
    None)
  (defn release [self touchButtonInput deviceId]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (setv nextTouchButtonInput None)
    (setv gameKeyEvent None)
    (for [index (range (- (self.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size) 1) (- 0 1) (- 1))]
      (setv nextTouchButtonInput (self.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get index))
      (setv gameKeyEvent (nextTouchButtonInput.getGameKeyEvent))
      (self.touchButtonRecognizer.upGameKeyEventHandler.fireEvent gameKeyEvent)
      (. (self.touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice deviceId) (fireEvent gameKeyEvent))
      (self.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt index))
    None))

; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent

