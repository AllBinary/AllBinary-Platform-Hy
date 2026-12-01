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
; package org.allbinary.graphics.paint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] PaintableComposite [Paintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "paintableArray" None))
    None)
  (defn _init_fields [self]
    (when (not-in "paintableArray" (vars self))
      (setv self.paintableArray None))
    None)
  (defn __init__ [self paintableArray]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.paintableArray paintableArray)
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (for [index (range (- (len self.paintableArray) 1) (- 0 1) (- 1))]
      (. (get self.paintableArray index) (paint graphics)))
    None)
  (defn paintThreed [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (for [index (range (- (len self.paintableArray) 1) (- 0 1) (- 1))]
      (. (get self.paintableArray index) (paintThreed graphics)))
    None))

; from javax.microedition.lcdui.Graphics import Graphics

