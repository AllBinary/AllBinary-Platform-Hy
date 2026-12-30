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
; package org.allbinary.game.layer.hud.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] GameNotificationEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "string" None))
    (. (vars self) (setdefault "seconds" None))
    (. (vars self) (setdefault "basicColor" None))
    (. (vars self) (setdefault "removeable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.string (. (StringUtil.getInstance) EMPTY_STRING))
    (when (not-in "seconds" (vars self))
      (setv self.seconds None))
    (setv self.basicColor (. (BasicColorFactory.getInstance) BLACK))
    (when (not-in "removeable" (vars self))
      (setv self.removeable None))
    None)
  (defn __init__ [self #^ object anyType #^ str string #^ int seconds #^ BasicColor basicColor #^ bool permanent]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ anyType))
    (__class__._init_fields self)
    (self.setString string)
    (setv self.seconds seconds)
    (self.setBasicColorP basicColor)
    (setv self.removeable permanent)
    None)
  (defn getString [self]
    (return self.string))
  (defn getSeconds [self]
    (return self.seconds))
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor))
  (defn getPermanent [self]
    (return self.removeable))
  (defn setString [self #^ str string]
    (setv self.string string)
    None)
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    None))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.string.StringUtil import StringUtil

