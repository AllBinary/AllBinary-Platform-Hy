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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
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
  (defn pause [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None)
  (defn unPause [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None)
  (defn updateTouch [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None)
  (defn updateScreenButtonPaintable [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (allBinaryGameCanvas.setTouchPaintableP (NullPaintable.getInstance))
    None)
  (defn setGameState [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None)
  (defn removeAllGameKeyInputListeners [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None)
  (defn updateEndGameProcessor [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None)
  (defn buildGame [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None)
  (defn run [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (import org.allbinary.game.GameTypeFactory [GameTypeFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF (str (. (GameTypeFactory.getInstance) BOT)) self commonStrings.RUN)
    None)
  (defn setHighScore [self #^ AbeClientInformationInterface abeClientInformation #^ AllBinaryGameCanvas allBinaryGameCanvas #^ str name #^ long score #^ bool autoSubmit #^ bool isLast]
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

