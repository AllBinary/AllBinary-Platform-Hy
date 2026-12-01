; Generated Code Do Not Modify
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ScreenInfo []
  (setv #^ ScreenInfo instance None)
  (defn _init_fields [self]
    (setv self.SMALL_WIDTH 320)
    (setv self.SMALL_HEIGHT 240)
    (setv self.MEDIUM_WIDTH 800)
    (setv self.MEDIUM_HEIGHT 600)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ScreenInfo.instance)))

(defn _ScreenInfo_instance []
  (return (ScreenInfo)))

(lazy_static ScreenInfo "instance" _ScreenInfo_instance)

