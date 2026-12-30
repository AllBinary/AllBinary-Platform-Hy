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
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is ApplicationConfiguration.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv ApplicationConfiguration.instance (ApplicationConfiguration)))
    (return ApplicationConfiguration.instance))
  (defn __init__ [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (try
      (self.read)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    None)
  (defn read [self]
    (self.setFullscreen True)
    (self.setProgressBarView False)
    (self.setShowTitleBar False)
    (self.logUtil.putF (+ "Read Configuration: " (if (is-not (setx _js (str self)) None) _js "null")) self "read")
    None)
  (defn write [self]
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

; from org.allbinary.game.configuration.feature.Feature import Feature
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ApplicationConfiguration_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static ApplicationConfiguration "instance" _ApplicationConfiguration_instance)

