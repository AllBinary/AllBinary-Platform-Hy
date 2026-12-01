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
; Java interface
(import __future__ [annotations])
(defclass HighScoresFactoryInterface []
  (defn fetchHighScores [self gameInfo highScoresResultsListener]
    (import org.allbinary.game.GameInfo [GameInfo])
    (raise (NotImplementedError)))
  (defn fetchHighScoresPreload [self gameInfo highScoresResultsListener preload]
    (import org.allbinary.game.GameInfo [GameInfo])
    (raise (NotImplementedError)))
  (defn createHighScoresHelper [self]
    (raise (NotImplementedError))))

; from org.allbinary.game.GameInfo import GameInfo

