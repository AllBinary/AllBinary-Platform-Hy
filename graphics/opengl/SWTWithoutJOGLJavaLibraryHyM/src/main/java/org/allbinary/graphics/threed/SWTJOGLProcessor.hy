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
; package org.allbinary.graphics.threed
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
;SWTWithoutJOGL
(defclass SWTJOGLProcessor [object]
  (setv #^ SWTJOGLProcessor instance None)
  (defn _init_fields [self]
    (setv _java_listener_owner self)
    (defclass _JavaListenerN65771 [GLHolder]
      (defn run [self #^ object renderer]
        None))
    (setv self.glHolder (_JavaListenerN65771))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return SWTJOGLProcessor.instance))
  (defn init [self #^ object display #^ object comp]
    None)
  (defn isHolderCreated [self]
    (return self.glHolder.isCreated))
  (defn setRenderer [self #^ object renderer]
    None)
  (defn isJOGL [self]
    (return False))
  (defn createSurface [self]
    None)
  (defn onSurfaceCreated [self]
    None)
  (defn onSurfaceChangedForEvent [self #^ object event]
    None)
  (defn onSurfaceChanged [self]
    None)
  (defn onSurfaceChangedWH [self #^ int width #^ int height]
    None)
  (defn addListener [self]
    None)
  (defn addListeners [self #^ MIDlet midlet]
    (import javax.microedition.midlet.MIDlet [MIDlet])
    None)
  (defn run [self]
    None)
  (defn clear [self]
    None)
  (defn setCustom [self #^ int width #^ int height #^ float ratio]
    None)
  (defn setRatioProcessor [self #^ RatioProcessor ratioProcessor]
    None)
  (defn charWidth [self #^ Font font #^ str ch]
    (import javax.microedition.lcdui.Font [Font])
    (raise (RuntimeError)))
  (defn charsWidth [self #^ Font font #^ (get list str) ch #^ int offset #^ int length]
    (import javax.microedition.lcdui.Font [Font])
    (raise (RuntimeError)))
  (defn stringWidth [self #^ Font font #^ str str_]
    (import javax.microedition.lcdui.Font [Font])
    (raise (RuntimeError)))
  (defn substringWidth [self #^ Font font #^ str str_ #^ int offset #^ int len_]
    (import javax.microedition.lcdui.Font [Font])
    (raise (RuntimeError))))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.midlet.MIDlet import MIDlet
(import org.allbinary.graphics.threed.GLHolder [GLHolder])
(defn _SWTJOGLProcessor_instance []
  (return (SWTJOGLProcessor)))

(lazy_static SWTJOGLProcessor "instance" _SWTJOGLProcessor_instance)

