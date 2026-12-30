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
; package org.allbinary.android.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.init.Init [Init])
(defclass [java_inherited_overloads] TouchButtonAndroidResources [Init]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn init [self]
    (import org.allbinary.AndroidResources [AndroidResources])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.input.motion.button.CommonButtons [CommonButtons])
    (import org.allbinary.input.motion.button.TouchButtonBlankResource [TouchButtonBlankResource])
    (import org.allbinary.input.motion.button.TouchButtonDownResource [TouchButtonDownResource])
    (import org.allbinary.input.motion.button.TouchButtonGenericActionResource [TouchButtonGenericActionResource])
    (import org.allbinary.input.motion.button.TouchButtonResource [TouchButtonResource])
    (import org.allbinary.input.motion.button.TouchButtonStartResource [TouchButtonStartResource])
    (import org.allbinary.input.motion.button.TouchButtonStrafeLeftResource [TouchButtonStrafeLeftResource])
    (import org.allbinary.input.motion.button.TouchButtonStrafeRightResource [TouchButtonStrafeRightResource])
    (import org.allbinary.input.motion.button.TouchButtonTurnLeftResource [TouchButtonTurnLeftResource])
    (import org.allbinary.input.motion.button.TouchButtonTurnRightResource [TouchButtonTurnRightResource])
    (import org.allbinary.input.motion.button.TouchButtonUpResource [TouchButtonUpResource])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (setv resourceUtil (ResourceUtil.getInstance))
    (setv androidResources (AndroidResources.getInstance))
    (setv RESOURCE_STRING_ARRAY [(TouchButtonBlankResource.getInstance) (TouchButtonGenericActionResource.getInstance) (TouchButtonStartResource.getInstance) (TouchButtonUpResource.getInstance) (TouchButtonDownResource.getInstance) (TouchButtonTurnLeftResource.getInstance) (TouchButtonTurnRightResource.getInstance) (TouchButtonStrafeLeftResource.getInstance) (TouchButtonStrafeRightResource.getInstance)])
    (setv RESOURCE_ARRAY (* [0] (len RESOURCE_STRING_ARRAY)))
    (if (= (. (CommonButtons.getInstance) STANDARD_BUTTON_SIZE) 128)
      (do
        (setv (get RESOURCE_ARRAY 0) androidResources.raw.touch_button_128_by_128)
        (setv (get RESOURCE_ARRAY 1) androidResources.raw.touch_button_generic_action_128_by_128)
        (setv (get RESOURCE_ARRAY 2) androidResources.raw.touch_button_start_128_by_128)
        (setv (get RESOURCE_ARRAY 3) androidResources.raw.touch_button_up_arrow_128_by_128)
        (setv (get RESOURCE_ARRAY 4) androidResources.raw.touch_button_down_arrow_128_by_128)
        (setv (get RESOURCE_ARRAY 5) androidResources.raw.touch_button_turn_left_arrow_128_by_128)
        (setv (get RESOURCE_ARRAY 6) androidResources.raw.touch_button_turn_right_arrow_128_by_128)
        (setv (get RESOURCE_ARRAY 7) androidResources.raw.touch_button_strafe_left_arrow_128_by_128)
        (setv (get RESOURCE_ARRAY 8) androidResources.raw.touch_button_strafe_right_arrow_128_by_128)
        (when (java_predicate (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)) "isOverScan")
          (resourceUtil.addResource (. (get RESOURCE_STRING_ARRAY 2) HINT) (int androidResources.raw.ouya_o))))
      (do
        (setv (get RESOURCE_ARRAY 0) androidResources.raw.touch_button_64_by_64)
        (setv (get RESOURCE_ARRAY 1) androidResources.raw.touch_button_generic_action_64_by_64)
        (setv (get RESOURCE_ARRAY 2) androidResources.raw.touch_button_start_64_by_64)
        (setv (get RESOURCE_ARRAY 3) androidResources.raw.touch_button_up_arrow_64_by_64)
        (setv (get RESOURCE_ARRAY 4) androidResources.raw.touch_button_down_arrow_64_by_64)
        (setv (get RESOURCE_ARRAY 5) androidResources.raw.touch_button_turn_left_arrow_64_by_64)
        (setv (get RESOURCE_ARRAY 6) androidResources.raw.touch_button_turn_right_arrow_64_by_64)
        (setv (get RESOURCE_ARRAY 7) androidResources.raw.touch_button_strafe_left_arrow_64_by_64)
        (setv (get RESOURCE_ARRAY 8) androidResources.raw.touch_button_strafe_right_arrow_64_by_64)))
    (for [index (range 0 (len RESOURCE_ARRAY))]
      (resourceUtil.addResource (. (get RESOURCE_STRING_ARRAY index) RESOURCE) (get RESOURCE_ARRAY index)))
    None))

; from org.allbinary.AndroidResources import AndroidResources
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.input.motion.button.CommonButtons import CommonButtons
; from org.allbinary.input.motion.button.TouchButtonBlankResource import TouchButtonBlankResource
; from org.allbinary.input.motion.button.TouchButtonDownResource import TouchButtonDownResource
; from org.allbinary.input.motion.button.TouchButtonGenericActionResource import TouchButtonGenericActionResource
; from org.allbinary.input.motion.button.TouchButtonResource import TouchButtonResource
; from org.allbinary.input.motion.button.TouchButtonStartResource import TouchButtonStartResource
; from org.allbinary.input.motion.button.TouchButtonStrafeLeftResource import TouchButtonStrafeLeftResource
; from org.allbinary.input.motion.button.TouchButtonStrafeRightResource import TouchButtonStrafeRightResource
; from org.allbinary.input.motion.button.TouchButtonTurnLeftResource import TouchButtonTurnLeftResource
; from org.allbinary.input.motion.button.TouchButtonTurnRightResource import TouchButtonTurnRightResource
; from org.allbinary.input.motion.button.TouchButtonUpResource import TouchButtonUpResource
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory

