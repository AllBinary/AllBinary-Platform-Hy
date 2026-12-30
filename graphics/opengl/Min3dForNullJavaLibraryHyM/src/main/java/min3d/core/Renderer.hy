; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package min3d.core
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass Renderer []
  (defn onSurfaceCreated [self #^ GL10 gl #^ EGLConfig config]
    (import javax.microedition.khronos.egl.EGLConfig [EGLConfig])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (NotImplementedError)))
  (defn onSurfaceChanged [self #^ GL10 gl #^ int width #^ int height]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (NotImplementedError)))
  (defn onDrawFrame [self #^ GL10 gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (NotImplementedError))))

; from javax.microedition.khronos.egl.EGLConfig import EGLConfig
; from javax.microedition.khronos.opengles.GL10 import GL10

