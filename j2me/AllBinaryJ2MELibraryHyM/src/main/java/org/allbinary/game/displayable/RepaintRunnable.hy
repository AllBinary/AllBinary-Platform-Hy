; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.displayable
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.thread.ARunnable [ARunnable])
(defclass [java_inherited_overloads] RepaintRunnable [ARunnable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "canvas" None))
    None)
  (defn _init_fields [self]
    (when (not-in "canvas" (vars self))
      (setv self.canvas None))
    None)
  (defn __init__ [self #^ Canvas canvas]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Canvas [Canvas])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.canvas canvas)
    None)
  (defn run [self]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.canvas.repaint)
      (. (DisplayInfoSingleton.getInstance) (process))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (setv logUtil (LogUtil.getInstance))
        (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

