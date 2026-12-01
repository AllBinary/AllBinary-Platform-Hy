; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DemoGameBehavior []
  (setv #^ DemoGameBehavior instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return DemoGameBehavior.instance))
  (defn init [self]
    None)
  (defn pause [self allBinaryGameCanvas]
    None)
  (defn unPause [self allBinaryGameCanvas]
    None)
  (defn updateTouch [self allBinaryGameCanvas]
    None)
  (defn updateScreenButtonPaintable [self allBinaryGameCanvas]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (allBinaryGameCanvas.setTouchPaintableP (NullPaintable.getInstance))
    None)
  (defn setGameState [self allBinaryGameCanvas]
    None)
  (defn removeAllGameKeyInputListeners [self allBinaryGameCanvas]
    None)
  (defn updateEndGameProcessor [self allBinaryGameCanvas]
    None)
  (defn buildGame [self allBinaryGameCanvas]
    None)
  (defn run [self allBinaryGameCanvas]
    (import org.allbinary.game.GameTypeFactory [GameTypeFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF (str (. (GameTypeFactory.getInstance) BOT)) self commonStrings.RUN)
    None)
  (defn setHighScore [self abeClientInformation allBinaryGameCanvas name score autoSubmit isLast]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    None))

; from org.allbinary.game.GameTypeFactory import GameTypeFactory
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _DemoGameBehavior_instance []
  (return (DemoGameBehavior)))

(lazy_static DemoGameBehavior "instance" _DemoGameBehavior_instance)

