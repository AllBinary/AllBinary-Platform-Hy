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
  (defn [staticmethod] getInstance []
    (return AboutPaintableFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.game.paint.AboutPaintable [AboutPaintable])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (setv INFO ["Built with the" "AllBinary Platform" (. (StringUtil.getInstance) EMPTY_STRING) "Comments or Questions:" "support@allbinary.com"])
    (setv DEVELOPERS ["Developed By:" "Travis Berthelot"])
    (setv self.paintableArray (. (AboutPaintable.getInstance INFO DEVELOPERS) (getPaintableArrayInstance)))
    None))

; from org.allbinary.game.paint.AboutPaintable import AboutPaintable
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _AboutPaintableFactory_instance []
  (return (AboutPaintableFactory)))

(lazy_static AboutPaintableFactory "instance" _AboutPaintableFactory_instance)

