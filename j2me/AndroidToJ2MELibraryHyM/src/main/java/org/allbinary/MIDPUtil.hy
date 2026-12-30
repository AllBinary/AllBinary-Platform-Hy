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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
;like microemu-playn, so the languages without overloading can be generated. The J2ME version uses the MIDP overloads.
(defclass MIDPUtil []
  (setv #^ MIDPUtil instance None)
  (defn [staticmethod] getInstance []
    (return MIDPUtil.instance))
  (defn createImageWH [self #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (return (Image.createImageWH width height)))
  (defn createImageFromByteArray [self #^ (get list int) imageData #^ int imageOffset #^ int imageLength]
    (import javax.microedition.lcdui.Image [Image])
    (return (Image.createImageFromByteArray imageData imageOffset imageLength)))
  (defn createImageFromInputStream [self #^ InputStream inputStream]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (return (Image.createImageFromInputStream inputStream)))
  (defn createPlayerFromInputStream [self #^ InputStream inputStream #^ str type_]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.media.Manager [Manager])
    (import javax.microedition.media.MediaException [MediaException])
    (import javax.microedition.media.Player [Player])
    (return (Manager.createPlayerFromInputStream inputStream type_)))
  (defn appendItem [self #^ CommandForm form #^ Item item]
    (import javax.microedition.lcdui.Item [Item])
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (return (form.appendItem item))))

; from java.io.IOException import IOException
; from java.io.InputStream import InputStream
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.Item import Item
; from javax.microedition.media.Manager import Manager
; from javax.microedition.media.MediaException import MediaException
; from javax.microedition.media.Player import Player
; from org.allbinary.graphics.displayable.screen.CommandForm import CommandForm
(defn _MIDPUtil_instance []
  (return (MIDPUtil)))

(lazy_static MIDPUtil "instance" _MIDPUtil_instance)

