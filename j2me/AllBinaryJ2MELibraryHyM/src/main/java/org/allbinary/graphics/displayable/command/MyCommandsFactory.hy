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
; package org.allbinary.graphics.displayable.command
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MyCommandsFactory []
  (setv #^ MyCommandsFactory instance None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Command [Command])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.NO_COMMAND (Command (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING) (- 1) (- 1)))
    (setv self.GAUGE_CHANGE (Command "GAUGE_CHANGE" (. (StringUtil.getInstance) EMPTY_STRING) Command.ITEM 1))
    (setv self.SET_DISPLAYABLE (Command "Display" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 2))
    (setv self.PAUSE_COMMAND (Command "Pause" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 0))
    (setv self.RESUME_COMMAND (Command "Resume" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 0))
    None)
  (defn [staticmethod] getInstance []
    (return MyCommandsFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

; from javax.microedition.lcdui.Command import Command
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _MyCommandsFactory_instance []
  (return (MyCommandsFactory)))

(lazy_static MyCommandsFactory "instance" _MyCommandsFactory_instance)

