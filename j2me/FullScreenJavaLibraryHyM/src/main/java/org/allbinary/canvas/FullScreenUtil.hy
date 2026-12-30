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
; package org.allbinary.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FullScreenUtil []
  (setv #^ FullScreenUtil instance None)
  (defn [staticmethod] getInstance []
    (return FullScreenUtil.instance))
  (defn initOnRun [self #^ Canvas fullScreenInterface #^ CommandListener commandListener]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (fullScreenInterface.waitOnNotify 0)
    (when (is-not commandListener None)
      (self.init fullScreenInterface))
    None)
  (defn init [self #^ Canvas fullScreenInterface]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (setv mainFeatureFactory (MainFeatureFactory.getInstance))
    (setv features (Features.getInstance))
    (if (features.isFeature mainFeatureFactory.FULL_SCREEN)
      (fullScreenInterface.setFullScreenMode True)
      (fullScreenInterface.setFullScreenMode False))
    None)
  (defn isScreenChange [self #^ bool isFullScreen]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (setv mainFeatureFactory (MainFeatureFactory.getInstance))
    (setv features (Features.getInstance))
    (when (!= (features.isFeature mainFeatureFactory.FULL_SCREEN) isFullScreen)
      (return True))
    (return False))
  (defn isScreenChangeCanvas [self #^ Canvas fullScreenInterface]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (return (self.isScreenChange (java_predicate fullScreenInterface "isFullScreenMode")))))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from javax.microedition.lcdui.CommandListener import CommandListener
(defn _FullScreenUtil_instance []
  (return (FullScreenUtil)))

(lazy_static FullScreenUtil "instance" _FullScreenUtil_instance)

