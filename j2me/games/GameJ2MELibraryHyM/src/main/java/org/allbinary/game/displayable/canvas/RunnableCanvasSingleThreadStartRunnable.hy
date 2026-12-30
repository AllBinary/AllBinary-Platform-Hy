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
(import org.allbinary.game.displayable.canvas.GameRunnable [GameRunnable])
(defclass [java_inherited_overloads] RunnableCanvasSingleThreadStartRunnable [GameRunnable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "runnableCanvas" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "runnableCanvas" (vars self))
      (setv self.runnableCanvas None))
    None)
  (defn __init__ [self #^ RunnableCanvas demoCanvas]
    (__class__._java_defaults self)
    (import org.allbinary.canvas.RunnableCanvas [RunnableCanvas])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.runnableCanvas demoCanvas)
    None)
  (defn run [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.runnableCanvas.run)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
    None)
  (defn processLoopSleep [self]
    (self.runnableCanvas.processLoopSleep)
    None))

; from org.allbinary.canvas.RunnableCanvas import RunnableCanvas
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

