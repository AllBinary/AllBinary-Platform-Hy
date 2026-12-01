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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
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
    (when (= NullGameCanvas.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv NullGameCanvas.instance (NullGameCanvas.createNull)))
    (return NullGameCanvas.instance))
  (defn [staticmethod] createCanvas [gameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (setv nullGameCanvas (NullGameCanvas gameLayerManager))
    (nullGameCanvas.setInitialized True)
    (nullGameCanvas.setTitle NullGameCanvas.NO_GAME)
    (return nullGameCanvas))
  (defn __init__ [self gameLayerManager]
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
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_isGameOver_unlocked") (__get__ self __class__)))))
    None)
  (defn _isGameOver_unlocked [self]
    (return False))
  (defn setRunning [self running]
    (setv self.runningNull running)
    None)
  (defn isRunning [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_isRunning_unlocked") (__get__ self __class__)))))
    None)
  (defn _isRunning_unlocked [self]
    (return self.runningNull))
  (defn pause [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_pause_unlocked") (__get__ self __class__)))))
    None)
  (defn _pause_unlocked [self]
    (self.setPaused True)
    None)
  (defn unPause [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_unPause_unlocked") (__get__ self __class__)))))
    None)
  (defn _unPause_unlocked [self]
    (self.setPaused False)
    None)
  (defn initCommands [self cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (self.removeAllCommands)
    (self.setCommandListener cmdListener)
    None)
  (defn buildGameInit [self isProgress]
    None)
  (defn draw [self graphics]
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

