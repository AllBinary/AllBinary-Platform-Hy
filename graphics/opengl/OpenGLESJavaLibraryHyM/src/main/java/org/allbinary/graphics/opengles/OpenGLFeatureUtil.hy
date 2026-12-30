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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLFeatureUtil []
  (setv #^ OpenGLFeatureUtil instance None)
  (defn _init_fields [self]
    (when (not-in "anyThreed" (vars self))
      (setv self.anyThreed False))
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLFeatureUtil.instance))
  (defn __init__ [self]
    (import org.allbinary.graphics.opengles.OpenGLConfiguration [OpenGLConfiguration])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (__class__._init_fields self)
    (setv openGLConfiguration (OpenGLConfiguration.getInstance))
    (setv features (Features.getInstance))
    (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
    (setv self.anyThreed (and (java_predicate openGLConfiguration "isOpenGL") (or (features.isFeature openGLFeatureFactory.OPENGL_2D_AND_3D) (features.isFeature openGLFeatureFactory.OPENGL_3D))))
    None)
  (defn isAnyThreed [self]
    (return self.anyThreed)))

; from org.allbinary.game.configuration.feature.Features import Features
(defn _OpenGLFeatureUtil_instance []
  (return (OpenGLFeatureUtil)))

(lazy_static OpenGLFeatureUtil "instance" _OpenGLFeatureUtil_instance)

