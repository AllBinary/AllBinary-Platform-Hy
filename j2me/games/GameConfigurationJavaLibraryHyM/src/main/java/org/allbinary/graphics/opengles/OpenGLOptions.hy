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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass OpenGLOptions []
  (defn init [self]
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups [GameFeatureChoiceGroups])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
    (when (. (Features.getInstance) (isFeature openGLFeatureFactory.OPENGL_OPTIONS))
      (setv openGLMultipleList (BasicArrayListD))
      (openGLMultipleList.add openGLFeatureFactory.OPENGL)
      (. (GameFeatureChoiceGroups.getMultipleInstance) (add "OpenGL (Complete Restart)" openGLMultipleList))
      (setv openGLVersionSelectorMultipleList (BasicArrayListD))
      (openGLVersionSelectorMultipleList.add openGLFeatureFactory.OPENGL_AUTO_SELECT)
      (openGLVersionSelectorMultipleList.add openGLFeatureFactory.OPENGL_MINIMUM)
      (. (GameFeatureChoiceGroups.getExclusiveInstance) (add "OpenGL Version Selector" openGLVersionSelectorMultipleList))
      (setv openGLImageColorMultipleList (BasicArrayListD))
      (openGLImageColorMultipleList.add openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
      (openGLImageColorMultipleList.add openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)
      (. (GameFeatureChoiceGroups.getExclusiveInstance) (add "OpenGL Image Color RGBA" openGLImageColorMultipleList)))
    None))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureChoiceGroups import GameFeatureChoiceGroups
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

