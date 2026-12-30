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
; package org.allbinary.game.init
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import org.allbinary.game.configuration.event.GameInitializedListenerInterface [GameInitializedListenerInterface])
(defclass DefaultGameInitializationListener [GameInitializedListenerInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.graphics.threed.SWTJOGLProcessor [SWTJOGLProcessor])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.swtJOGLProcessor (SWTJOGLProcessor.getInstance))
    (setv self.firstTime True)
    None)
  (defn __init__ [self]
    (import org.allbinary.game.configuration.event.GameInitializedEventHandler [GameInitializedEventHandler])
    (__class__._init_fields self)
    (setv gameInitializedEventHandler (GameInitializedEventHandler.getInstance))
    (gameInitializedEventHandler.removeAllListeners)
    (gameInitializedEventHandler.addListenerInterface self)
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onGameInitialized [self #^ GameInitializedEvent gameInitializedEvent]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.game.configuration.event.GameInitializedEvent [GameInitializedEvent])
    (import org.allbinary.game.resource.FeatureResourceInitializationUtil [FeatureResourceInitializationUtil])
    (setv ON_GAME_INITIALIZED "onGameInitialized")
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (self.logUtil.putF commonStrings.START self ON_GAME_INITIALIZED)
      (while (not (java_predicate self.swtJOGLProcessor "isHolderCreated"))
        (self.logUtil.putF commonStrings.UPDATE self ON_GAME_INITIALIZED)
        (time.sleep (/ 20 1000)))
      (. (FeatureResourceInitializationUtil.getInstance) (init (gameInitializedEvent.getLevel)))
      (if self.firstTime
        (setv self.firstTime False)
        (self.swtJOGLProcessor.onSurfaceChanged))
      (except [e Exception]
        (self.logUtil.put commonStrings.EXCEPTION self ON_GAME_INITIALIZED e)))
    None))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.game.configuration.event.GameInitializedEvent import GameInitializedEvent
; from org.allbinary.game.configuration.event.GameInitializedEventHandler import GameInitializedEventHandler
; from org.allbinary.game.resource.FeatureResourceInitializationUtil import FeatureResourceInitializationUtil
; from org.allbinary.graphics.threed.SWTJOGLProcessor import SWTJOGLProcessor
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings

