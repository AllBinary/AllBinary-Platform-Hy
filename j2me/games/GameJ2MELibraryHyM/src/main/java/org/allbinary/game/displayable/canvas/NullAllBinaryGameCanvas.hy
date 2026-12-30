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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface [AllBinaryGameCanvasInterface])
(defclass NullAllBinaryGameCanvas [AllBinaryGameCanvasInterface]
  (setv #^ NullAllBinaryGameCanvas NULL_ALLBINARY_GAME_CANVAS None)
  (defn getLayerManager [self]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (raise (RuntimeError)))
  (defn addCommand [self #^ Command cmd]
    (import javax.microedition.lcdui.Command [Command])
    (raise (RuntimeError)))
  (defn getHeight [self]
    (raise (RuntimeError)))
  (defn getWidth [self]
    (raise (RuntimeError)))
  (defn removeCommand [self #^ Command cmd]
    (import javax.microedition.lcdui.Command [Command])
    (raise (RuntimeError)))
  (defn setCommandListener [self #^ CommandListener l]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (raise (RuntimeError))))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
(defn _NullAllBinaryGameCanvas_NULL_ALLBINARY_GAME_CANVAS []
  (return (NullAllBinaryGameCanvas)))

(lazy_static NullAllBinaryGameCanvas "NULL_ALLBINARY_GAME_CANVAS" _NullAllBinaryGameCanvas_NULL_ALLBINARY_GAME_CANVAS)

