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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.input.mapping.PersistentInputMapping [PersistentInputMapping])
(defclass [java_inherited_overloads] PCGameInputMapping [PersistentInputMapping]
  (defn __init__ [self]
    (import org.allbinary.game.configuration.persistance.GamePersistanceStrings [GamePersistanceStrings])
    (. (super) (__init__ (. (GamePersistanceStrings.getInstance) SAVED_INPUT_CONFIGURATION_RECORD_ID)))
    None)
  (defn init [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.game.input.PCKeyFactory [PCKeyFactory])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.input.motion.gesture.TrackballMotionGestureFactory [TrackballMotionGestureFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.INIT)
    (PCKeyFactory.getInstance)
    (TouchMotionGestureFactory.getInstance)
    (TrackballMotionGestureFactory.getInstance)
    (BasicTouchInputFactory.getInstance)
    (java_super_call (super) "init" abeClientInformation)
    (when (or (= (self.getTotalMapped) 0) (java_predicate self "isDefaultNew"))
      (. (self.getInputMapping) (addMapping (self.getDefault)))
      (self.save abeClientInformation))
    None)
  (defn isDelete [self #^ Input input]
    (import org.allbinary.game.input.PCKeyFactory [PCKeyFactory])
    (if (is input (. (PCKeyFactory.getInstance) DEL))
      (return True)
      (return False))
    None)
  (defn isSystemInput [self #^ Input input]
    (return False)))

; from org.allbinary.game.configuration.persistance.GamePersistanceStrings import GamePersistanceStrings
; from org.allbinary.input.motion.button.BasicTouchInputFactory import BasicTouchInputFactory
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.input.motion.gesture.TrackballMotionGestureFactory import TrackballMotionGestureFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface

