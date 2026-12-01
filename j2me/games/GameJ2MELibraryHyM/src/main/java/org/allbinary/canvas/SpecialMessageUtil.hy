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
(defclass SpecialMessageUtil []
  (setv #^ SpecialMessageUtil SINGLETON None)
  (defn [staticmethod] getInstance []
    (return SpecialMessageUtil.SINGLETON))
  (defn get [self]
    (import org.allbinary.canvas.GameStatisticsFactory [GameStatisticsFactory])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.system.Memory [Memory])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (Memory.getInfo))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append (str (GameStatisticsFactory.getInstance)))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append " Option: ")
    (if (. (Features.getInstance) (isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL_AUTO_SELECT)))
      (stringBuffer.append (. (OpenGLFeatureFactory.getInstance) OPENGL_AUTO_SELECT (getName)))
      (stringBuffer.append (. (OpenGLFeatureFactory.getInstance) OPENGL_MINIMUM (getName))))
    (return (str stringBuffer))))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.system.Memory import Memory
(defn _SpecialMessageUtil_SINGLETON []
  (return (SpecialMessageUtil)))

(lazy_static SpecialMessageUtil "SINGLETON" _SpecialMessageUtil_SINGLETON)

