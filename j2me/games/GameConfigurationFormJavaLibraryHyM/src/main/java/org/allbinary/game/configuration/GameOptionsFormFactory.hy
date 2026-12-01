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
; package org.allbinary.game.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameOptionsFormFactory []
  (setv #^ GameOptionsFormFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameOptionsFormFactory.instance))
  (defn init [self commandListener title backgrounBasicColor foregroundBasicColor]
    (import org.allbinary.game.configuration.GameOptionsForm [GameOptionsForm])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (return (GameOptionsForm commandListener title backgrounBasicColor foregroundBasicColor))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.INIT e)
        (return (CommandForm.getNullCommandForm))))
    None))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.screen.CommandForm import CommandForm
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _GameOptionsFormFactory_instance []
  (return (GameOptionsFormFactory)))

(lazy_static GameOptionsFormFactory "instance" _GameOptionsFormFactory_instance)

