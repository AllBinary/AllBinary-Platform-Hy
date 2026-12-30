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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.displayable.canvas.GameCommandCanvas [GameCommandCanvas])
(defclass [java_inherited_overloads] GameInputMappingInstructionsCanvas [GameCommandCanvas]
  (setv #^ Command DISPLAY None)
  (setv #^ Command CLOSE None)
  (setv #^ str NAME "GameInputMappingInstructionsCanvas")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "drawStringUtil" None))
    (. (vars self) (setdefault "TITLE" None))
    (. (vars self) (setdefault "instructions" None))
    (. (vars self) (setdefault "colorFillPaintable" None))
    (. (vars self) (setdefault "anchor" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.draw.DrawStringUtil [DrawStringUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.drawStringUtil (DrawStringUtil.getInstance))
    (setv self.TITLE "Input Instructions")
    (setv self.instructions ["Add Input Mapping:" "1. Select the desired action by generating a currently defined input for a given action." "(Example: Press the '1' key to select the Fire action)" "2. Make the newly desired input for the selected action." "(Example: Press 'f' to add it to the selected action)" "Note: If the input is already mapped to another action then it will not be added. You" "will need to deleted from the other action before adding it to another." "Warning: Not all keys map for a given platform and show as Unknown." (. (StringUtil.getInstance) EMPTY_STRING) "Remove Input Mapping:" "1. Select the desired action by generating a currently defined input for a given action." "(Example: Press the key '1' to select the Fire action)" "2. Select a mapped input for the selected action." "(Example: Press the key '1' to select the '1' key input for the selected Fire action)" "3. Press the Delete Key."])
    (when (not-in "colorFillPaintable" (vars self))
      (setv self.colorFillPaintable None))
    (setv self.anchor Anchor.TOP_LEFT)
    None)
  (defn __init__ [self #^ CommandListener commandListener #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.paint.ColorFillPaintableFactory [ColorFillPaintableFactory])
    (. (super) (__init__ commandListener GameInputMappingInstructionsCanvas.NAME (allBinaryGameLayerManager.getBackgroundBasicColor) (allBinaryGameLayerManager.getForegroundBasicColor)))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv self.colorFillPaintable (. (ColorFillPaintableFactory.getInstance) (getInstance (allBinaryGameLayerManager.getBackgroundBasicColor) False)))
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (self.removeAllCommands)
    (self.addCommand GameInputMappingInstructionsCanvas.CLOSE)
    (self.setCommandListener cmdListener)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (self.colorFillPaintable.paint graphics)
    (setv halfWidth (self.displayInfo.getLastHalfWidth))
    (setv beginWidth (>> (. (graphics.getFont) (stringWidth self.TITLE)) 1))
    (graphics.setColor self.foregroundColor)
    (graphics.drawString self.TITLE (if (and (<= (setx _jw (- halfWidth beginWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.fontHeight self.anchor)
    (self.drawStringUtil.drawCenterStrings graphics self.instructions (self.displayInfo.getLastWidth) self.fontHeight halfWidth (if (and (<= (setx _jw (* 3 self.fontHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (java_super_call (super) "paint" graphics)
    None))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.paint.ColorFillBasePaintable import ColorFillBasePaintable
; from org.allbinary.game.paint.ColorFillPaintableFactory import ColorFillPaintableFactory
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.draw.DrawStringUtil import DrawStringUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _GameInputMappingInstructionsCanvas_DISPLAY []
  (import javax.microedition.lcdui.Command [Command])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Command "Help" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1)))

(lazy_static GameInputMappingInstructionsCanvas "DISPLAY" _GameInputMappingInstructionsCanvas_DISPLAY)
(defn _GameInputMappingInstructionsCanvas_CLOSE []
  (import javax.microedition.lcdui.Command [Command])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Command "Close" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1)))

(lazy_static GameInputMappingInstructionsCanvas "CLOSE" _GameInputMappingInstructionsCanvas_CLOSE)

