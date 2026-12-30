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
; package org.allbinary.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.identification.GroupInterfaceCompositeInterface [GroupInterfaceCompositeInterface])
(import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
(import org.allbinary.layer.NamedInterface [NamedInterface])
(import org.allbinary.layer.PositionInterface [PositionInterface])
; Java interface
(defclass [java_inherited_overloads] LayerInterface [#* (java_bases NamedInterface PaintableInterface GroupInterfaceCompositeInterface PositionInterface)]
  (defn getHeight [self]
    (raise (NotImplementedError)))
  (defn getWidth [self]
    (raise (NotImplementedError)))
  (defn getHalfHeight [self]
    (raise (NotImplementedError)))
  (defn getHalfWidth [self]
    (raise (NotImplementedError)))
  (defn getXP [self]
    (raise (NotImplementedError)))
  (defn getYP [self]
    (raise (NotImplementedError)))
  (defn getZP [self]
    (raise (NotImplementedError)))
  (defn getX2 [self]
    (raise (NotImplementedError)))
  (defn getY2 [self]
    (raise (NotImplementedError)))
  (defn getZ2 [self]
    (raise (NotImplementedError)))
  (defn isVisible [self]
    (raise (NotImplementedError)))
  (defn moveDXYZ [self #^ int dx #^ int dy #^ int dz]
    (raise (NotImplementedError)))
  (defn setVisible [self #^ bool visible]
    (raise (NotImplementedError)))
  (defn implmentsTickableInterface [self]
    (raise (NotImplementedError)))
  (defn implmentsCollidableInterface [self]
    (raise (NotImplementedError)))
  (defn implmentsGameInputInterface [self]
    (raise (NotImplementedError)))
  (defn implmentsArtificialIntelligenceCompositeInterface [self]
    (raise (NotImplementedError)))
  (defn getType [self]
    (raise (NotImplementedError))))


