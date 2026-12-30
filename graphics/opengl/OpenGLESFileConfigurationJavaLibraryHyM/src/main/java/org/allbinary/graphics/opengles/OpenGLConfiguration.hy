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
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.FILE "OpenGLConfiguration.dat")
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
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
    (import org.allbinary.logic.io.file.FileFactory [FileFactory])
    (__class__._init_fields self)
    (try
      (if (. (FileFactory.getInstance) (isFile self.FILE))
        (self.read)
        (self.write))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
    None)
  (defn read [self]
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import java.io.DataInputStream [DataInputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
    (setv fileInputStreamFactory (FileStreamFactory.getInstance))
    (setv fileInputStream (fileInputStreamFactory.getFileInputStreamInstance (. (StringUtil.getInstance) EMPTY_STRING) self.FILE))
    (setv dataInputStream (DataInputStream fileInputStream))
    (setv openGLValue (dataInputStream.readInt))
    (cond
      (= openGLValue 0)
        (self.setOpenGL False)
      (= openGLValue 1)
        (self.setOpenGL True)
      True
        (raise (Exception "Invalid OpenGL Setting")))
    (setv version (dataInputStream.readUTF))
    (cond
      (= (- (> version (openGLFeatureFactory.OPENGL_AUTO_SELECT.getName)) (< version (openGLFeatureFactory.OPENGL_AUTO_SELECT.getName))) 0)
        (self.setVersionSelector openGLFeatureFactory.OPENGL_AUTO_SELECT)
      (= (- (> version (openGLFeatureFactory.OPENGL_MINIMUM.getName)) (< version (openGLFeatureFactory.OPENGL_MINIMUM.getName))) 0)
        (self.setVersionSelector openGLFeatureFactory.OPENGL_MINIMUM)
      True
        (raise (Exception (+ "OpenGLConfiguration: Error reading version selector: " (if (is-not version None) version "null")))))
    (setv type_ (dataInputStream.readUTF))
    (cond
      (= (- (> type_ (openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName)) (< type_ (openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName))) 0)
        (self.setType openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
      (= (- (> type_ (openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName)) (< type_ (openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName))) 0)
        (self.setType openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
      True
        (raise (Exception "OpenGLConfiguration: Error reading image color")))
    (setv imageColor (dataInputStream.readUTF))
    (cond
      (= (- (> imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName)) (< imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName))) 0)
        (self.setImageColor openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
      (= (- (> imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName)) (< imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName))) 0)
        (self.setImageColor openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
      (= (- (> imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName)) (< imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName))) 0)
        (self.setImageColor openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
      True
        (raise (Exception (+ "OpenGLConfiguration: Error reading image color: " (if (is-not imageColor None) imageColor "null")))))
    (setv color (dataInputStream.readUTF))
    (cond
      (= (- (> color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444.getName)) (< color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444.getName))) 0)
        (self.setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
      (= (- (> color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_565.getName)) (< color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_565.getName))) 0)
        (self.setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
      (= (- (> color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888.getName)) (< color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888.getName))) 0)
        (self.setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
      True
        (raise (Exception (+ "OpenGLConfiguration: Error reading color: " (if (is-not color None) color "null")))))
    (PreLogUtil.put (+ "Read Configuration: " (if (is-not (setx _js (str self)) None) _js "null")) self "read")
    None)
  (defn write [self]
    (import java.io.Closeable [Closeable])
    (import java.io.OutputStream [OutputStream])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.io.NullCloseable [NullCloseable])
    (setv closeable NullCloseable.NULL_CLOSEABLE)
    (try
      (PreLogUtil.put (+ "Write Configuration: " (if (is-not (setx _js (str self)) None) _js "null")) self "write")
      (setv fileInputStreamFactory (FileStreamFactory.getInstance))
      (setv fileOutputStream (fileInputStreamFactory.getFileOutputStreamInstance (. (StringUtil.getInstance) EMPTY_STRING) self.FILE))
      (setv dataOutputStream (AbDataOutputStream fileOutputStream))
      (setv closeable dataOutputStream)
      (if (java_predicate self "isOpenGL")
        (dataOutputStream.writeInt 1)
        (dataOutputStream.writeInt 0))
      (dataOutputStream.writeUTF (. (self.getVersionSelector) (getName)))
      (dataOutputStream.writeUTF (. (self.getType) (getName)))
      (dataOutputStream.writeUTF (. (self.getImageColor) (getName)))
      (dataOutputStream.writeUTF (. (self.getColor) (getName)))
      (dataOutputStream.flush)
      (except [e Exception]
        (raise e))
      (finally
        (. (StreamUtil.getInstance) (close closeable))))
    None)
  (defn init [self]
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.game.configuration.event.ChangedGameFeatureListener [ChangedGameFeatureListener])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (setv features (Features.getInstance))
    (if (. (ChangedGameFeatureListener.getInstance) (isChangedFeature (. (MainFeatureFactory.getInstance) STATIC)))
      (do
        (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
        (if (java_predicate self "isOpenGL")
          (if (or (features.isFeature openGLFeatureFactory.OPENGL_2D) (features.isFeature openGLFeatureFactory.OPENGL_3D) (features.isFeature openGLFeatureFactory.OPENGL_2D_AND_3D))
            (when (not (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL)))
              (self.logUtil.putF "Turning on OpenGL as Default" self self.commonStrings.INIT)
              (features.addDefault (. (OpenGLFeatureFactory.getInstance) OPENGL))
              (self.logUtil.putF (+ "Using OpenGL Type Feature: " (java_str (self.getType))) self self.commonStrings.INIT)
              (features.addDefault (self.getType))
              (self.logUtil.putF (+ "Using OpenGL ImageColor Feature: " (java_str (self.getImageColor))) self self.commonStrings.INIT)
              (features.addDefault (self.getImageColor))
              (self.logUtil.putF (+ "Using OpenGL Color Feature: " (java_str (self.getColor))) self self.commonStrings.INIT)
              (features.addDefault (self.getColor))
              (self.logUtil.putF (+ "Using OpenGL Version Selector Feature: " (java_str (self.getVersionSelector))) self self.commonStrings.INIT)
              (features.addDefault (self.getVersionSelector)))
            (self.logUtil.putF "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)" self self.commonStrings.INIT))
          (self.logUtil.putF "OpenGL is Off" self self.commonStrings.INIT)))
      (when (and (java_predicate self "isOpenGL") (not (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL))))
        (PreLogUtil.put "OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)" self self.commonStrings.INIT)))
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
    (when modified
      (self.write))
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

; from java.io.Closeable import Closeable
; from java.io.DataInputStream import DataInputStream
; from java.io.InputStream import InputStream
; from java.io.OutputStream import OutputStream
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.FileStreamFactory import FileStreamFactory
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.FileFactory import FileFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
; from org.allbinary.game.configuration.feature.Feature import Feature
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.io.NullCloseable import NullCloseable
(import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
(defn _OpenGLConfiguration_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static OpenGLConfiguration "instance" _OpenGLConfiguration_instance)

