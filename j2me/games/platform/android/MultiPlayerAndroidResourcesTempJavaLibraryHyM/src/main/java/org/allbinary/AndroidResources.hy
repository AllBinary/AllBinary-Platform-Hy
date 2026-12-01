; Generated Code Do Not Modify
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AndroidResources []
  (setv #^ AndroidResources instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.testgamedemo.R [R])
    (setv self.drawable (drawable))
    (setv self.id (id))
    (setv self.layout (layout))
    (setv self.raw (raw))
    (setv self.string (string))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AndroidResources.instance)))

; from org.allbinary.game.testgamedemo.R import R
(defn _AndroidResources_instance []
  (return (AndroidResources)))

(lazy_static AndroidResources "instance" _AndroidResources_instance)

