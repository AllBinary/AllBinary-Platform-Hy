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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface [AllBinaryGameCanvasInterface])
(defclass NullAllBinaryGameCanvas [AllBinaryGameCanvasInterface]
  (setv #^ NullAllBinaryGameCanvas NULL_ALLBINARY_GAME_CANVAS None)
  (defn getLayerManager [self]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (raise (RuntimeError)))
  (defn addCommand [self cmd]
    (import javax.microedition.lcdui.Command [Command])
    (raise (RuntimeError)))
  (defn getHeight [self]
    (raise (RuntimeError)))
  (defn getWidth [self]
    (raise (RuntimeError)))
  (defn removeCommand [self cmd]
    (import javax.microedition.lcdui.Command [Command])
    (raise (RuntimeError)))
  (defn setCommandListener [self l]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (raise (RuntimeError))))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
(defn _NullAllBinaryGameCanvas_NULL_ALLBINARY_GAME_CANVAS []
  (return (NullAllBinaryGameCanvas)))

(lazy_static NullAllBinaryGameCanvas "NULL_ALLBINARY_GAME_CANVAS" _NullAllBinaryGameCanvas_NULL_ALLBINARY_GAME_CANVAS)

