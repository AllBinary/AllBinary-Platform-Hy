; Generated Code Do Not Modify
; package org.platform.opengl
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLGLUUtils []
  (setv #^ OpenGLGLUUtils instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLGLUUtils.instance))
  (defn makeByteBuffer [self bmp flip]
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (raise (RuntimeError)))
  (defn texImage2D_j8_1 [self gl glVersion target level generateMipMap openGLESImage border flip]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (raise (RuntimeError)))
  (defn texImage2D_j8_2 [self gl glVersion target level generateMipMap bitmap border flip]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (raise (RuntimeError)))
  (defn texImage2D [self #* args]
    (when (and (= (len args) 8) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "GL10")))) (or (is (get args 1) None) (isinstance (get args 1) str)) (isinstance (get args 2) int) (not (isinstance (get args 2) bool)) (isinstance (get args 3) int) (not (isinstance (get args 3) bool)) (isinstance (get args 4) bool) (or (is (get args 5) None) (any (gfor base (. (type (get args 5)) __mro__) (= base.__name__ "OpenGLESImage")))) (isinstance (get args 6) int) (not (isinstance (get args 6) bool)) (isinstance (get args 7) bool))
      (return ((. (get __class__.__dict__ "texImage2D_j8_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 8)
      (return ((. (get __class__.__dict__ "texImage2D_j8_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "texImage2D_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (texImage2D #* args)))))

; from java.nio.ByteBuffer import ByteBuffer
; from javax.microedition.khronos.opengles.GL10 import GL10
; from org.allbinary.graphics.OpenGLBitmap import OpenGLBitmap
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
(defn _OpenGLGLUUtils_instance []
  (return (OpenGLGLUUtils)))

(lazy_static OpenGLGLUUtils "instance" _OpenGLGLUUtils_instance)

