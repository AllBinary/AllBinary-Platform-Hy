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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory [TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory])
(defclass [java_inherited_overloads] TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory [TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory]
  (defn __init__ [self]
    (. (super) (__init__ "OpenGL TouchButton Animations"))
    None)
  (defn init [self level]
    (import org.allbinary.image.opengles.OpenGLImageCacheFactory [OpenGLImageCacheFactory])
    (java_super_call (super) "initImageCache" (OpenGLImageCacheFactory.getInstance) level)
    None)
  (defn isFeature [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (if (. (Features.getInstance) (isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL)))
      (return True)
      (return False))
    None))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.image.opengles.OpenGLImageCacheFactory import OpenGLImageCacheFactory

