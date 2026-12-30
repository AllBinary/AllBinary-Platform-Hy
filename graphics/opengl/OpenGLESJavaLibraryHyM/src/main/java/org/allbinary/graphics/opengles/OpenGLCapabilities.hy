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
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLCapabilities []
  (setv #^ OpenGLCapabilities instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.CUSTOM_GL_SURFACE_VIEW True)
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.initialized False)
    (setv self.glVersionString self.stringUtil.EMPTY_STRING)
    (setv self.glShaderVersionString self.stringUtil.EMPTY_STRING)
    (setv self.shaderVersion 0)
    (setv self.glRenderer self.stringUtil.EMPTY_STRING)
    (setv self.glVendor self.stringUtil.EMPTY_STRING)
    (setv self.glExtensions self.stringUtil.EMPTY_STRING)
    (when (not-in "possiblyAccelerated" (vars self))
      (setv self.possiblyAccelerated False))
    (setv self.acceleratedString self.stringUtil.EMPTY_STRING)
    (setv self.maxTextureSize 64)
    (setv self.VERSION_1_0 "1.0")
    (setv self.VERSION_1_1 "1.1")
    (setv self.VERSION_2_0 "2.0")
    (setv self.VERSION_3_0 "3.0")
    (setv self.VERSION_3_1 "3.1")
    (setv self.VERSION_3_2 "3.2")
    (setv self.VERSION_HIGHER_THAN_EXISTS "999.999")
    (setv self.VERSION_UNK "Unk")
    (setv self.GL_EXT_GPU_SHADER_100 "GL_ARB_shading_language_100")
    (setv self.GL_EXT_GPU_SHADER4 "GL_EXT_gpu_shader4")
    (setv self.glVersion self.glVersionString)
    (setv self.glInstanceVersion self.VERSION_UNK)
    (when (not-in "glExtensionDrawTexture" (vars self))
      (setv self.glExtensionDrawTexture False))
    (when (not-in "glThreedDrawTexture" (vars self))
      (setv self.glThreedDrawTexture False))
    (when (not-in "glExtensionGPUShader4" (vars self))
      (setv self.glExtensionGPUShader4 False))
    (when (not-in "glExtensionGPUShader100" (vars self))
      (setv self.glExtensionGPUShader100 False))
    (when (not-in "vertexBufferObjectSupport" (vars self))
      (setv self.vertexBufferObjectSupport False))
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLCapabilities.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn isInitialized [self]
    (return self.initialized))
  (defn requireInitialization [self]
    None)
  (defn initCapabilities [self #^ GL10 gl]
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.khronos.opengles.GL11 [GL11])
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (import org.allbinary.image.opengles.OpenGLESGL10ImageFactory [OpenGLESGL10ImageFactory])
    (import org.allbinary.image.opengles.OpenGLESGL11VBOImageFactory [OpenGLESGL11VBOImageFactory])
    (import org.allbinary.image.opengles.OpenGLImageSpecificFactory [OpenGLImageSpecificFactory])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (setv METHOD_NAME "initGLCapabilities")
    (try
      (setv features (Features.getInstance))
      (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (setv openGLImageSpecificFactory (OpenGLImageSpecificFactory.getInstance))
      (setv stringBuffer (StringMaker))
      (setv self.glVersionString (gl.glGetString GL10.GL_VERSION))
      (setv GL_SHADING_LANGUAGE_VERSION 0x8b8c)
      (setv fixedES (and (is-not self.glVersionString None) (or (self.glVersionString.startswith "OpenGL ES-CM 1.") (self.glVersionString.startswith "OpenGL ES-CL 1.") (self.glVersionString.startswith "OpenGL ES 1."))))
      (setv self.glShaderVersionString (if fixedES None (gl.glGetString GL_SHADING_LANGUAGE_VERSION)))
      (when (is self.glShaderVersionString None)
        (setv self.glShaderVersionString self.stringUtil.EMPTY_STRING))
      (try
        (when (and (is-not self.glShaderVersionString None) (>= (self.glShaderVersionString.find ".") 0))
          (setv startIndex (self.glShaderVersionString.rfind " "))
          (when (>= startIndex 0)
            (setv self.glShaderVersionString (java_substring self.glShaderVersionString (if (and (<= (setx _jw (+ startIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
          (setv self.shaderVersion (java_parse_int (self.glShaderVersionString.replace (. (CommonSeps.getInstance) PERIOD) (. (StringUtil.getInstance) EMPTY_STRING)) 10)))
        (except [e Exception]
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self METHOD_NAME e)))
      (setv self.glRenderer (gl.glGetString GL10.GL_RENDERER))
      (setv self.glVendor (gl.glGetString GL10.GL_VENDOR))
      (setv self.glExtensions (gl.glGetString GL10.GL_EXTENSIONS))
      (if (>= (self.glExtensions.find self.GL_EXT_GPU_SHADER_100) 0)
        (setv self.glExtensionGPUShader100 True)
        (setv self.glExtensionGPUShader100 False))
      (if (>= (self.glExtensions.find self.GL_EXT_GPU_SHADER4) 0)
        (setv self.glExtensionGPUShader4 True)
        (setv self.glExtensionGPUShader4 False))
      (when (is self.glRenderer None)
        (setv self.glRenderer self.stringUtil.EMPTY_STRING))
      (if (>= (. (self.glRenderer.lower) (find "pixelflinger")) 0)
        (do
          (setv self.acceleratedString (+ "Probably Not for " (if (is-not self.glRenderer None) self.glRenderer "null")))
          (setv self.possiblyAccelerated False))
        (do
          (setv self.acceleratedString (+ "Probably for " (if (is-not self.glRenderer None) self.glRenderer "null")))
          (setv self.possiblyAccelerated True)))
      (setv self.glExtensionDrawTexture False)
      (cond
        (is self.glVersionString None)
          (do
            (setv self.glVersionString self.stringUtil.EMPTY_STRING)
            (setv self.glVersion self.VERSION_UNK))
        (>= (self.glVersionString.find " 1.0") 0)
          (setv self.glVersion self.VERSION_1_0)
        (>= (self.glVersionString.find " 1.1") 0)
          (setv self.glVersion self.VERSION_1_1)
        (self.glVersionString.startswith "OpenGL ES 2.0")
          (setv self.glVersion self.VERSION_2_0)
        (self.glVersionString.startswith "OpenGL ES 3.0")
          (setv self.glVersion self.VERSION_3_0)
        (self.glVersionString.startswith "OpenGL ES 3.1")
          (setv self.glVersion self.VERSION_3_1)
        (self.glVersionString.startswith "OpenGL ES 3.2")
          (setv self.glVersion self.VERSION_3_2)
        True
          (setv self.glVersion self.VERSION_UNK))
      (cond
        (isinstance gl GL11)
          (setv self.glInstanceVersion self.VERSION_1_1)
        (isinstance gl GL10)
          (setv self.glInstanceVersion self.VERSION_1_0))
      (when (is self.glVendor None)
        (setv self.glVendor self.stringUtil.EMPTY_STRING))
      (when (is self.glExtensions None)
        (setv self.glExtensions self.stringUtil.EMPTY_STRING))
      (when self.possiblyAccelerated
        (PreLogUtil.put (str (. (StringMaker) (append "VBO:?") (appendboolean (= self.glInstanceVersion self.VERSION_1_1)) (append "||") (appendboolean (self.isExtension openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)))) self METHOD_NAME)
        (when (or (= self.glInstanceVersion self.VERSION_1_1) (self.isExtension openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))
          (if (java_predicate AndroidUtil "isAndroid")
            (PreLogUtil.put "VBO implementation was detected, but disabled by default for Android" self METHOD_NAME)
            (PreLogUtil.put "VBO implementation was detected, but disabled for now" self METHOD_NAME))))
      (setv stringUtil (StringUtil.getInstance))
      (if (features.isDefault openGLFeatureFactory.OPENGL_AUTO_SELECT)
        (if self.vertexBufferObjectSupport
          (openGLImageSpecificFactory.setImageFactory (OpenGLESGL11VBOImageFactory))
          (do
            (stringBuffer.append "OpenGL is on but ")
            (stringBuffer.append (stringUtil.toString openGLFeatureFactory.OPENGL_DRAW_TEXTURE))
            (stringBuffer.append " was not available")
            (PreLogUtil.put (str stringBuffer) self METHOD_NAME)
            (openGLImageSpecificFactory.setImageFactory (OpenGLESGL10ImageFactory))))
        (do
          (stringBuffer.append (stringUtil.toString openGLFeatureFactory.OPENGL_AUTO_SELECT))
          (stringBuffer.append " is not on")
          (PreLogUtil.put (str stringBuffer) self METHOD_NAME)
          (openGLImageSpecificFactory.setImageFactory (OpenGLESGL10ImageFactory))))
      (setv maxTextureSizeArray (* [0] 1))
      (gl.glGetIntegerv GL10.GL_MAX_TEXTURE_SIZE maxTextureSizeArray 0)
      (setv self.maxTextureSize (get maxTextureSizeArray 0))
      (setv self.initialized True)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self METHOD_NAME e)))
    None)
  (defn isExtension [self #^ OpenGLFeature gameFeature]
    (setv index (self.glExtensions.find (gameFeature.getName)))
    (if (>= index 0)
      (return True)
      (return False))
    None)
  (defn isGlExtensionDrawTexture [self]
    (self.requireInitialization)
    (return self.glExtensionDrawTexture))
  (defn isGlExtensionGPUShader100 [self]
    (return self.glExtensionGPUShader100))
  (defn isGlExtensionGPUShader4 [self]
    (self.requireInitialization)
    (return self.glExtensionGPUShader4))
  (defn getGlVersion [self]
    (self.requireInitialization)
    (return self.glVersion))
  (defn getGlVersionString [self]
    (self.requireInitialization)
    (return self.glVersionString))
  (defn getGlShaderVersion [self]
    (self.requireInitialization)
    (return self.glShaderVersionString))
  (defn isGlThreedDrawTexture [self]
    (self.requireInitialization)
    (return self.glThreedDrawTexture))
  (defn getGlRenderer [self]
    (self.requireInitialization)
    (return self.glRenderer))
  (defn isVertexBufferObjectSupport [self]
    (self.requireInitialization)
    (return self.vertexBufferObjectSupport))
  (defn isTextureSizeValid [self #^ int widthAndHeight]
    (self.requireInitialization)
    (when (>= self.maxTextureSize widthAndHeight)
      (return True))
    (return False))
  (defn toString [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.tokens.Tokenizer [Tokenizer])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv commonSeps (CommonSeps.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "GL_VERSION: ")
    (stringBuffer.append self.glVersionString)
    (stringBuffer.append " GL_SHADING_LANGUAGE_VERSION: ")
    (stringBuffer.append self.glShaderVersionString)
    (stringBuffer.append " GL_RENDERER: ")
    (stringBuffer.append self.glRenderer)
    (stringBuffer.append " GL_VENDOR: ")
    (stringBuffer.append self.glVendor)
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append " Is Accelerated: ")
    (stringBuffer.append self.acceleratedString)
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append " VBO Support: ")
    (stringBuffer.appendboolean (java_predicate self "isVertexBufferObjectSupport"))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append " Max Texture Size: ")
    (stringBuffer.appendint self.maxTextureSize)
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append " GL_EXTENSIONS: ")
    (try
      (setv tokenizer (Tokenizer commonSeps.SPACE))
      (setv list_ (tokenizer.getTokensFromString self.glExtensions (BasicArrayListD)))
      (setv size (list_.size))
      (for [index (range 0 size)]
        (stringBuffer.append commonSeps.NEW_LINE)
        (stringBuffer.append (self.stringUtil.toString (get list_.objectArray index))))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.TOSTRING e)))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.khronos.opengles.GL11 import GL11
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.image.opengles.OpenGLESGL10ImageFactory import OpenGLESGL10ImageFactory
; from org.allbinary.image.opengles.OpenGLESGL11VBOImageFactory import OpenGLESGL11VBOImageFactory
; from org.allbinary.image.opengles.OpenGLImageSpecificFactory import OpenGLImageSpecificFactory
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.tokens.Tokenizer import Tokenizer
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _OpenGLCapabilities_instance []
  (return (OpenGLCapabilities)))

(lazy_static OpenGLCapabilities "instance" _OpenGLCapabilities_instance)

