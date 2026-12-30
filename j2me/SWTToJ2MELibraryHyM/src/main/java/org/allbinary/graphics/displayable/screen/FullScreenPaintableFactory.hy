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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FullScreenPaintableFactory []
  (setv #^ FullScreenPaintableFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.paint.FullScreenPaintable [FullScreenPaintable])
    (setv self.paintable (FullScreenPaintable.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return FullScreenPaintableFactory.instance)))

; from org.allbinary.game.paint.FullScreenPaintable import FullScreenPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
(defn _FullScreenPaintableFactory_instance []
  (return (FullScreenPaintableFactory)))

(lazy_static FullScreenPaintableFactory "instance" _FullScreenPaintableFactory_instance)

