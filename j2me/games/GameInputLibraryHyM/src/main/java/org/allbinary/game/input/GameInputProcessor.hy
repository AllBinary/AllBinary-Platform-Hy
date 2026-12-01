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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameInputProcessor []
  (setv #^ GameInputProcessor instance None)
  (defn [staticmethod] getInstance []
    (return GameInputProcessor.instance))
  (defn __init__ [self]
    None)
  (defn processEvent [self allbinaryLayerManager gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn processReleasedEvent [self allbinaryLayerManager gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn processAnalog [self allbinaryLayerManager gameKeyEvent analogValue]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn process [self allbinaryLayerManager keyAsInteger]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn processReleased [self allbinaryLayerManager keyAsInteger]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None))

; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
(defn _GameInputProcessor_instance []
  (return (GameInputProcessor)))

(lazy_static GameInputProcessor "instance" _GameInputProcessor_instance)

