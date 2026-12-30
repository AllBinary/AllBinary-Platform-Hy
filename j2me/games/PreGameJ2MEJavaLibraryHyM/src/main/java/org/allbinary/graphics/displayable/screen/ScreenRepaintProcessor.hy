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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.canvas.Processor [Processor])
(defclass [java_inherited_overloads] ScreenRepaintProcessor [Processor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "displayable" None))
    None)
  (defn _init_fields [self]
    (when (not-in "displayable" (vars self))
      (setv self.displayable None))
    None)
  (defn __init__ [self #^ Displayable displayable]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Displayable [Displayable])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.displayable displayable)
    None)
  (defn process [self]
    (import org.allbinary.graphics.displayable.screen.ScreenRepaintUtil [ScreenRepaintUtil])
    (ScreenRepaintUtil.repaint self.displayable)
    None))

; from javax.microedition.lcdui.Displayable import Displayable

