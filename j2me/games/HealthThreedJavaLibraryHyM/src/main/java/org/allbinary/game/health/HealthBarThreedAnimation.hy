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
; package org.allbinary.game.health
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.health.HealthBarAnimation [HealthBarAnimation])
(defclass [java_inherited_overloads] HealthBarThreedAnimation [HealthBarAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "rectangle" None))
    (. (vars self) (setdefault "basicColorFactory_pHealthBarThreedAnimation" None))
    (. (vars self) (setdefault "object3dProcessor" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.threed.min3d.renderer.Object3dProcessorUtil [Object3dProcessorUtil])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (when (not-in "rectangle" (vars self))
      (setv self.rectangle None))
    (setv self.basicColorFactory_pHealthBarThreedAnimation (BasicColorFactory.getInstance))
    (setv self.object3dProcessor (. (Object3dProcessorUtil.getInstance) (getInstanceObject3dProcessor)))
    None)
  (defn __init__ [self #^ AllBinaryLayer layerInterface #^ int location]
    (__class__._java_defaults self)
    (import min3d.objectPrimitives.Rectangle [Rectangle])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ layerInterface location))
    (__class__._init_fields self)
    (setv self.basicColor self.basicColorFactory_pHealthBarThreedAnimation.GREEN)
    (setv self.colorP (int self.basicColor))
    (setv self.rectangle (Rectangle 0.0 0.0 1 1 self.basicColor))
    (self.rectangle.setDoubleSidedEnabled True)
    (self.rectangle.setNormalsEnabled False)
    (self.rectangle.setTexturesEnabled False)
    None)
  (defn updateColor [self]
    (import min3d.core.ColorBufferList [ColorBufferList])
    (setv colorBufferList (. (self.rectangle.getVertices) (getColor4BufferList)))
    (setv size (colorBufferList.size))
    (setv index size)
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (colorBufferList.set index self.basicColor))
    None)
  (defn updateSize [self]
    (import min3d.core.Number3dBufferList [Number3dBufferList])
    (setv number3dBufferList (. (self.rectangle.getVertices) (getPointsOnFacesNumber3dBufferList)))
    (setv width self.x2)
    (setv height (if (and (<= (setx _jw (* self.thickness 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv segsH 1)
    (setv segsW 1)
    (setv row 0)
    (setv col 0)
    (setv w (float (java_idiv width segsW)))
    (setv h (float (java_idiv height segsH)))
    (setv width5 (/ (float width) 2.0))
    (setv height5 (/ (float height) 2.0))
    (setv index 0)
    (for [row (range 0 (+ segsH 1))]
      (for [col (range 0 (+ segsW 1))]
        (number3dBufferList.set (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))) (- (* (float col) w) width5) (- (* (float row) h) height5) 0.0)))
    None)
  (defn onHealthChange [self #^ int newX2]
    (java_super_call (super) "onHealthChange" newX2)
    (self.updateColor)
    (self.updateSize)
    None)
  (defn paintThreedXYZ [self #^ Graphics graphics #^ int x #^ int y #^ int z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import min3d.vos.Number3d [Number3d])
    (import org.allbinary.device.OpenGLESGraphics [OpenGLESGraphics])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv openGLESGraphics graphics)
    (setv gl (openGLESGraphics.getGl10))
    (setv viewPosition (self.allbinaryLayer.getViewPosition))
    (setv positionNumber3d (self.rectangle.getPosition))
    (setv positionNumber3d.x (- (float (viewPosition.getX))))
    (setv positionNumber3d.z (- (float (viewPosition.getY))))
    (setv positionNumber3d.y (+ (viewPosition.getZ) (self.allbinaryLayer.getHeight)))
    (self.object3dProcessor.drawObject gl self.rectangle)
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Graphics import Graphics
; from min3d.core.ColorBufferList import ColorBufferList
; from min3d.core.Number3dBufferList import Number3dBufferList
; from min3d.objectPrimitives.Rectangle import Rectangle
; from min3d.vos.Number3d import Number3d
; from org.allbinary.device.OpenGLESGraphics import OpenGLESGraphics
; from org.allbinary.graphics.threed.min3d.renderer.Object3dProcessor import Object3dProcessor
; from org.allbinary.graphics.threed.min3d.renderer.Object3dProcessorUtil import Object3dProcessorUtil
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.view.ViewPositionBase import ViewPositionBase

