; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.paint.InitUpdatePaintable [InitUpdatePaintable])
(defclass [java_inherited_overloads] RTSLayerInfoPaintable [InitUpdatePaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "initUpdatePaintable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.paint.NullInitUpdatePaintable [NullInitUpdatePaintable])
    (setv self.initUpdatePaintable (NullInitUpdatePaintable.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn update [self]
    (self.initUpdatePaintable.update)
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.initUpdatePaintable.paint graphics)
    None)
  (defn updateRTSLayerInfoInit [self hudPaintable]
    (setv self.initUpdatePaintable hudPaintable)
    None)
  (defn updateRTSLayerInfoSelection [self hudPaintable]
    (hudPaintable.updateSelectionInfo)
    (setv self.initUpdatePaintable hudPaintable)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.paint.NullInitUpdatePaintable import NullInitUpdatePaintable

