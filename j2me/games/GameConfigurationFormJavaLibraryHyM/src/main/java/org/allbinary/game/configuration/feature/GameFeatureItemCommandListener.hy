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
; package org.allbinary.game.configuration.feature
(import __future__ [annotations])
(import javax.microedition.lcdui.ItemCommandListener [ItemCommandListener])
(defclass GameFeatureItemCommandListener [ItemCommandListener]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "gameOptionsForm" (vars self))
      (setv self.gameOptionsForm None))
    None)
  (defn __init__ [self gameOptionsForm]
    (import org.allbinary.game.configuration.GameOptionsForm [GameOptionsForm])
    (__class__._init_fields self)
    (setv self.gameOptionsForm gameOptionsForm)
    None)
  (defn commandAction [self command item]
    (import javax.microedition.lcdui.Command [Command])
    (import javax.microedition.lcdui.Item [Item])
    (import org.allbinary.game.configuration.GameConfigurationGauge [GameConfigurationGauge])
    (import org.allbinary.game.configuration.GameConfigurationUtil [GameConfigurationUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.midlet.MidletStrings [MidletStrings])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv itemLabel (item.getLabel))
      (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) ITEM_LABEL)) (append itemLabel))) self (. (MidletStrings.getInstance) COMMAND_ACTION))
      (when (isinstance item GameConfigurationGauge)
        (. (GameConfigurationUtil.getInstance) (change self.gameOptionsForm item)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self (. (MidletStrings.getInstance) COMMAND_ACTION) e)))
    None))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.Item import Item
; from org.allbinary.game.configuration.GameConfigurationGauge import GameConfigurationGauge
; from org.allbinary.game.configuration.GameConfigurationUtil import GameConfigurationUtil
; from org.allbinary.game.configuration.GameOptionsForm import GameOptionsForm
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.midlet.MidletStrings import MidletStrings
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings

