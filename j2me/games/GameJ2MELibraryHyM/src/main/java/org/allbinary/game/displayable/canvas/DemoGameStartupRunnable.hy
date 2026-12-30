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
(import org.allbinary.thread.ABRunnable [ABRunnable])
(defclass [java_inherited_overloads] DemoGameStartupRunnable [ABRunnable]
  (setv #^ int TYPE 4)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "demoCanvas" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "demoCanvas" (vars self))
      (setv self.demoCanvas None))
    None)
  (defn __init__ [self #^ DemoCanvas demoCanvas]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.demoCanvas demoCanvas)
    None)
  (defn run [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.setRunning True)
      (self.demoCanvas.stopGameDemo)
      (self.demoCanvas.create)
      (self.demoCanvas.start)
      (self.setRunning False)
      (except [e Exception]
        (self.setRunning False)
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
    None)
  (defn getType [self]
    (return DemoGameStartupRunnable.TYPE)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

