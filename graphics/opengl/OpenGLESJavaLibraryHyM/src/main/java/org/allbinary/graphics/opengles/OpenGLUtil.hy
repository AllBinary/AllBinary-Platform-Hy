; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLUtil []
  (setv #^ OpenGLUtil instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.opengles.renderer.RendererStrings [RendererStrings])
    (import org.allbinary.image.PreResourceImageUtil [PreResourceImageUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.renderStrings (RendererStrings.getInstance))
    (setv self.canvasStrings (CanvasStrings.getInstance))
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv self.preResourceImageUtil (PreResourceImageUtil.getInstance))
    (setv self.lockObject (SynchObject))
    (setv self.anyType (SynchObject))
    (setv self.list_ (BasicArrayListD))
    (setv self.runnableList (BasicArrayListD))
    (setv self.created False)
    (setv self.surfaceCreatedAndInitialized False)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLUtil.instance))
  (defn onSurfaceCreated_j1 [self #^ GL10 gl]
    (import org.allbinary.graphics.opengles.OpenGLCapabilities [OpenGLCapabilities])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (try
      (when (not self.created)
        (setv self.created True)
        (PreLogUtil.put (+ (if (is-not (setx _js (. (CommonLabels.getInstance) START_LABEL)) None) _js "null") (if (is-not (setx _js (str (OpenGLCapabilities.getInstance))) None) _js "null")) self self.renderStrings.ON_SURFACE_CREATED))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.renderStrings.ON_SURFACE_CREATED e)))
    None)
  (defn onSurfaceCreated_j2 [self #^ GL10 gl #^ LoadTextures loadTextures]
    (import org.allbinary.graphics.opengles.OpenGLLogUtil [OpenGLLogUtil])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.device.LoadTextures [LoadTextures])
    (try
      (loadTextures.load gl)
      (. (OpenGLLogUtil.getInstance) (logError gl))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.renderStrings.ON_SURFACE_CREATED e)))
    None)
  (defn onSurfaceCreated [self #* args]
    (setv implementation (__class__.__dict__.get (+ "onSurfaceCreated_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (onSurfaceCreated #* args))))
  (defn onSurfaceChanged [self #^ GL10 gl #^ OpenGLESGraphics graphics]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.device.OpenGLESGraphics [OpenGLESGraphics])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.image.opengles.OpenGLImageCache [OpenGLImageCache])
    (import org.allbinary.image.opengles.OpenGLImageCacheFactory [OpenGLImageCacheFactory])
    (when (not self.surfaceCreatedAndInitialized)
      (graphics.init)
      (setv self.surfaceCreatedAndInitialized True))
    (graphics.update)
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (progressCanvas.update graphics)
    (. (OpenGLImageCacheFactory.getInstance) (update gl))
    (self.processRunnables)
    (self.set gl)
    None)
  (defn addImage [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (setv encapsulateImage (self.preResourceImageUtil.encapsulate image))
    (when (is-not encapsulateImage image)
      (with [(java_monitor self.anyType)]
        (self.list_.add encapsulateImage))
      (return encapsulateImage))
    (return image))
  (defn clear [self]
    (with [(java_monitor self.anyType)]
      (self.list_.clear))
    None)
  (defn addRunnable [self #^ object runnable]
    (with [(java_monitor self.lockObject)]
      (when (not (self.runnableList.contains runnable))
        (self.runnableList.add runnable)
        (self.displayInfoSingleton.add self.canvasStrings.SCALED_IMAGES)))
    None)
  (defn processRunnables [self]
    (with [(java_monitor self.lockObject)]
      (setv runnable None)
      (setv size (self.runnableList.size))
      (for [index (range 0 size)]
        (setv runnable (self.runnableList.get index))
        (runnable.run))
      (self.runnableList.clear))
    None)
  (defn set [self #^ GL10 gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (setv size (self.list_.size))
    (setv image None)
    (for [index2 (range 0 size)]
      (setv image (self.list_.get index2))
      (image.set gl))
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.device.LoadTextures import LoadTextures
; from org.allbinary.device.OpenGLESGraphics import OpenGLESGraphics
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.opengles.renderer.RendererStrings import RendererStrings
; from org.allbinary.image.PreResourceImageUtil import PreResourceImageUtil
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
; from org.allbinary.image.opengles.OpenGLImageCache import OpenGLImageCache
; from org.allbinary.image.opengles.OpenGLImageCacheFactory import OpenGLImageCacheFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _OpenGLUtil_instance []
  (return (OpenGLUtil)))

(lazy_static OpenGLUtil "instance" _OpenGLUtil_instance)

