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
; package org.allbinary.graphics.color
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicColorFactory []
  (setv #^ BasicColorFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.NULL_COLOR (self.createInstanceARGB 255 255 255 255 "null color"))
    (setv self.TAN (self.createInstance 0xe9d8b5))
    (setv self.SKIN_PINK (self.createInstance 0xfdcece))
    (setv self.RED (self.createInstanceAN (. (BasicColorUtil.getInstance) ALPHA) 0xff0000 "red"))
    (setv self.LIGHT_RED (self.createInstanceAN (. (BasicColorUtil.getInstance) ALPHA) 0xffa0a0 "light red"))
    (setv self.DARK_GREEN (self.createInstance 0x00ff00))
    (setv self.GREEN (self.createInstanceAN (. (BasicColorUtil.getInstance) ALPHA) 0x00dd00 "green"))
    (setv self.LIGHT_GREEN (self.createInstance 0x007700))
    (setv self.PURPLE (self.createInstanceAN (. (BasicColorUtil.getInstance) ALPHA) 0x400040 "purple"))
    (setv self.BLUE (self.createInstanceAN (. (BasicColorUtil.getInstance) ALPHA) 0x0000ff "blue"))
    (setv self.LIGHT_BLUE (self.createInstance 0x00aaff))
    (setv self.VERY_LIGHT_BLUE (self.createInstance 0x000033))
    (setv self.PUCE (self.createInstance 0xff00aa))
    (setv self.AQUA (self.createInstance 0x00ffff))
    (setv self.YELLOW (self.createInstanceAN (. (BasicColorUtil.getInstance) ALPHA) 0xffff00 "yellow"))
    (setv self.PINK (self.createInstance 0xff00ff))
    (setv self.BLACK (self.createInstanceAN (. (BasicColorUtil.getInstance) ALPHA) 0x000000 "black"))
    (setv self.GREY (self.createInstanceAN (. (BasicColorUtil.getInstance) ALPHA) 0xaaaaaa "grey"))
    (setv self.LIGHT_GREY (self.createInstance 0xc0c0c0))
    (setv self.DARK_GREY (self.createInstance 0x404040))
    (setv self.ORANGE (self.createInstance 0xe07718))
    (setv self.BROWN (self.createInstance 0x956b00))
    (setv self.WHITE (self.createInstance 0xffffff))
    (setv self.TRANSPARENT_COLOR (self.createInstanceAN 0x00000000 0x000000 (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv self.TRANSPARENT_GREY (self.createInstanceAN 0x52000000 0xececec (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv self.TRANSPARENT_BLACK (self.createInstanceAN 0x52000000 0x000000 (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv self.TRANSPARENT_RED (self.createInstanceAN 0x52000000 0xff0000 (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv self.CLEAR_COLOR self.BLACK)
    (setv self.BORDER_COLOR self.WHITE)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return BasicColorFactory.instance))
  (defn createInstance [self #^ int value]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.BasicColorUtil [BasicColorUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (BasicColor (. (BasicColorUtil.getInstance) ALPHA) value (. (StringUtil.getInstance) EMPTY_STRING))))
  (defn createInstanceA [self #^ int alphaValue #^ int value]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (BasicColor alphaValue value (. (StringUtil.getInstance) EMPTY_STRING))))
  (defn createInstanceAN [self #^ int alphaValue #^ int value #^ str name]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (BasicColor alphaValue value name)))
  (defn createInstanceARGB [self #^ int alphaValue #^ int r #^ int g #^ int b #^ str name]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv ALPHA_MASK (- 0xff000000 0x100000000))
    (return (BasicColor alphaValue (if (and (<= (setx _jw (+ (& (- (% (+ (<< alphaValue (& 24 31)) 0x80000000) 0x100000000) 0x80000000) ALPHA_MASK) (& (- (% (+ (<< r (& 16 31)) 0x80000000) 0x100000000) 0x80000000) 0x00ff0000) (& (- (% (+ (<< g (& 8 31)) 0x80000000) 0x100000000) 0x80000000) 0x0000ff00) (& b 0x000000ff))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (. (StringUtil.getInstance) EMPTY_STRING)))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.string.StringUtil import StringUtil
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsProperty import JsProperty
(import org.allbinary.graphics.color.BasicColorUtil [BasicColorUtil])
(defn _BasicColorFactory_instance []
  (return (BasicColorFactory)))

(lazy_static BasicColorFactory "instance" _BasicColorFactory_instance)

