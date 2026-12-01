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
(import java.lang.JavaRuntimeStatic [lazy_static])
;OpenGLNone
(defclass SWTJOGLProcessor [object]
  (setv #^ SWTJOGLProcessor instance None)
  (defn [staticmethod] getInstance []
    (return SWTJOGLProcessor.instance))
  (defn init [self display comp]
    None)
  (defn isHolderCreated [self]
    (return True))
  (defn setRenderer [self renderer]
    None)
  (defn isJOGL [self]
    (return False))
  (defn createSurface [self]
    None)
  (defn onSurfaceCreated [self]
    None)
  (defn onSurfaceChangedForEvent [self event]
    None)
  (defn onSurfaceChanged [self]
    None)
  (defn onSurfaceChangedWH [self width height]
    None)
  (defn addListener [self]
    None)
  (defn addListeners [self midlet]
    (import javax.microedition.midlet.MIDlet [MIDlet])
    None)
  (defn run [self]
    None)
  (defn clear [self]
    None)
  (defn setCustom [self width height ratio]
    None)
  (defn setRatioProcessor [self ratioProcessor]
    None)
  (defn isPortraitRatioProcessor [self]
    (return True))
  (defn charWidth [self font ch]
    (import javax.microedition.lcdui.Font [Font])
    (raise (RuntimeError)))
  (defn charsWidth [self font ch offset length]
    (import javax.microedition.lcdui.Font [Font])
    (raise (RuntimeError)))
  (defn stringWidth [self font str_]
    (import javax.microedition.lcdui.Font [Font])
    (raise (RuntimeError)))
  (defn substringWidth [self font str_ offset len_]
    (import javax.microedition.lcdui.Font [Font])
    (raise (RuntimeError))))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.midlet.MIDlet import MIDlet
(defn _SWTJOGLProcessor_instance []
  (return (SWTJOGLProcessor)))

(lazy_static SWTJOGLProcessor "instance" _SWTJOGLProcessor_instance)

