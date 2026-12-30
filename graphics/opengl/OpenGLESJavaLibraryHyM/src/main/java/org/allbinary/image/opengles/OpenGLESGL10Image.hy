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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
(defclass [java_inherited_overloads] OpenGLESGL10Image [OpenGLESImage]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "textureVertexFloatBuffer" None))
    (. (vars self) (setdefault "realOpenGLESImageDraw" None))
    (. (vars self) (setdefault "openGLESImageDraw" None))
    None)
  (defn _init_fields [self]
    (import java.nio.ByteBuffer [ByteBuffer])
    (import java.nio.ByteOrder [ByteOrder])
    (import java.nio.FloatBuffer [FloatBuffer])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.opengles.GLUtil [GLUtil])
    (setv self.textureVertexFloatBuffer (. (ByteBuffer.allocateDirect (* 4 4 2)) (order (ByteOrder.nativeOrder)) (asFloatBuffer)))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66017 [OpenGLESImageDraw]
      (defn __init__ [self #* _java_args]
        (. (super) (__init__ #* _java_args))
        (setv self.glUtil (GLUtil.getInstance))
        (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
        (setv self.textureVertexFloatBuffer _java_listener_owner.textureVertexFloatBuffer)
        (setv self.regionTextureRectangleFloatArray (* [0.0] 8))
        (setv self.regionTextureVertexFloatBuffer (. (ByteBuffer.allocateDirect (* 4 4 2)) (order (ByteOrder.nativeOrder)) (asFloatBuffer)))
        (setv self.regionRectangleFloatArray [0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0])
        (setv self.regionRectangleVertexFloatBuffer (. (ByteBuffer.allocateDirect (* 4 4 3)) (order (ByteOrder.nativeOrder)) (asFloatBuffer)))
        (setv self.openGLESImageProperties _java_listener_owner.openGLESImageProperties)
        None)
      (defn drawRegion [self #^ GL10 gl #^ int viewHeight #^ float x_src #^ float y_src #^ float width #^ float height #^ int x #^ int y #^ int z]
        (import javax.microedition.khronos.opengles.GL10 [GL10])
        (setv imageWidth (_java_listener_owner.getWidth))
        (setv imageHeight (_java_listener_owner.getHeight))
        (setv (get self.regionRectangleFloatArray 7) (float viewHeight))
        (setv (get self.regionRectangleFloatArray 1) (- (get self.regionRectangleFloatArray 7) height))
        (setv (get self.regionRectangleFloatArray 3) width)
        (setv (get self.regionRectangleFloatArray 4) (get self.regionRectangleFloatArray 1))
        (setv (get self.regionRectangleFloatArray 9) (get self.regionRectangleFloatArray 3))
        (setv (get self.regionRectangleFloatArray 10) (get self.regionRectangleFloatArray 7))
        (setv (get self.regionTextureRectangleFloatArray 0) (if (float imageWidth) (/ x_src (float imageWidth)) (java_fdiv x_src (float imageWidth))))
        (setv (get self.regionTextureRectangleFloatArray 1) (if (float imageHeight) (/ (+ y_src (float height)) (float imageHeight)) (java_fdiv (+ y_src (float height)) (float imageHeight))))
        (setv (get self.regionTextureRectangleFloatArray 2) (if (float imageWidth) (/ (+ x_src (float width)) (float imageWidth)) (java_fdiv (+ x_src (float width)) (float imageWidth))))
        (setv (get self.regionTextureRectangleFloatArray 3) (get self.regionTextureRectangleFloatArray 1))
        (setv (get self.regionTextureRectangleFloatArray 4) (get self.regionTextureRectangleFloatArray 0))
        (setv (get self.regionTextureRectangleFloatArray 5) (if (float imageHeight) (/ y_src (float imageHeight)) (java_fdiv y_src (float imageHeight))))
        (setv (get self.regionTextureRectangleFloatArray 6) (get self.regionTextureRectangleFloatArray 2))
        (setv (get self.regionTextureRectangleFloatArray 7) (get self.regionTextureRectangleFloatArray 5))
        (setv u_center (java_fdiv (+ (get self.regionTextureRectangleFloatArray 0) (get self.regionTextureRectangleFloatArray 2)) 2.0))
        (setv v_center (java_fdiv (+ (get self.regionTextureRectangleFloatArray 5) (get self.regionTextureRectangleFloatArray 1)) 2.0))
        (self.glUtil.rotateUVs self.regionTextureRectangleFloatArray (float (if (and (<= (setx _jw (- self.openGLESImageProperties.angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) u_center v_center)
        (gl.glPushMatrix)
        (setv imageProcessor _java_listener_owner.imageProcessor)
        (_java_listener_owner.openGLESImageTranslate.translate gl _java_listener_owner (float x) (float (if (and (<= (setx _jw (- y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (imageProcessor.scale gl self.openGLESImageProperties.scaleX self.openGLESImageProperties.scaleY)
        (imageProcessor.colorMask gl self.openGLESImageProperties.redf self.openGLESImageProperties.greenf self.openGLESImageProperties.bluef self.openGLESImageProperties.alphaf)
        (_java_listener_owner.openGLESImageTranslate.translate2 gl _java_listener_owner)
        (self.regionRectangleVertexFloatBuffer.put self.regionRectangleFloatArray)
        (self.glUtil.position self.regionRectangleVertexFloatBuffer 0)
        (gl.glVertexPointer 3 GL10.GL_FLOAT 0 self.regionRectangleVertexFloatBuffer)
        (gl.glEnableClientState GL10.GL_VERTEX_ARRAY)
        (gl.glEnable GL10.GL_TEXTURE_2D)
        (gl.glBindTexture GL10.GL_TEXTURE_2D self.openGLESImageProperties.textureID)
        (gl.glEnableClientState GL10.GL_TEXTURE_COORD_ARRAY)
        (self.regionTextureVertexFloatBuffer.put self.regionTextureRectangleFloatArray)
        (self.glUtil.position self.regionTextureVertexFloatBuffer 0)
        (gl.glTexCoordPointer 2 GL10.GL_FLOAT 0 self.regionTextureVertexFloatBuffer)
        (gl.glDrawArrays GL10.GL_TRIANGLE_STRIP 0 4)
        (gl.glDisableClientState GL10.GL_VERTEX_ARRAY)
        (gl.glDisableClientState GL10.GL_TEXTURE_COORD_ARRAY)
        (gl.glDisable GL10.GL_TEXTURE_2D)
        (gl.glPopMatrix)
        None)
      (defn draw [self #^ GL10 gl #^ int x #^ int y #^ int z]
        (import javax.microedition.khronos.opengles.GL10 [GL10])
        (setv width (_java_listener_owner.getWidth))
        (setv height (_java_listener_owner.getHeight))
        (self.regionRectangleFloatArray.__setitem__ 7 (float (self.displayInfoSingleton.getLastHeight)))
        (setv (get self.regionRectangleFloatArray 1) (- (get self.regionRectangleFloatArray 7) height))
        (setv (get self.regionRectangleFloatArray 3) (float width))
        (setv (get self.regionRectangleFloatArray 4) (get self.regionRectangleFloatArray 1))
        (setv (get self.regionRectangleFloatArray 9) (get self.regionRectangleFloatArray 3))
        (setv (get self.regionRectangleFloatArray 10) (get self.regionRectangleFloatArray 7))
        (setv (get self.regionTextureRectangleFloatArray 0) 0.0)
        (setv (get self.regionTextureRectangleFloatArray 1) 1.0)
        (setv (get self.regionTextureRectangleFloatArray 2) 1.0)
        (setv (get self.regionTextureRectangleFloatArray 3) 1.0)
        (setv (get self.regionTextureRectangleFloatArray 4) 0.0)
        (setv (get self.regionTextureRectangleFloatArray 5) 0.0)
        (setv (get self.regionTextureRectangleFloatArray 6) 1.0)
        (setv (get self.regionTextureRectangleFloatArray 7) 0.0)
        (gl.glPushMatrix)
        (_java_listener_owner.openGLESImageTranslate.translate gl _java_listener_owner (float x) (float (if (and (<= (setx _jw (- y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (setv imageProcessor _java_listener_owner.imageProcessor)
        (imageProcessor.scale gl self.openGLESImageProperties.scaleX self.openGLESImageProperties.scaleY)
        (imageProcessor.colorMask gl self.openGLESImageProperties.redf self.openGLESImageProperties.greenf self.openGLESImageProperties.bluef self.openGLESImageProperties.alphaf)
        (_java_listener_owner.openGLESImageTranslate.translate2 gl _java_listener_owner)
        (self.regionRectangleVertexFloatBuffer.put self.regionRectangleFloatArray)
        (self.glUtil.position self.regionRectangleVertexFloatBuffer 0)
        (gl.glVertexPointer 3 GL10.GL_FLOAT 0 self.regionRectangleVertexFloatBuffer)
        (gl.glEnableClientState GL10.GL_VERTEX_ARRAY)
        (gl.glEnable GL10.GL_TEXTURE_2D)
        (gl.glBindTexture GL10.GL_TEXTURE_2D self.openGLESImageProperties.textureID)
        (gl.glEnableClientState GL10.GL_TEXTURE_COORD_ARRAY)
        (self.glUtil.rotateUVs self.regionTextureRectangleFloatArray (float (if (and (<= (setx _jw (- self.openGLESImageProperties.angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) 0.5 0.5)
        (self.glUtil.position self.textureVertexFloatBuffer 0)
        (self.textureVertexFloatBuffer.put self.regionTextureRectangleFloatArray)
        (self.glUtil.position self.textureVertexFloatBuffer 0)
        (gl.glTexCoordPointer 2 GL10.GL_FLOAT 0 self.textureVertexFloatBuffer)
        (gl.glDrawArrays GL10.GL_TRIANGLE_STRIP 0 4)
        (gl.glDisableClientState GL10.GL_VERTEX_ARRAY)
        (gl.glDisableClientState GL10.GL_TEXTURE_COORD_ARRAY)
        (gl.glDisable GL10.GL_TEXTURE_2D)
        (gl.glPopMatrix)
        None))
    (setv self.realOpenGLESImageDraw (_JavaListenerN66017))
    (setv self.openGLESImageDraw (OpenGLESImageDraw.getInstance))
    None)
  (defn __init__ [self #^ Image image #^ PlatformBitmapBaseFactory bitmapFactory #^ PlatformTextureBaseFactory textureFactory]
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
  (defn set [self #^ GL gl]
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
  (defn drawRegion [self #^ GL10 gl #^ int viewHeight #^ float x_src #^ float y_src #^ float width #^ float height #^ int x #^ int y #^ int z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (self.openGLESImageDraw.drawRegion gl viewHeight x_src y_src width height x y z)
    None)
  (defn draw [self #^ GL10 gl #^ int x #^ int y #^ int z]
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

