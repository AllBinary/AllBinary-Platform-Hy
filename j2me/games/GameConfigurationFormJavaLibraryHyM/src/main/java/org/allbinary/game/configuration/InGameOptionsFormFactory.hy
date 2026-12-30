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
; package org.allbinary.game.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InGameOptionsFormFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.SINGLETON (CommandForm.getNullCommandForm))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is InGameOptionsFormFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv InGameOptionsFormFactory.instance (InGameOptionsFormFactory)))
    (return InGameOptionsFormFactory.instance))
  (defn init [self #^ CommandListener commandListener #^ Init initInterface #^ str title #^ BasicColor backgrounBasicColor #^ BasicColor foregroundBasicColor]
    (import org.allbinary.game.configuration.InGameOptionsForm [InGameOptionsForm])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (import org.allbinary.init.Init [Init])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (when (is self.SINGLETON (CommandForm.getNullCommandForm))
        (initInterface.init)
        (setv self.SINGLETON (InGameOptionsForm commandListener title backgrounBasicColor foregroundBasicColor)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.INIT e)))
    None)
  (defn get [self]
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (return self.SINGLETON)))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.screen.CommandForm import CommandForm
; from org.allbinary.init.Init import Init
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _InGameOptionsFormFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static InGameOptionsFormFactory "instance" _InGameOptionsFormFactory_instance)

