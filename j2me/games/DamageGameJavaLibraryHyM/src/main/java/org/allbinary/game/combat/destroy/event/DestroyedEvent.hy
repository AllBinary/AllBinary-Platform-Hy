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
; package org.allbinary.game.combat.destroy.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] DestroyedEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "allBinaryGameCanvas" None))
    (. (vars self) (setdefault "allBinaryLayerInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.displayable.canvas.NullGameCanvas [NullGameCanvas])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.allBinaryGameCanvas (NullGameCanvas.getInstance))
    (setv self.allBinaryLayerInterface AllBinaryLayer.NULL_ALLBINARY_LAYER)
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas combatGameCanvas]
    (__class__._java_defaults self)
    (import org.allbinary.game.combat.destroy.event.DestroyedEventHandler [DestroyedEventHandler])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (. (super) (__init__ (DestroyedEventHandler.getInstance)))
    (__class__._init_fields self)
    (self.setAllBinaryGameCanvas combatGameCanvas)
    None)
  (defn getAllBinaryGameCanvas [self]
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (return self.allBinaryGameCanvas))
  (defn getLayerInterface [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return self.allBinaryLayerInterface))
  (defn setAllBinaryGameCanvas [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (setv self.allBinaryGameCanvas allBinaryGameCanvas)
    None)
  (defn setLayerInterfaceForCircularStaticPool [self #^ AllBinaryLayer allBinaryLayerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.allBinaryLayerInterface allBinaryLayerInterface)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "DestroyedEvent: \n")
    (stringBuffer.append "AllBinaryLayerInterface: ")
    (stringBuffer.append (str self.allBinaryLayerInterface))
    (stringBuffer.append "\nAllBinaryGameCanvas: ")
    (stringBuffer.append (. (StringUtil.getInstance) (toString (self.getAllBinaryGameCanvas))))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.game.displayable.canvas.NullGameCanvas import NullGameCanvas
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil

