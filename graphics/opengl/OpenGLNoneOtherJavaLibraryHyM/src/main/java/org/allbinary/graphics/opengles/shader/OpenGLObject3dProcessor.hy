; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader
(import __future__ [annotations])
(defclass OpenGLObject3dProcessor []
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn process_j2 [self gl object3d]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None)
  (defn process_j3 [self gl object3d index]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None)
  (defn process [self #* args]
    (setv implementation (__class__.__dict__.get (+ "process_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (process #* args)))))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from org.allbinary.string.CommonStrings import CommonStrings

