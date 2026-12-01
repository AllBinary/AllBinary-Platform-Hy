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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.canvas.Processor [Processor])
(defclass [java_inherited_overloads] EndLevelIntermissionProcessor [Processor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gameCanvas" None))
    None)
  (defn _init_fields [self]
    (when (not-in "gameCanvas" (vars self))
      (setv self.gameCanvas None))
    None)
  (defn __init__ [self gameCanvas]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.gameCanvas gameCanvas)
    None)
  (defn process [self]
    (self.gameCanvas.processEndLevelIntermissionGameState)
    None))


