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
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLConfiguration []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.opengl False)
    (setv self.type_ (. (OpenGLFeatureFactory.getInstance) OPENGL_AS_GAME_THREAD))
    (setv self.imageColor (. (OpenGLFeatureFactory.getInstance) IMAGE_COLOR_DEPTH_4444))
    (setv self.color (. (OpenGLFeatureFactory.getInstance) IMAGE_COLOR_DEPTH_4444))
    (setv self.versionSelector (. (OpenGLFeatureFactory.getInstance) OPENGL_AUTO_SELECT))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is OpenGLConfiguration.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv OpenGLConfiguration.instance (OpenGLConfiguration)))
    (return OpenGLConfiguration.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn write [self]
    None)
  (defn init [self]
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.game.configuration.event.ChangedGameFeatureListener [ChangedGameFeatureListener])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (setv features (Features.getInstance))
    (if (. (ChangedGameFeatureListener.getInstance) (isChangedFeature (. (MainFeatureFactory.getInstance) STATIC)))
      (if (java_predicate self "isOpenGL")
        (when (not (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL)))
          (self.logUtil.putF "Turning on OpenGL" self self.commonStrings.INIT)
          (features.addDefault (. (OpenGLFeatureFactory.getInstance) OPENGL))
          (self.logUtil.putF (+ "Using OpenGL Type Feature: " (java_str (self.getType))) self self.commonStrings.INIT)
          (features.addDefault (self.getType))
          (self.logUtil.putF (+ "Using OpenGL ImageColor Feature: " (java_str (self.getImageColor))) self self.commonStrings.INIT)
          (features.addDefault (self.getImageColor))
          (self.logUtil.putF (+ "Using OpenGL Color Feature: " (java_str (self.getColor))) self self.commonStrings.INIT)
          (features.addDefault (self.getColor))
          (self.logUtil.putF (+ "Using OpenGL Version Selector Feature: " (java_str (self.getVersionSelector))) self self.commonStrings.INIT)
          (features.addDefault (self.getVersionSelector)))
        (self.logUtil.putF "OpenGL is Off" self self.commonStrings.INIT))
      (when (and (java_predicate self "isOpenGL") (not (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL))))
        (PreLogUtil.put "OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)" self self.commonStrings.INIT)))
    (PreLogUtil.put (str self) self self.commonStrings.INIT)
    None)
  (defn update [self #^ Feature gameFeature #^ bool colorLocked]
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.game.configuration.feature.Feature [Feature])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (setv features (Features.getInstance))
    (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
    (setv modified False)
    (when (is gameFeature openGLFeatureFactory.OPENGL)
      (if (features.isFeature gameFeature)
        (when (not (java_predicate self "isOpenGL"))
          (self.setOpenGL True)
          (setv modified True))
        (when (java_predicate self "isOpenGL")
          (self.setOpenGL False)
          (setv modified True))))
    (when (or (is gameFeature openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) (is gameFeature openGLFeatureFactory.OPENGL_AS_GAME_THREAD))
      (when (features.isFeature gameFeature)
        (when (is-not gameFeature (self.getType))
          (self.setType gameFeature)
          (setv modified True))))
    (when (or (is gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) (is gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_565) (is gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888))
      (when (features.isFeature gameFeature)
        (when (is-not (self.getImageColor) gameFeature)
          (self.setImageColor gameFeature)
          (when colorLocked
            (cond
              (is gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
                (self.setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
              (is gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)
                (self.setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
              (is gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)
                (self.setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)))
          (setv modified True))))
    (when (or (is gameFeature openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444) (is gameFeature openGLFeatureFactory.OPENGL_COLOR_DEPTH_565) (is gameFeature openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888))
      (when (features.isFeature gameFeature)
        (when (is-not (self.getColor) gameFeature)
          (self.setColor gameFeature)
          (setv modified True))))
    (when (or (is gameFeature openGLFeatureFactory.OPENGL_AUTO_SELECT) (is gameFeature openGLFeatureFactory.OPENGL_MINIMUM))
      (when (features.isFeature gameFeature)
        (self.setVersionSelector gameFeature))
      (setv modified True))
    None)
  (defn setOpenGL [self #^ bool opengl]
    (setv self.opengl opengl)
    None)
  (defn isOpenGL [self]
    (return self.opengl))
  (defn setImageColor [self #^ OpenGLFeature imageColor]
    (setv self.imageColor imageColor)
    None)
  (defn getImageColor [self]
    (return self.imageColor))
  (defn setColor [self #^ OpenGLFeature color]
    (setv self.color color)
    None)
  (defn getColor [self]
    (return self.color))
  (defn setVersionSelector [self #^ OpenGLFeature versionSelector]
    (setv self.versionSelector versionSelector)
    None)
  (defn getVersionSelector [self]
    (return self.versionSelector))
  (defn setType [self #^ OpenGLFeature type_]
    (setv self.type_ type_)
    None)
  (defn getType [self]
    (return self.type_))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringBuffer (StringMaker))
    (setv stringUtil (StringUtil.getInstance))
    (stringBuffer.append " isOpenGL: ")
    (stringBuffer.appendboolean (java_predicate self "isOpenGL"))
    (stringBuffer.append " VersionSelector: ")
    (stringBuffer.append (stringUtil.toString (self.getVersionSelector)))
    (stringBuffer.append " Type: ")
    (stringBuffer.append (stringUtil.toString (self.getType)))
    (stringBuffer.append " Image Color: ")
    (stringBuffer.append (stringUtil.toString (self.getImageColor)))
    (stringBuffer.append " Color: ")
    (stringBuffer.append (stringUtil.toString (self.getColor)))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
; from org.allbinary.game.configuration.feature.Feature import Feature
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
(import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
(defn _OpenGLConfiguration_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static OpenGLConfiguration "instance" _OpenGLConfiguration_instance)

