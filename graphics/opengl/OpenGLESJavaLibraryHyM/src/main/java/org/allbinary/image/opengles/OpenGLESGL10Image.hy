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
; package org.allbinary.image.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
(defclass [java_inherited_overloads] OpenGLESGL10Image [OpenGLESImage]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "textureVertexFloatBuffer" None))
    (. (vars self) (setdefault "realOpenGLESImageDraw" None))
    (. (vars self) (setdefault "openGLESImageDraw" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.opengles.GLUtil [GLUtil])
    (setv self.textureVertexFloatBuffer (. (ByteBuffer.allocateDirect (* 4 4 2)) (order (ByteOrder.nativeOrder)) (asFloatBuffer)))
    (setv self.realOpenGLESImageDraw (OpenGLESImageDraw))
    (setv self.openGLESImageDraw (OpenGLESImageDraw.getInstance))
    None)
  (defn __init__ [self image bitmapFactory textureFactory]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.platform.graphics.PlatformBitmapBaseFactory [PlatformBitmapBaseFactory])
    (import org.allbinary.platform.opengles.PlatformTextureBaseFactory [PlatformTextureBaseFactory])
    (. (super) (__init__ image bitmapFactory textureFactory))
    (__class__._init_fields self)
    (self.initVertices)
    None)
  (defn initVertices [self]
    (self.textureVertexFloatBuffer.put 0.0)
    (self.textureVertexFloatBuffer.put 1.0)
    (self.textureVertexFloatBuffer.put 1.0)
    (self.textureVertexFloatBuffer.put 1.0)
    (self.textureVertexFloatBuffer.put 0.0)
    (self.textureVertexFloatBuffer.put 0.0)
    (self.textureVertexFloatBuffer.put 1.0)
    (self.textureVertexFloatBuffer.put 0.0)
    (self.textureVertexFloatBuffer.rewind)
    None)
  (defn set [self gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.graphics.opengles.OpenGLLogUtil [OpenGLLogUtil])
    (setv gl10 gl)
    (when (java_super_call (super) "initTexture" gl10)
      (self.textureFactory.load gl10 GL10.GL_TEXTURE_2D 0 self 0 True)
      (gl10.glDisable GL10.GL_TEXTURE_2D)
      (setv self.openGLESImageDraw self.realOpenGLESImageDraw)
      (. (OpenGLLogUtil.getInstance) (logError gl10 self)))
    None)
  (defn drawRegion [self gl viewHeight x_src y_src width height x y z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (self.openGLESImageDraw.drawRegion gl viewHeight x_src y_src width height x y z)
    None)
  (defn draw [self gl x y z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (self.openGLESImageDraw.draw gl x y z)
    None))

; from java.nio.ByteBuffer import ByteBuffer
; from java.nio.ByteOrder import ByteOrder
; from java.nio.FloatBuffer import FloatBuffer
; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.opengles.OpenGLLogUtil import OpenGLLogUtil
; from org.allbinary.opengles.GLUtil import GLUtil
; from org.allbinary.platform.graphics.PlatformBitmapBaseFactory import PlatformBitmapBaseFactory
; from org.allbinary.platform.opengles.PlatformTextureBaseFactory import PlatformTextureBaseFactory
(import org.allbinary.image.opengles.OpenGLESImageDraw [OpenGLESImageDraw])

