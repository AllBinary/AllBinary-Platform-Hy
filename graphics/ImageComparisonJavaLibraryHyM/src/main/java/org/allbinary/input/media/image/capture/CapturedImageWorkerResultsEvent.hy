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
; package org.allbinary.input.media.image.capture
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] CapturedImageWorkerResultsEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "frame" None))
    (. (vars self) (setdefault "bufferedImage" None))
    None)
  (defn _init_fields [self]
    (when (not-in "frame" (vars self))
      (setv self.frame None))
    (when (not-in "bufferedImage" (vars self))
      (setv self.bufferedImage None))
    None)
  (defn __init__ [self anyType frame bufferedImage]
    (__class__._java_defaults self)
    (. (super) (__init__ anyType))
    (__class__._init_fields self)
    (setv self.frame frame)
    (self.setBufferedImage bufferedImage)
    None)
  (defn getBufferedImage [self]
    (return self.bufferedImage))
  (defn setBufferedImage [self bufferedImage]
    (setv self.bufferedImage bufferedImage)
    None)
  (defn getFrame [self]
    (return self.frame)))

; from java.awt.image.BufferedImage import BufferedImage

