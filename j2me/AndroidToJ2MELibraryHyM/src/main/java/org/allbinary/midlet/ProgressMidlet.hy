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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.midlet.AllBinaryMidlet [AllBinaryMidlet])
;AndroidToJ2ME
(defclass [java_inherited_overloads] ProgressMidlet [AllBinaryMidlet]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "abeClientInformation" None))
    None)
  (defn _init_fields [self]
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    None)
  (defn __init__ [self #^ ClientInformationFactory clientInformationFactory]
    (__class__._java_defaults self)
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.globals.Globals [Globals])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.ClientInformationFactory [ClientInformationFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (. (Globals.getInstance) (init (. (TsUtil.getInstance) (getClassClassLoader self)) (. (StringUtil.getInstance) EMPTY_STRING)))
    (self.preInit)
    (setv self.abeClientInformation (clientInformationFactory.getInstance))
    None)
  (defn preInit [self]
    None)
  (defn exitProgress [self #^ bool isProgress]
    (import org.allbinary.midlet.MidletExitProcessorFactory [MidletExitProcessorFactory])
    (import org.allbinary.midlet.ExitRunnable [ExitRunnable])
    (import org.allbinary.canvas.Processor [Processor])
    (import org.allbinary.thread.PrimaryThreadPool [PrimaryThreadPool])
    (import org.allbinary.thread.ThreadPool [ThreadPool])
    (setv processor (. (MidletExitProcessorFactory.getInstance) (getExitInstance self)))
    (try
      (setv primaryThreadPool (PrimaryThreadPool.getInstance))
      (setv runnable (ExitRunnable self processor isProgress))
      (primaryThreadPool.runTask runnable)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "exit" e)
        (try
          (processor.process)
          (except [e2 Exception]
            (self.logUtil.put self.commonStrings.EXCEPTION self "exit" e)))))
    None))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.canvas.Processor import Processor
; from org.allbinary.globals.Globals import Globals
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ClientInformationFactory import ClientInformationFactory
; from org.allbinary.thread.PrimaryThreadPool import PrimaryThreadPool
; from org.allbinary.thread.ThreadPool import ThreadPool

