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
; package org.allbinary.game.layer.geographic.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.geographic.map.MiniMapLayer [MiniMapLayer])
(defclass [java_inherited_overloads] ImageMiniMapLayer [MiniMapLayer]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "image" None))
    (. (vars self) (setdefault "anchor" 0))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.graphics.Anchor [Anchor])
    (setv self.image NullImage.NULL_IMAGE)
    (setv self.anchor Anchor.TOP_LEFT)
    None)
  (defn __init__ [self #^ BasicGeographicMap geographicMapInterface #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ geographicMapInterface viewPosition))
    (__class__._init_fields self)
    None)
  (defn init [self]
    (import org.allbinary.image.PaintableToImageUtil [PaintableToImageUtil])
    (setv aWidth (self.allBinaryTiledLayer.getWidth))
    (setv aHeight (self.allBinaryTiledLayer.getHeight))
    (setv self.image (PaintableToImageUtil.getImage self.allBinaryTiledLayer aWidth aHeight))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.drawImage self.image self.x self.y self.anchor)
    (self.paintDots graphics)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.image.PaintableToImageUtil import PaintableToImageUtil
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.view.ViewPositionBase import ViewPositionBase

