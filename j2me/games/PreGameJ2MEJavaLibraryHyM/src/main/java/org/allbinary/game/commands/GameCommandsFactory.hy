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
; package org.allbinary.game.commands
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameCommandsFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Command [Command])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.TOGGLE_FULLSCREEN (Command "Toggle FullScreen" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.TOGGLE_KEYBOARD (Command "Keyboard" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.SET_MENU_DISPLAYABLE (Command "Set Menu Displayable" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.APPLICATION_UPDATE (Command (. (CommonStrings.getInstance) UPDATE) (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.DISPLAY_ABOUT (Command (. (CanvasStrings.getInstance) ABOUT) (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 2))
    (setv self.OPEN_WEB_URL (Command "Open Web URL" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 2))
    (setv self.CLOSE_OPTIONS (Command "Back" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.DISPLAY_OPTIONS (Command (. (CanvasStrings.getInstance) OPTIONS) (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 2))
    (setv self.START_TRACE (Command "Start Trace" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.STOP_TRACE (Command "Stop Trace" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.DEFAULT_OPTIONS (Command "Default" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.SHOW_GAME_CANVAS (Command "Back to Game" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.CLOSE_AND_SHOW_GAME_CANVAS (Command "Back" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.QUIT_COMMAND (Command "Quit" (. (StringUtil.getInstance) EMPTY_STRING) Command.STOP 1))
    (setv self.RESTART_COMMAND (Command "Restart" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 0))
    (setv self.DISPLAY_SAVE_FORM (Command "Save To" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 3))
    (setv self.SAVE (Command "Save" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 3))
    (setv self.DISPLAY_LOAD_FORM (Command "Load" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 3))
    (setv self.LOAD_FILE (Command "Load File" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 3))
    (setv self.DELETE_FILE (Command "Delete File" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.EXIT_COMMAND (Command "Exit" (. (StringUtil.getInstance) EMPTY_STRING) Command.EXIT 2))
    (setv self.EXIT_WITHOUT_PROGRESS_COMMAND (Command "Exit Without Progress" (. (StringUtil.getInstance) EMPTY_STRING) Command.EXIT 2))
    (setv self.START_COMMAND (Command (. (CommonStrings.getInstance) START) (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.CONTINUE_COMMAND (Command "Continue" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.SELECT_COMMAND (Command "Select" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.FEATURE_UPDATE (Command "Feature Update" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    (setv self.BUY_COMMAND (Command "BUY" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is GameCommandsFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GameCommandsFactory.instance (GameCommandsFactory)))
    (return GameCommandsFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

; from javax.microedition.lcdui.Command import Command
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _GameCommandsFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GameCommandsFactory "instance" _GameCommandsFactory_instance)

