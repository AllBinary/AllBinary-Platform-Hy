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
; package org.allbinary.game.input.motion.action
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.input.CompleteMotionGestureInputEventListener [CompleteMotionGestureInputEventListener])
(defclass [java_inherited_overloads] GameKeyFromMotionGestureEventListener [CompleteMotionGestureInputEventListener]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "previousGameKeyEvent" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.previousGameKeyEvent GameKeyEvent.NONE)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn onEvent [self eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onCompleteMotionGestureInputEvent [self completeMotionGestureInputEvent]
    (import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
    (import org.allbinary.game.input.event.DownGameKeyEventHandler [DownGameKeyEventHandler])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.game.input.event.UpGameKeyEventHandler [UpGameKeyEventHandler])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv gameKeyCompleteMotionGestureInputEvent completeMotionGestureInputEvent)
      (setv gameKeyEvent (gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent))
      (when (!= gameKeyEvent self.previousGameKeyEvent)
        (when (!= self.previousGameKeyEvent GameKeyEvent.NONE)
          (. (UpGameKeyEventHandler.getInstance) (fireEvent self.previousGameKeyEvent)))
        (setv self.previousGameKeyEvent gameKeyEvent)
        (when (and (is-not gameKeyEvent None) (!= gameKeyEvent GameKeyEvent.NONE))
          (. (DownGameKeyEventHandler.getInstance) (fireEvent gameKeyEvent))))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "onCompleteMotionGestureInputEvent" e)))
    None))

; from org.allbinary.game.input.CompleteMotionGestureInputEvent import CompleteMotionGestureInputEvent
; from org.allbinary.game.input.event.DownGameKeyEventHandler import DownGameKeyEventHandler
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.UpGameKeyEventHandler import UpGameKeyEventHandler
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonStrings import CommonStrings

