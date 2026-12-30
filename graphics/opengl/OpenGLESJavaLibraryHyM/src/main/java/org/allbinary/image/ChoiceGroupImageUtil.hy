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
; package org.allbinary.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ChoiceGroupImageUtil []
  (setv #^ ChoiceGroupImageUtil instance None)
  (defn [staticmethod] getInstance []
    (return ChoiceGroupImageUtil.instance))
  (defn init [self]
    (import org.allbinary.image.PreResourceImageUtil [PreResourceImageUtil])
    (import javax.microedition.lcdui.ChoiceGroupImageFactory [ChoiceGroupImageFactory])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (setv features (Features.getInstance))
    (setv choiceGroupFactory (ChoiceGroupImageFactory.getInstance))
    (setv imageArray (choiceGroupFactory.getImageArray))
    (when (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL))
      (setv preResourceImageUtil (PreResourceImageUtil.getInstance))
      (setv size (len imageArray))
      (for [index (range 0 size)]
        (setv (get imageArray index) (preResourceImageUtil.encapsulate (get imageArray index))))
      (choiceGroupFactory.init imageArray))
    None)
  (defn update_j1_1 [self #^ GL gl]
    (import org.allbinary.image.PreResourceImageUtil [PreResourceImageUtil])
    (import javax.microedition.khronos.opengles.GL [GL])
    (import javax.microedition.lcdui.ChoiceGroupImageFactory [ChoiceGroupImageFactory])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (setv features (Features.getInstance))
    (setv choiceGroupFactory (ChoiceGroupImageFactory.getInstance))
    (setv imageArray (choiceGroupFactory.getImageArray))
    (when (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL))
      (setv preResourceImageUtil (PreResourceImageUtil.getInstance))
      (setv size (len imageArray))
      (for [index (range 0 size)]
        (preResourceImageUtil.updateGL gl (get imageArray index))))
    (choiceGroupFactory.init imageArray)
    None)
  (defn update_j1_2 [self #^ Graphics graphics]
    (import org.allbinary.image.PreResourceImageUtil [PreResourceImageUtil])
    (import javax.microedition.lcdui.ChoiceGroupImageFactory [ChoiceGroupImageFactory])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (setv features (Features.getInstance))
    (setv choiceGroupFactory (ChoiceGroupImageFactory.getInstance))
    (setv imageArray (choiceGroupFactory.getImageArray))
    (when (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL))
      (setv preResourceImageUtil (PreResourceImageUtil.getInstance))
      (setv size (len imageArray))
      (for [index (range 0 size)]
        (preResourceImageUtil.update graphics (get imageArray index))))
    (choiceGroupFactory.init imageArray)
    None)
  (defn update [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "GL")))))
      (return ((. (get __class__.__dict__ "update_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "update_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "update_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (update #* args)))))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.lcdui.ChoiceGroupImageFactory import ChoiceGroupImageFactory
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.game.configuration.feature.Features import Features
(defn _ChoiceGroupImageUtil_instance []
  (return (ChoiceGroupImageUtil)))

(lazy_static ChoiceGroupImageUtil "instance" _ChoiceGroupImageUtil_instance)

