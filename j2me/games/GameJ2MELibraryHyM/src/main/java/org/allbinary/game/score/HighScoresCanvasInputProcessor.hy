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
; package org.allbinary.game.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
(defclass [java_inherited_overloads] HighScoresCanvasInputProcessor [PlayerGameInput]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "highScoresCanvas" None))
    None)
  (defn _init_fields [self]
    (when (not-in "highScoresCanvas" (vars self))
      (setv self.highScoresCanvas None))
    None)
  (defn __init__ [self highScoresCanvas]
    (__class__._java_defaults self)
    (import org.allbinary.game.score.displayable.HighScoresCanvas [HighScoresCanvas])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__ (BasicArrayListD) (BasicArrayListD) (- 1)))
    (__class__._init_fields self)
    (setv self.highScoresCanvas highScoresCanvas)
    None)
  (defn open [self]
    None)
  (defn close [self]
    None)
  (defn onPressGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onPressGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onPressGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (java_super_call (super) "onPressGameKeyEvent" gameKeyEvent)
    (self.update)
    None)
  (defn onDownGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onDownGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onDownGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (java_super_call (super) "onDownGameKeyEvent" gameKeyEvent)
    (self.update)
    None)
  (defn onUpGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onUpGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onUpGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (java_super_call (super) "onUpGameKeyEvent" gameKeyEvent)
    (self.update)
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getHighScoresCanvas [self]
    (import org.allbinary.game.score.displayable.HighScoresCanvas [HighScoresCanvas])
    (return self.highScoresCanvas)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.score.displayable.HighScoresCanvas import HighScoresCanvas
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

