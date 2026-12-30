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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.paint.InitUpdatePaintable [InitUpdatePaintable])
(defclass [java_inherited_overloads] PreGameSelectorPaintable [InitUpdatePaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "title" None))
    (. (vars self) (setdefault "canvasDrawLineString" None))
    (. (vars self) (setdefault "preGameScrollSelectionForm" None))
    None)
  (defn _init_fields [self]
    (when (not-in "title" (vars self))
      (setv self.title None))
    (when (not-in "canvasDrawLineString" (vars self))
      (setv self.canvasDrawLineString None))
    (when (not-in "preGameScrollSelectionForm" (vars self))
      (setv self.preGameScrollSelectionForm None))
    None)
  (defn __init__ [self #^ str title #^ PreGameScrollSelectionForm preGameScrollSelectionForm]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.draw.CanvasDrawLineString [CanvasDrawLineString])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.title title)
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv self.canvasDrawLineString (CanvasDrawLineString (displayInfo.getLastHalfWidth) 0))
    (setv self.preGameScrollSelectionForm preGameScrollSelectionForm)
    None)
  (defn update [self]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.draw.CanvasDrawLineString [CanvasDrawLineString])
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv self.canvasDrawLineString (CanvasDrawLineString (displayInfo.getLastHalfWidth) 0))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (graphics.setColor (int (. (BasicColorFactory.getInstance) WHITE)))
    (self.canvasDrawLineString.paint graphics self.title 0)
    (. (self.getPreGameSelectionForm) (paint graphics))
    None)
  (defn getPreGameSelectionForm [self]
    (return self.preGameScrollSelectionForm)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.draw.CanvasDrawLineString import CanvasDrawLineString

