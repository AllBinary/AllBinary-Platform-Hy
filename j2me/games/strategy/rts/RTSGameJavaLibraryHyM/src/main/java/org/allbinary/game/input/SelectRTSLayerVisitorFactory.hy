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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface [SelectRTSLayerVisitorFactoryInterface])
(defclass SelectRTSLayerVisitorFactory [SelectRTSLayerVisitorFactoryInterface]
  (setv #^ SelectRTSLayerVisitorFactory instance None)
  (defn [staticmethod] getInstance []
    (return SelectRTSLayerVisitorFactory.instance))
  (defn __init__ [self]
    None)
  (defn create [self #^ SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput]
    (import org.allbinary.game.input.SelectRTSLayerVisitor [SelectRTSLayerVisitor])
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (return (SelectRTSLayerVisitor))))

; from org.allbinary.logic.util.visitor.Visitor import Visitor
(defn _SelectRTSLayerVisitorFactory_instance []
  (return (SelectRTSLayerVisitorFactory)))

(lazy_static SelectRTSLayerVisitorFactory "instance" _SelectRTSLayerVisitorFactory_instance)

