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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
;like microemu-playn, so the languages without overloading can be generated. J2ME uses the MIDP overloads.
(defclass MIDPUtil []
  (setv #^ MIDPUtil instance None)
  (defn [staticmethod] getInstance []
    (return MIDPUtil.instance))
  (defn createImageWH [self width height]
    (import javax.microedition.lcdui.Image [Image])
    (return (Image.createImage width height)))
  (defn createImageFromByteArray [self imageData imageOffset imageLength]
    (import javax.microedition.lcdui.Image [Image])
    (return (Image.createImage imageData imageOffset imageLength)))
  (defn createImageFromInputStream [self inputStream]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (return (Image.createImage inputStream)))
  (defn createPlayerFromInputStream [self inputStream type_]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.media.Manager [Manager])
    (import javax.microedition.media.MediaException [MediaException])
    (import javax.microedition.media.Player [Player])
    (return (Manager.createPlayer inputStream type_)))
  (defn appendItem [self form item]
    (import javax.microedition.lcdui.Form [Form])
    (import javax.microedition.lcdui.Item [Item])
    (return (form.append item))))

; from java.io.IOException import IOException
; from java.io.InputStream import InputStream
; from javax.microedition.lcdui.Form import Form
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.Item import Item
; from javax.microedition.media.Manager import Manager
; from javax.microedition.media.MediaException import MediaException
; from javax.microedition.media.Player import Player
(defn _MIDPUtil_instance []
  (return (MIDPUtil)))

(lazy_static MIDPUtil "instance" _MIDPUtil_instance)

