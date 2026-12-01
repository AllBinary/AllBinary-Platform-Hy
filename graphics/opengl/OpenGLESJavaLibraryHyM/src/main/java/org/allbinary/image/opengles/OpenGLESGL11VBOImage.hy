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
;This is not actually VBO impl
(defclass [java_inherited_overloads] OpenGLESGL11VBOImage [OpenGLESImage]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "glUtil" None))
    (. (vars self) (setdefault "textureVertexFloatBuffer" None))
    (. (vars self) (setdefault "regionRectangleFloatArray" None))
    (. (vars self) (setdefault "regionRectangleVertexFloatBuffer" None))
    (. (vars self) (setdefault "regionTextureRectangleFloatArray" None))
    (. (vars self) (setdefault "regionTextureVertexFloatBuffer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.opengles.GLUtil [GLUtil])
    (setv self.glUtil (GLUtil.getInstance))
    (setv self.textureVertexFloatBuffer (. (ByteBuffer.allocateDirect (* 4 4 2)) (order (ByteOrder.nativeOrder)) (asFloatBuffer)))
    (setv self.regionRectangleFloatArray [0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0])
    (setv self.regionRectangleVertexFloatBuffer (. (ByteBuffer.allocateDirect (* 4 4 3)) (order (ByteOrder.nativeOrder)) (asFloatBuffer)))
    (setv self.regionTextureRectangleFloatArray (* [0.0] 8))
    (setv self.regionTextureVertexFloatBuffer (. (ByteBuffer.allocateDirect (* 4 4 2)) (order (ByteOrder.nativeOrder)) (asFloatBuffer)))
    None)
  (defn __init__ [self image bitmapFactory textureFactory]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.platform.graphics.PlatformBitmapBaseFactory [PlatformBitmapBaseFactory])
    (import org.allbinary.platform.opengles.PlatformTextureBaseFactory [PlatformTextureBaseFactory])
    (. (super) (__init__ image bitmapFactory textureFactory))
    (__class__._init_fields self)
    (self.initVertices)
    (self.regionRectangleVertexFloatBuffer.put (FloatBuffer.wrap self.regionRectangleFloatArray))
    (self.regionTextureVertexFloatBuffer.put (FloatBuffer.wrap self.regionTextureRectangleFloatArray))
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
      (. (OpenGLLogUtil.getInstance) (logError gl10 self)))
    None)
  (defn drawRegion [self gl viewHeight x_src y_src width height x y z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (setv (get self.regionRectangleFloatArray 0) (float x))
    (setv (get self.regionRectangleFloatArray 7) (float (- viewHeight y)))
    (setv (get self.regionRectangleFloatArray 1) (- (get self.regionRectangleFloatArray 7) height))
    (setv (get self.regionRectangleFloatArray 3) (+ (float x) width))
    (setv (get self.regionRectangleFloatArray 4) (get self.regionRectangleFloatArray 1))
    (setv (get self.regionRectangleFloatArray 6) (float x))
    (setv (get self.regionRectangleFloatArray 9) (get self.regionRectangleFloatArray 3))
    (setv (get self.regionRectangleFloatArray 10) (get self.regionRectangleFloatArray 7))
    (setv (get self.regionTextureRectangleFloatArray 0) (/ x_src (self.getWidth)))
    (setv (get self.regionTextureRectangleFloatArray 1) (/ (+ y_src height) (self.getHeight)))
    (setv (get self.regionTextureRectangleFloatArray 2) (/ (+ x_src width) (self.getWidth)))
    (setv (get self.regionTextureRectangleFloatArray 3) (get self.regionTextureRectangleFloatArray 1))
    (setv (get self.regionTextureRectangleFloatArray 4) (get self.regionTextureRectangleFloatArray 0))
    (setv (get self.regionTextureRectangleFloatArray 5) (/ y_src (self.getHeight)))
    (setv (get self.regionTextureRectangleFloatArray 6) (get self.regionTextureRectangleFloatArray 2))
    (setv (get self.regionTextureRectangleFloatArray 7) (get self.regionTextureRectangleFloatArray 5))
    (self.glUtil.position self.regionRectangleVertexFloatBuffer 0)
    (gl.glVertexPointer 3 GL10.GL_FLOAT 0 self.regionRectangleVertexFloatBuffer)
    (gl.glEnableClientState GL10.GL_VERTEX_ARRAY)
    (gl.glEnable GL10.GL_TEXTURE_2D)
    (gl.glBindTexture GL10.GL_TEXTURE_2D self.openGLESImageProperties.textureID)
    (gl.glEnableClientState GL10.GL_TEXTURE_COORD_ARRAY)
    (self.glUtil.position self.regionTextureVertexFloatBuffer 0)
    (gl.glTexCoordPointer 2 GL10.GL_FLOAT 0 self.regionTextureVertexFloatBuffer)
    (gl.glDrawArrays GL10.GL_TRIANGLE_STRIP 0 4)
    (gl.glDisableClientState GL10.GL_VERTEX_ARRAY)
    (gl.glDisableClientState GL10.GL_TEXTURE_COORD_ARRAY)
    (gl.glDisable GL10.GL_TEXTURE_2D)
    None)
  (defn draw [self gl x y z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv (get self.regionRectangleFloatArray 0) (float x))
    (setv (get self.regionRectangleFloatArray 7) (float (- (. (DisplayInfoSingleton.getInstance) (getLastHeight)) y)))
    (setv (get self.regionRectangleFloatArray 1) (- (get self.regionRectangleFloatArray 7) (self.getHeight)))
    (setv (get self.regionRectangleFloatArray 3) (float (+ x (self.getWidth))))
    (setv (get self.regionRectangleFloatArray 4) (get self.regionRectangleFloatArray 1))
    (setv (get self.regionRectangleFloatArray 6) (float x))
    (setv (get self.regionRectangleFloatArray 9) (get self.regionRectangleFloatArray 3))
    (setv (get self.regionRectangleFloatArray 10) (get self.regionRectangleFloatArray 7))
    (self.glUtil.position self.regionRectangleVertexFloatBuffer 0)
    (gl.glVertexPointer 3 GL10.GL_FLOAT 0 self.regionRectangleVertexFloatBuffer)
    (gl.glEnableClientState GL10.GL_VERTEX_ARRAY)
    (gl.glEnable GL10.GL_TEXTURE_2D)
    (gl.glBindTexture GL10.GL_TEXTURE_2D self.openGLESImageProperties.textureID)
    (gl.glEnableClientState GL10.GL_TEXTURE_COORD_ARRAY)
    (self.glUtil.position self.textureVertexFloatBuffer 0)
    (gl.glTexCoordPointer 2 GL10.GL_FLOAT 0 self.textureVertexFloatBuffer)
    (gl.glDrawArrays GL10.GL_TRIANGLE_STRIP 0 4)
    (gl.glDisableClientState GL10.GL_VERTEX_ARRAY)
    (gl.glDisableClientState GL10.GL_TEXTURE_COORD_ARRAY)
    (gl.glDisable GL10.GL_TEXTURE_2D)
    None))

; from java.nio.ByteBuffer import ByteBuffer
; from java.nio.ByteOrder import ByteOrder
; from java.nio.FloatBuffer import FloatBuffer
; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.opengles.OpenGLLogUtil import OpenGLLogUtil
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.opengles.GLUtil import GLUtil
; from org.allbinary.platform.graphics.PlatformBitmapBaseFactory import PlatformBitmapBaseFactory
; from org.allbinary.platform.opengles.PlatformTextureBaseFactory import PlatformTextureBaseFactory

