; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.game.ag.layer.hud.basic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NumberStringHudFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (setv self.NULL_NUMBER_STRING_HUD (self.createHud))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is NumberStringHudFactory.instance (NullUtil.getInstance))
      (setv NumberStringHudFactory.instance (NumberStringHudFactory)))
    (return NumberStringHudFactory.instance))
  (defn createHud [self]
    (import org.allbinary.game.ag.layer.hud.basic.NumberStringHud [NumberStringHud])
    (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (return (NumberStringHud (. (StringUtil.getInstance) EMPTY_STRING) 9 (. (BasicHudFactory.getInstance) ABSOLUTE) 1 0 (. (BasicColorFactory.getInstance) NULL_COLOR)))
      (except [e Exception]
        (setv logUtil (LogUtil.getInstance))
        (setv commonStrings (CommonStrings.getInstance))
        (logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)
        (raise (RuntimeError))))
    None))

; from org.allbinary.game.graphics.hud.BasicHudFactory import BasicHudFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _NumberStringHudFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (NullUtil.getInstance)))

(lazy_static NumberStringHudFactory "instance" _NumberStringHudFactory_instance)

