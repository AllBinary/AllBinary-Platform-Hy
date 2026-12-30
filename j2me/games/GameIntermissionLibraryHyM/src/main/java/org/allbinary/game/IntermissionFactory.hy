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
; package org.allbinary.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass IntermissionFactory []
  (setv #^ IntermissionFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.state.GameStateFactory [GameStateFactory])
    (setv self.START_LEVEL_INTERMISSION_GAME_STATE (. (GameStateFactory.getInstance) (createGameState "START_LEVEL_INTERMISSION_GAME_STATE")))
    (setv self.WAIT_LEVEL_INTERMISSION_GAME_STATE (. (GameStateFactory.getInstance) (createGameState "WAIT_LEVEL_INTERMISSION_GAME_STATE")))
    (setv self.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE (. (GameStateFactory.getInstance) (createGameState "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE")))
    (setv self.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE (. (GameStateFactory.getInstance) (createGameState "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return IntermissionFactory.instance)))

; from org.allbinary.game.state.GameState import GameState
; from org.allbinary.game.state.GameStateFactory import GameStateFactory
(defn _IntermissionFactory_instance []
  (return (IntermissionFactory)))

(lazy_static IntermissionFactory "instance" _IntermissionFactory_instance)

