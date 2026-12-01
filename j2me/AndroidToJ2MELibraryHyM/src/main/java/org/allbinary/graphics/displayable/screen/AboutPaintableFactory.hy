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
; package org.allbinary.graphics.displayable.screen
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AboutPaintableFactory []
  (setv #^ AboutPaintableFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.paintableArray [(NullPaintable.getInstance)])
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AboutPaintableFactory.instance)))

; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
(defn _AboutPaintableFactory_instance []
  (return (AboutPaintableFactory)))

(lazy_static AboutPaintableFactory "instance" _AboutPaintableFactory_instance)

