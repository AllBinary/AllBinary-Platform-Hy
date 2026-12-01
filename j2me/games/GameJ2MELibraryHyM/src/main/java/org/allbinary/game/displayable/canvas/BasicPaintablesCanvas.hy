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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.displayable.canvas.GameCommandCanvas [GameCommandCanvas])
(defclass [java_inherited_overloads] BasicPaintablesCanvas [GameCommandCanvas]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "paintableArray" None))
    (. (vars self) (setdefault "colorFillPaintable" None))
    None)
  (defn _init_fields [self]
    (when (not-in "paintableArray" (vars self))
      (setv self.paintableArray None))
    (when (not-in "colorFillPaintable" (vars self))
      (setv self.colorFillPaintable None))
    None)
  (defn __init__ [self cmdListener name allBinaryGameLayerManager paintableArray]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.paint.ColorFillPaintableFactory [ColorFillPaintableFactory])
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (. (super) (__init__ cmdListener name (allBinaryGameLayerManager.getBackgroundBasicColor) (allBinaryGameLayerManager.getForegroundBasicColor)))
    (__class__._init_fields self)
    (setv self.paintableArray paintableArray)
    (setv self.colorFillPaintable (. (ColorFillPaintableFactory.getInstance) (getInstance (allBinaryGameLayerManager.getBackgroundBasicColor) False)))
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.colorFillPaintable.paint graphics)
    (graphics.setColor self.foregroundColor)
    (for [index (range (- (len self.paintableArray) 1) (- 0 1) (- 1))]
      (. (get self.paintableArray index) (paint graphics)))
    (java_super_call (super) "paint" graphics)
    None))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.paint.ColorFillBasePaintable import ColorFillBasePaintable
; from org.allbinary.game.paint.ColorFillPaintableFactory import ColorFillPaintableFactory
; from org.allbinary.graphics.paint.Paintable import Paintable

