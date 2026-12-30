; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
(defclass SelectAdvancedRTSLayerVisitorFactory [SelectRTSLayerVisitorFactoryInterface]
  (setv #^ SelectAdvancedRTSLayerVisitorFactory instance None)
  (defn [staticmethod] getInstance []
    (return SelectAdvancedRTSLayerVisitorFactory.instance))
  (defn __init__ [self]
    None)
  (defn create [self #^ SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput]
    (import org.allbinary.game.input.SelectAdvancedRTSLayerVisitor [SelectAdvancedRTSLayerVisitor])
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (return (SelectAdvancedRTSLayerVisitor selectedRTSLayersPlayerGameInput))))

; from org.allbinary.logic.util.visitor.Visitor import Visitor
(defn _SelectAdvancedRTSLayerVisitorFactory_instance []
  (return (SelectAdvancedRTSLayerVisitorFactory)))

(lazy_static SelectAdvancedRTSLayerVisitorFactory "instance" _SelectAdvancedRTSLayerVisitorFactory_instance)

