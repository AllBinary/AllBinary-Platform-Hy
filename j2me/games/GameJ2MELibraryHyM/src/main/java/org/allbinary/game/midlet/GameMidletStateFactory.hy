; Generated Code Do Not Modify
; package org.allbinary.game.midlet
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameMidletStateFactory []
  (setv #^ GameMidletStateFactory INSTANCE None)
  (defn _init_fields [self]
    (import org.allbinary.game.state.GameStateFactory [GameStateFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.currentGameState (. (GameStateFactory.getInstance) NO_GAME_STATE))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameMidletStateFactory.INSTANCE))
  (defn getCurrentGameState [self]
    (import org.allbinary.game.state.GameState [GameState])
    (return self.currentGameState))
  (defn setCurrentGameState [self #^ GameState currentGameState]
    (import org.allbinary.game.state.GameState [GameState])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) CURRENT)) (append " GameState: ") (append (. (StringUtil.getInstance) (toString currentGameState))))) self "setCurrentGameState")
    (setv self.currentGameState currentGameState)
    None))

; from org.allbinary.game.state.GameState import GameState
; from org.allbinary.game.state.GameStateFactory import GameStateFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels
(defn _GameMidletStateFactory_INSTANCE []
  (return (GameMidletStateFactory)))

(lazy_static GameMidletStateFactory "INSTANCE" _GameMidletStateFactory_INSTANCE)

