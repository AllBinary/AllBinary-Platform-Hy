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
(import org.allbinary.graphics.paint.ProcessPaintable [ProcessPaintable])
(defclass [java_inherited_overloads] BufferedGameCanvasPaintHelper [ProcessPaintable]
  (setv #^ int MAX_IMAGES 4)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gameCanvas" None))
    (. (vars self) (setdefault "offScreenImage" None))
    (. (vars self) (setdefault "previousImage" None))
    (. (vars self) (setdefault "circularIndexUtil" None))
    (. (vars self) (setdefault "drawCircularIndexUtil" None))
    (. (vars self) (setdefault "anchor" 0))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullCanvas [NullCanvas])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.gameCanvas NullCanvas.NULL_CANVAS)
    (setv self.offScreenImage (* [None] BufferedGameCanvasPaintHelper.MAX_IMAGES))
    (setv self.previousImage NullImage.NULL_IMAGE)
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance BufferedGameCanvasPaintHelper.MAX_IMAGES))
    (setv self.drawCircularIndexUtil (CircularIndexUtil.createInstanceAt (- (& (+ (- BufferedGameCanvasPaintHelper.MAX_IMAGES 1) 0x80000000) 0xffffffff) 0x80000000) BufferedGameCanvasPaintHelper.MAX_IMAGES))
    (setv self.anchor Anchor.TOP_LEFT)
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas gameCanvas]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (raise (Exception "No Longer Used")))
  (defn process [self]
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (setv myCanvas self.gameCanvas)
    (myCanvas.draw (. (get self.offScreenImage (self.circularIndexUtil.getIndex)) (getGraphics)))
    (self.circularIndexUtil.next)
    (self.drawCircularIndexUtil.next)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv self.previousImage (get self.offScreenImage (self.drawCircularIndexUtil.getIndex)))
    (graphics.drawImage self.previousImage 0 0 self.anchor)
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullCanvas import NullCanvas
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

