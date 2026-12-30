; Generated Code Do Not Modify
; package org.allbinary.device
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.microedition.lcdui.Graphics [Graphics])
(import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface [OpenGLSurfaceChangedInterface])
(import org.allbinary.device.GraphicsInterface [GraphicsInterface])
(defclass [java_inherited_overloads] OpenGLESGraphics [#* (java_bases Graphics OpenGLSurfaceChangedInterface GraphicsInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "gl" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.gl NullGL10.NULL_GL10)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn updateGL [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    None)
  (defn set [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    None)
  (defn init [self]
    None)
  (defn update [self]
    None)
  (defn setOrthoginalMode [self]
    None)
  (defn setCameraMode [self]
    None)
  (defn getGl10 [self]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (return self.gl))
  (defn setFontDebug [self #^ Font font #^ FontDebugBase fontDebug]
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.graphics.font.FontDebugBase [FontDebugBase])
    (raise (RuntimeError))))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Font import Font
; from org.allbinary.graphics.font.FontDebugBase import FontDebugBase
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.device.NullGL10 [NullGL10])

