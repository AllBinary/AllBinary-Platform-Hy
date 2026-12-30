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
; package org.allbinary.game.configuration.feature
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GraphicsFeatureFactory []
  (setv #^ GraphicsFeatureFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.NONE (GraphicsFeature (. (StringUtil.getInstance) NULL_STRING)))
    (setv self.TRANSPARENT_IMAGE_CREATION (GraphicsFeature "Transparent Image Creation"))
    (setv self.IMAGE_GRAPHICS (GraphicsFeature "Image Graphics"))
    (setv self.IMAGE_ROTATION_ON_THE_FLY (GraphicsFeature "Image Rotated On The Fly"))
    (setv self.IMAGE_TO_ARRAY_GRAPHICS (GraphicsFeature "Image To Array Graphics"))
    (setv self.SPRITE_QUARTER_ROTATION_GRAPHICS (GraphicsFeature "Sprite Quarter Rotation Graphics"))
    (setv self.SPRITE_FULL_GRAPHICS (GraphicsFeature "Sprite Full Rotation Graphics"))
    (setv self.VECTOR_GRAPHICS (GraphicsFeature "BasicArrayList Graphics"))
    (setv self.VECTOR_TO_IMAGE_GRAPHICS (GraphicsFeature "BasicArrayList To Image Graphics"))
    None)
  (defn [staticmethod] getInstance []
    (return GraphicsFeatureFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

; from org.allbinary.logic.string.StringUtil import StringUtil
(import org.allbinary.game.configuration.feature.GraphicsFeature [GraphicsFeature])
(defn _GraphicsFeatureFactory_instance []
  (return (GraphicsFeatureFactory)))

(lazy_static GraphicsFeatureFactory "instance" _GraphicsFeatureFactory_instance)

