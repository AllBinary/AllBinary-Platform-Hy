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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass DemoRunnable [object]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "demoGameMidlet" (vars self))
      (setv self.demoGameMidlet None))
    (when (not-in "startDemoGameMidletEvent" (vars self))
      (setv self.startDemoGameMidletEvent None))
    None)
  (defn __init__ [self #^ DemoGameMidlet demoGameMidlet]
    (import org.allbinary.game.midlet.DemoGameMidletEvent [DemoGameMidletEvent])
    (import org.allbinary.game.midlet.DemoGameMidletStateFactory [DemoGameMidletStateFactory])
    (__class__._init_fields self)
    (setv self.demoGameMidlet demoGameMidlet)
    (setv self.startDemoGameMidletEvent (DemoGameMidletEvent self.demoGameMidlet (. (DemoGameMidletStateFactory.getInstance) START_DEMO)))
    None)
  (defn run [self]
    (import org.allbinary.game.midlet.DemoGameMidletEventHandler [DemoGameMidletEventHandler])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.displayable.command.MyCommandsFactory [MyCommandsFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (try
      (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (append "GameCanvasRunnableInterface"))) self self.commonStrings.RUN)
      (self.demoGameMidlet.commandAction (. (MyCommandsFactory.getInstance) SET_DISPLAYABLE) (ProgressCanvasFactory.getInstance))
      (self.demoGameMidlet.setGameCanvasRunnableInterface (self.demoGameMidlet.createDemoGameCanvasRunnableInterface))
      (self.demoGameMidlet.demoSetup)
      (. (DemoGameMidletEventHandler.getInstance) (fireEvent self.startDemoGameMidletEvent))
      (self.demoGameMidlet.startGameCanvasRunnableInterface)
      (self.demoGameMidlet.postDemoSetup)
      (self.logUtil.putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None))

; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings

