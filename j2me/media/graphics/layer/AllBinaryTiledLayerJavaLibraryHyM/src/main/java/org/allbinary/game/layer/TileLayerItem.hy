; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
(import org.allbinary.graphics.form.item.ABCustomItemInterface [ABCustomItemInterface])
(defclass [java_inherited_overloads] TileLayerItem [#* (java_bases ABCustomItem ABCustomItemInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "tiledLayer" None))
    None)
  (defn _init_fields [self]
    (when (not-in "tiledLayer" (vars self))
      (setv self.tiledLayer None))
    None)
  (defn __init__ [self #^ str label #^ AllBinaryTiledLayer tiledLayer #^ int layout #^ str altText #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ label backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (setv self.tiledLayer tiledLayer)
    None)
  (defn setOwner [self #^ Screen owner]
    (import javax.microedition.lcdui.Screen [Screen])
    None)
  (defn getMinimumWidth [self]
    (return (self.tiledLayer.getWidth)))
  (defn getMinimumHeight [self]
    (return (self.tiledLayer.getHeight)))
  (defn getMinContentHeight [self]
    (return (self.tiledLayer.getHeight)))
  (defn getMinContentWidth [self]
    (return (self.tiledLayer.getWidth)))
  (defn getPrefContentHeight [self #^ int width]
    (return (self.tiledLayer.getHeight)))
  (defn getPrefContentWidth [self #^ int height]
    (return (self.tiledLayer.getWidth)))
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.tiledLayer.setPosition x y (self.tiledLayer.getZP))
    (self.tiledLayer.paint graphics)
    None)
  (defn paintUnselected [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getLabel [self]
    (return (java_super_call (super) "getLabel"))))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Screen import Screen
; from org.allbinary.graphics.color.BasicColor import BasicColor

