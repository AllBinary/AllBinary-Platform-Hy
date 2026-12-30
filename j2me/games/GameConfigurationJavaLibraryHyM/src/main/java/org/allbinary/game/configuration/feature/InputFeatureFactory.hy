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
; package org.allbinary.game.configuration.feature
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InputFeatureFactory []
  (setv #^ InputFeatureFactory instance None)
  (defn _init_fields [self]
    (setv self.REMOVE_DUPLICATE_KEY_PRESSES (InputFeature "Remove Duplicate Key Presses"))
    (setv self.INPUT_MAPPING (InputFeature "Input Mapping"))
    (setv self.MULTI_KEY_PRESS (InputFeature "Multi Key Press"))
    (setv self.SINGLE_KEY_REPEAT_PRESS (InputFeature "Single Key Repeat Press"))
    (setv self.SINGLE_KEY_PRESS (InputFeature "Single Key Press"))
    None)
  (defn [staticmethod] getInstance []
    (return InputFeatureFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn isSingleKeyProcessing [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (setv features (Features.getInstance))
    (if (or (features.isFeature self.SINGLE_KEY_REPEAT_PRESS) (features.isFeature self.SINGLE_KEY_PRESS))
      (return True)
      (return False))
    None))

(import org.allbinary.game.configuration.feature.InputFeature [InputFeature])
(defn _InputFeatureFactory_instance []
  (return (InputFeatureFactory)))

(lazy_static InputFeatureFactory "instance" _InputFeatureFactory_instance)

