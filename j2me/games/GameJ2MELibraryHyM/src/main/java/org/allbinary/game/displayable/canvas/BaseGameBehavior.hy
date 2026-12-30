; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.displayable.canvas.DemoGameBehavior [DemoGameBehavior])
(defclass [java_inherited_overloads] BaseGameBehavior [DemoGameBehavior]
  (setv #^ BaseGameBehavior instanceC None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return BaseGameBehavior.instanceC))
  (defn init [self]
    (import org.allbinary.business.advertisement.GameAdStateFactory [GameAdStateFactory])
    (import org.allbinary.game.GameAdState [GameAdState])
    (setv gameAdState (. (GameAdStateFactory.getInstance) (getCurrentInstance)))
    (gameAdState.playingAdState)
    None)
  (defn pause [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.opengles.CurrentDisplayableFactory [CurrentDisplayableFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (setv features (Features.getInstance))
    (when (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL_AS_GAME_THREAD))
      (setv currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
      (currentDisplayableFactory.setRunnable allBinaryGameCanvas.gamePauseRunnable))
    None)
  (defn unPause [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.opengles.CurrentDisplayableFactory [CurrentDisplayableFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (when (. (Features.getInstance) (isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL_AS_GAME_THREAD)))
      (setv currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
      (currentDisplayableFactory.setRunnable allBinaryGameCanvas.gameRunnable)
      (currentDisplayableFactory.setDisplayable allBinaryGameCanvas))
    None)
  (defn updateTouch [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (allBinaryGameCanvas.updateTouch2)
    None)
  (defn updateScreenButtonPaintable [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (allBinaryGameCanvas.updateScreenButtonPaintable2)
    None)
  (defn setGameState [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (allBinaryGameCanvas.updateGameState)
    None)
  (defn removeAllGameKeyInputListeners [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (allBinaryGameCanvas.removeAllGameKeyInputListeners2)
    None)
  (defn updateEndGameProcessor [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (allBinaryGameCanvas.updateEndGameProcessor2)
    None)
  (defn buildGame [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (allBinaryGameCanvas.buildGame2)
    None)
  (defn run [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (allBinaryGameCanvas.run2)
    None)
  (defn setHighScore [self #^ AbeClientInformationInterface abeClientInformation #^ AllBinaryGameCanvas allBinaryGameCanvas #^ str name #^ long score #^ bool autoSubmit #^ bool isLast]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (allBinaryGameCanvas.setHighScore2 abeClientInformation name score autoSubmit isLast)
    None))

; from org.allbinary.business.advertisement.GameAdStateFactory import GameAdStateFactory
; from org.allbinary.game.GameAdState import GameAdState
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.opengles.CurrentDisplayableFactory import CurrentDisplayableFactory
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
(defn _BaseGameBehavior_instanceC []
  (return (BaseGameBehavior)))

(lazy_static BaseGameBehavior "instanceC" _BaseGameBehavior_instanceC)

