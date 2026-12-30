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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.canvas.Processor [Processor])
(defclass [java_inherited_overloads] EndGameProcessor [Processor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gameStateFactory" None))
    (. (vars self) (setdefault "gameCanvas" None))
    (. (vars self) (setdefault "WAIT" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.state.GameStateFactory [GameStateFactory])
    (setv self.gameStateFactory (GameStateFactory.getInstance))
    (when (not-in "gameCanvas" (vars self))
      (setv self.gameCanvas None))
    (setv self.WAIT 5000)
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas gameCanvas]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.gameCanvas gameCanvas)
    None)
  (defn process [self]
    (import org.allbinary.game.score.HighScores [HighScores])
    (import org.allbinary.game.score.HighScoresHelperBase [HighScoresHelperBase])
    (import org.allbinary.game.score.NullHighScoresSingletonFactory [NullHighScoresSingletonFactory])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (when (java_predicate self.gameCanvas "isHighScoreSubmitted")
      (when (. (self.gameCanvas.getGameStateTimeHelper) (isElapsedTNT self.WAIT))
        (cond
          (is (self.gameCanvas.getGameState) self.gameStateFactory.SHOW_END_RESULT_GAME_STATE)
            (do
              (setv highScoresBase self.gameCanvas.highScoresHelper)
              (setv highScores (highScoresBase.getSelectedHighScores))
              (when (is-not highScores (NullHighScoresSingletonFactory.getInstance))
                (highScoresBase.selectHighScores)
                (. (self.gameCanvas.getRealHighScoresPaintable) (setHighScores highScores))
                (self.gameCanvas.setGameState self.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE)
                (self.gameCanvas.setHighScoresPaintable (self.gameCanvas.getRealHighScoresPaintable))))
          (is (self.gameCanvas.getGameState) self.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE)
            (do
              (self.gameCanvas.setGameState self.gameStateFactory.SHOW_END_RESULT_GAME_STATE)
              (self.gameCanvas.setHighScoresPaintable (NullPaintable.getInstance))))))
    None))

; from org.allbinary.game.score.HighScores import HighScores
; from org.allbinary.game.score.HighScoresHelperBase import HighScoresHelperBase
; from org.allbinary.game.score.NullHighScoresSingletonFactory import NullHighScoresSingletonFactory
; from org.allbinary.game.state.GameStateFactory import GameStateFactory
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable

