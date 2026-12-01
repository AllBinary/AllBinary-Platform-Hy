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
(import org.allbinary.game.score.HighScoresFactoryInterface [HighScoresFactoryInterface])
(defclass HighScoresBase [HighScoresFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn fetchHighScores [self gameInfo highScoresResultsListener]
    (import org.allbinary.game.GameInfo [GameInfo])
    (raise (RuntimeError)))
  (defn fetchHighScoresPreload [self gameInfo highScoresResultsListener preload]
    (import org.allbinary.game.GameInfo [GameInfo])
    (raise (RuntimeError)))
  (defn createHighScoresHelper [self]
    (raise (RuntimeError))))

; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.string.CommonStrings import CommonStrings

