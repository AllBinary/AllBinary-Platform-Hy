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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.displayable.canvas.GameCommandCanvas [GameCommandCanvas])
(import org.allbinary.game.input.event.RawKeyEventListener [RawKeyEventListener])
(defclass [java_inherited_overloads] CustomTextBox [#* (java_bases GameCommandCanvas RawKeyEventListener)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "textFieldItem" None))
    (. (vars self) (setdefault "inputFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (when (not-in "textFieldItem" (vars self))
      (setv self.textFieldItem None))
    (setv self.inputFactory (InputFactory.getInstance))
    None)
  (defn __init__ [self #^ CommandListener cmdListener #^ str label #^ str text #^ int maxSize #^ int constraints #^ Font font #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.form.item.ABTextFieldItem [ABTextFieldItem])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.validation.TextItemVisitor [TextItemVisitor])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__ cmdListener label backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (setv stringUtil (StringUtil.getInstance))
    (setv textFieldItem (ABTextFieldItem self (TextItemVisitor) stringUtil.EMPTY_STRING stringUtil.EMPTY_STRING maxSize 0 stringUtil.EMPTY_STRING font backgroundBasicColor foregroundBasicColor))
    (textFieldItem.setString text)
    (setv self.textFieldItem textFieldItem)
    (self.setTitle label)
    None)
  (defn submit [self]
    None)
  (defn onEventRaw [self #^ int keyCode #^ int deviceId #^ bool repeated]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append self.commonStrings.START) (appendint keyCode))) self "onEvent")
    (self.keyPressedByDevice keyCode deviceId)
    None)
  (defn keyPressed [self #^ int keyCode]
    (self.keyPressedByDevice keyCode 0)
    None)
  (defn keyReleased [self #^ int keyCode]
    (self.keyReleasedByDevice keyCode 0)
    None)
  (defn keyRepeated [self #^ int keyCode]
    (self.keyRepeatedByDevice keyCode 0)
    None)
  (defn keyPressedByDevice [self #^ int keyCode #^ int deviceId]
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.game.input.PlatformKeyFactory [PlatformKeyFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (try
      (self.logUtil.putF (str (. (StringMaker) (append (. (CommonSeps.getInstance) SPACE)) (appendint keyCode))) self self.gameInputStrings.KEY_PRESSED)
      (setv platformKeyFactory (PlatformKeyFactory.getInstance))
      (setv input (self.inputFactory.getInstanceById keyCode))
      (if (platformKeyFactory.isSubmission input)
        (self.submit)
        (self.textFieldItem.keyPressed keyCode))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.KEY_PRESSED e)))
    None)
  (defn keyReleasedByDevice [self #^ int keyCode #^ int deviceId]
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (graphics.setColor self.backgroundColor)
    (graphics.fillRect 0 0 (self.displayInfo.getLastWidth) (self.displayInfo.getLastHeight))
    (graphics.setColor self.foregroundColor)
    (when (not (java_predicate J2MEUtil "isJ2ME"))
      (graphics.drawString (self.getTitle) 8 1 0))
    (self.paintXY graphics 8 (+ (. (graphics.getFont) (getHeight)) 2))
    (java_super_call (super) "paint" graphics)
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.textFieldItem.paintXY graphics x y)
    None)
  (defn getTextFieldItem [self]
    (return self.textFieldItem)))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.game.input.Input import Input
; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.game.input.PlatformKeyFactory import PlatformKeyFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.form.item.validation.TextItemVisitor import TextItemVisitor
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps

