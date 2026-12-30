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
; package org.allbinary.graphics.displayable.screen
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AboutCommandProcessor []
  (setv #^ AboutCommandProcessor instance None)
  (defn [staticmethod] getInstance []
    (return AboutCommandProcessor.instance))
  (defn process [self #^ CommandListener midletCommandListener #^ Command command #^ Canvas canvas]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import javax.microedition.lcdui.Command [Command])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (midletCommandListener.commandAction command canvas)
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
(defn _AboutCommandProcessor_instance []
  (return (AboutCommandProcessor)))

(lazy_static AboutCommandProcessor "instance" _AboutCommandProcessor_instance)

