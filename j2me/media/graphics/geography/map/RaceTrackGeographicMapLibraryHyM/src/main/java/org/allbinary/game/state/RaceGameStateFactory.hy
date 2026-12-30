; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(defclass RaceGameStateFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (setv self.START_GAME_STATE (. (GameStateFactory.getInstance) (createGameState "START_GAME_STATE")))
    (setv self.YELLOW_LIGHT_GAME_STATE (. (GameStateFactory.getInstance) (createGameState "YELLOW_LIGHT_GAME_STATE")))
    (setv self.RED_LIGHT_GAME_STATE (. (GameStateFactory.getInstance) (createGameState "RED_LIGHT_GAME_STATE")))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is RaceGameStateFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv RaceGameStateFactory.instance (RaceGameStateFactory)))
    (return RaceGameStateFactory.instance)))

; from org.allbinary.logic.NullUtil import NullUtil
(import org.allbinary.game.state.GameStateFactory [GameStateFactory])
(defn _RaceGameStateFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static RaceGameStateFactory "instance" _RaceGameStateFactory_instance)

