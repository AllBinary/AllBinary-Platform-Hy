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
; package org.allbinary.game.midlet
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass CreateGameRunnable [object]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "demoGameMidlet" (vars self))
      (setv self.demoGameMidlet None))
    (when (not-in "hashtable" (vars self))
      (setv self.hashtable None))
    (when (not-in "startGameMidletEvent" (vars self))
      (setv self.startGameMidletEvent None))
    None)
  (defn __init__ [self #^ DemoGameMidlet demoGameMidlet #^ (get ABHashtable #(object object)) hashtable]
    (import org.allbinary.game.midlet.DemoGameMidletEvent [DemoGameMidletEvent])
    (import org.allbinary.game.midlet.DemoGameMidletStateFactory [DemoGameMidletStateFactory])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (__class__._init_fields self)
    (setv self.demoGameMidlet demoGameMidlet)
    (setv self.hashtable hashtable)
    (setv self.startGameMidletEvent (DemoGameMidletEvent self (. (DemoGameMidletStateFactory.getInstance) START_GAME)))
    None)
  (defn run [self]
    (import org.allbinary.game.midlet.DemoGameMidletEventHandler [DemoGameMidletEventHandler])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.displayable.command.MyCommandsFactory [MyCommandsFactory])
    (try
      (self.logUtil.putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (self.demoGameMidlet.commandAction (. (MyCommandsFactory.getInstance) SET_DISPLAYABLE) progressCanvas)
      (self.demoGameMidlet.stopGameCanvasRunnableInterface)
      (self.demoGameMidlet.setGameCanvasRunnableInterface (self.demoGameMidlet.createGameCanvasRunnableInterface))
      (. (self.demoGameMidlet.getGameCanvasRunnableInterface) (setLoadStateHashtable self.hashtable))
      (self.demoGameMidlet.startGameCanvasRunnableInterface)
      (. (DemoGameMidletEventHandler.getInstance) (fireEvent self.startGameMidletEvent))
      (self.logUtil.putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None))

; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable

