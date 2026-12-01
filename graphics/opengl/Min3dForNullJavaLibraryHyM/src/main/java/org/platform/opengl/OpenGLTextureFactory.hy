; Generated Code Do Not Modify
; package org.platform.opengl
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.platform.opengles.PlatformTextureBaseFactory [PlatformTextureBaseFactory])
(defclass [java_inherited_overloads] OpenGLTextureFactory [PlatformTextureBaseFactory]
  (setv #^ OpenGLTextureFactory instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gluUtils" None))
    None)
  (defn _init_fields [self]
    (setv self.gluUtils (OpenGLGLUUtils.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLTextureFactory.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn load [self gl target level image border flip]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Image [Image])
    (raise (RuntimeError))))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Image import Image
(import org.platform.opengl.OpenGLGLUUtils [OpenGLGLUUtils])
(defn _OpenGLTextureFactory_instance []
  (return (OpenGLTextureFactory)))

(lazy_static OpenGLTextureFactory "instance" _OpenGLTextureFactory_instance)

