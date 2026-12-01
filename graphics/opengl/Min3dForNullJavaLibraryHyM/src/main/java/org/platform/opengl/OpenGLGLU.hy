; Generated Code Do Not Modify
; package org.platform.opengl
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLGLU []
  (setv #^ OpenGLGLU instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLGLU.instance))
  (defn gluLookAt [self gl eyeX eyeY eyeZ centerX centerY centerZ upX upY upZ]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn gluProject [self gl objX objY objZ model modelOffset project projectOffset view viewOffset win winOffset]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn gluUnProject [self gl winX winY winZ model modelOffset project projectOffset view viewOffset obj objOffset]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn glFrustumf [self gl lt rt btm top zNear zFar]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError))))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _OpenGLGLU_instance []
  (return (OpenGLGLU)))

(lazy_static OpenGLGLU "instance" _OpenGLGLU_instance)

