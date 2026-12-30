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
; package org.allbinary.midlet
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.microedition.lcdui.CommandListener [CommandListener])
(import javax.microedition.midlet.MIDlet [MIDlet])
(defclass [java_inherited_overloads] AllBinaryMidlet [#* (java_bases MIDlet CommandListener)]
  (setv #^ object NULL_ALLBINARY_MIDLET None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "SET_DISPLAY" None))
    (. (vars self) (setdefault "SETTING_" None))
    (. (vars self) (setdefault "_DISPLAY_" None))
    (. (vars self) (setdefault "SETTING_NO_TITLE" None))
    (. (vars self) (setdefault "hashtable" None))
    (. (vars self) (setdefault "midletDestroyed" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.SET_DISPLAY "setDisplay")
    (setv self.SETTING_ "Setting: ")
    (setv self._DISPLAY_ " Display: ")
    (setv self.SETTING_NO_TITLE "Setting: No Title, Display: ")
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    (when (not-in "midletDestroyed" (vars self))
      (setv self.midletDestroyed False))
    None)
  (defn [staticmethod] getNullInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is AllBinaryMidlet.NULL_ALLBINARY_MIDLET (. (NullUtil.getInstance) NULL_OBJECT))
      (setv AllBinaryMidlet.NULL_ALLBINARY_MIDLET (AllBinaryMidlet)))
    (return AllBinaryMidlet.NULL_ALLBINARY_MIDLET))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.CONSTRUCTOR self "AllBinaryMidlet::AllBinaryMidlet")
    None)
  (defn setDisplay [self #^ Displayable newDisplay]
    (import javax.microedition.lcdui.Display [Display])
    (import javax.microedition.lcdui.Displayable [Displayable])
    (import javax.microedition.lcdui.NullCanvas [NullCanvas])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv title (. (StringUtil.getInstance) EMPTY_STRING))
    (when (is-not newDisplay NullCanvas.NULL_CANVAS)
      (setv title (newDisplay.getTitle))
      (when (is title None)
        (setv title (. (StringUtil.getInstance) EMPTY_STRING)))
      (self.logUtil.putF (str (. (StringMaker) (append self.SETTING_) (append title) (append self._DISPLAY_) (append (. (StringUtil.getInstance) (toString newDisplay))))) self self.SET_DISPLAY))
    (setv display (self.getDisplay))
    (display.setCurrent newDisplay)
    None)
  (defn getDisplay [self]
    (import javax.microedition.lcdui.Display [Display])
    (return (Display.getDisplay self)))
  (defn getCurrentDisplayable [self]
    (import javax.microedition.lcdui.Display [Display])
    (import javax.microedition.lcdui.Displayable [Displayable])
    (return (. (Display.getDisplay self) (getCurrent))))
  (defn setDestroyed [self #^ bool destroyed]
    (setv self.midletDestroyed destroyed)
    None)
  (defn isDestroyed [self]
    (return self.midletDestroyed))
  (defn startApp [self]
    (import javax.microedition.midlet.MIDletStateChangeException [MIDletStateChangeException])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn pauseApp [self]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn destroyAppInRunnable [self #^ bool unconditional #^ bool isProgress]
    None)
  (defn destroyApp [self #^ bool unconditional]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.system.Memory [Memory])
    (setv METHOD_NAME "AllBinaryMidlet::destroyApp")
    (try
      (self.logUtil.putF self.commonStrings.START self METHOD_NAME)
      (PreLogUtil.put (Memory.getInfo) self METHOD_NAME)
      (self.setDestroyed True)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self METHOD_NAME e)))
    None)
  (defn setStartStateHashtable [self #^ (get ABHashtable #(object object)) hashtable]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (append (. (StringUtil.getInstance) (toString hashtable))))) self "setStartStateHashtable")
    (setv self.hashtable hashtable)
    None)
  (defn getStartStateHashtable [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (append (. (StringUtil.getInstance) (toString self.hashtable))))) self "getStartStateHashtable")
    (return self.hashtable))
  (defn getCurrentStateHashtable [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF self.commonStrings.START self "getStateHashtable")
    (return (. (StdUtil.getInstance) NULL_TABLE)))
  (defn commandAction [self #^ Command command #^ Displayable displayable]
    (import javax.microedition.lcdui.Command [Command])
    (import javax.microedition.lcdui.Displayable [Displayable])
    None))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.Display import Display
; from javax.microedition.lcdui.Displayable import Displayable
; from javax.microedition.lcdui.NullCanvas import NullCanvas
; from javax.microedition.midlet.MIDletStateChangeException import MIDletStateChangeException
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.system.Memory import Memory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _AllBinaryMidlet_NULL_ALLBINARY_MIDLET []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static AllBinaryMidlet "NULL_ALLBINARY_MIDLET" _AllBinaryMidlet_NULL_ALLBINARY_MIDLET)

