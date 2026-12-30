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
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.item.ABTextItem [ABTextItem])
(defclass [java_inherited_overloads] CommandTextItem [ABTextItem]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "command" None))
    None)
  (defn _init_fields [self]
    (when (not-in "command" (vars self))
      (setv self.command None))
    None)
  (defn __init__ [self #^ Command command #^ int layout #^ str altText #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Command [Command])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ (command.getLabel) layout altText backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (setv self.command command)
    None)
  (defn isFocusable [self]
    (return True))
  (defn getCommand [self]
    (import javax.microedition.lcdui.Command [Command])
    (return self.command)))

; from javax.microedition.lcdui.Command import Command
; from org.allbinary.graphics.color.BasicColor import BasicColor

