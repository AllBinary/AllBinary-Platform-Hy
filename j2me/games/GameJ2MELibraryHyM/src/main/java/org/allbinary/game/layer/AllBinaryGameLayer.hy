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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface [OpenGLSurfaceChangedInterface])
(import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
(import org.allbinary.view.event.ViewPositionEventListenerInterface [ViewPositionEventListenerInterface])
(defclass [java_inherited_overloads] AllBinaryGameLayer [#* (java_bases AllBinaryLayer ViewPositionEventListenerInterface OpenGLSurfaceChangedInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "basicSetColorUtil" None))
    (. (vars self) (setdefault "RED" None))
    (. (vars self) (setdefault "paintable" None))
    (. (vars self) (setdefault "gameKeyEventList" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.color.BasicColorSetUtil [BasicColorSetUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.basicSetColorUtil (BasicColorSetUtil.getInstance))
    (setv self.RED (. (BasicColorFactory.getInstance) RED))
    (setv self.paintable (AllBinaryGameLayer.createPaintable))
    (setv self.gameKeyEventList (BasicArrayListD))
    None)
  (defn [staticmethod] createPaintable []
    (import org.allbinary.game.layer.SWTUtil [SWTUtil])
    (import org.allbinary.game.layer.SWTBlackPaintable [SWTBlackPaintable])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (when SWTUtil.isSWT
      (return (SWTBlackPaintable)))
    (return (NullPaintable.getInstance)))
  (defn __init__ [self #^ str name #^ Rectangle layerInfo #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ name layerInfo viewPosition))
    (__class__._init_fields self)
    None)
  (defn set [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn move [self]
    None)
  (defn getGameKeyEventList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.gameKeyEventList))
  (defn processInput [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn processTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onViewPositionChangeEvent [self]
    (self.onChangeEvent self.viewPositionEvent)
    None)
  (defn onChangeEvent [self #^ ViewPositionEvent layerManagerEvent]
    (import org.allbinary.game.layer.GameLayerUtil [GameLayerUtil])
    (import org.allbinary.view.event.ViewPositionEvent [ViewPositionEvent])
    (if (GameLayerUtil.isOnScreen self)
      (self.setVisible True)
      (self.setVisible False))
    None)
  (defn paintFirst [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.paintable.paint graphics)
    None)
  (defn paintDebug [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv viewPosition (self.getViewPosition))
    (setv viewX (viewPosition.getX))
    (setv viewY (viewPosition.getY))
    (self.basicSetColorUtil.setBasicColorP graphics self.RED)
    (graphics.drawRect viewX viewY (self.getWidth) (self.getHeight))
    None)
  (defn setWidth [self #^ int width]
    (java_super_call (super) "setLayerWidth" width)
    (self.setHalfWidth (>> (int width) (& (int 1) 31)))
    None)
  (defn setHeight [self #^ int height]
    (java_super_call (super) "setLayerHeight" height)
    (self.setHalfHeight (>> (int height) (& (int 1) 31)))
    None))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
; from org.allbinary.view.event.ViewPositionEvent import ViewPositionEvent

