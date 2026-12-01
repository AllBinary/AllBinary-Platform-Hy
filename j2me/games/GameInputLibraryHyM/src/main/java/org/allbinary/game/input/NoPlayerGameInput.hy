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
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
(defclass [java_inherited_overloads] NoPlayerGameInput [PlayerGameInput]
  (setv #^ NoPlayerGameInput SINGLETON None)
  (setv _lock (threading.RLock))
  (defn [staticmethod] getInstance []
    (return NoPlayerGameInput.SINGLETON))
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__ (BasicArrayListD) (BasicArrayListD) (- 1)))
    None)
  (defn onDownGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onDownGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onDownGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    None)
  (defn onUpGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onUpGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onUpGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    None))

; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _NoPlayerGameInput_SINGLETON []
  (return (NoPlayerGameInput)))

(lazy_static NoPlayerGameInput "SINGLETON" _NoPlayerGameInput_SINGLETON)

