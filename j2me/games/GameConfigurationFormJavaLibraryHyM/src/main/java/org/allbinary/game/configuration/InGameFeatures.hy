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
; package org.allbinary.game.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.init.Init [Init])
(defclass [java_inherited_overloads] InGameFeatures [Init]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn init [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups [GameFeatureChoiceGroups])
    (import org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups [InGameFeatureChoiceGroups])
    (import org.allbinary.game.configuration.feature.TouchFeatureFactory [TouchFeatureFactory])
    (import org.allbinary.input.gyro.OrientationData [OrientationData])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv LABEL "Screen Buttons")
    (setv orientationData (OrientationData.getInstance))
    (setv exclusiveOrientationSensorVector (. (GameFeatureChoiceGroups.getExclusiveInstance) (get) (get orientationData.ORIENTATION_SENSOR_INPUT)))
    (setv inGameFeatureChoiceGroups (InGameFeatureChoiceGroups.getExclusiveInstance))
    (when (is-not exclusiveOrientationSensorVector None)
      (setv inGameExclusiveOrientationSensorVectorCanBeNull (. (inGameFeatureChoiceGroups.get) (get orientationData.ORIENTATION_SENSOR_INPUT)))
      (if (is inGameExclusiveOrientationSensorVectorCanBeNull None)
        (self.addToInGameMenu)
        (do
          (setv inGameExclusiveOrientationSensorVector inGameExclusiveOrientationSensorVectorCanBeNull)
          (when (= (inGameExclusiveOrientationSensorVector.size) 0)
            (self.addToInGameMenu)))))
    (setv features (Features.getInstance))
    (when (or (features.isFeature (. (TouchFeatureFactory.getInstance) SHOW_SCREEN_BUTTONS)) (features.isFeature (. (TouchFeatureFactory.getInstance) AUTO_HIDE_SHOW_SCREEN_BUTTONS)) (features.isFeature (. (TouchFeatureFactory.getInstance) HIDE_SCREEN_BUTTONS)))
      (setv exclusiveScreenButtonsVector (BasicArrayListD))
      (setv touchFeatureFactory (TouchFeatureFactory.getInstance))
      (exclusiveScreenButtonsVector.add touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
      (exclusiveScreenButtonsVector.add touchFeatureFactory.SHOW_SCREEN_BUTTONS)
      (exclusiveScreenButtonsVector.add touchFeatureFactory.HIDE_SCREEN_BUTTONS)
      (inGameFeatureChoiceGroups.add LABEL exclusiveScreenButtonsVector))
    None)
  (defn addToInGameMenu [self]
    (import org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups [InGameFeatureChoiceGroups])
    (import org.allbinary.game.configuration.feature.SensorFeatureFactory [SensorFeatureFactory])
    (import org.allbinary.input.gyro.OrientationData [OrientationData])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv orientationData (OrientationData.getInstance))
    (setv inGameExclusiveOrientationSensorVector (BasicArrayListD))
    (inGameExclusiveOrientationSensorVector.add (. (SensorFeatureFactory.getInstance) ORIENTATION_SENSORS))
    (inGameExclusiveOrientationSensorVector.add (. (SensorFeatureFactory.getInstance) NO_ORIENTATION))
    (. (InGameFeatureChoiceGroups.getExclusiveInstance) (add orientationData.ORIENTATION_SENSOR_INPUT inGameExclusiveOrientationSensorVector))
    None)
  (defn isAny [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups [GameFeatureChoiceGroups])
    (import org.allbinary.game.configuration.feature.TouchFeatureFactory [TouchFeatureFactory])
    (import org.allbinary.input.gyro.OrientationData [OrientationData])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv features (Features.getInstance))
    (setv touchFeatureFactory (TouchFeatureFactory.getInstance))
    (when (or (features.isFeature touchFeatureFactory.SHOW_SCREEN_BUTTONS) (features.isFeature touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS) (features.isFeature touchFeatureFactory.HIDE_SCREEN_BUTTONS))
      (return True))
    (setv exclusiveOrientationSensorVector (. (GameFeatureChoiceGroups.getExclusiveInstance) (get) (get (. (OrientationData.getInstance) ORIENTATION_SENSOR_INPUT))))
    (when (is-not exclusiveOrientationSensorVector None)
      (return True))
    (return False)))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureChoiceGroups import GameFeatureChoiceGroups
; from org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups import InGameFeatureChoiceGroups
; from org.allbinary.game.configuration.feature.SensorFeatureFactory import SensorFeatureFactory
; from org.allbinary.game.configuration.feature.TouchFeatureFactory import TouchFeatureFactory
; from org.allbinary.input.gyro.OrientationData import OrientationData
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

