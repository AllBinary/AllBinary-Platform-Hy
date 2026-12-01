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
; package org.allbinary.input.automation.module.actions.script.condition.processors.output
(import __future__ [annotations])
(defclass ImageActionScriptOutputProcessor []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] process [imageActionScriptOutputInterface frame]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.media.image.InputImageIOInterfaceFactory [InputImageIOInterfaceFactory])
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.media.image.io.ImageIOInterface [ImageIOInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (logUtil.putF (+ "Start - Processing at: " (str imageActionScriptOutputInterface)) "ImageActionScriptOutputProcessor" commonStrings.PROCESS)
    (setv imageTypes (imageActionScriptOutputInterface.getImageTypes))
    (setv vector (imageTypes.getVector))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv imageType (vector.get index))
      (setv imageIOInterface (InputImageIOInterfaceFactory.getInstance imageType))
      (imageIOInterface.save frame))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.input.media.image.InputImageIOInterfaceFactory import InputImageIOInterfaceFactory
; from org.allbinary.input.media.image.InputImageType import InputImageType
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.image.io.ImageIOInterface import ImageIOInterface
; from org.allbinary.string.CommonStrings import CommonStrings

