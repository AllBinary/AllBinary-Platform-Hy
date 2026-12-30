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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener [BaseMotionGestureEventListener])
(import org.allbinary.game.input.RTSPlayerGameInput [RTSPlayerGameInput])
(defclass [java_inherited_overloads] HumanRTSPlayerGameInput [#* (java_bases RTSPlayerGameInput BaseMotionGestureEventListener)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "isDragging" False))
    (. (vars self) (setdefault "gameStateFactory" None))
    (. (vars self) (setdefault "rectangleCollisionUtil" None))
    (. (vars self) (setdefault "touchMotionGestureFactory" None))
    (. (vars self) (setdefault "PRESSED" None))
    (. (vars self) (setdefault "RELEASED" None))
    (. (vars self) (setdefault "touchButtonsBuilderFactory" None))
    (. (vars self) (setdefault "notYoursGameNotificationEvent" None))
    (. (vars self) (setdefault "selectedRtsLayer" None))
    (. (vars self) (setdefault "startPoint" None))
    (. (vars self) (setdefault "endPoint" None))
    (. (vars self) (setdefault "POSSIBLE" None))
    (. (vars self) (setdefault "AT" None))
    (. (vars self) (setdefault "METHOD" None))
    (. (vars self) (setdefault "ADDING" None))
    (. (vars self) (setdefault "SPACE" None))
    (. (vars self) (setdefault "multiSelectPaintable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.MultiSelectPaintable [MultiSelectPaintable])
    (import org.allbinary.game.state.GameStateFactory [GameStateFactory])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.math.RectangleCollisionUtil [RectangleCollisionUtil])
    (setv self.isDragging False)
    (setv self.gameStateFactory (GameStateFactory.getInstance))
    (setv self.rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
    (setv self.touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
    (setv self.PRESSED self.touchMotionGestureFactory.PRESSED)
    (setv self.RELEASED self.touchMotionGestureFactory.RELEASED)
    (when (not-in "touchButtonsBuilderFactory" (vars self))
      (setv self.touchButtonsBuilderFactory None))
    (when (not-in "notYoursGameNotificationEvent" (vars self))
      (setv self.notYoursGameNotificationEvent None))
    (setv self.selectedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance))
    (setv self.startPoint (. (PointFactory.getInstance) ZERO_ZERO))
    (setv self.endPoint (. (PointFactory.getInstance) ZERO_ZERO))
    (setv self.POSSIBLE "Possible: ")
    (setv self.AT "At: ")
    (setv self.METHOD "makeSelection")
    (setv self.ADDING "Adding: ")
    (setv self.SPACE (. (CommonSeps.getInstance) SPACE))
    (setv self.multiSelectPaintable (MultiSelectPaintable))
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas gameCanvas #^ BasicArrayList inputList #^ int playerInputId #^ RTSLayerInfoPaintable towerInfoPaintable #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ LayerPositionFinderInterface layerPositionFinderInterface #^ SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface #^ TouchButtonsBuilderFactory touchButtonsBuilderFactory]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.RTSGameStrings [RTSGameStrings])
    (import org.allbinary.game.layer.RTSLayerInfoPaintable [RTSLayerInfoPaintable])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.input.motion.button.TouchButtonsBuilderFactory [TouchButtonsBuilderFactory])
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (. (super) (__init__ gameCanvas inputList playerInputId towerInfoPaintable rtsPlayerLayerInterface layerPositionFinderInterface selectRTSLayerVisitorFactoryInterface))
    (__class__._init_fields self)
    (setv self.touchButtonsBuilderFactory touchButtonsBuilderFactory)
    (setv basicColorFactory (BasicColorFactory.getInstance))
    (setv self.notYoursGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) NOT_YOURS) (. (SmallIntegerSingletonFactory.getInstance) (getAt 2)) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (. (BasicMotionGesturesHandler.getInstance) (addListenerInterface self))
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (setv geographicMapCompositeInterface allBinaryGameLayerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (self.notYoursGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    None)
  (defn processDraggingMotionInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv motionGestureEvent (. (self.getMotionGestureInputList) (get (if (and (<= (setx _jw (- (. (self.getMotionGestureInputList) (size)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    (setv motionGestureInput (motionGestureEvent.getMotionGesture))
    (setv rtsFormInput (self.getSelectedRtsFormInput))
    (cond
      (is motionGestureInput self.PRESSED)
        (do
          (setv point (motionGestureEvent.getCurrentPoint))
          (when (. (self.getRtsPlayerLayerInterface) (getCurrentScrollSelectionForm) (isInForm point))
            (setv self.isDragging (rtsFormInput.processSticky (self.getSelectedRtsLayer) (self.getRtsPlayerLayerInterface) layerManager point))))
      (is motionGestureInput self.RELEASED)
        (do
          (setv point (motionGestureEvent.getCurrentPoint))
          (cond
            (. (self.getRtsPlayerLayerInterface) (getCurrentScrollSelectionForm) (isInForm point))
              (rtsFormInput.processAtPoint (self.getSelectedRtsLayer) (self.getRtsPlayerLayerInterface) layerManager point)
            (java_predicate rtsFormInput "isStickyItemSelected")
              (do
                (setv previousRtsFormInput rtsFormInput)
                (self.select motionGestureEvent)
                (. (self.getSelectedBuildingPlayerGameInput) (selectAllPreselected))
                (previousRtsFormInput.processAtPoint (self.getSelectedRtsLayer) (self.getRtsPlayerLayerInterface) layerManager point)
                (. (self.getSelectedBuildingPlayerGameInput) (deselectAllPreselected)))
            True
              (self.select motionGestureEvent))
          (rtsFormInput.setStickyItemSelected False)
          (rtsFormInput.setSelectedStickyItem (ABCustomItem.getNullInstance))
          (rtsFormInput.setSelectedStickyItemIndex (- 1))
          (return True)))
    (return False))
  (defn makeSelection [self]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv rtsLayerList (. (self.getRtsPlayerLayerInterface) (getPlayerOwnedRTSLayers) rtsLayerList))
    (setv rectX1 (self.startPoint.getX))
    (setv rectY1 (self.startPoint.getY))
    (setv rectX2 (self.endPoint.getX))
    (setv rectY2 (self.endPoint.getY))
    (when (> rectX1 rectX2)
      (setv rectX2 rectX1)
      (setv rectX1 (self.endPoint.getX)))
    (when (> rectY1 rectY2)
      (setv rectY2 rectY1)
      (setv rectY1 (self.endPoint.getY)))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.AT)
    (stringBuffer.appendint rectX1)
    (stringBuffer.append self.SPACE)
    (stringBuffer.appendint rectY1)
    (stringBuffer.append self.SPACE)
    (stringBuffer.appendint rectX2)
    (stringBuffer.append self.SPACE)
    (stringBuffer.appendint rectY2)
    (self.logUtil.putF (str stringBuffer) self self.METHOD)
    (setv rtsLayer None)
    (for [index (range (if (and (<= (setx _jw (- (rtsLayerList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv rtsLayer (rtsLayerList.get index))
      (stringBuffer.delete 0 (stringBuffer.length))
      (setv viewPosition (rtsLayer.getViewPosition))
      (stringBuffer.append self.POSSIBLE)
      (stringBuffer.append (rtsLayer.getName))
      (stringBuffer.append self.SPACE)
      (stringBuffer.append self.AT)
      (stringBuffer.appendint (int (+ (viewPosition.getX) (rtsLayer.getHalfWidth))))
      (stringBuffer.append self.SPACE)
      (stringBuffer.appendint (int (+ (viewPosition.getY) (rtsLayer.getHalfHeight))))
      (self.logUtil.putF (str stringBuffer) self self.METHOD)
      (when (self.rectangleCollisionUtil.isInside rectX1 rectY1 rectX2 rectY2 (+ (viewPosition.getX) (rtsLayer.getHalfWidth)) (+ (viewPosition.getY) (rtsLayer.getHalfHeight)))
        (self.logUtil.putF (str (. (StringMaker) (append self.ADDING) (append (rtsLayer.getName)))) self self.METHOD)
        (rtsLayer.select)
        (. (self.getSelectedBuildingPlayerGameInput) (addSelectedRTSLayer rtsLayer))))
    (setv gameLayer (. (self.getSelectedBuildingPlayerGameInput) (getLastSelectedRtsLayer)))
    (when (is-not gameLayer (CollidableDestroyableDamageableLayer.getNullInstance))
      (setv lastRTSLayer gameLayer)
      (when (is-not (lastRTSLayer.getScrollSelectionForm) (ScrollSelectionForm.getNullScrollSelectionForm))
        (self.updateForm (lastRTSLayer.getScrollSelectionForm) (lastRTSLayer.getRTSFormInput))
        (self.setSelectedRtsLayer lastRTSLayer)))
    (self.updatePaintable)
    None)
  (defn processSelectionBoxMotionInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (for [index (range (if (and (<= (setx _jw (- (. (self.getMotionGestureInputList) (size)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv motionGestureEvent (. (self.getMotionGestureInputList) (get index)))
      (setv motionGestureInput (motionGestureEvent.getMotionGesture))
      (setv point (motionGestureEvent.getCurrentPoint))
      (cond
        (is motionGestureInput self.touchMotionGestureFactory.PRESSED)
          (do
            (setv self.startPoint point)
            (setv self.endPoint point))
        (is motionGestureInput self.touchMotionGestureFactory.RELEASED)
          (do
            (setv self.endPoint point)
            (self.makeSelection)
            (setv self.startPoint (. (PointFactory.getInstance) ZERO_ZERO))
            (setv self.endPoint (. (PointFactory.getInstance) ZERO_ZERO)))
        True
          (setv self.endPoint point)))
    None)
  (defn processMotionInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (when (> (. (self.getMotionGestureInputList) (size)) 0)
      (setv endDrag (self.processDraggingMotionInput layerManager))
      (when (not self.isDragging)
        (self.processSelectionBoxMotionInput layerManager))
      (when endDrag
        (setv self.isDragging False)))
    (. (self.getMotionGestureInputList) (clear))
    None)
  (defn setSelectedRtsFormInput [self #^ RTSFormInput selectedRtsFormInput]
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv logUtil (LogUtil.getInstance))
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START)) (append (. (StringUtil.getInstance) (toString selectedRtsFormInput))))) self "setSelectedRtsFormInput")
    (java_super_call (super) "setSelectedRtsFormInput" selectedRtsFormInput)
    (self.setSelectedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance))
    None)
  (defn updateFormForLayer [self #^ RTSLayer rtsLayer]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (setv scrollSelectionForm (rtsLayer.getScrollSelectionForm))
    (if (and (is-not scrollSelectionForm (ScrollSelectionForm.getNullScrollSelectionForm)) (= (get (. (self.getRtsPlayerLayerInterface) (getGroupInterface)) 0) (get (rtsLayer.getGroupInterface) 0)))
      (do
        (self.updateForm scrollSelectionForm (rtsLayer.getRTSFormInput))
        (. (self.getSelectedBuildingPlayerGameInput) (setSelectedRTSLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
        (self.setSelectedRtsLayer rtsLayer))
      (do
        (. (self.getRtsPlayerLayerInterface) (setCurrentScrollSelectionForm (. (self.getRtsPlayerLayerInterface) (getBuildingScrollSelectionForm))))
        (self.setSelectedRtsFormInput (. (self.getRtsPlayerLayerInterface) (getRTSFormInput)))
        (. (self.getSelectedBuildingPlayerGameInput) (setSelectedRTSLayer (CollidableDestroyableDamageableLayer.getNullInstance)))))
    None)
  (defn updateForm [self #^ ScrollSelectionForm scrollSelectionForm #^ RTSFormInput rtfFormInput]
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (. (self.getRtsPlayerLayerInterface) (setCurrentScrollSelectionForm scrollSelectionForm))
    (self.setSelectedRtsFormInput rtfFormInput)
    None)
  (defn setSelectedRTSLayer [self #^ CollidableDestroyableDamageableLayer rtSLayer #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.input.motion.button.EndLevelNoBuildingSelectedTouchButtonsBuilder [EndLevelNoBuildingSelectedTouchButtonsBuilder])
    (import org.allbinary.input.motion.button.EndLevelTouchButtonsBuilder [EndLevelTouchButtonsBuilder])
    (import org.allbinary.input.motion.button.NoBuildingSelectedTouchButtonsBuilder [NoBuildingSelectedTouchButtonsBuilder])
    (import org.allbinary.input.motion.button.RTSTouchButtonsBuilder [RTSTouchButtonsBuilder])
    (import org.allbinary.media.audio.SelectBuildingSound [SelectBuildingSound])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (when (and (is-not rtSLayer (CollidableDestroyableDamageableLayer.getNullInstance)) (!= (get (. (self.getRtsPlayerLayerInterface) (getGroupInterface)) 0) (get (rtSLayer.getGroupInterface) 0)))
      (. (self.getRtsPlayerLayerInterface) (add (ErrorSound.getInstance)))
      (. (GameNotificationEventHandler.getInstance) (fireEvent self.notYoursGameNotificationEvent))
      (return))
    (setv gameCanvas (self.getGameCanvas))
    (if (is-not rtSLayer (CollidableDestroyableDamageableLayer.getNullInstance))
      (do
        (. (self.getRtsPlayerLayerInterface) (add (SelectBuildingSound.getInstance)))
        (setv rtsLayer rtSLayer)
        (rtsLayer.select)
        (self.updateFormForLayer rtsLayer)
        (if (is (gameCanvas.getGameState) self.gameStateFactory.PLAYING_GAME_STATE)
          (if (java_predicate rtsLayer "isSelfUpgradeable")
            (gameCanvas.updateCurrentTouchInputFactory (RTSTouchButtonsBuilder))
            (gameCanvas.updateCurrentTouchInputFactory (NoBuildingSelectedTouchButtonsBuilder)))
          (do
            (setv endLevelTouchButtonsBuilder (EndLevelTouchButtonsBuilder))
            (when (is-not self.touchButtonsBuilderFactory None)
              (endLevelTouchButtonsBuilder.add (self.touchButtonsBuilderFactory.getInstance)))
            (gameCanvas.updateCurrentTouchInputFactory endLevelTouchButtonsBuilder))))
      (do
        (self.logUtil.putF "Set Player Default Form" self "setSelectedRTSLayer")
        (. (self.getRtsPlayerLayerInterface) (setCurrentScrollSelectionForm (. (self.getRtsPlayerLayerInterface) (getBuildingScrollSelectionForm))))
        (self.setSelectedRtsFormInput (. (self.getRtsPlayerLayerInterface) (getRTSFormInput)))
        (. (self.getSelectedBuildingPlayerGameInput) (setSelectedRTSLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
        (if (is (gameCanvas.getGameState) self.gameStateFactory.PLAYING_GAME_STATE)
          (gameCanvas.updateCurrentTouchInputFactory (NoBuildingSelectedTouchButtonsBuilder))
          (do
            (setv endLevelNoBuildingSelectedTouchButtonsBuilder (EndLevelNoBuildingSelectedTouchButtonsBuilder))
            (when (is-not self.touchButtonsBuilderFactory None)
              (endLevelNoBuildingSelectedTouchButtonsBuilder.add (self.touchButtonsBuilderFactory.getInstance)))
            (gameCanvas.updateCurrentTouchInputFactory endLevelNoBuildingSelectedTouchButtonsBuilder)))))
    (. (self.getSelectedRtsFormInput) (setSelectedGeographicCellPosition geographicMapCellPosition))
    (. (self.getSelectedBuildingPlayerGameInput) (setSelectedRTSLayer rtSLayer))
    (self.updatePaintable)
    None)
  (defn updatePaintable [self]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.paint.NullInitUpdatePaintable [NullInitUpdatePaintable])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (setv list_ (. (self.getSelectedBuildingPlayerGameInput) (getSelectedBasicArrayList)))
    (cond
      (> (list_.size) 1)
        (do
          (setv geographicMapCompositeInterface (self.getGameCanvas))
          (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
          (self.multiSelectPaintable.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
          (self.multiSelectPaintable.update list_)
          (. (self.getRTSLayerInfoPaintable) (updateRTSLayerInfoSelection self.multiSelectPaintable)))
      (= (list_.size) 1)
        (do
          (setv rtsLayer (list_.get 0))
          (. (self.getRTSLayerInfoPaintable) (updateRTSLayerInfoSelection (rtsLayer.createHudPaintable))))
      True
        (. (self.getRTSLayerInfoPaintable) (updateRTSLayerInfoInit (NullInitUpdatePaintable.getInstance))))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (java_super_call (super) "paint" graphics)
    (when (and (is-not self.startPoint (. (PointFactory.getInstance) ZERO_ZERO)) (is-not self.endPoint (. (PointFactory.getInstance) ZERO_ZERO)))
      (graphics.setColor (int (. (BasicColorFactory.getInstance) RED)))
      (setv rectX1 (self.startPoint.getX))
      (setv rectY1 (self.startPoint.getY))
      (setv rectX2 (self.endPoint.getX))
      (setv rectY2 (self.endPoint.getY))
      (when (> rectX1 rectX2)
        (setv rectX2 rectX1)
        (setv rectX1 (self.endPoint.getX)))
      (when (> rectY1 rectY2)
        (setv rectY2 rectY1)
        (setv rectY1 (self.endPoint.getY)))
      (graphics.drawRect rectX1 rectY1 (if (and (<= (setx _jw (- rectX2 rectX1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- rectY2 rectY1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn onMotionGestureEvent [self #^ MotionGestureEvent motionGestureEvent]
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (. (self.getMotionGestureInputList) (add motionGestureEvent))
    None)
  (defn onScrolledMotionGestureEvent [self #^ MotionGestureEvent motionGestureEvent]
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    None)
  (defn getSelectedRtsLayer [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (return self.selectedRtsLayer))
  (defn setSelectedRtsLayer [self #^ CollidableDestroyableDamageableLayer selectedRtsLayer]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv self.selectedRtsLayer selectedRtsLayer)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.input.form.RTSFormInput import RTSFormInput
; from org.allbinary.game.layer.MultiSelectPaintable import MultiSelectPaintable
; from org.allbinary.game.layer.RTSGameStrings import RTSGameStrings
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.RTSLayerInfoPaintable import RTSLayerInfoPaintable
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.state.GameStateFactory import GameStateFactory
; from org.allbinary.input.motion.button.EndLevelNoBuildingSelectedTouchButtonsBuilder import EndLevelNoBuildingSelectedTouchButtonsBuilder
; from org.allbinary.input.motion.button.EndLevelTouchButtonsBuilder import EndLevelTouchButtonsBuilder
; from org.allbinary.input.motion.button.NoBuildingSelectedTouchButtonsBuilder import NoBuildingSelectedTouchButtonsBuilder
; from org.allbinary.input.motion.button.RTSTouchButtonsBuilder import RTSTouchButtonsBuilder
; from org.allbinary.media.audio.SelectBuildingSound import SelectBuildingSound
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.hud.event.GameNotificationEvent import GameNotificationEvent
; from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.graphics.paint.NullInitUpdatePaintable import NullInitUpdatePaintable
; from org.allbinary.input.motion.button.TouchButtonsBuilderFactory import TouchButtonsBuilderFactory
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
; from org.allbinary.media.audio.ErrorSound import ErrorSound
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.view.ViewPositionBase import ViewPositionBase

