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
; package org.allbinary.game.score.displayable
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.score.HighScoresResultsListener [HighScoresResultsListener])
(defclass HighScoreUtil [HighScoresResultsListener]
  (setv #^ Command SUBMIT_TEXTBOX_COMMAND None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "highScoresFactoryInterface" (vars self))
      (setv self.highScoresFactoryInterface None))
    (when (not-in "highScoresArray" (vars self))
      (setv self.highScoresArray None))
    (when (not-in "highScore" (vars self))
      (setv self.highScore None))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    (when (not-in "gameInfo" (vars self))
      (setv self.gameInfo None))
    (when (not-in "highScoresHelper" (vars self))
      (setv self.highScoresHelper None))
    (setv self.firstTime True)
    None)
  (defn __init__ [self #^ HighScoresFactoryInterface highScoresFactoryInterface #^ HighScoresHelperBaseInterface highScoresHelper #^ AbeClientInformationInterface abeClientInformation #^ GameInfo gameInfo #^ CommandListener cmdListener #^ str name #^ HighScore highScore]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.score.HighScore [HighScore])
    (import org.allbinary.game.score.HighScoresFactoryInterface [HighScoresFactoryInterface])
    (import org.allbinary.game.score.HighScoresHelperBaseInterface [HighScoresHelperBaseInterface])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (__class__._init_fields self)
    (setv self.highScoresFactoryInterface highScoresFactoryInterface)
    (setv self.highScoresHelper highScoresHelper)
    (setv self.highScoresArray (self.highScoresHelper.getHighScoresArray))
    (setv self.highScore highScore)
    (setv self.abeClientInformation abeClientInformation)
    (setv self.gameInfo gameInfo)
    None)
  (defn setHighScoresArray [self #^ (get list HighScores) highScoresArray]
    (import org.allbinary.game.score.HighScores [HighScores])
    (setv self.highScoresArray highScoresArray)
    (setv self.firstTime False)
    (self.saveHighScore)
    None)
  (defn update [self #^ str name]
    (import org.allbinary.game.score.HighScoreNamePersistanceSingleton [HighScoreNamePersistanceSingleton])
    (. (HighScoreNamePersistanceSingleton.getInstance) (save self.abeClientInformation self.gameInfo name))
    (self.highScore.setName name)
    None)
  (defn saveHighScore [self]
    (import org.allbinary.game.score.HighScores [HighScores])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.logUtil.putF (str (. (StringMaker) (append self.commonStrings.START) (append (. (StringUtil.getInstance) (toString self.highScore))))) self "saveHighScore")
    (setv size (len self.highScoresArray))
    (when (and self.firstTime (= size 0))
      (self.logUtil.putF "Games canvas did not give us any HighScores" self "saveHighScore")
      (self.highScoresFactoryInterface.fetchHighScores self.gameInfo self)
      (return))
    (setv highScores None)
    (setv highScoresAsString None)
    (for [index (range 0 size)]
      (setv highScores (get self.highScoresArray index))
      (highScores.addHighScore self.highScore)
      (setv highScoresAsString (str highScores))
      (self.logUtil.putF (str (. (StringMaker) (append "Added/Adding Score: ") (append highScoresAsString))) self "saveHighScore"))
    (self.highScoresHelper.setHighScoresArray self.highScoresArray)
    None)
  (defn submit [self #^ MyCanvas myCanvas]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (setv commandListener (myCanvas.getCustomCommandListener))
    (commandListener.commandAction HighScoreUtil.SUBMIT_TEXTBOX_COMMAND myCanvas)
    None))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.score.HighScore import HighScore
; from org.allbinary.game.score.HighScoreNamePersistanceSingleton import HighScoreNamePersistanceSingleton
; from org.allbinary.game.score.HighScores import HighScores
; from org.allbinary.game.score.HighScoresFactoryInterface import HighScoresFactoryInterface
; from org.allbinary.game.score.HighScoresHelperBaseInterface import HighScoresHelperBaseInterface
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _HighScoreUtil_SUBMIT_TEXTBOX_COMMAND []
  (import javax.microedition.lcdui.Command [Command])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Command "Submit" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1)))

(lazy_static HighScoreUtil "SUBMIT_TEXTBOX_COMMAND" _HighScoreUtil_SUBMIT_TEXTBOX_COMMAND)

