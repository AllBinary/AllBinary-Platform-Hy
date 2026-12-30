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
; package org.allbinary.game.layer.resources
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameGraphicsResourceUtil []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.SPRITE "_sprite")
    (setv self.QUARTER "_quarter")
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is GameGraphicsResourceUtil.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GameGraphicsResourceUtil.instance (GameGraphicsResourceUtil)))
    (return GameGraphicsResourceUtil.instance))
  (defn __init__ [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (try
      (setv self.name (self.getString))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    None)
  (defn getString [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GraphicsFeature [GraphicsFeature])
    (import org.allbinary.game.configuration.feature.GraphicsFeatureFactory [GraphicsFeatureFactory])
    (setv graphicsFeatureFactory (GraphicsFeatureFactory.getInstance))
    (setv graphicsFeature graphicsFeatureFactory.NONE)
    (setv features (Features.getInstance))
    (cond
      (features.isFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)
        (setv graphicsFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)
      (features.isFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
        (setv graphicsFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
      (features.isFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)
        (setv graphicsFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)
      (features.isFeature graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)
        (setv graphicsFeature graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY))
    (return (self.getStringForFeature graphicsFeature)))
  (defn getStringForFeature [self #^ GraphicsFeature graphicsFeature]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GraphicsFeature [GraphicsFeature])
    (import org.allbinary.game.configuration.feature.GraphicsFeatureFactory [GraphicsFeatureFactory])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.graphics.opengles.OpenGLFeatureUtil [OpenGLFeatureUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv graphicsFeatureFactory (GraphicsFeatureFactory.getInstance))
    (stringBuffer.delete 0 (stringBuffer.length))
    (setv features (Features.getInstance))
    (cond
      (features.isFeature graphicsFeatureFactory.VECTOR_GRAPHICS)
        None
      (features.isFeature graphicsFeatureFactory.IMAGE_GRAPHICS)
        (cond
          (or (is graphicsFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) (is graphicsFeature graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY))
            None
          (is graphicsFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
            (stringBuffer.append self.SPRITE)
          (is graphicsFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)
            (do
              (stringBuffer.append self.QUARTER)
              (stringBuffer.append self.SPRITE))
          True
            (raise (Exception "None/Unknown Sub Image Resource Type Specified")))
      (java_predicate (OpenGLFeatureUtil.getInstance) "isAnyThreed")
        (stringBuffer.append (. (CanvasStrings.getInstance) OBJ_MODEL))
      True
        (raise (Exception "None/Unknown Main Image Resource Type Specified")))
    (return (str stringBuffer)))
  (defn getName [self]
    (return self.name)))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GraphicsFeature import GraphicsFeature
; from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.opengles.OpenGLFeatureUtil import OpenGLFeatureUtil
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _GameGraphicsResourceUtil_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GameGraphicsResourceUtil "instance" _GameGraphicsResourceUtil_instance)

