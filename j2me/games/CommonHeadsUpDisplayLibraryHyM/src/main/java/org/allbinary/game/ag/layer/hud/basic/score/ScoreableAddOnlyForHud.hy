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
; package org.allbinary.game.ag.layer.hud.basic.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.score.Scoreable [Scoreable])
(defclass [java_inherited_overloads] ScoreableAddOnlyForHud [Scoreable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "scoreHudWidget" None))
    None)
  (defn _init_fields [self]
    (when (not-in "scoreHudWidget" (vars self))
      (setv self.scoreHudWidget None))
    None)
  (defn __init__ [self scoreVectorGraphic]
    (__class__._java_defaults self)
    (. (super) (__init__ 0))
    (__class__._init_fields self)
    (setv self.scoreHudWidget scoreVectorGraphic)
    (. (self.getScoreHudWidget) (set 0))
    None)
  (defn removePoints [self points]
    None)
  (defn addPoints [self points]
    (java_super_call (super) "addPoints" points)
    (. (self.getScoreHudWidget) (add points))
    None)
  (defn getScoreHudWidget [self]
    (return self.scoreHudWidget)))


