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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.input.ScrollMapGameInputProcessor [ScrollMapGameInputProcessor])
(defclass [java_inherited_overloads] ScrollMapRightGameInputProcessor [ScrollMapGameInputProcessor]
  (defn __init__ [self scrollMapPlayerGameInput]
    (. (super) (__init__ scrollMapPlayerGameInput))
    None)
  (defn processEvent [self allbinaryLayerManager gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (self.scrollMapPlayerGameInput.right)
    None))

; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

