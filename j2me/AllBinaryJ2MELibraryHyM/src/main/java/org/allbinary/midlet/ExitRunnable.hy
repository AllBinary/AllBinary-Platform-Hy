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
; package org.allbinary.midlet
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ExitRunnable [object]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "midlet" (vars self))
      (setv self.midlet None))
    (when (not-in "processor" (vars self))
      (setv self.processor None))
    (when (not-in "isProgress" (vars self))
      (setv self.isProgress False))
    None)
  (defn __init__ [self #^ AllBinaryMidlet midlet #^ Processor processor #^ bool isProgress]
    (import org.allbinary.canvas.Processor [Processor])
    (__class__._init_fields self)
    (setv self.midlet midlet)
    (setv self.isProgress isProgress)
    (setv self.processor processor)
    None)
  (defn run [self]
    (import javax.microedition.lcdui.NullCanvas [NullCanvas])
    (try
      (self.logUtil.putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (self.midlet.destroyAppInRunnable False self.isProgress)
      (self.midlet.setDisplay NullCanvas.NULL_CANVAS)
      (self.midlet.notifyDestroyed)
      (self.logUtil.putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (self.processor.process)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)
        (try
          (self.processor.process)
          (except [e2 Exception]
            (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))))
    None))

; from javax.microedition.lcdui.NullCanvas import NullCanvas
; from org.allbinary.canvas.Processor import Processor
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

