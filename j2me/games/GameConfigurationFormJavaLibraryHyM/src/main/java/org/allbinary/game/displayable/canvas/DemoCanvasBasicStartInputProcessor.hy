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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.displayable.canvas.BasicMenuInputProcessor [BasicMenuInputProcessor])
(defclass [java_inherited_overloads] DemoCanvasBasicStartInputProcessor [BasicMenuInputProcessor]
  (defn __init__ [self gameKeyEventList gameCanvas]
    (import org.allbinary.canvas.RunnableCanvas [RunnableCanvas])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ gameKeyEventList (- 1) gameCanvas))
    None)
  (defn processInputList [self]
    (import javax.microedition.lcdui.NullCanvas [NullCanvas])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.game.input.GameInputStrings [GameInputStrings])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (self.getGameKeyEventList))
    (setv size (list_.size))
    (setv gameKeyEvent None)
    (for [index (range 0 size)]
      (setv gameKeyEvent (get list_.objectArray index))
      (self.logUtil.putF (str (. (StringMaker) (append "Start GameKey: ") (append (. (StringUtil.getInstance) (toString gameKeyEvent))))) self (. (GameInputStrings.getInstance) PROCESS_INPUT)))
    (. (self.getCanvas) (getCustomCommandListener) (commandAction (. (GameCommandsFactory.getInstance) START_COMMAND) NullCanvas.NULL_CANVAS))
    (return size)))

; from javax.microedition.lcdui.NullCanvas import NullCanvas
; from org.allbinary.canvas.RunnableCanvas import RunnableCanvas
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.input.GameInputStrings import GameInputStrings
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList

