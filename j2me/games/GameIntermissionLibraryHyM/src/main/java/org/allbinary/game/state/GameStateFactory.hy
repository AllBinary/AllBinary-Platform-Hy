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
; package org.allbinary.game.state
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameStateFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (setv self.index 0)
    (setv self.NO_GAME_STATE (self.createGameState "NO_GAME_STATE"))
    (setv self.PLAYING_GAME_STATE (self.createGameState "PLAYING_GAME_STATE"))
    (setv self.SHOW_END_RESULT_GAME_STATE (self.createGameState "SHOW_END_RESULT_GAME_STATE"))
    (setv self.SHOW_HIGH_SCORE_GAME_STATE (self.createGameState "SHOW_HIGH_SCORE_GAME_STATE"))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is GameStateFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GameStateFactory.instance (GameStateFactory)))
    (return GameStateFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn createGameState [self #^ str name]
    (import org.allbinary.game.state.GameState [GameState])
    (return (GameState name (or (setattr self "index" (if (< (setx _jo0 self.index) 1073741823) (+ _jo0 1) (if (!= _jo0 2147483647) (+ _jo0 1) (- 2147483648)))) _jo0)))))

; from org.allbinary.logic.NullUtil import NullUtil
(defn _GameStateFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GameStateFactory "instance" _GameStateFactory_instance)

