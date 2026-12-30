; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
; package org.allbinary.graphics.font.resource
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import os)
(import platform)
(import java.lang.JavaRuntimeStatic [lazy_static])
; Draws the text of an SWT program without OpenGL with a font file from the resources of the program. 
(defclass SwtResourceFont []
  (setv #^ SwtResourceFont instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.INSTALL "install")
    None)
  (defn [staticmethod] getInstance []
    (return SwtResourceFont.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn install [self #^ str name #^ str resource]
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.eclipse.swt.widgets.Display [Display])
    (import org.microemu.app.ui.swt.SwtDeviceComponent [SwtDeviceComponent])
    (import org.microemu.device.DeviceFactory [DeviceFactory])
    (import org.microemu.device.swt.SwtFontManager [SwtFontManager])
    (try
      (setv path (. (self.getFile resource) (getPath)))
      (setv loaded [False])
      (setv _java_listener_owner self)
      (defclass _JavaListenerN66268 [object]
        (defn run [self]
          (import org.eclipse.swt.widgets.Display [Display])
          (setv (get loaded 0) (. (Display.getCurrent) (loadFont path)))
          None))
      (SwtDeviceComponent.syncExec (_JavaListenerN66268))
      (when (not (get loaded 0))
        (raise (Exception path)))
      (SwtFontManager.setFaceName name)
      (. (MyFontProcessor.getInstance) (setFontLoaded True))
      (. (DeviceFactory.getDevice) (getFontManager) (init))
      (except [e Exception]
        (self.logUtil.put (. (CommonStrings.getInstance) EXCEPTION) self self.INSTALL e)))
    None)
  (defn getFile [self #^ str resource]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.File [File])
    (import java.io.FileOutputStream [FileOutputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (setv outputStream (ByteArrayOutputStream))
    (setv inputStream (. (ResourceUtil.getInstance) (getResourceAsStream resource)))
    (try
      (setv buffer (* [0] 8192))
      (setv size (inputStream.read buffer))
      (while (> size 0)
        (outputStream.write buffer 0 size)
        (setv size (inputStream.read buffer)))
      (finally
        (inputStream.close)))
    (setv fontAsBytes (outputStream.toByteArray))
    (setv file (File (System.getProperty "java.io.tmpdir") (+ "allbinary_" (if (is-not (setx _js (java_substring resource 1)) None) _js "null") ".ttf")))
    (when (!= (file.length) (len fontAsBytes))
      (setv fileOutputStream (FileOutputStream file))
      (try
        (fileOutputStream.write fontAsBytes)
        (finally
          (fileOutputStream.close))))
    (return file)))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.File import File
; from java.io.FileOutputStream import FileOutputStream
; from java.io.InputStream import InputStream
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.eclipse.swt.widgets.Display import Display
; from org.microemu.app.ui.swt.SwtDeviceComponent import SwtDeviceComponent
; from org.microemu.device.DeviceFactory import DeviceFactory
; from org.microemu.device.swt.SwtFontManager import SwtFontManager
(defn _SwtResourceFont_instance []
  (return (SwtResourceFont)))

(lazy_static SwtResourceFont "instance" _SwtResourceFont_instance)

