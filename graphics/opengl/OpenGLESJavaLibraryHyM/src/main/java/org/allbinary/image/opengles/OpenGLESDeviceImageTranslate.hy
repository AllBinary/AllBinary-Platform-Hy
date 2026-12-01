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
; package org.allbinary.image.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.image.opengles.OpenGLESImageTranslate [OpenGLESImageTranslate])
(defclass [java_inherited_overloads] OpenGLESDeviceImageTranslate [OpenGLESImageTranslate]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "translateX" 0.0))
    (. (vars self) (setdefault "translateY" 0.0))
    (. (vars self) (setdefault "translateX2" 0.0))
    (. (vars self) (setdefault "translateY2" 0.0))
    None)
  (defn _init_fields [self]
    (setv self.translateX 0.0)
    (setv self.translateY 0.0)
    (setv self.translateX2 0.0)
    (setv self.translateY2 0.0)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn translate [self gl openGLESImage x y]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (openGLESImage.imageProcessor.translate gl (+ self.translateX (* openGLESImage.openGLESImageProperties.scaleX x)) (+ self.translateY (* openGLESImage.openGLESImageProperties.scaleY y)))
    None)
  (defn translate2 [self gl openGLESImage]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (openGLESImage.imageProcessor.translate gl self.translateX2 self.translateY2)
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10

