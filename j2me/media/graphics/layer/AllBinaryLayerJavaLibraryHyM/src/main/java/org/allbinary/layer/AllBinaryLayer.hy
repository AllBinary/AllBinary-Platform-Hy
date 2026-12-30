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
; package org.allbinary.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.layer.Layer [Layer])
(import org.allbinary.layer.LayerInterface [LayerInterface])
(defclass [java_inherited_overloads] AllBinaryLayer [#* (java_bases Layer LayerInterface)]
  (setv #^ AllBinaryLayer NULL_ALLBINARY_LAYER None)
  (setv #^ str TYPE "Type: ")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "viewPositionEvent" None))
    (. (vars self) (setdefault "halfWidth" 0))
    (. (vars self) (setdefault "halfHeight" 0))
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "viewPosition" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (import org.allbinary.view.event.ViewPositionEvent [ViewPositionEvent])
    (setv self.viewPositionEvent (ViewPositionEvent self))
    (when (not-in "halfWidth" (vars self))
      (setv self.halfWidth 0))
    (when (not-in "halfHeight" (vars self))
      (setv self.halfHeight 0))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (setv self.viewPosition ViewPositionBase.NULL_VIEW_POSITION)
    None)
  (defn __init__ [self #^ str name #^ Rectangle rectangle #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ (rectangle.getWidth) (rectangle.getHeight)))
    (__class__._init_fields self)
    (setv localName None)
    (setv localName (str (. (StringMaker) (append name) (append (. (CommonSeps.getInstance) COLON)) (append (format (& (. (TsUtil.getInstance) (hashCode self)) 0xffffffff) "x")))))
    (setv self.name localName)
    (setv point (rectangle.getPoint))
    (self.setPosition (point.getX) (point.getY) (point.getZ))
    (self.setHalfWidth (>> (int (self.getWidth)) (& (int 1) 31)))
    (self.setHalfHeight (>> (int (self.getHeight)) (& (int 1) 31)))
    (setv self.viewPosition viewPosition)
    (self.viewPosition.setAllbinaryLayer self)
    None)
  (defn setPosition [self #^ int x #^ int y #^ int z]
    (java_super_call (super) "setPosition" x y z)
    None)
  (defn moveDXYZ [self #^ int dx #^ int dy #^ int dz]
    (java_super_call (super) "moveDXYZ" dx dy dz)
    None)
  (defn getXP [self]
    (return (java_super_call (super) "getXP")))
  (defn getYP [self]
    (return (java_super_call (super) "getYP")))
  (defn getZP [self]
    (return (java_super_call (super) "getZP")))
  (defn getWidth [self]
    (return (java_super_call (super) "getWidth")))
  (defn getHeight [self]
    (return (java_super_call (super) "getHeight")))
  (defn setVisible [self #^ bool visible]
    (java_super_call (super) "setVisible" visible)
    None)
  (defn isVisible [self]
    (return (java_super_call (super) "isVisible")))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paint" graphics)
    None)
  (defn onChangeEvent [self #^ ViewPositionEvent layerManagerEvent]
    (import org.allbinary.view.event.ViewPositionEvent [ViewPositionEvent])
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn release [self]
    None)
  (defn getX2 [self]
    (return (if (and (<= (setx _jw (+ (self.getXP) (self.getWidth))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getY2 [self]
    (return (if (and (<= (setx _jw (+ (self.getYP) (self.getHeight))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getZ2 [self]
    (return (int (+ (self.getZP) (self.getDepth)))))
  (defn getName [self]
    (return self.name))
  (defn setHalfWidth [self #^ int halfWidth]
    (setv self.halfWidth halfWidth)
    None)
  (defn getHalfWidth [self]
    (return self.halfWidth))
  (defn setHalfHeight [self #^ int halfHeight]
    (setv self.halfHeight halfHeight)
    None)
  (defn getHalfHeight [self]
    (return self.halfHeight))
  (defn getHalfDepth [self]
    (return (java_idiv (int (self.getDepth)) 2)))
  (defn getViewPosition [self]
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (return self.viewPosition))
  (defn setViewPosition [self #^ ViewPositionBase viewPosition]
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv self.viewPosition viewPosition)
    None)
  (defn getGroupInterface [self]
    (import org.allbinary.game.identification.BasicGroupFactory [BasicGroupFactory])
    (import org.allbinary.game.identification.Group [Group])
    (return (. (BasicGroupFactory.getInstance) NONE_ARRAY)))
  (defn implmentsTickableInterface [self]
    (return False))
  (defn implmentsGameInputInterface [self]
    (return False))
  (defn implmentsArtificialIntelligenceCompositeInterface [self]
    (return False))
  (defn implmentsCollidableInterface [self]
    (return False))
  (defn implementsThreedInterface [self]
    (import org.allbinary.graphics.opengles.OpenGLFeatureUtil [OpenGLFeatureUtil])
    (return (java_predicate (OpenGLFeatureUtil.getInstance) "isAnyThreed")))
  (defn getType [self]
    (return (- 1)))
  (defn getMultiPlayerType [self]
    (return (- 1)))
  (defn toStringAppend [self #^ StringMaker stringBuffer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv positionStrings (PositionStrings.getInstance))
    (setv commonLabels (CommonLabels.getInstance))
    (stringBuffer.append (self.getName))
    (stringBuffer.append commonSeps.COLON)
    (stringBuffer.append AllBinaryLayer.TYPE)
    (stringBuffer.appendint (self.getType))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append positionStrings.X_LABEL)
    (stringBuffer.appendint (self.getXP))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append positionStrings.Y_LABEL)
    (stringBuffer.appendint (self.getYP))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append positionStrings.Z_LABEL)
    (stringBuffer.appendint (self.getZP))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append commonLabels.WIDTH_LABEL)
    (stringBuffer.appendint (self.getWidth))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append commonLabels.HEIGHT_LABEL)
    (stringBuffer.appendint (self.getHeight))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (self.toStringAppend stringBuffer)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.identification.BasicGroupFactory import BasicGroupFactory
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.graphics.opengles.OpenGLFeatureUtil import OpenGLFeatureUtil
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
; from org.allbinary.view.event.ViewPositionEvent import ViewPositionEvent
(defn _AllBinaryLayer_NULL_ALLBINARY_LAYER []
  (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
  (return (AllBinaryLayer (. (StringUtil.getInstance) EMPTY_STRING) RectangleFactory.SINGLETON ViewPositionBase.NULL_VIEW_POSITION)))

(lazy_static AllBinaryLayer "NULL_ALLBINARY_LAYER" _AllBinaryLayer_NULL_ALLBINARY_LAYER)

