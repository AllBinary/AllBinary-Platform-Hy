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
; package org.allbinary.image.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLESImageExclusionUtil []
  (setv #^ OpenGLESImageExclusionUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLESImageExclusionUtil.instance))
  (defn isCustomScaling [self image]
    (import javax.microedition.lcdui.Image [Image])
    (return False)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _OpenGLESImageExclusionUtil_instance []
  (return (OpenGLESImageExclusionUtil)))

(lazy_static OpenGLESImageExclusionUtil "instance" _OpenGLESImageExclusionUtil_instance)

