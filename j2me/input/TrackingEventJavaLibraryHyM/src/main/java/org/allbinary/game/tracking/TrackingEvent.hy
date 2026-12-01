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
; package org.allbinary.game.tracking
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] TrackingEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "layerInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.layerInterface AllBinaryLayer.NULL_ALLBINARY_LAYER)
    None)
  (defn __init__ [self allBinaryLayerInterface]
    (__class__._java_defaults self)
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ allBinaryLayerInterface))
    (__class__._init_fields self)
    (when (!= allBinaryLayerInterface (TrackingEventHandler.getInstance))
      (self.setLayerInterface allBinaryLayerInterface))
    None)
  (defn init [self anyType]
    (self.setSource anyType)
    None)
  (defn getLayerInterface [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return self.layerInterface))
  (defn setLayerInterface [self layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.layerInterface layerInterface)
    None)
  (defn setLayerInterfaceForCircularStaticPool [self layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.layerInterface layerInterface)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "TrackingEvent: \n")
    (stringBuffer.append "LayerInterface: ")
    (stringBuffer.append (str self.layerInterface))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.string.StringMaker import StringMaker

