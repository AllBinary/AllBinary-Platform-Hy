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
(defclass EndGameInfo []
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.NORMAL_GAME_OVER "Game Over")
    (setv self.NORMAL_GAME_OVER_WIN "You Won")
    (setv self.gameOverStr (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.winStr self.gameOverStr)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn update [self gameInfo myCanvas]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (self.setGameOverStr self.NORMAL_GAME_OVER)
    (self.setWinStr self.NORMAL_GAME_OVER_WIN)
    None)
  (defn getGameOverStr [self]
    (return self.gameOverStr))
  (defn setGameOverStr [self gameOverStr]
    (setv self.gameOverStr gameOverStr)
    None)
  (defn getWinStr [self]
    (return self.winStr))
  (defn setWinStr [self winStr]
    (setv self.winStr winStr)
    None))

; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.logic.string.StringUtil import StringUtil

