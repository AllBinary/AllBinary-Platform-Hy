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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
(defclass [java_inherited_overloads] NullGameCanvas [AllBinaryGameCanvas]
  (setv #^ object instance None)
  (setv #^ str NO_GAME "No Background Game")
  (setv #^ int TYPE 1)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "runningNull" False))
    None)
  (defn _init_fields [self]
    (setv self.runningNull True)
    None)
  (defn [staticmethod] createNull []
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (return (NullGameCanvas (AllBinaryGameLayerManager.getNullInstance)))
      (except [e Exception]
        (. (LogUtil.getInstance) (put (. (CommonStrings.getInstance) EXCEPTION) "NullGameCanvas" (. (CommonStrings.getInstance) GET_INSTANCE) e))
        (raise (RuntimeError))))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is NullGameCanvas.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv NullGameCanvas.instance (NullGameCanvas.createNull)))
    (return NullGameCanvas.instance))
  (defn [staticmethod] createCanvas [#^ AllBinaryGameLayerManager gameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (setv nullGameCanvas (NullGameCanvas gameLayerManager))
    (nullGameCanvas.setInitialized True)
    (nullGameCanvas.setTitle NullGameCanvas.NO_GAME)
    (return nullGameCanvas))
  (defn __init__ [self #^ AllBinaryGameLayerManager gameLayerManager]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.NullCommandListener [NullCommandListener])
    (import org.allbinary.game.init.BasicBuildGameInitializerFactory [BasicBuildGameInitializerFactory])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.score.NoHighScoresFactory [NoHighScoresFactory])
    (. (super) (__init__ NullCommandListener.NULL_COMMAND_LISTENER gameLayerManager (NoHighScoresFactory.getInstance) BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY False))
    (__class__._init_fields self)
    (java_super_call (super) "setWait" 1200)
    None)
  (defn isGameOver [self]
    (with [(java_monitor self.lockObject)]
      (return False))
    None)
  (defn setRunning [self #^ bool running]
    (setv self.runningNull running)
    None)
  (defn isRunning [self]
    (with [(java_monitor self.lockObject)]
      (return self.runningNull))
    None)
  (defn pause [self]
    (with [(java_monitor self.lockObject)]
      (self.setPaused True))
    None)
  (defn unPause [self]
    (with [(java_monitor self.lockObject)]
      (self.setPaused False))
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (self.removeAllCommands)
    (self.setCommandListener cmdListener)
    None)
  (defn buildGameInit [self #^ bool isProgress]
    None)
  (defn draw [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn run [self]
    (try
      (self.logUtil.putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (self.logUtil.putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None)
  (defn getType [self]
    (return NullGameCanvas.TYPE)))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.NullCommandListener import NullCommandListener
; from org.allbinary.game.init.BasicBuildGameInitializerFactory import BasicBuildGameInitializerFactory
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.score.NoHighScoresFactory import NoHighScoresFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _NullGameCanvas_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static NullGameCanvas "instance" _NullGameCanvas_instance)

