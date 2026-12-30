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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import org.allbinary.game.midlet.GameMidlet [GameMidlet])
(defclass [java_inherited_overloads] DemoGameMidlet [GameMidlet]
  (setv _lock (threading.RLock))
  (defn __init__ [self #^ ClientInformationFactory clientInformationFactory]
    (import org.allbinary.logic.system.security.licensing.ClientInformationFactory [ClientInformationFactory])
    (. (super) (__init__ clientInformationFactory))
    None)
  (defn isContinue [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv hashtable (self.getStartStateHashtable))
    (if (and (is-not hashtable None) (> (hashtable.size) 0))
      (return True)
      (return False))
    None)
  (defn getHighestLevel [self]
    (return 1))
  (defn createDemoGameCanvasRunnableInterface [self]
    (import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
    (import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable [NullGameCanvasRunnable])
    (self.logUtil.putF self.commonStrings.NOT_IMPLEMENTED self self.commonStrings.CREATE)
    (return NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE))
  (defn createGameCanvasRunnable [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn createGameCanvasRunnableInterface [self]
    (import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
    (return (self.createGameCanvasRunnable (self.createGameLayerManager))))
  (defn demoSetup [self]
    None)
  (defn postDemoSetup [self]
    None)
  (defn setDemo [self]
    (import org.allbinary.game.midlet.DemoRunnable [DemoRunnable])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.thread.PrimaryThreadPool [PrimaryThreadPool])
    (with [(java_monitor self.lockObject)]
      (self.logUtil.putF self.commonStrings.START self "setDemo")
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas.start)
      (. (PrimaryThreadPool.getInstance) (runTask (DemoRunnable self))))
    None)
  (defn createGame [self]
    (import org.allbinary.game.midlet.CreateGameRunnable [CreateGameRunnable])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.thread.PrimaryThreadPool [PrimaryThreadPool])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (with [(java_monitor self.lockObject)]
      (setv CREATE_GAME "createGame")
      (self.logUtil.putF self.commonStrings.START self CREATE_GAME)
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas.start)
      (setv hashtable (self.getStartStateHashtable))
      (self.setStartStateHashtable (. (StdUtil.getInstance) NULL_TABLE))
      (. (PrimaryThreadPool.getInstance) (runTask (CreateGameRunnable self hashtable)))
      (self.logUtil.putF self.commonStrings.END self CREATE_GAME))
    None)
  (defn isReady [self]
    (return True)))

; from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.system.security.licensing.ClientInformationFactory import ClientInformationFactory
; from org.allbinary.thread.PrimaryThreadPool import PrimaryThreadPool
; from org.allbinary.game.displayable.canvas.NullGameCanvasRunnable import NullGameCanvasRunnable
; from org.allbinary.util.ABHashtable import ABHashtable

