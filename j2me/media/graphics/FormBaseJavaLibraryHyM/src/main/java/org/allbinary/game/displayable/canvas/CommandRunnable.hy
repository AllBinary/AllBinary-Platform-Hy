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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass CommandRunnable [object]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "commandFormInputProcessor" (vars self))
      (setv self.commandFormInputProcessor None))
    (when (not-in "command" (vars self))
      (setv self.command None))
    None)
  (defn __init__ [self #^ CommandFormInputProcessor commandFormInputProcessor #^ Command command]
    (import javax.microedition.lcdui.Command [Command])
    (__class__._init_fields self)
    (setv self.commandFormInputProcessor commandFormInputProcessor)
    (setv self.command command)
    None)
  (defn run [self]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (try
      (self.logUtil.putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (setv canvas (self.commandFormInputProcessor.getCanvas))
      (setv commandListener (canvas.getCustomCommandListener))
      (commandListener.commandAction self.command canvas)
      (self.logUtil.putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

