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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass WebCommandProcessor []
  (setv #^ WebCommandProcessor instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.aboutCommandProcessor (AboutCommandProcessor.getInstance))
    (setv self.list_ (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return WebCommandProcessor.instance))
  (defn process [self #^ CommandListener midletCommandListener #^ Command command #^ Canvas canvas]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import javax.microedition.lcdui.Command [Command])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (when (and (java_predicate Desktop "isDesktopSupported") (. (Desktop.getDesktop) (isSupported Desktop.Action.BROWSE)))
        (. (Desktop.getDesktop) (browse (URI (self.list_.removeAt 0)))))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.PROCESS e)))
    None))

; from java.awt.Desktop import Desktop
; from java.net.URI import URI
; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(import org.allbinary.graphics.displayable.screen.AboutCommandProcessor [AboutCommandProcessor])
(defn _WebCommandProcessor_instance []
  (return (WebCommandProcessor)))

(lazy_static WebCommandProcessor "instance" _WebCommandProcessor_instance)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.awt.Desktop [Desktop])
(import java.net.URI [URI])

