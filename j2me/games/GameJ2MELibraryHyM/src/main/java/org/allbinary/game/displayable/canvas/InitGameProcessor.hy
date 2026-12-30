;
; AllBinary Open License Version 1
; Copyright (c) 2026 AllBinary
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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.canvas.Processor [Processor])
(defclass [java_inherited_overloads] InitGameProcessor [Processor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gameCanvas" None))
    None)
  (defn _init_fields [self]
    (when (not-in "gameCanvas" (vars self))
      (setv self.gameCanvas None))
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas gameCanvas]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.gameCanvas gameCanvas)
    None)
  (defn process [self]
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (when (java_predicate (ProgressCanvasFactory.getInstance) "isInGame")
      (self.gameCanvas.setProcessGameProcessorInit))
    None))

; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

