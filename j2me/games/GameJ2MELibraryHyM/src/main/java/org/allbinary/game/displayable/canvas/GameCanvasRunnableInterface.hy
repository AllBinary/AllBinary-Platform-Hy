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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.microedition.lcdui.ItemStateListener [ItemStateListener])
(import org.allbinary.game.state.GameStateCompositeInterface [GameStateCompositeInterface])
(import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
(import org.allbinary.thread.RunnableInterface [RunnableInterface])
; Java interface
(defclass [java_inherited_overloads] GameCanvasRunnableInterface [#* (java_bases RunnableInterface PaintableInterface ItemStateListener GameStateCompositeInterface)]
  (defn getTitle [self]
    (raise (NotImplementedError)))
  (defn isInitialized [self]
    (raise (NotImplementedError)))
  (defn isPaused [self]
    (raise (NotImplementedError)))
  (defn unPause [self]
    (raise (NotImplementedError)))
  (defn pause [self]
    (raise (NotImplementedError)))
  (defn isHighScoreSubmitted [self]
    (raise (NotImplementedError)))
  (defn setHighScoreSubmitted [self #^ bool highScoreSubmitted]
    (raise (NotImplementedError)))
  (defn processGameOver [self]
    (raise (NotImplementedError)))
  (defn isGameOver [self]
    (raise (NotImplementedError)))
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (raise (NotImplementedError)))
  (defn getCurrentStateHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (raise (NotImplementedError)))
  (defn getLoadStateHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (raise (NotImplementedError)))
  (defn setLoadStateHashtable [self #^ (get ABHashtable #(object object)) hashtable]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (raise (NotImplementedError)))
  (defn getType [self]
    (raise (NotImplementedError))))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.util.ABHashtable import ABHashtable

