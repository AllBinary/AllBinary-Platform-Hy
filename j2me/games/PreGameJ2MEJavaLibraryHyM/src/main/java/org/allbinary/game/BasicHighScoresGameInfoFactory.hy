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
(defclass BasicHighScoresGameInfoFactory []
  (setv #^ BasicHighScoresGameInfoFactory SINGLETON None)
  (defn _init_fields [self]
    (setv self.MULTI_PLAYER_SERVER (GameInfo (. (GameTypeFactory.getInstance) MULTI_PLAYER) GameMode.SERVER (. (PlayerTypesFactory.getInstance) PLAYER_TYPE_ONE) 0 0))
    (setv self.SINGLE_PLAYER_SERVER (GameInfo (. (GameTypeFactory.getInstance) SINGLE_PLAYER) GameMode.SERVER (. (PlayerTypesFactory.getInstance) PLAYER_TYPE_ONE) 0 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BasicHighScoresGameInfoFactory.SINGLETON)))

(import org.allbinary.game.GameInfo [GameInfo])
(import org.allbinary.game.GameTypeFactory [GameTypeFactory])
(import org.allbinary.game.GameMode [GameMode])
(import org.allbinary.game.PlayerTypesFactory [PlayerTypesFactory])
(defn _BasicHighScoresGameInfoFactory_SINGLETON []
  (return (BasicHighScoresGameInfoFactory)))

(lazy_static BasicHighScoresGameInfoFactory "SINGLETON" _BasicHighScoresGameInfoFactory_SINGLETON)

