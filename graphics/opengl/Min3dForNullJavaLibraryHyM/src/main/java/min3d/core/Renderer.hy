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
; Java interface
(import __future__ [annotations])
(defclass Renderer []
  (defn onSurfaceCreated [self gl config]
    (import javax.microedition.khronos.egl.EGLConfig [EGLConfig])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (NotImplementedError)))
  (defn onSurfaceChanged [self gl width height]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (NotImplementedError)))
  (defn onDrawFrame [self gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (NotImplementedError))))

; from javax.microedition.khronos.egl.EGLConfig import EGLConfig
; from javax.microedition.khronos.opengles.GL10 import GL10

