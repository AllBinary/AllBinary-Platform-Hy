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
; package org.allbinary.graphics.displayable
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.microedition.lcdui.Canvas [Canvas])
(import org.allbinary.graphics.displayable.command.MyCommandInterface [MyCommandInterface])
(import org.allbinary.graphics.displayable.DisplayableInterface [DisplayableInterface])
(defclass [java_inherited_overloads] MyCanvas [#* (java_bases Canvas DisplayableInterface MyCommandInterface)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "canvasStrings" None))
    (. (vars self) (setdefault "stringUtil" None))
    (. (vars self) (setdefault "displayInfo" None))
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "childNameList" None))
    (. (vars self) (setdefault "commandStack" None))
    (. (vars self) (setdefault "commandListener" None))
    (. (vars self) (setdefault "paused" False))
    (. (vars self) (setdefault "touchME" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.NullCommandListener [NullCommandListener])
    (import org.allbinary.input.TouchJ2ME [TouchJ2ME])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.canvasStrings (CanvasStrings.getInstance))
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.displayInfo (DisplayInfoSingleton.getInstance))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "childNameList" (vars self))
      (setv self.childNameList None))
    (when (not-in "commandStack" (vars self))
      (setv self.commandStack None))
    (setv self.commandListener NullCommandListener.NULL_COMMAND_LISTENER)
    (when (not-in "paused" (vars self))
      (setv self.paused False))
    (setv self.touchME (TouchJ2ME))
    None)
  (defn __init__ [self #^ str name #^ BasicArrayList childNameList]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.CONSTRUCTOR self self.commonStrings.CONSTRUCTOR)
    (self.displayInfo.update self self.canvasStrings.CONSTRUCTOR)
    (setv self.name name)
    (setv self.childNameList childNameList)
    (setv self.commandStack (. (StdUtil.getInstance) (createStack)))
    None)
  (defn getWidth [self]
    (return (java_super_call (super) "getWidth")))
  (defn getHeight [self]
    (return (java_super_call (super) "getHeight")))
  (defn setFullScreenMode [self #^ bool mode]
    (java_super_call (super) "setFullScreenMode" mode)
    (self.displayInfo.update self self.canvasStrings.SET_FULL_SCREEN_MODE)
    None)
  (defn sizeChanged [self #^ int w #^ int h]
    (self.displayInfo.update self self.canvasStrings.SIZE_CHANGED)
    None)
  (setv _declared_sizeChanged sizeChanged)
  (defn sizeChanged [self #* args #** kwargs]
    (when (and (= (+ (len args) (len kwargs)) 2) (or kwargs (and True (isinstance (get args 0) int) (not (isinstance (get args 0) bool)) (isinstance (get args 1) int) (not (isinstance (get args 1) bool)))))
      (return (__class__._declared_sizeChanged self #* args #** kwargs)))
    (return (. (super) (sizeChanged #* args #** kwargs))))
  (defn getCommandStack [self]
    (import org.allbinary.util.ABStack [ABStack])
    (return self.commandStack))
  (defn isCommand [self #^ Command command]
    (import javax.microedition.lcdui.Command [Command])
    (with [(java_monitor self.lockObject)]
      (return (self.commandStack.contains command)))
    None)
  (defn addCommand [self #^ Command command]
    (import javax.microedition.lcdui.Command [Command])
    (with [(java_monitor self.lockObject)]
      (when (not (self.commandStack.contains command))
        (self.commandStack.push command)
        (java_super_call (super) "addCommand" command)))
    None)
  (defn removeCommand [self #^ Command command]
    (import javax.microedition.lcdui.Command [Command])
    (with [(java_monitor self.lockObject)]
      (self.commandStack.removeElement command)
      (java_super_call (super) "removeCommand" command))
    None)
  (defn removeAllCommands [self]
    (import javax.microedition.lcdui.Command [Command])
    (with [(java_monitor self.lockObject)]
      (setv size (self.commandStack.size))
      (for [index (range 0 size)]
        (java_super_call (super) "removeCommand" (self.commandStack.pop))))
    None)
  (defn setCommandListener [self #^ CommandListener l]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (java_super_call (super) "setCommandListener" l)
    (setv self.commandListener l)
    None)
  (defn getCustomCommandListener [self]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (return self.commandListener))
  (defn isPaused [self]
    (with [(java_monitor self.lockObject)]
      (return self.paused))
    None)
  (defn removePauseCommand [self]
    (import org.allbinary.graphics.displayable.command.MyCommandsFactory [MyCommandsFactory])
    (self.removeCommand (. (MyCommandsFactory.getInstance) PAUSE_COMMAND))
    None)
  (defn pause [self]
    (import org.allbinary.graphics.displayable.command.MyCommandsFactory [MyCommandsFactory])
    (with [(java_monitor self.lockObject)]
      (self.logUtil.putF self.commonStrings.START self self.canvasStrings.PAUSE)
      (self.removePauseCommand)
      (self.addCommand (. (MyCommandsFactory.getInstance) RESUME_COMMAND))
      (self.setPaused True))
    None)
  (defn unPause [self]
    (import org.allbinary.graphics.displayable.command.MyCommandsFactory [MyCommandsFactory])
    (with [(java_monitor self.lockObject)]
      (self.logUtil.putF self.commonStrings.START self self.canvasStrings.UN_PAUSE)
      (self.removeCommand (. (MyCommandsFactory.getInstance) RESUME_COMMAND))
      (self.addCommand (. (MyCommandsFactory.getInstance) PAUSE_COMMAND))
      (self.setPaused False))
    None)
  (defn process [self]
    (self.displayInfo.process)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn draw [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn hasChild [self #^ MyCanvas displayable]
    (return (self.childNameList.contains displayable.name)))
  (defn destroy [self]
    (self.logUtil.putF "Destroyed MyCanvas" self "destroy")
    None)
  (defn setPaused [self #^ bool isPaused]
    (setv self.paused isPaused)
    None)
  (defn keyPressedByDevice [self #^ int keyCode #^ int deviceId]
    None)
  (defn keyRepeatedByDevice [self #^ int keyCode #^ int deviceId]
    None)
  (defn keyReleasedByDevice [self #^ int keyCode #^ int deviceId]
    None)
  (defn pointerDragged [self #^ int x #^ int y]
    (self.touchME.pointerDragged x y)
    None)
  (defn pointerPressed [self #^ int x #^ int y]
    (self.touchME.pointerPressed x y)
    None)
  (defn pointerReleased [self #^ int x #^ int y]
    (self.touchME.pointerReleased x y)
    None)
  (defn nextSong [self #^ Sound nextSongSound #^ int leftVolume #^ int rightVolume]
    (import org.allbinary.media.audio.Sound [Sound])
    None))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.NullCommandListener import NullCommandListener
; from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
; from org.allbinary.input.TouchJ2ME import TouchJ2ME
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.audio.Sound import Sound
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.ABStack import ABStack
(import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
(import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])

