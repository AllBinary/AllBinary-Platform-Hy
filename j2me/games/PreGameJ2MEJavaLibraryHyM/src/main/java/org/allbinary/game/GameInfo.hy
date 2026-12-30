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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameInfo []
  (setv #^ GameInfo NONE None)
  (setv #^ str LEVEL_NAME "LEVEL")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.gameInfoData (GameInfoData.getInstance))
    (when (not-in "gameType" (vars self))
      (setv self.gameType None))
    (when (not-in "gameMode" (vars self))
      (setv self.gameMode None))
    (when (not-in "playerType" (vars self))
      (setv self.playerType None))
    (when (not-in "highestLevel" (vars self))
      (setv self.highestLevel 0))
    (when (not-in "currentLevel" (vars self))
      (setv self.currentLevel 0))
    (setv self.NEW_LEVEL "New Level: ")
    (setv self.SET_CURRENT_LEVEL "setCurrentLevel")
    (setv self.NEXT_GAME_LEVEL "nextGameLevel")
    None)
  (defn __init__ [self #^ GameType gameType #^ GameMode gameMode #^ PlayerType playerType #^ int highestLevel #^ int currentLevel]
    (__class__._init_fields self)
    (setv self.gameType gameType)
    (setv self.gameMode gameMode)
    (self.setHighestLevel highestLevel)
    (setv self.currentLevel currentLevel)
    (setv self.playerType playerType)
    None)
  (defn getGameType [self]
    (return self.gameType))
  (defn getGameMode [self]
    (return self.gameMode))
  (defn getPlayerType [self]
    (return self.playerType))
  (defn getHighestLevel [self]
    (return self.highestLevel))
  (defn setHighestLevel [self #^ int highestLevel]
    (setv self.highestLevel highestLevel)
    None)
  (defn getCurrentLevel [self]
    (return self.currentLevel))
  (defn setCurrentLevel [self #^ int currentLevel]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv self.currentLevel currentLevel)
    (self.logUtil.putF (str (. (StringMaker) (append self.NEW_LEVEL) (appendint (self.getCurrentLevel)))) self self.SET_CURRENT_LEVEL)
    None)
  (defn nextGameLevel [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (when (< (self.getCurrentLevel) (self.getHighestLevel))
      (setv self.currentLevel (if (!= self.currentLevel 2147483647) (+ self.currentLevel 1) (- 2147483648))))
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) NEXT)) (append (. (CommonSeps.getInstance) SPACE)) (append self.NEW_LEVEL) (appendint (self.getCurrentLevel)))) self self.NEXT_GAME_LEVEL)
    None)
  (defn previousGameLevel [self]
    (when (> (self.getCurrentLevel) 1)
      (setv self.currentLevel (if (!= self.currentLevel (- 2147483648)) (- self.currentLevel 1) 2147483647)))
    None)
  (defn isLastLevel [self]
    (if (>= (self.getCurrentLevel) (self.getHighestLevel))
      (return True)
      (return False))
    None)
  (defn toHashtable [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv hashtable (. (StdUtil.getInstance) (createHashtable)))
    (hashtable.put self.gameInfoData.GAME_TYPE (str (self.getGameType)))
    (hashtable.put self.gameInfoData.GAME_MODE (str self.gameMode))
    (hashtable.put self.gameInfoData.PLAYER_TYPE (str self.playerType))
    (hashtable.put self.gameInfoData.HIGHEST_LEVEL (java_str (self.getHighestLevel)))
    (hashtable.put self.gameInfoData.CURRENT_LEVEL (java_str self.currentLevel))
    (return hashtable))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (setv commonSeps (CommonSeps.getInstance))
    (stringBuffer.append self.gameInfoData.GAME_TYPE)
    (stringBuffer.append commonSeps.EQUALS)
    (stringBuffer.append (str (self.getGameType)))
    (stringBuffer.append commonSeps.COMMA_SEP)
    (stringBuffer.append self.gameInfoData.GAME_MODE)
    (stringBuffer.append commonSeps.EQUALS)
    (stringBuffer.append (str self.gameMode))
    (stringBuffer.append commonSeps.COMMA_SEP)
    (stringBuffer.append self.gameInfoData.PLAYER_TYPE)
    (stringBuffer.append commonSeps.EQUALS)
    (stringBuffer.append (. (StringUtil.getInstance) (toString self.playerType)))
    (stringBuffer.append commonSeps.COMMA_SEP)
    (stringBuffer.append self.gameInfoData.HIGHEST_LEVEL)
    (stringBuffer.append commonSeps.EQUALS)
    (stringBuffer.appendint (self.getHighestLevel))
    (stringBuffer.append commonSeps.COMMA_SEP)
    (stringBuffer.append self.gameInfoData.CURRENT_LEVEL)
    (stringBuffer.append commonSeps.EQUALS)
    (stringBuffer.appendint self.currentLevel)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.util.ABHashtable import ABHashtable
(import org.allbinary.game.GameInfoData [GameInfoData])
(defn _GameInfo_NONE []
  (import org.allbinary.game.GameTypeFactory [GameTypeFactory])
  (import org.allbinary.game.GameMode [GameMode])
  (import org.allbinary.game.PlayerTypesFactory [PlayerTypesFactory])
  (return (GameInfo (. (GameTypeFactory.getInstance) NONE) GameMode.NONE (. (PlayerTypesFactory.getInstance) PLAYER_TYPE_ONE) (- 1) (- 1))))

(lazy_static GameInfo "NONE" _GameInfo_NONE)

