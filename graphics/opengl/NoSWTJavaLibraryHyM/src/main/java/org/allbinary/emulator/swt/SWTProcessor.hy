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
; package org.allbinary.emulator.swt
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SWTProcessor []
  (setv #^ SWTProcessor instance None)
  (defn _init_fields [self]
    (import org.allbinary.thread.NullRunnable [NullRunnable])
    (setv self.runnable (NullRunnable.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return SWTProcessor.instance))
  (defn process [self #^ Display display]
    (import org.eclipse.swt.widgets.Display [Display])
    (display.sleep)
    None))

; from org.eclipse.swt.widgets.Display import Display
; from org.allbinary.thread.NullRunnable import NullRunnable
(defn _SWTProcessor_instance []
  (return (SWTProcessor)))

(lazy_static SWTProcessor "instance" _SWTProcessor_instance)

