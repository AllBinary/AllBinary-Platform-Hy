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
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ImageProcessorInput []
  (defn _init_fields [self]
    (when (not-in "bufferedImageArray" (vars self))
      (setv self.bufferedImageArray None))
    (when (not-in "files" (vars self))
      (setv self.files None))
    None)
  (defn __init__ [self #^ (get list File) files #^ (get list BufferedImage) bufferedImageArray]
    (import java.io.File [File])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.bufferedImageArray bufferedImageArray)
    (setv self.files files)
    None)
  (defn getBufferedImageArray [self]
    (return self.bufferedImageArray))
  (defn getFiles [self]
    (import java.io.File [File])
    (return self.files)))

; from java.awt.image.BufferedImage import BufferedImage
; from java.io.File import File

