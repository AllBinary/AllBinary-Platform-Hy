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
; package org.allbinary.graphics.displayable
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass DisplayableInterface []
  (defn addCommand [self #^ Command cmd]
    (import javax.microedition.lcdui.Command [Command])
    (raise (NotImplementedError)))
  (defn getHeight [self]
    (raise (NotImplementedError)))
  (defn getWidth [self]
    (raise (NotImplementedError)))
  (defn removeCommand [self #^ Command cmd]
    (import javax.microedition.lcdui.Command [Command])
    (raise (NotImplementedError)))
  (defn setCommandListener [self #^ CommandListener l]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (raise (NotImplementedError))))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener

