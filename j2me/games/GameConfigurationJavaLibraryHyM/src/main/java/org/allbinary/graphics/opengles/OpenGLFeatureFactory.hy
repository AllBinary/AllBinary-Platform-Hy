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
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLFeatureFactory []
  (setv #^ OpenGLFeatureFactory instance None)
  (defn _init_fields [self]
    (setv self.OPENGL_OPTIONS (OpenGLFeature "OpenGL Options"))
    (setv self.OPENGL (OpenGLFeature "OpenGL"))
    (setv self.OPENGL_SURFACE_VIEW (OpenGLFeature "GLSurfaceView"))
    (setv self.OPENGL_2D (OpenGLFeature "OpenGL 2D"))
    (setv self.OPENGL_3D (OpenGLFeature "OpenGL 3D"))
    (setv self.OPENGL_2D_AND_3D (OpenGLFeature "OpenGL 2D/3D"))
    (setv self.OPENGL_AUTO_SELECT (OpenGLFeature "Auto Select"))
    (setv self.OPENGL_MINIMUM (OpenGLFeature "Minimum"))
    (setv self.OPENGL_AS_GAME_THREAD (OpenGLFeature "As game thread"))
    (setv self.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS (OpenGLFeature "As different threads"))
    (setv self.IMAGE_COLOR_DEPTH_4444 (OpenGLFeature "4444"))
    (setv self.IMAGE_COLOR_DEPTH_8888 (OpenGLFeature "8888"))
    (setv self.IMAGE_COLOR_DEPTH_565 (OpenGLFeature "565"))
    (setv self.OPENGL_COLOR_DEPTH_4444 (OpenGLFeature "4444"))
    (setv self.OPENGL_COLOR_DEPTH_8888 (OpenGLFeature "8888"))
    (setv self.OPENGL_COLOR_DEPTH_565 (OpenGLFeature "565"))
    (setv self.OPENGL_DRAW_TEXTURE (OpenGLFeature "GL_OES_draw_texture"))
    (setv self.OPENGL_VERTEX_BUFFER_OBJECT (OpenGLFeature "vertex_buffer_object"))
    (setv self.OPENGL_SIMPLE_OBJECT3D_PROCESSOR (OpenGLFeature "Simple Object3d Processor"))
    (setv self.OPENGL_COMPLEX_OBJECT3D_PROCESSOR (OpenGLFeature "Complex Object3d Processor"))
    (setv self.OPENGL_SIMPLE_TEXTURE_PROCESSOR (OpenGLFeature "Simple Texture Processor"))
    (setv self.OPENGL_COMPLEX_TEXTURE_PROCESSOR (OpenGLFeature "Complex Texture Processor"))
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLFeatureFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(import org.allbinary.graphics.opengles.OpenGLFeature [OpenGLFeature])
(defn _OpenGLFeatureFactory_instance []
  (return (OpenGLFeatureFactory)))

(lazy_static OpenGLFeatureFactory "instance" _OpenGLFeatureFactory_instance)

