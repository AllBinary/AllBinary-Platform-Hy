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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.visitor.Visitor [Visitor])
(defclass [java_inherited_overloads] LimitCommandsVisitor [Visitor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "isNotSmallDisplay" False))
    None)
  (defn _init_fields [self]
    (when (not-in "isNotSmallDisplay" (vars self))
      (setv self.isNotSmallDisplay False))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.form.ScreenInfo [ScreenInfo])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv self.isNotSmallDisplay (or (and (java_predicate displayInfo "isPortrait") (> (displayInfo.getLastHeight) (. (ScreenInfo.getInstance) SMALL_WIDTH))) (and (not (java_predicate displayInfo "isPortrait")) (> (displayInfo.getLastHeight) (. (ScreenInfo.getInstance) SMALL_HEIGHT)))))
    None)
  (defn visit [self #^ object anyType]
    (import javax.microedition.lcdui.Command [Command])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (setv command anyType)
    (setv booleanFactory (BooleanFactory.getInstance))
    (if (or self.isNotSmallDisplay (= (command.getPriority) 1) (is command (. (GameCommandsFactory.getInstance) EXIT_COMMAND)) (is command (. (GameCommandsFactory.getInstance) EXIT_WITHOUT_PROGRESS_COMMAND)))
      (return booleanFactory.TRUE)
      (return booleanFactory.FALSE))
    None))

; from javax.microedition.lcdui.Command import Command
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.form.ScreenInfo import ScreenInfo
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory

