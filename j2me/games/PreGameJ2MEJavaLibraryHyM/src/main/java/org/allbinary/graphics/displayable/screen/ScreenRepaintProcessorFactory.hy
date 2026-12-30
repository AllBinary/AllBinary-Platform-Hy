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
; package org.allbinary.graphics.displayable.screen
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ScreenRepaintProcessorFactory []
  (setv #^ ScreenRepaintProcessorFactory instance None)
  (defn [staticmethod] getInstance []
    (return ScreenRepaintProcessorFactory.instance))
  (defn __init__ [self]
    None)
  (defn create [self #^ Displayable displayable]
    (import org.allbinary.graphics.displayable.screen.ScreenRepaintProcessor [ScreenRepaintProcessor])
    (import javax.microedition.lcdui.Displayable [Displayable])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.canvas.Processor [Processor])
    (if (not (java_predicate J2MEUtil "isJ2ME"))
      (return (ScreenRepaintProcessor displayable))
      (return (Processor.getInstance)))
    None))

; from javax.microedition.lcdui.Displayable import Displayable
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.canvas.Processor import Processor
(defn _ScreenRepaintProcessorFactory_instance []
  (return (ScreenRepaintProcessorFactory)))

(lazy_static ScreenRepaintProcessorFactory "instance" _ScreenRepaintProcessorFactory_instance)

