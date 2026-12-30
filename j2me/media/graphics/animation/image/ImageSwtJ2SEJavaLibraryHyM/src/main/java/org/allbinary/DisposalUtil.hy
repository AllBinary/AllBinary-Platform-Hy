; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DisposalUtil []
  (setv #^ DisposalUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return DisposalUtil.instance))
  (defn disposeImage [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.eclipse.swt.graphics.Resource [Resource])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (when (is image None)
      (return))
    (if (java_predicate image "isMutable")
      (do
        (setv mutableImage image)
        (self.disposeResource (mutableImage.getImage)))
      None)
    None)
  (defn disposeResource [self #^ Resource resource]
    (import org.eclipse.swt.graphics.Resource [Resource])
    (when (not (java_predicate resource "isDisposed"))
      (print (if (is-not self.commonStrings.CLOSE None) self.commonStrings.CLOSE "null"))
      (resource.dispose))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.eclipse.swt.graphics.Resource import Resource
; from org.microemu.device.swt.SwtMutableImage import SwtMutableImage
(defn _DisposalUtil_instance []
  (return (DisposalUtil)))

(lazy_static DisposalUtil "instance" _DisposalUtil_instance)

