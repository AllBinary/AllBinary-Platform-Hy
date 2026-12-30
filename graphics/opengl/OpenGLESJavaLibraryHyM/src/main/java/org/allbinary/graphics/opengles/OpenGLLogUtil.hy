; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLLogUtil []
  (setv #^ OpenGLLogUtil instance None)
  (defn _init_fields [self]
    (setv self.MAX_TEXTURE " Max Texture Size: ")
    (setv self.LOG_ERROR "logError")
    (setv self.IMAGE " Image: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLLogUtil.instance))
  (defn logError_j1 [self #^ GL10 gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.image.opengles.OpenGLStrings [OpenGLStrings])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv error (gl.glGetError))
    (when (!= error GL10.GL_NO_ERROR)
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (. (OpenGLStrings.getInstance) GL_ERROR_LABEL))
      (stringBuffer.appendint error)
      (when (= error 1281)
        (stringBuffer.append self.MAX_TEXTURE)
        (setv maxTextureSize (* [0] 1))
        (gl.glGetIntegerv GL10.GL_MAX_TEXTURE_SIZE maxTextureSize 0)
        (stringBuffer.appendint (get maxTextureSize 0)))
      (if (= error 1280)
        (PreLogUtil.put (str stringBuffer) self (. (OpenGLStrings.getInstance) SET))
        (ForcedLogUtil.log (str stringBuffer) self)))
    None)
  (defn logError_j2 [self #^ GL10 gl #^ Image image]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.opengles.OpenGLStrings [OpenGLStrings])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv error (gl.glGetError))
    (when (!= error GL10.GL_NO_ERROR)
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (. (OpenGLStrings.getInstance) GL_ERROR_LABEL))
      (stringBuffer.appendint error)
      (when (= error 1281)
        (stringBuffer.append self.MAX_TEXTURE)
        (setv maxTextureSize (* [0] 1))
        (gl.glGetIntegerv GL10.GL_MAX_TEXTURE_SIZE maxTextureSize 0)
        (stringBuffer.appendint (get maxTextureSize 0)))
      (stringBuffer.append self.IMAGE)
      (stringBuffer.append (str image))
      (PreLogUtil.put (str stringBuffer) self self.LOG_ERROR))
    None)
  (defn logError [self #* args]
    (setv implementation (__class__.__dict__.get (+ "logError_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (logError #* args)))))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.image.opengles.OpenGLStrings import OpenGLStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
(defn _OpenGLLogUtil_instance []
  (return (OpenGLLogUtil)))

(lazy_static OpenGLLogUtil "instance" _OpenGLLogUtil_instance)

