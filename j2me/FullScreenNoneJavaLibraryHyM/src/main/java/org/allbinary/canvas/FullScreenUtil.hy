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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FullScreenUtil []
  (setv #^ FullScreenUtil instance None)
  (defn [staticmethod] getInstance []
    (return FullScreenUtil.instance))
  (defn initOnRun [self fullScreenInterface commandListener]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (when (is-not commandListener None)
      (self.init fullScreenInterface))
    None)
  (defn init [self fullScreenInterface]
    (import javax.microedition.lcdui.Canvas [Canvas])
    None)
  (defn isScreenChange [self isFullScreen]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (setv mainFeatureFactory (MainFeatureFactory.getInstance))
    (setv features (Features.getInstance))
    (when (!= (features.isFeature mainFeatureFactory.FULL_SCREEN) isFullScreen)
      (return True))
    (return False))
  (defn isScreenChangeCanvas [self fullScreenInterface]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (return (self.isScreenChange False))))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
(defn _FullScreenUtil_instance []
  (return (FullScreenUtil)))

(lazy_static FullScreenUtil "instance" _FullScreenUtil_instance)

