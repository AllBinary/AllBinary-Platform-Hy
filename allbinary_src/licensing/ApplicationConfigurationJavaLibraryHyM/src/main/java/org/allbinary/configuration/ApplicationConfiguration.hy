; Generated Code Do Not Modify
; package org.allbinary.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ApplicationConfiguration []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.fullscreen True)
    (setv self.showTitleBar False)
    (setv self.progressBarView False)
    (setv self.FILE "ReloadConfiguration.dat")
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is ApplicationConfiguration.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv ApplicationConfiguration.instance (ApplicationConfiguration)))
    (return ApplicationConfiguration.instance))
  (defn __init__ [self]
    (import org.allbinary.logic.io.file.FileFactory [FileFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (try
      (if (. (FileFactory.getInstance) (isFile self.FILE))
        (self.read)
        (self.write))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    None)
  (defn read [self]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.AbDataInputStream [AbDataInputStream])
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv fileInputStreamFactory (FileStreamFactory.getInstance))
    (setv fileInputStream (fileInputStreamFactory.getFileInputStreamInstance (. (StringUtil.getInstance) EMPTY_STRING) self.FILE))
    (setv dataInputStream (AbDataInputStream fileInputStream))
    (setv fullScreen (dataInputStream.readInt))
    (cond
      (= fullScreen 0)
        (self.setFullscreen False)
      (= fullScreen 1)
        (self.setFullscreen True)
      True
        (raise (Exception "Invalid FullScreen ActivityConfiguration")))
    (setv progressBarView (dataInputStream.readInt))
    (cond
      (= progressBarView 0)
        (self.setProgressBarView False)
      (= progressBarView 1)
        (self.setProgressBarView True)
      True
        (raise (Exception "Invalid ProgressBarView ActivityConfiguration")))
    (setv showTitleBar (dataInputStream.readInt))
    (cond
      (= showTitleBar 0)
        (self.setShowTitleBar False)
      (= showTitleBar 1)
        (self.setShowTitleBar True)
      True
        (raise (Exception "Invalid ShowTitleBar ActivityConfiguration")))
    (self.logUtil.putF (+ "Read Configuration: " (if (is-not (setx _js (str self)) None) _js "null")) self "read")
    None)
  (defn write [self]
    (import java.io.Closeable [Closeable])
    (import java.io.OutputStream [OutputStream])
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.FileStreamFactory [FileStreamFactory])
    (import org.allbinary.logic.io.NullCloseable [NullCloseable])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv closeable NullCloseable.NULL_CLOSEABLE)
    (try
      (self.logUtil.putF (+ "Write Configuration: " (if (is-not (setx _js (str self)) None) _js "null")) self "write")
      (setv fileInputStreamFactory (FileStreamFactory.getInstance))
      (setv fileOutputStream (fileInputStreamFactory.getFileOutputStreamInstance (. (StringUtil.getInstance) EMPTY_STRING) self.FILE))
      (setv dataOutputStream (AbDataOutputStream fileOutputStream))
      (setv closeable dataOutputStream)
      (if (java_predicate self "isFullscreen")
        (dataOutputStream.writeInt 1)
        (dataOutputStream.writeInt 0))
      (if (java_predicate self "isProgressBarView")
        (dataOutputStream.writeInt 1)
        (dataOutputStream.writeInt 0))
      (if (java_predicate self "isShowTitleBar")
        (dataOutputStream.writeInt 1)
        (dataOutputStream.writeInt 0))
      (dataOutputStream.flush)
      (except [e Exception]
        (raise e))
      (finally
        (. (StreamUtil.getInstance) (close closeable))))
    None)
  (defn update [self #^ Feature gameFeature]
    (import org.allbinary.game.configuration.feature.Feature [Feature])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (when (is gameFeature (. (MainFeatureFactory.getInstance) FULL_SCREEN))
      (setv features (Features.getInstance))
      (if (features.isFeature gameFeature)
        (when (not (java_predicate self "isFullscreen"))
          (self.setFullscreen True)
          (self.write))
        (when (java_predicate self "isFullscreen")
          (self.setFullscreen False)
          (self.write))))
    None)
  (defn setFullscreen [self #^ bool fullscreen]
    (setv self.fullscreen fullscreen)
    None)
  (defn isFullscreen [self]
    (return self.fullscreen))
  (defn setShowTitleBar [self #^ bool showTitleBar]
    (setv self.showTitleBar showTitleBar)
    None)
  (defn isShowTitleBar [self]
    (return self.showTitleBar))
  (defn setProgressBarView [self #^ bool progressBarView]
    (setv self.progressBarView progressBarView)
    None)
  (defn isProgressBarView [self]
    (return self.progressBarView))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "isFullscreen: ")
    (stringBuffer.appendboolean (java_predicate self "isFullscreen"))
    (stringBuffer.append " isProgressBarView: ")
    (stringBuffer.appendboolean (java_predicate self "isProgressBarView"))
    (stringBuffer.append " isShowTitleBar: ")
    (stringBuffer.appendboolean (java_predicate self "isShowTitleBar"))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.io.Closeable import Closeable
; from java.io.InputStream import InputStream
; from java.io.OutputStream import OutputStream
; from org.allbinary.game.configuration.feature.Feature import Feature
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbDataInputStream import AbDataInputStream
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.FileStreamFactory import FileStreamFactory
; from org.allbinary.logic.io.NullCloseable import NullCloseable
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.FileFactory import FileFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ApplicationConfiguration_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static ApplicationConfiguration "instance" _ApplicationConfiguration_instance)

