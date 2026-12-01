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
; package org.allbinary.graphics.opengles.renderer
(import __future__ [annotations])
(defclass AllBinaryRendererBase3 []
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn update [self gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (while (> (self.list_.size) 0)
      (setv openGLESImage (self.list_.removeAt 0))
      (when (is-not openGLESImage None)
        (openGLESImage.set gl)))
    None)
  (defn add [self image]
    (import javax.microedition.lcdui.Image [Image])
    (self.list_.add image)
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

