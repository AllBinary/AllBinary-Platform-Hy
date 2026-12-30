; Generated Code Do Not Modify
; package org.platform.opengl
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLGLU []
  (setv #^ OpenGLGLU instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLGLU.instance))
  (defn gluLookAt [self #^ GL10 gl #^ float eyeX #^ float eyeY #^ float eyeZ #^ float centerX #^ float centerY #^ float centerZ #^ float upX #^ float upY #^ float upZ]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn gluProject [self #^ GL10 gl #^ float objX #^ float objY #^ float objZ #^ (get list float) model #^ int modelOffset #^ (get list float) project #^ int projectOffset #^ (get list int) view #^ int viewOffset #^ (get list float) win #^ int winOffset]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn gluUnProject [self #^ GL10 gl #^ float winX #^ float winY #^ float winZ #^ (get list float) model #^ int modelOffset #^ (get list float) project #^ int projectOffset #^ (get list int) view #^ int viewOffset #^ (get list float) obj #^ int objOffset]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn glFrustumf [self #^ GL10 gl #^ float lt #^ float rt #^ float btm #^ float top #^ float zNear #^ float zFar]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError))))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _OpenGLGLU_instance []
  (return (OpenGLGLU)))

(lazy_static OpenGLGLU "instance" _OpenGLGLU_instance)

