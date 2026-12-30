;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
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
; package org.allbinary.media.graphics.geography.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ColorFromEventUtil []
  (setv #^ ColorFromEventUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (setv self.YELLOW (. (BasicColorFactory.getInstance) YELLOW))
    (setv self.COLOR_INT (int self.YELLOW))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ColorFromEventUtil.instance))
  (defn getForegroundColor [self #^ AllBinaryGameCanvas gameCanvasInterface]
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv color self.YELLOW)
    (setv geographicMapCompositeInterface (gameCanvasInterface.getLayerManager))
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (when (is-not geographicMapInterface None)
      (setv foregroundBasicColor (geographicMapInterface.getForegroundBasicColor))
      (setv color foregroundBasicColor))
    (return color)))

; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
(defn _ColorFromEventUtil_instance []
  (return (ColorFromEventUtil)))

(lazy_static ColorFromEventUtil "instance" _ColorFromEventUtil_instance)

