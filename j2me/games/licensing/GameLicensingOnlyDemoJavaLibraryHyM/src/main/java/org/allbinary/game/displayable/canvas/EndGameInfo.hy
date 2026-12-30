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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass EndGameInfo []
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.NORMAL_GAME_OVER_WIN "You Won")
    (setv self.TEASER_DEMO_GAME_END_LAST_LEVEL "End of Demo.")
    (setv self.TEASER_DEMO_GAME_END "Demo Game Over.")
    (setv self.gameOverStr (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.winStr self.gameOverStr)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn update [self #^ GameInfo gameInfo #^ MyCanvas myCanvas]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (if (java_predicate gameInfo "isLastLevel")
      (do
        (self.setWinStr self.TEASER_DEMO_GAME_END_LAST_LEVEL)
        (self.setGameOverStr self.TEASER_DEMO_GAME_END_LAST_LEVEL))
      (do
        (self.setWinStr self.NORMAL_GAME_OVER_WIN)
        (self.setGameOverStr self.TEASER_DEMO_GAME_END)))
    None)
  (defn getGameOverStr [self]
    (return self.gameOverStr))
  (defn setGameOverStr [self #^ str gameOverStr]
    (setv self.gameOverStr gameOverStr)
    None)
  (defn getWinStr [self]
    (return self.winStr))
  (defn setWinStr [self #^ str winStr]
    (setv self.winStr winStr)
    None))

; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.logic.string.StringUtil import StringUtil

