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
; package org.allbinary.graphics.opengles.shader
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ShaderManager []
  (setv #^ ShaderManager instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.LOAD_SHADER "loadShader")
    (setv self.__VERSION__ "__VERSION__")
    (when (not-in "GL_VERTEX_SHADER" (vars self))
      (setv self.GL_VERTEX_SHADER 0))
    (when (not-in "GL_FRAGMENT_SHADER" (vars self))
      (setv self.GL_FRAGMENT_SHADER 0))
    None)
  (defn [staticmethod] getInstance []
    (return ShaderManager.instance))
  (defn __init__ [self GL_VERTEX_SHADER GL_FRAGMENT_SHADER]
    (__class__._init_fields self)
    (setv self.GL_VERTEX_SHADER GL_VERTEX_SHADER)
    (setv self.GL_FRAGMENT_SHADER GL_FRAGMENT_SHADER)
    None)
  (defn load [self gl resource shaderAsStringArray shaderType]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (return (- 1)))
  (defn loadShader [self gl resource stringList shaderType]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (- 1))))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _ShaderManager_instance []
  (return (ShaderManager (- 1) (- 1))))

(lazy_static ShaderManager "instance" _ShaderManager_instance)

