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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MidletExitProcessorFactory []
  (setv #^ MidletExitProcessorFactory instance None)
  (defn [staticmethod] getInstance []
    (return MidletExitProcessorFactory.instance))
  (defn getExitInstance [self #^ MIDlet midlet]
    (import org.allbinary.midlet.MidletExitProcessor [MidletExitProcessor])
    (import javax.microedition.midlet.MIDlet [MIDlet])
    (import org.allbinary.AppletUtil [AppletUtil])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.canvas.Processor [Processor])
    (if (or (AppletUtil.isAppletLoader midlet) (java_predicate J2MEUtil "isJ2ME"))
      (return (Processor.getInstance))
      (return (MidletExitProcessor midlet)))
    None))

; from javax.microedition.midlet.MIDlet import MIDlet
; from org.allbinary.AppletUtil import AppletUtil
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.canvas.Processor import Processor
(defn _MidletExitProcessorFactory_instance []
  (return (MidletExitProcessorFactory)))

(lazy_static MidletExitProcessorFactory "instance" _MidletExitProcessorFactory_instance)

