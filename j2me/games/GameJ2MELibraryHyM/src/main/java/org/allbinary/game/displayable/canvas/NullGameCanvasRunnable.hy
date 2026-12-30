; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
(defclass NullGameCanvasRunnable [GameCanvasRunnableInterface]
  (setv #^ NullGameCanvasRunnable NULL_GAME_CANVAS_RUNNABLE None)
  (defn _init_fields [self]
    (import org.allbinary.game.state.GameStateFactory [GameStateFactory])
    (setv self.gameStateFactory (GameStateFactory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getTitle [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn isInitialized [self]
    (return False))
  (defn isPaused [self]
    (return False))
  (defn unPause [self]
    None)
  (defn pause [self]
    None)
  (defn isHighScoreSubmitted [self]
    (return False))
  (defn setHighScoreSubmitted [self #^ bool highScoreSubmitted]
    None)
  (defn processGameOver [self]
    None)
  (defn isGameOver [self]
    (return False))
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    None)
  (defn getCurrentStateHashtable [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return (. (StdUtil.getInstance) NULL_TABLE)))
  (defn getLoadStateHashtable [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return (. (StdUtil.getInstance) NULL_TABLE)))
  (defn setLoadStateHashtable [self #^ (get ABHashtable #(object object)) hashtable]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    None)
  (defn getType [self]
    (return (- 1)))
  (defn setGameState [self #^ GameState gameState]
    (import org.allbinary.game.state.GameState [GameState])
    None)
  (defn getGameState [self]
    (import org.allbinary.game.state.GameState [GameState])
    (return self.gameStateFactory.NO_GAME_STATE))
  (defn itemStateChanged [self #^ Item item]
    (import javax.microedition.lcdui.Item [Item])
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn isRunning [self]
    (return False))
  (defn setRunning [self #^ bool isRunning]
    None)
  (defn setThread [self #^ JavaThread thread]
    None)
  (defn run [self]
    None))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Item import Item
; from org.allbinary.game.state.GameState import GameState
; from org.allbinary.game.state.GameStateFactory import GameStateFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE []
  (return (NullGameCanvasRunnable)))

(lazy_static NullGameCanvasRunnable "NULL_GAME_CANVAS_RUNNABLE" _NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE)

