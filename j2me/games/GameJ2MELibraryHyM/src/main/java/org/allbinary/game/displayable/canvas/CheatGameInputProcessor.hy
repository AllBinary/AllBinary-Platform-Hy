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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
(defclass [java_inherited_overloads] CheatGameInputProcessor [PlayerGameInput]
  (setv #^ SpecialGameInputInterface inputProcessor None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "PROCESS_GAME" None))
    (. (vars self) (setdefault "gameCanvas" None))
    (. (vars self) (setdefault "gameKeyFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (setv self.PROCESS_GAME "processGame")
    (when (not-in "gameCanvas" (vars self))
      (setv self.gameCanvas None))
    (setv self.gameKeyFactory (GameKeyFactory.getInstance))
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas gameCanvas]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__ (BasicArrayListD) (BasicArrayListD) (- 1)))
    (__class__._init_fields self)
    (setv self.gameCanvas gameCanvas)
    None)
  (defn update [self]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.game.input.event.GameKeyEventUtil [GameKeyEventUtil])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor self.lockObject)]
      (try
        (setv gameLayerManager (self.gameCanvas.getLayerManager))
        (setv list_ (self.getGameKeyEventList))
        (setv size (list_.size))
        (for [index (range 0 size)]
          (setv anyType (get list_.objectArray index))
          (setv key (GameKeyEventUtil.getKey anyType))
          (cond
            (= key (self.gameKeyFactory.LEVEL_DOWN.getId))
              (do
                (CheatGameInputProcessor.inputProcessor.strafeLeft)
                (break))
            (= key (self.gameKeyFactory.LEVEL_UP.getId))
              (do
                (CheatGameInputProcessor.inputProcessor.strafeRight)
                (break)))
          (cond
            (= key (self.gameKeyFactory.LEFT.getId))
              (do
                (CheatGameInputProcessor.inputProcessor.left)
                (break))
            (= key (self.gameKeyFactory.RIGHT.getId))
              (do
                (CheatGameInputProcessor.inputProcessor.right)
                (break))
            (= key (self.gameKeyFactory.UP.getId))
              (do
                (CheatGameInputProcessor.inputProcessor.up)
                (break))
            (= key (self.gameKeyFactory.DOWN.getId))
              (do
                (CheatGameInputProcessor.inputProcessor.down)
                (break))
            (= key (self.gameKeyFactory.KEY_NUM1.getId))
              (do
                (CheatGameInputProcessor.inputProcessor.special1 gameLayerManager GameKeyEvent.NONE)
                (break))
            (= key (self.gameKeyFactory.KEY_NUM3.getId))
              (do
                (CheatGameInputProcessor.inputProcessor.special2 gameLayerManager GameKeyEvent.NONE)
                (break))))
        (list_.clear)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e))))
    None))

; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.GameKeyEventUtil import GameKeyEventUtil
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.special.SpecialGameInputFactory import SpecialGameInputFactory
; from org.allbinary.game.layer.special.SpecialGameInputInterface import SpecialGameInputInterface
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _CheatGameInputProcessor_inputProcessor []
  (import org.allbinary.game.layer.special.SpecialGameInputFactory [SpecialGameInputFactory])
  (import org.allbinary.game.layer.special.SpecialGameInputInterface [SpecialGameInputInterface])
  (return SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT))

(lazy_static CheatGameInputProcessor "inputProcessor" _CheatGameInputProcessor_inputProcessor)

