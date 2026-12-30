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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
;Many devices don't support this even though it is supposed to
(defclass [java_inherited_overloads] OpenGLESGL11ExtImage [OpenGLESImage]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "a" 0))
    (. (vars self) (setdefault "rectangle" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "a" (vars self))
      (setv self.a 0))
    (when (not-in "rectangle" (vars self))
      (setv self.rectangle None))
    None)
  (defn __init__ [self #^ Image image #^ PlatformBitmapBaseFactory bitmapFactory #^ PlatformTextureBaseFactory textureFactory]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.platform.graphics.PlatformBitmapBaseFactory [PlatformBitmapBaseFactory])
    (import org.allbinary.platform.opengles.PlatformTextureBaseFactory [PlatformTextureBaseFactory])
    (. (super) (__init__ image bitmapFactory textureFactory))
    (__class__._init_fields self)
    (self.onDisplayChangeEvent (. (DisplayInfoSingleton.getInstance) displayChangeEvent))
    (setv self.rectangle [0 (self.getHeight) (self.getWidth) (- (self.getHeight))])
    None)
  (defn onDisplayChangeEvent [self #^ DisplayChangeEvent displayChangeEvent]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (try
      (self.logUtil.putF self.commonStrings.START self "onResize")
      (setv self.a (- (. (DisplayInfoSingleton.getInstance) (getLastHeight)) (self.getHeight)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onResize" e)))
    None)
  (defn set [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.khronos.opengles.GL11 [GL11])
    (import javax.microedition.khronos.opengles.GL11Ext [GL11Ext])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.opengles.OpenGLLogUtil [OpenGLLogUtil])
    (self.onDisplayChangeEvent (. (DisplayInfoSingleton.getInstance) displayChangeEvent))
    (setv gl11 gl)
    (when (java_super_call (super) "initTexture" gl11)
      (self.textureFactory.load gl11 GL10.GL_TEXTURE_2D 0 self 0 True)
      (gl11.glTexParameteriv GL10.GL_TEXTURE_2D GL11Ext.GL_TEXTURE_CROP_RECT_OES self.rectangle 0)
      (gl11.glDisable GL10.GL_TEXTURE_2D)
      (. (OpenGLLogUtil.getInstance) (logError gl11 self)))
    None)
  (defn draw [self #^ GL10 gl #^ int x #^ int y #^ int z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.khronos.opengles.GL11Ext [GL11Ext])
    (gl.glEnable GL10.GL_TEXTURE_2D)
    (gl.glBindTexture GL10.GL_TEXTURE_2D self.openGLESImageProperties.textureID)
    (setv gl11Ext gl)
    (gl11Ext.glDrawTexfOES (float x) (float (if (and (<= (setx _jw (- self.a y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (float z) (float (self.getWidth)) (float (self.getHeight)))
    (gl.glDisable GL10.GL_TEXTURE_2D)
    None))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.khronos.opengles.GL11 import GL11
; from javax.microedition.khronos.opengles.GL11Ext import GL11Ext
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
; from org.allbinary.graphics.opengles.OpenGLLogUtil import OpenGLLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.platform.graphics.PlatformBitmapBaseFactory import PlatformBitmapBaseFactory
; from org.allbinary.platform.opengles.PlatformTextureBaseFactory import PlatformTextureBaseFactory

