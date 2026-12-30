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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import time)
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.canvas.RunnableCanvas [RunnableCanvas])
(import org.allbinary.game.IntermissionCompositeInterface [IntermissionCompositeInterface])
(import org.allbinary.game.IntermissionEnableListenerInterface [IntermissionEnableListenerInterface])
(import org.allbinary.graphics.displayable.event.DisplayChangeEventListener [DisplayChangeEventListener])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface [AllBinaryGameCanvasInterface])
(import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
(import org.allbinary.game.displayable.canvas.MenuListener [MenuListener])
(import org.allbinary.game.displayable.canvas.PopupMenuInterface [PopupMenuInterface])
(defclass [java_inherited_overloads] AllBinaryGameCanvas [#* (java_bases RunnableCanvas AllBinaryGameCanvasInterface GameCanvasRunnableInterface MenuListener IntermissionCompositeInterface IntermissionEnableListenerInterface PopupMenuInterface DisplayChangeEventListener UpdateMyFontInterface)]
  (setv #^ int id 0)
  (setv #^ int TYPE 2)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicColorFactory" None))
    (. (vars self) (setdefault "basicSetColorUtil" None))
    (. (vars self) (setdefault "touchFeatureFactory" None))
    (. (vars self) (setdefault "openGLFeatureFactory" None))
    (. (vars self) (setdefault "touchButtonFactory" None))
    (. (vars self) (setdefault "gameAdStateFactory" None))
    (. (vars self) (setdefault "gameStrings" None))
    (. (vars self) (setdefault "gameInputStrings" None))
    (. (vars self) (setdefault "gameStateFactory" None))
    (. (vars self) (setdefault "gameTickTimeDelayHelper" None))
    (. (vars self) (setdefault "gameTickDisplayInfoSingleton" None))
    (. (vars self) (setdefault "gameRunnable" None))
    (. (vars self) (setdefault "gamePauseRunnable" None))
    (. (vars self) (setdefault "formUtil" None))
    (. (vars self) (setdefault "myFormUtil" None))
    (. (vars self) (setdefault "updateMyFontProcessor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "gameSpecificPaintable" None))
    (. (vars self) (setdefault "sensorGameUpdateProcessor" None))
    (. (vars self) (setdefault "endGameInfo" None))
    (. (vars self) (setdefault "startIntermissionInterface" None))
    (. (vars self) (setdefault "endLevelIntermissionInterface" None))
    (. (vars self) (setdefault "gameLayerManager" None))
    (. (vars self) (setdefault "gameState" None))
    (. (vars self) (setdefault "gameOver" False))
    (. (vars self) (setdefault "initialized" False))
    (. (vars self) (setdefault "gameStateTimeHelper" None))
    (. (vars self) (setdefault "highScoresHelper" None))
    (. (vars self) (setdefault "highScoreSubmitted" False))
    (. (vars self) (setdefault "realHighScoresPaintable" None))
    (. (vars self) (setdefault "highScoresPaintable" None))
    (. (vars self) (setdefault "localPlayerGameInputList" None))
    (. (vars self) (setdefault "isCheating" False))
    (. (vars self) (setdefault "hashtable" None))
    (. (vars self) (setdefault "isSingleKeyRepeatableProcessing" False))
    (. (vars self) (setdefault "gameInitializationInterfaceFactoryInterface" None))
    (. (vars self) (setdefault "touchButtonsPaintable" None))
    (. (vars self) (setdefault "touchPaintable" None))
    (. (vars self) (setdefault "cheatProcessor" None))
    (. (vars self) (setdefault "gameInputProcessor" None))
    (. (vars self) (setdefault "endGameProcessor" None))
    (. (vars self) (setdefault "realEndGameProcessor" None))
    (. (vars self) (setdefault "startIntermissionProcessor" None))
    (. (vars self) (setdefault "realStartIntermissionProcessor" None))
    (. (vars self) (setdefault "endGamePaintable" None))
    (. (vars self) (setdefault "endGameStatePaintable" None))
    (. (vars self) (setdefault "nonBotPaintable" None))
    (. (vars self) (setdefault "intermissionPaintable" None))
    (. (vars self) (setdefault "startIntermissionPaintable" None))
    (. (vars self) (setdefault "mainStateProcessor" None))
    (. (vars self) (setdefault "processGameProcessor" None))
    (. (vars self) (setdefault "highScoresFactoryInterface" None))
    (. (vars self) (setdefault "startLevel" 0))
    (. (vars self) (setdefault "mainMenuInputProcessor" None))
    (. (vars self) (setdefault "popupMenuInputProcessor" None))
    (. (vars self) (setdefault "menuInputProcessor" None))
    (. (vars self) (setdefault "menuForm" None))
    (. (vars self) (setdefault "formPaintable" None))
    (. (vars self) (setdefault "openMenuPaintable" None))
    (. (vars self) (setdefault "menuPaintable" None))
    (. (vars self) (setdefault "currentTouchInputFactory" None))
    (. (vars self) (setdefault "colorFillPaintable" None))
    (. (vars self) (setdefault "baseGameStatistics" None))
    (. (vars self) (setdefault "primaryPlayerQueue" None))
    (. (vars self) (setdefault "secondaryPlayerQueue" None))
    (. (vars self) (setdefault "BUILD_GAME" None))
    (. (vars self) (setdefault "gameTypeFactory" None))
    (. (vars self) (setdefault "screenCapture" None))
    (. (vars self) (setdefault "basicMotionGesturesHandler" None))
    (. (vars self) (setdefault "gameKeyEventHandler" None))
    (. (vars self) (setdefault "gameBehavior" None))
    (. (vars self) (setdefault "menuBehavior" None))
    (. (vars self) (setdefault "progressPaintable" None))
    (. (vars self) (setdefault "fontHeightP" 0))
    (. (vars self) (setdefault "gameCanvasStartListener" None))
    (. (vars self) (setdefault "rawGameInputProcessor" None))
    (. (vars self) (setdefault "rawInputProcessor" None))
    (. (vars self) (setdefault "inputProcessor" None))
    (. (vars self) (setdefault "YIELD_SLEEP" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.business.advertisement.GameAdStateFactory [GameAdStateFactory])
    (import org.allbinary.canvas.GameStatisticsFactory [GameStatisticsFactory])
    (import org.allbinary.canvas.Processor [Processor])
    (import org.allbinary.game.GameStrings [GameStrings])
    (import org.allbinary.game.GameTypeFactory [GameTypeFactory])
    (import org.allbinary.game.Intermission [Intermission])
    (import org.allbinary.game.configuration.feature.TouchFeatureFactory [TouchFeatureFactory])
    (import org.allbinary.game.init.BasicBuildGameInitializerFactory [BasicBuildGameInitializerFactory])
    (import org.allbinary.game.input.GameInputStrings [GameInputStrings])
    (import org.allbinary.game.input.NoPlayerGameInput [NoPlayerGameInput])
    (import org.allbinary.game.input.event.GameKeyEventHandler [GameKeyEventHandler])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.paint.ColorFillPaintableFactory [ColorFillPaintableFactory])
    (import org.allbinary.game.score.HighScoresPaintable [HighScoresPaintable])
    (import org.allbinary.game.state.GameStateFactory [GameStateFactory])
    (import org.allbinary.graphics.ScreenCaptureFactory [ScreenCaptureFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.color.BasicColorSetUtil [BasicColorSetUtil])
    (import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton [GameTickDisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.paint.NullInitUpdatePaintable [NullInitUpdatePaintable])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.input.gyro.SingleSensorGameUpdateProcessor [SingleSensorGameUpdateProcessor])
    (import org.allbinary.input.motion.button.NoButtonsTouchInputFactory [NoButtonsTouchInputFactory])
    (import org.allbinary.input.motion.button.TouchButtonFactory [TouchButtonFactory])
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (import org.allbinary.media.audio.PrimaryPlayerQueueFactory [PrimaryPlayerQueueFactory])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.basicColorFactory (BasicColorFactory.getInstance))
    (setv self.basicSetColorUtil (BasicColorSetUtil.getInstance))
    (setv self.touchFeatureFactory (TouchFeatureFactory.getInstance))
    (setv self.openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
    (setv self.touchButtonFactory (TouchButtonFactory.getInstance))
    (setv self.gameAdStateFactory (GameAdStateFactory.getInstance))
    (setv self.gameStrings (GameStrings.getInstance))
    (setv self.gameInputStrings (GameInputStrings.getInstance))
    (setv self.gameStateFactory (GameStateFactory.getInstance))
    (setv self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
    (setv self.gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton.getInstance))
    (setv self.gameRunnable (GameCanvasRunnable self))
    (setv self.gamePauseRunnable (GameCanvasPauseRunnable self))
    (setv self.formUtil (FormUtil.getInstance))
    (setv self.myFormUtil (MyFormUtil.getInstance))
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (setv self.gameSpecificPaintable (NullPaintable.getInstance))
    (setv self.sensorGameUpdateProcessor (SingleSensorGameUpdateProcessor))
    (setv self.endGameInfo (EndGameInfo))
    (setv self.startIntermissionInterface (Intermission))
    (setv self.endLevelIntermissionInterface (Intermission))
    (setv self.gameLayerManager (AllBinaryGameLayerManager.getNullInstance))
    (setv self.gameState self.gameStateFactory.NO_GAME_STATE)
    (when (not-in "gameOver" (vars self))
      (setv self.gameOver False))
    (when (not-in "initialized" (vars self))
      (setv self.initialized False))
    (setv self.gameStateTimeHelper (TimeDelayHelper 0))
    (when (not-in "highScoresHelper" (vars self))
      (setv self.highScoresHelper None))
    (when (not-in "highScoreSubmitted" (vars self))
      (setv self.highScoreSubmitted False))
    (setv self.realHighScoresPaintable (HighScoresPaintable))
    (setv self.highScoresPaintable (NullPaintable.getInstance))
    (setv self.localPlayerGameInputList (BasicArrayListD))
    (when (not-in "isCheating" (vars self))
      (setv self.isCheating False))
    (setv self.hashtable self.stdUtil.NULL_TABLE)
    (when (not-in "isSingleKeyRepeatableProcessing" (vars self))
      (setv self.isSingleKeyRepeatableProcessing False))
    (setv self.gameInitializationInterfaceFactoryInterface BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY)
    (setv self.touchButtonsPaintable (NullPaintable.getInstance))
    (setv self.touchPaintable (NullPaintable.getInstance))
    (setv self.cheatProcessor (NoPlayerGameInput.getInstance))
    (setv self.gameInputProcessor (Processor.getInstance))
    (setv self.endGameProcessor (Processor.getInstance))
    (setv self.realEndGameProcessor (Processor.getInstance))
    (setv self.startIntermissionProcessor (Processor.getInstance))
    (setv self.realStartIntermissionProcessor (Processor.getInstance))
    (setv self.endGamePaintable (NullPaintable.getInstance))
    (setv self.endGameStatePaintable (NullPaintable.getInstance))
    (setv self.nonBotPaintable (NullPaintable.getInstance))
    (setv self.intermissionPaintable (NullPaintable.getInstance))
    (setv self.startIntermissionPaintable (NullInitUpdatePaintable.getInstance))
    (setv self.mainStateProcessor (Processor.getInstance))
    (setv self.processGameProcessor (Processor.getInstance))
    (when (not-in "highScoresFactoryInterface" (vars self))
      (setv self.highScoresFactoryInterface None))
    (when (not-in "startLevel" (vars self))
      (setv self.startLevel 0))
    (setv self.mainMenuInputProcessor (NoMenuInputProcessor.getInstance))
    (setv self.popupMenuInputProcessor (NoMenuInputProcessor.getInstance))
    (setv self.menuInputProcessor (NoMenuInputProcessor.getInstance))
    (setv self.menuForm (ScrollSelectionForm.getNullScrollSelectionForm))
    (setv self.formPaintable (NullPaintable.getInstance))
    (setv self.openMenuPaintable (NullPaintable.getInstance))
    (setv self.menuPaintable (NullPaintable.getInstance))
    (setv self.currentTouchInputFactory (NoButtonsTouchInputFactory.getInstance))
    (setv self.colorFillPaintable (. (ColorFillPaintableFactory.getInstance) (getInstance self.basicColorFactory.BLACK True)))
    (setv self.baseGameStatistics (GameStatisticsFactory.getInstance))
    (setv self.primaryPlayerQueue (PrimaryPlayerQueueFactory.getInstance))
    (setv self.secondaryPlayerQueue (SecondaryPlayerQueueFactory.getInstance))
    (setv self.BUILD_GAME "buildGame")
    (setv self.gameTypeFactory (GameTypeFactory.getInstance))
    (setv self.screenCapture (ScreenCaptureFactory.getInstance))
    (setv self.basicMotionGesturesHandler (BasicMotionGesturesHandler.getInstance))
    (setv self.gameKeyEventHandler (GameKeyEventHandler.getInstance))
    (when (not-in "gameBehavior" (vars self))
      (setv self.gameBehavior None))
    (when (not-in "menuBehavior" (vars self))
      (setv self.menuBehavior None))
    (setv self.progressPaintable (ProgressCanvasFactory.getLazyInstance))
    (when (not-in "fontHeightP" (vars self))
      (setv self.fontHeightP 0))
    (setv self.gameCanvasStartListener NullDemoPaintable.NULL_DEMO_PAINTABLE)
    (setv self.rawGameInputProcessor (GameCanvasInputProcessor self))
    (setv self.rawInputProcessor (FormInputProcessor self))
    (setv self.inputProcessor (self.getRawGameInputProcessor))
    (setv self.YIELD_SLEEP 100)
    None)
  (defn __init__ [self #^ CommandListener commandListener #^ AllBinaryGameLayerManager gameLayerManager #^ HighScoresFactoryInterface highScoresFactoryInterface #^ BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface #^ bool buffered]
    (__class__._java_defaults self)
    (import org.allbinary.game.displayable.canvas.BaseGameBehavior [BaseGameBehavior])
    (import org.allbinary.game.displayable.canvas.DemoGameBehavior [DemoGameBehavior])
    (import org.allbinary.game.displayable.canvas.BaseMenuBehavior [BaseMenuBehavior])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.init.BasicBuildGameInitializerFactory [BasicBuildGameInitializerFactory])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.score.HighScoresFactoryInterface [HighScoresFactoryInterface])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler [DisplayChangeEventHandler])
    (. (super) (__init__ commandListener (. (CanvasStrings.getInstance) EMPTY_CHILD_NAME_LIST) True))
    (__class__._init_fields self)
    (setv self.highScoresHelper (highScoresFactoryInterface.createHighScoresHelper))
    (setv self.gameInitializationInterfaceFactoryInterface gameInitializationInterfaceFactoryInterface)
    (self.init gameLayerManager buffered)
    (setv self.highScoresFactoryInterface highScoresFactoryInterface)
    (if (or (is (. (self.gameLayerManager.getGameInfo) (getGameType)) self.gameTypeFactory.BOT) (is (. (self.gameLayerManager.getGameInfo) (getGameType)) self.gameTypeFactory.NONE))
      (do
        (setv self.gameBehavior (DemoGameBehavior.getInstance))
        (setv self.menuBehavior (BaseMenuBehavior.getInstance)))
      (do
        (setv self.gameBehavior (BaseGameBehavior.getInstance))
        (setv self.menuBehavior (self.getInGameMenuBehavior))))
    (self.initPopupMenu)
    (self.initMenu)
    (self.initSpecialPaint)
    (. (DisplayChangeEventHandler.getInstance) (addListenerInterface self))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import org.allbinary.game.displayable.canvas.NoMenuInputProcessor [NoMenuInputProcessor])
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv font (graphics.getFont))
      (self.logUtil.putF (str (. (StringMaker) (append self.commonStrings.START) (append self.canvasStrings.FD_WIDTH) (appendint (int (MyFontProcessor.defaultCharWidth font))) (append self.canvasStrings.FD_HEIGHT) (appendint (int (font.getHeight))))) self self.canvasStrings.UPDATE_MEASUREMENT)
      (setv self.fontHeightP (font.getHeight))
      (self.myFormUtil.updateMeasurement graphics)
      (setv popupMenuRectangle (self.myFormUtil.getPopupMenuRectangle))
      (setv basicPopupMenuPaintable (self.getOpenMenuPaintable))
      (basicPopupMenuPaintable.init popupMenuRectangle)
      (when (is-not (self.getPopupMenuInputProcessor) (NoMenuInputProcessor.getInstance))
        (setv popupMenuInputProcessor (self.getPopupMenuInputProcessor))
        (popupMenuInputProcessor.init popupMenuRectangle))
      (setv self.myFontProcessor (MyFontProcessor.getInstance))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT e)))
    None)
  (defn getInGameMenuBehavior [self]
    (import org.allbinary.game.displayable.canvas.InGameMenuBehavior [InGameMenuBehavior])
    (return (InGameMenuBehavior.getInstance)))
  (defn setCurrentThread [self]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (if (java_predicate J2MEUtil "isHTML")
      (java_super_call (super) "setCurrentThreadFake")
      (java_super_call (super) "setCurrentThread"))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onDisplayChangeEvent [self #^ DisplayChangeEvent displayChangeEvent]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (self.logUtil.putF (str (. (StringMaker) (append self.commonStrings.START) (append (str (DisplayInfoSingleton.getInstance))))) self self.canvasStrings.UPDATE_MEASUREMENT)
      (setv self.myFontProcessor self.updateMyFontProcessor)
      (self.menuBehavior.onDisplayChangeEvent self displayChangeEvent)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT e)))
    None)
  (defn updateMenuFromEvent [self #^ DisplayChangeEvent displayChangeEvent]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (import org.allbinary.graphics.form.FormType [FormType])
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.input.motion.button.NoButtonsTouchInputFactory [NoButtonsTouchInputFactory])
    (setv formType (. (FormTypeFactory.getInstance) (getFormType)))
    (setv rectangle (self.formUtil.createFormRectangle))
    (self.menuForm.init rectangle formType)
    (when (is-not self.currentTouchInputFactory (NoButtonsTouchInputFactory.getInstance))
      (self.touchButtonFactory.toggle (java_predicate self "isPaused") (self.currentTouchInputFactory.getList)))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn processSleep [self]
    (import org.allbinary.media.audio.AllBinaryMediaManager [AllBinaryMediaManager])
    (java_super_call (super) "processSleep")
    (when (AllBinaryMediaManager.update)
      (when (not (self.primaryPlayerQueue.process))
        (self.secondaryPlayerQueue.process)))
    (when (!= (self.menuInputProcessor.processInputList) (- 1))
      (self.runnableCanvasRefreshHelper.process))
    None)
  (defn initPopupMenu [self]
    (import org.allbinary.game.displayable.canvas.NoMenuInputProcessor [NoMenuInputProcessor])
    (import org.allbinary.game.displayable.canvas.BasicPopupMenuPaintable [BasicPopupMenuPaintable])
    (import org.allbinary.game.displayable.canvas.PopupMenuInputProcessor [PopupMenuInputProcessor])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (if (is self.popupMenuInputProcessor (NoMenuInputProcessor.getInstance))
      (do
        (setv features (Features.getInstance))
        (setv popupMenuRectangle (self.myFormUtil.getPopupMenuRectangle))
        (when (features.isFeature self.touchFeatureFactory.TOUCH_ENABLED)
          (self.setOpenMenuPaintable (BasicPopupMenuPaintable popupMenuRectangle (self.gameLayerManager.getBackgroundBasicColor) (self.gameLayerManager.getForegroundBasicColor)))
          (self.setPopupMenuInputProcessor (PopupMenuInputProcessor (BasicArrayListD) (- 1) self popupMenuRectangle))))
      None)
    None)
  (defn initMenu [self]
    (try
      (self.menuBehavior.initMenu self)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "initMenu" e)))
    None)
  (defn initMenu2 [self]
    (import org.allbinary.game.displayable.canvas.GameLimitedCommandTextItemArrayFactory [GameLimitedCommandTextItemArrayFactory])
    (import org.allbinary.game.displayable.canvas.PopupCommandFormInputProcessor [PopupCommandFormInputProcessor])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.form.CommandCurrentSelectionFormFactory [CommandCurrentSelectionFormFactory])
    (import org.allbinary.graphics.form.FormPaintable [FormPaintable])
    (import org.allbinary.graphics.form.FormType [FormType])
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.graphics.form.ScrollSelectionFormNoneFactory [ScrollSelectionFormNoneFactory])
    (import org.allbinary.graphics.form.item.CommandTextItemArrayFactory [CommandTextItemArrayFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (self.closeMenu)
    (setv formType (. (FormTypeFactory.getInstance) (getFormType)))
    (setv gameLimitedCommandTextItemArrayFactory (GameLimitedCommandTextItemArrayFactory.getInstance))
    (setv commandTextItemArrayFactory (gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory))
    (setv items (commandTextItemArrayFactory.getInstance (self.getCommandStack) (self.gameLayerManager.getBackgroundBasicColor) (self.gameLayerManager.getForegroundBasicColor)))
    (setv rectangle (self.formUtil.createFormRectangle))
    (self.setMenuForm (CommandCurrentSelectionFormFactory.getInstance (. (StringUtil.getInstance) EMPTY_STRING) items rectangle formType 25 False (self.gameLayerManager.getBackgroundBasicColor) (self.gameLayerManager.getForegroundBasicColor)))
    (setv scrollSelectionForm (self.getMenuForm))
    (setv features (Features.getInstance))
    (if (features.isFeature self.touchFeatureFactory.TOUCH_ENABLED)
      (setv self.mainMenuInputProcessor (PopupCommandFormInputProcessor (BasicArrayListD) (- 1) self scrollSelectionForm (self.getPopupMenuInputProcessor)))
      None)
    (self.setMenuInputProcessor (self.getPopupMenuInputProcessor))
    (if (is-not scrollSelectionForm (ScrollSelectionFormNoneFactory.getInstance))
      (self.setFormPaintable (FormPaintable scrollSelectionForm))
      None)
    (self.closeMenu)
    None)
  (defn updateMenu [self]
    (try
      (self.menuBehavior.updateMenu self)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "initMenu" e)))
    None)
  (defn updateMenu2 [self]
    (import org.allbinary.game.displayable.canvas.GameLimitedCommandTextItemArrayFactory [GameLimitedCommandTextItemArrayFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.form.FormType [FormType])
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.graphics.form.item.CommandTextItemArrayFactory [CommandTextItemArrayFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv scrollSelectionForm (self.getMenuForm))
    (scrollSelectionForm.deleteAll)
    (setv gameLimitedCommandTextItemArrayFactory (GameLimitedCommandTextItemArrayFactory.getInstance))
    (setv commandTextItemArrayFactory (gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory))
    (setv items (commandTextItemArrayFactory.getInstance (self.getCommandStack) (self.gameLayerManager.getBackgroundBasicColor) (self.gameLayerManager.getForegroundBasicColor)))
    (setv size (len items))
    (for [index (range 0 size)]
      (scrollSelectionForm.append (get items index)))
    (setv formType (. (FormTypeFactory.getInstance) (getFormType)))
    (setv rectangle (self.formUtil.createFormRectangle))
    (scrollSelectionForm.init rectangle formType)
    None)
  (defn pause [self]
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (with [(java_monitor self.lockObject)]
      (self.gameBehavior.pause self)
      (self.closeMenu)
      (java_super_call (super) "pause")
      (self.touchButtonFactory.toggle (java_predicate self "isPaused") (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
      (self.tsUtil.gc))
    None)
  (defn unPause [self]
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (with [(java_monitor self.lockObject)]
      (self.logUtil.putF self.commonStrings.START self self.gameStrings.UNPAUSE)
      (self.closeMenu)
      (self.tsUtil.gc)
      (java_super_call (super) "unPause")
      (self.touchButtonFactory.toggle (java_predicate self "isPaused") (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
      (self.gameBehavior.unPause self))
    None)
  (defn isPausable [self]
    (import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])
    (import org.allbinary.graphics.opengles.CurrentDisplayableFactory [CurrentDisplayableFactory])
    (if (is (. (CurrentDisplayableFactory.getInstance) (getUsedRunnable)) (NullWaitGameRunnable.getInstance))
      (return True)
      (return False))
    None)
  (defn popupMenu [self]
    (self.menuBehavior.popupMenu self)
    None)
  (defn popupMenu2 [self]
    (import org.allbinary.media.audio.SelectSound [SelectSound])
    (self.primaryPlayerQueue.add (SelectSound.getInstance))
    (self.setMenuPaintable (self.getFormPaintable))
    (self.setMenuInputProcessor self.mainMenuInputProcessor)
    (self.basicMotionGesturesHandler.addListenerInterface self.mainMenuInputProcessor)
    (self.gameKeyEventHandler.addListener self.mainMenuInputProcessor)
    None)
  (defn toggleMenu [self]
    (import org.allbinary.media.audio.SelectSound [SelectSound])
    (self.logUtil.putF self.commonStrings.START self self.gameStrings.TOGGLE_MENU)
    (cond
      (is (self.getMenuPaintable) (self.getOpenMenuPaintable))
        (do
          (self.pause)
          (self.updateMenu)
          (self.popupMenu))
      (is (self.getMenuPaintable) (self.getFormPaintable))
        (do
          (self.primaryPlayerQueue.add (SelectSound.getInstance))
          (self.unPause)))
    None)
  (defn closeMenu [self]
    (self.menuBehavior.closeMenu self)
    None)
  (defn closeMenu2 [self]
    (self.setMenuPaintable (self.getOpenMenuPaintable))
    (self.basicMotionGesturesHandler.removeListener self.mainMenuInputProcessor)
    (self.gameKeyEventHandler.removeListener self.mainMenuInputProcessor)
    (self.setMenuInputProcessor (self.getPopupMenuInputProcessor))
    None)
  (defn open [self]
    (self.basicMotionGesturesHandler.addListenerInterface self.menuInputProcessor)
    (self.gameKeyEventHandler.addListener self.menuInputProcessor)
    None)
  (defn close [self]
    (self.basicMotionGesturesHandler.removeListener self.menuInputProcessor)
    (self.gameKeyEventHandler.removeListener self.menuInputProcessor)
    (setv popupMenuInputProcessor (self.getPopupMenuInputProcessor))
    (when (is-not popupMenuInputProcessor self.menuInputProcessor)
      (self.basicMotionGesturesHandler.removeListener popupMenuInputProcessor)
      (self.gameKeyEventHandler.removeListener popupMenuInputProcessor))
    (self.primaryPlayerQueue.clear)
    (self.secondaryPlayerQueue.clear)
    None)
  (defn processorInit [self]
    (import org.allbinary.canvas.Processor [Processor])
    (self.setMainStateProcessor (Processor.getInstance))
    (self.setProcessGameProcessorInit)
    None)
  (defn setProcessGameProcessorInit [self]
    (import org.allbinary.game.displayable.canvas.GameProcessor [GameProcessor])
    (self.setProcessGameProcessor (GameProcessor self))
    None)
  (defn initSpecialPaint [self]
    (self.menuBehavior.initSpecialPaint self)
    None)
  (defn init [self #^ AllBinaryGameLayerManager gameLayerManager #^ bool buffered]
    (import org.allbinary.game.displayable.canvas.CheatGameInputProcessor [CheatGameInputProcessor])
    (import org.allbinary.game.displayable.canvas.EndGameProcessor [EndGameProcessor])
    (import org.allbinary.game.displayable.canvas.StartIntermissionProcessor [StartIntermissionProcessor])
    (import org.allbinary.game.displayable.canvas.EndGamePaintable [EndGamePaintable])
    (import org.allbinary.canvas.Processor [Processor])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.game.input.NoPlayerGameInput [NoPlayerGameInput])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (self.gameStateTimeHelper.setStartTimeTNT)
    (self.setHighScoreSubmitted False)
    (self.setLayerManager gameLayerManager)
    (if (not buffered)
      (do
        (setv BUFF_MESSAGE "XXX Not Buffering Causes Concurrency Issues XXX")
        (self.logUtil.putF BUFF_MESSAGE self self.commonStrings.CONSTRUCTOR))
      (raise (Exception "Buffering is disabled")))
    (self.setGameInputProcessor (Processor.getInstance))
    (setv features (Features.getInstance))
    (if (features.isFeature (. (GameFeatureFactory.getInstance) CHEATING))
      (do
        (setv self.isCheating True)
        (setv self.cheatProcessor (CheatGameInputProcessor self))
        (self.gameKeyEventHandler.addListener self.cheatProcessor))
      (do
        (setv self.isCheating False)
        (setv self.cheatProcessor (NoPlayerGameInput.getInstance))))
    (setv self.realEndGameProcessor (EndGameProcessor self))
    (self.setEndGameProcessor (Processor.getInstance))
    (setv self.realStartIntermissionProcessor (StartIntermissionProcessor self))
    (setv self.startIntermissionProcessor (Processor.getInstance))
    (self.setEndGameStatePaintable (EndGamePaintable self))
    (self.setEndGamePaintable (NullPaintable.getInstance))
    (self.setIntermissionPaintable (NullPaintable.getInstance))
    (. (self.getStartIntermissionInterface) (setListener self))
    None)
  (defn notifyIntermission [self #^ bool enable]
    (import org.allbinary.canvas.Processor [Processor])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (if enable
      (setv self.startIntermissionProcessor self.realStartIntermissionProcessor)
      (setv self.startIntermissionProcessor (Processor.getInstance)))
    (if enable
      (self.setIntermissionPaintable (self.getStartIntermissionPaintable))
      (self.setIntermissionPaintable (NullPaintable.getInstance)))
    None)
  (defn mediaInit [self]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
    None)
  (defn initConfigurable [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.game.configuration.event.ChangedGameFeatureListener [ChangedGameFeatureListener])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.game.configuration.feature.SensorFeatureFactory [SensorFeatureFactory])
    (import org.allbinary.game.init.GameInitializationUtil [GameInitializationUtil])
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (with [(java_monitor self.lockObject)]
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas.addNormalPortion 50 "Setting Configurables")
      (. (GameInitializationUtil.getInstance) (initGame abeClientInformation self self.gameInitializationInterfaceFactoryInterface))
      (setv gameFeatureFactory (GameFeatureFactory.getInstance))
      (setv changedGameFeatureListener (ChangedGameFeatureListener.getInstance))
      (when (changedGameFeatureListener.isChangedFeature gameFeatureFactory.SOUND)
        (setv features (Features.getInstance))
        (self.logUtil.putF (str (. (StringMaker) (append "Sound Changing To: ") (appendboolean (features.isFeature gameFeatureFactory.SOUND)))) self "initConfigurable")
        (self.mediaInit)
        (changedGameFeatureListener.remove gameFeatureFactory.SOUND))
      (setv sensorFeatureFactory (SensorFeatureFactory.getInstance))
      (when (or (changedGameFeatureListener.isChangedFeature sensorFeatureFactory.ORIENTATION_SENSORS) (changedGameFeatureListener.isChangedFeature sensorFeatureFactory.NO_ORIENTATION) (changedGameFeatureListener.isChangedFeature sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS))
        (changedGameFeatureListener.remove sensorFeatureFactory.NO_ORIENTATION)
        (changedGameFeatureListener.remove sensorFeatureFactory.ORIENTATION_SENSORS)
        (changedGameFeatureListener.remove sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS))
      (setv resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
      (self.loadResourceLoadingLevel resourceLoadingLevelFactory.LOAD_GAME))
    None)
  (defn initApp [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (self.initConfigurable abeClientInformation)
    (self.processorInit)
    (self.sensorGameUpdateProcessor.process self.gameLayerManager)
    (self.sensorGameUpdateProcessor.sendNotifications self.gameLayerManager)
    (self.initTouch)
    None)
  (defn initTouch [self]
    (import org.allbinary.game.configuration.event.GameInitializedEvent [GameInitializedEvent])
    (import org.allbinary.game.configuration.event.GameInitializedEventHandler [GameInitializedEventHandler])
    (import org.allbinary.game.init.GameInitializationUtil [GameInitializationUtil])
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (setv gameInitializedEvent (. (GameInitializationUtil.getInstance) EVENT))
    (setv resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
    (gameInitializedEvent.setResourceLoadingLevel resourceLoadingLevelFactory.LOAD_TOUCH)
    (. (GameInitializedEventHandler.getInstance) (fireEvent gameInitializedEvent))
    (self.touchButtonFactory.defaultList)
    (self.updateTouch)
    (self.postInitTouch)
    None)
  (defn updateCurrentTouchInputFactory [self #^ BaseTouchInput nextTouchInput]
    (import org.allbinary.input.motion.button.BaseTouchInput [BaseTouchInput])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (when (is-not nextTouchInput self.currentTouchInputFactory)
      (setv self.currentTouchInputFactory nextTouchInput)
      (PreLogUtil.put (str self.currentTouchInputFactory) self self.gameInputStrings.UDPATE_CURRENT_TOUCH_INPUT_FACTORY)
      (self.touchButtonFactory.toggle (java_predicate self "isPaused") (self.currentTouchInputFactory.getList)))
    None)
  (defn updateTouch [self]
    (self.gameBehavior.updateTouch self)
    None)
  (defn updateTouch2 [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (setv features (Features.getInstance))
    (when (features.isFeature self.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
      (when (= (- (. (self.gameLayerManager.getGameInfo) (getCurrentLevel)) (self.getStartLevel)) 1)
        (self.setTouchPaintableP (NullPaintable.getInstance))))
    None)
  (defn postInitTouch [self]
    (import org.allbinary.input.motion.button.TouchButtonsPaintableFactory [TouchButtonsPaintableFactory])
    (self.setTouchButtonsPaintable (TouchButtonsPaintableFactory.getInstance (self.gameLayerManager.getForegroundBasicColor)))
    (self.updateScreenButtonPaintable)
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (self.removeAllCommands)
    (self.addCommands)
    (self.setCommandListener cmdListener)
    None)
  (defn addCommands [self]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.debug.DebugFactory [DebugFactory])
    (import org.allbinary.debug.NoDebug [NoDebug])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.game.configuration.InGameFeatures [InGameFeatures])
    (import org.allbinary.game.configuration.InGameOptionsForm [InGameOptionsForm])
    (import org.allbinary.game.layer.SWTUtil [SWTUtil])
    (import org.allbinary.graphics.displayable.command.MyCommandsFactory [MyCommandsFactory])
    (import org.allbinary.input.motion.button.TouchScreenFactory [TouchScreenFactory])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (setv gameCommandsFactory (GameCommandsFactory.getInstance))
    (setv myCommandsFactory (MyCommandsFactory.getInstance))
    (when (is-not (DebugFactory.getInstance) (NoDebug.getInstance))
      (self.addCommand gameCommandsFactory.START_TRACE))
    (self.addCommand gameCommandsFactory.RESTART_COMMAND)
    (self.addCommand myCommandsFactory.PAUSE_COMMAND)
    (self.addCommand gameCommandsFactory.QUIT_COMMAND)
    (setv isOverScan (java_predicate (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)) "isOverScan"))
    (cond
      (java_predicate J2MEUtil "isHTML")
        None
      SWTUtil.isSWT
        None
      (not isOverScan)
        (do
          (when (and (java_predicate (TouchScreenFactory.getInstance) "isTouch") (java_predicate (InGameFeatures) "isAny"))
            (self.addCommand InGameOptionsForm.DISPLAY))
          (self.addCommand gameCommandsFactory.SAVE)
          (self.addCommand gameCommandsFactory.DISPLAY_LOAD_FORM)))
    None)
  (defn itemStateChanged [self #^ Item item]
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (import javax.microedition.lcdui.Item [Item])
    (import org.allbinary.game.configuration.feature.GameFeatureUtil [GameFeatureUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv itemLabel (item.getLabel))
      (self.logUtil.putF (str (. (StringMaker) (append self.commonLabels.ITEM_LABEL) (append itemLabel))) self "itemStateChanged")
      (when (isinstance item ChoiceGroup)
        (setv gameFeatureUtil (GameFeatureUtil.getInstance))
        (if (gameFeatureUtil.isExclusive itemLabel)
          (gameFeatureUtil.updateExclusiveForChoiceGroup item)
          (gameFeatureUtil.updateMultiple item)))
      (self.sensorGameUpdateProcessor.process self.gameLayerManager)
      (self.updateTouch)
      (self.updateScreenButtonPaintable)
      (self.sensorGameUpdateProcessor.sendNotifications self.gameLayerManager)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "itemStateChanged" e)))
    None)
  (defn updateScreenButtonPaintable [self]
    (self.gameBehavior.updateScreenButtonPaintable self)
    None)
  (defn updateScreenButtonPaintable2 [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (setv features (Features.getInstance))
    (cond
      (features.isFeature self.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
        (do
          (self.setTouchPaintableP (self.getTouchButtonsPaintable))
          (self.setStartLevel (. (self.gameLayerManager.getGameInfo) (getCurrentLevel))))
      (features.isFeature self.touchFeatureFactory.SHOW_SCREEN_BUTTONS)
        (self.setTouchPaintableP (self.getTouchButtonsPaintable))
      (features.isFeature self.touchFeatureFactory.HIDE_SCREEN_BUTTONS)
        (self.setTouchPaintableP (NullPaintable.getInstance))
      True
        (self.setTouchPaintableP (NullPaintable.getInstance)))
    None)
  (defn getLayerManager [self]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (return self.gameLayerManager))
  (defn setLayerManager [self #^ AllBinaryGameLayerManager layerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (setv self.gameLayerManager layerManager)
    None)
  (defn isGameOver [self]
    (with [(java_monitor self.lockObject)]
      (return self.gameOver))
    None)
  (defn setGameOver [self #^ bool gameOver]
    (with [(java_monitor self.lockObject)]
      (setv self.gameOver gameOver))
    None)
  (defn processGameOver [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (PreLogUtil.put self.commonStrings.START self self.gameStrings.SET_GAME_OVER)
    (self.setGameOver True)
    (self.removePauseCommand)
    (self.setGameState self.gameStateFactory.SHOW_END_RESULT_GAME_STATE)
    (self.setEndGamePaintable (self.getEndGameStatePaintable))
    None)
  (defn isHighScoreSubmitted [self]
    (return self.highScoreSubmitted))
  (defn setHighScoreSubmitted [self #^ bool highScoreSubmitted]
    (import org.allbinary.game.score.NullHighScoresSingletonFactory [NullHighScoresSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv self.highScoreSubmitted highScoreSubmitted)
    (when highScoreSubmitted
      (self.highScoresHelper.setSelectedHighScores (NullHighScoresSingletonFactory.getInstance)))
    (self.logUtil.putF (str (. (StringMaker) (append "isHighScoreSubmitted: ") (appendboolean highScoreSubmitted))) self "setHighScoreSubmitted")
    None)
  (defn getGameState [self]
    (import org.allbinary.game.state.GameState [GameState])
    (return self.gameState))
  (defn setGameState [self #^ GameState gameState]
    (import org.allbinary.game.state.GameState [GameState])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append self.gameStrings.GAME_STATE) (append (self.stringUtil.toString gameState)))) self self.gameStrings.SET_GAME_STATE)
    (setv self.gameState gameState)
    (self.gameStateTimeHelper.setStartTimeTNT)
    (self.updateEndGameProcessor)
    (self.updateGameKeyEventProcessor)
    (self.gameBehavior.setGameState self)
    None)
  (defn updateGameState [self]
    (import org.allbinary.game.GameAdState [GameAdState])
    (setv gameAdState (self.gameAdStateFactory.getCurrentInstance))
    (gameAdState.processAdState self.gameState (. (self.gameLayerManager.getGameInfo) (getGameType)))
    (when (is-not self.gameState self.gameStateFactory.PLAYING_GAME_STATE)
      (gameAdState.processPageAdState))
    None)
  (defn updateGameKeyEventProcessor [self]
    (if (or (is-not (self.getGameState) self.gameStateFactory.PLAYING_GAME_STATE) self.isCheating)
      None
      None)
    None)
  (defn removeAllGameKeyInputListenersOnBuild [self]
    (self.removeAllGameKeyInputListeners)
    None)
  (defn removeAllGameKeyInputListeners [self]
    (self.gameBehavior.removeAllGameKeyInputListeners self)
    None)
  (defn removeAllGameKeyInputListeners2 [self]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (self.logUtil.putF "Remove PlayerInput Listeners" self "removeAllGameKeyInputListeners")
    (for [index (range (if (and (<= (setx _jw (- (self.localPlayerGameInputList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv playerGameInput (self.localPlayerGameInputList.get index))
      (self.removeKeyInputListener playerGameInput)
      (playerGameInput.removeNonAIInputGameKeyEvents))
    None)
  (defn removeKeyInputListener [self #^ PlayerGameInput playerGameInput]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (self.gameKeyEventHandler.removeListener playerGameInput)
    None)
  (defn updateEndGameProcessor [self]
    (self.gameBehavior.updateEndGameProcessor self)
    None)
  (defn updateEndGameProcessor2 [self]
    (import org.allbinary.canvas.Processor [Processor])
    (if (or (is (self.getGameState) self.gameStateFactory.SHOW_END_RESULT_GAME_STATE) (is (self.getGameState) self.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE))
      (self.setEndGameProcessor self.realEndGameProcessor)
      (self.setEndGameProcessor (Processor.getInstance)))
    None)
  (defn buildGameInit [self #^ bool isPortion]
    None)
  (defn cleanupGame [self]
    (import org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory [GameLevelDisplayChangeEventListenersFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CLEANUP)
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (progressCanvas.addNormalPortion 10 "Cleaning Up")
    (self.primaryPlayerQueue.clear)
    (self.secondaryPlayerQueue.clear)
    (. (GameLevelDisplayChangeEventListenersFactory.getInstance) (clear))
    None)
  (defn loadResourceLoadingLevel [self #^ ResourceLoadingLevel resourceLoadingLevel]
    (import org.allbinary.game.configuration.event.GameInitializedEvent [GameInitializedEvent])
    (import org.allbinary.game.configuration.event.GameInitializedEventHandler [GameInitializedEventHandler])
    (import org.allbinary.game.init.GameInitializationUtil [GameInitializationUtil])
    (import org.allbinary.game.resource.ResourceLoadingLevel [ResourceLoadingLevel])
    (setv gameInitializedEvent (. (GameInitializationUtil.getInstance) EVENT))
    (gameInitializedEvent.setResourceLoadingLevel resourceLoadingLevel)
    (. (GameInitializedEventHandler.getInstance) (fireEvent gameInitializedEvent))
    None)
  (defn loadResources [self #^ int level]
    (import org.allbinary.game.configuration.event.GameInitializedEvent [GameInitializedEvent])
    (import org.allbinary.game.configuration.event.GameInitializedEventHandler [GameInitializedEventHandler])
    (import org.allbinary.game.init.GameInitializationUtil [GameInitializationUtil])
    (setv gameInitializedEvent (. (GameInitializationUtil.getInstance) EVENT))
    (gameInitializedEvent.setLevel level)
    (. (GameInitializedEventHandler.getInstance) (fireEvent gameInitializedEvent))
    None)
  (defn updateColor [self]
    None)
  (defn buildGame [self #^ int portion]
    (import javax.microedition.lcdui.NullCommandListener [NullCommandListener])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (self.screenCapture.endRecording)
    (self.screenCapture.startRecording)
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (setv features (Features.getInstance))
    (progressCanvas.addNormalPortion portion "Generic Build")
    (self.removeAllGameKeyInputListenersOnBuild)
    (self.updateTouch)
    (progressCanvas.addNormalPortion portion "High Scores")
    (self.highScoresFactoryInterface.fetchHighScores (self.gameLayerManager.getGameInfo) self.highScoresHelper)
    (self.setHighScoresPaintable (NullPaintable.getInstance))
    (progressCanvas.addNormalPortion portion "Finishing.")
    (. (self.getEndGameInfoP) (update (. (self.getLayerManager) (getGameInfo)) self))
    (setv self.isSingleKeyRepeatableProcessing (features.isFeature (. (InputFeatureFactory.getInstance) SINGLE_KEY_REPEAT_PRESS)))
    (self.setGameOver False)
    (progressCanvas.addNormalPortion portion "Finishing..")
    (self.updateColor)
    (. (self.getStartIntermissionPaintable) (update))
    (when (not (java_predicate self "isRunningInAnotherThread"))
      (return))
    (progressCanvas.addNormalPortion portion "Finishing...")
    (when (or (java_predicate self "isMainCanvas") (not (java_predicate self "isInitialized")))
      (if (features.isFeature (. (MainFeatureFactory.getInstance) LOAD_ONDEMAND))
        (when (is-not (self.getCustomCommandListener) None)
          (progressCanvas.end))
        (progressCanvas.end))
      (self.setInitialized True))
    (if (is (self.getCustomCommandListener) NullCommandListener.NULL_COMMAND_LISTENER)
      (do
        (self.logUtil.putF "Show Game Paintable in DemoCanvas Thread" self self.BUILD_GAME)
        (self.gameCanvasStartListener.showGamePaintable))
      (self.logUtil.putF "No GameCanvasStartListener" self self.BUILD_GAME))
    (self.colorFillPaintable.setBasicColorP (self.gameLayerManager.getBackgroundBasicColor))
    (self.gameBehavior.buildGame self)
    None)
  (defn buildGame2 [self]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (PreLogUtil.put (str (. (StringMaker) (append self.gameInputStrings.ENABLE_PLAYER_GAME_INPUTS) (appendint (self.localPlayerGameInputList.size)))) self self.BUILD_GAME)
    (setv playerGameInput None)
    (for [index (range (if (and (<= (setx _jw (- (self.localPlayerGameInputList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv playerGameInput (self.localPlayerGameInputList.get index))
      (PreLogUtil.put (str (. (StringMaker) (append self.gameInputStrings.ENABLE_PLAYER_GAME_INPUT) (append (str playerGameInput)))) self self.BUILD_GAME)
      (playerGameInput.removeNonAIInputGameKeyEvents)
      (self.addKeyInputListener playerGameInput))
    None)
  (defn addKeyInputListener [self #^ PlayerGameInput playerGameInput]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (import org.allbinary.game.input.event.GameKeyEventHandler [GameKeyEventHandler])
    (. (GameKeyEventHandler.getInstance) (addListenerForPlayer playerGameInput (playerGameInput.getPlayerInputId)))
    None)
  (defn setGameCanvasStartListener [self #^ DemoPaintableInterface gameCanvasStartListener]
    (setv self.gameCanvasStartListener gameCanvasStartListener)
    None)
  (defn loadState [self]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.LOAD)
    (setv hashtable (self.getLoadStateHashtable))
    (when (and (is-not hashtable None) (> (hashtable.size) 0))
      (setv levelAsString (hashtable.get GameInfo.LEVEL_NAME))
      (setv level (int (int levelAsString)))
      (setv gameInfo (self.gameLayerManager.getGameInfo))
      (gameInfo.setCurrentLevel level))
    None)
  (defn getLoadStateHashtable [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF (str (. (StringMaker) (append self.commonLabels.START_LABEL) (append (self.stringUtil.toString self.hashtable)))) self "getLoadStateHashtable")
    (return self.hashtable))
  (defn setLoadStateHashtable [self #^ (get ABHashtable #(object object)) hashtable]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF (str (. (StringMaker) (append self.commonLabels.START_LABEL) (append (self.stringUtil.toString hashtable)))) self "setLoadStateHashtable")
    (setv self.hashtable hashtable)
    None)
  (defn getCurrentStateHashtable [self]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv hashtable (self.stdUtil.createHashtable))
    (setv level (. (self.gameLayerManager.getGameInfo) (getCurrentLevel)))
    (hashtable.put GameInfo.LEVEL_NAME (java_str level))
    (self.logUtil.putF (str (. (StringMaker) (append "End: ") (append (self.stringUtil.toString hashtable)))) self "getCurrentStateHashtable")
    (return hashtable))
  (defn paintGameOver [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
    None)
  (defn draw [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.colorFillPaintable.paint graphics)
    (self.basicSetColorUtil.setBasicColorP graphics (self.gameLayerManager.getForegroundBasicColor))
    (self.gameSpecificPaintable.paint graphics)
    None)
  (defn clear [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.colorFillPaintable.paint graphics)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (self.baseGameStatistics.nextRefresh)
    (self.draw graphics)
    (self.menuPaintable.paint graphics)
    (self.progressPaintable.paint graphics)
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn processEndLevelIntermissionGameState [self]
    None)
  (defn nonBotPaint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.endGamePaintable.paint graphics)
    (self.intermissionPaintable.paint graphics)
    (self.paintIntermission graphics)
    (self.touchPaintable.paint graphics)
    None)
  (defn paintIntermission [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn keyPressed [self #^ int keyCode]
    (self.keyPressedByDevice keyCode 0)
    None)
  (defn keyReleased [self #^ int keyCode]
    (self.keyReleasedByDevice keyCode 0)
    None)
  (defn keyRepeated [self #^ int keyCode]
    (self.keyRepeatedByDevice keyCode 0)
    None)
  (defn keyPressedByDevice [self #^ int keyCode #^ int deviceId]
    (self.inputProcessor.keyPressedByDevice keyCode deviceId)
    None)
  (defn keyRepeatedByDevice [self #^ int keyCode #^ int deviceId]
    (when self.isSingleKeyRepeatableProcessing
      (self.inputProcessor.keyPressedByDevice keyCode deviceId))
    None)
  (defn keyReleasedByDevice [self #^ int keyCode #^ int deviceId]
    (self.inputProcessor.keyReleasedByDevice self keyCode deviceId)
    None)
  (defn handleRawKey [self #^ int keyCode #^ int deviceId #^ bool repeated]
    None)
  (defn endProgress [self #^ bool isProgress]
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.displayable.command.MyCommandsFactory [MyCommandsFactory])
    (setv portion 30)
    (when (and isProgress (java_predicate self "isMainCanvas"))
      (setv myCommandsFactory (MyCommandsFactory.getInstance))
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas.start)
      (. (self.getCustomCommandListener) (commandAction myCommandsFactory.SET_DISPLAYABLE progressCanvas))
      (setv portion 4))
    (return portion))
  (defn processPlayingGame [self]
    (self.cheatProcessor.update)
    (. (self.sensorGameUpdateProcessor.getInputSensor) (update))
    (self.gameInputProcessor.process)
    (self.gameLayerManager.process)
    (self.startIntermissionProcessor.process)
    None)
  (defn threadInit [self]
    None)
  (defn processGame [self]
    (import org.allbinary.media.audio.AllBinaryMediaManager [AllBinaryMediaManager])
    (java_super_call (super) "process")
    (when (AllBinaryMediaManager.update)
      (when (not (self.primaryPlayerQueue.process))
        (self.secondaryPlayerQueue.process)))
    (self.mainStateProcessor.process)
    (self.menuInputProcessor.processInputList)
    (self.endGameProcessor.process)
    (self.baseGameStatistics.nextFrame)
    None)
  (defn notifyDonePainting [self]
    (with [(java_monitor self.lockObject)]
      (self.threadObjectUtil.notifyObject self.lockObject))
    None)
  (defn shouldWait [self]
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.image.opengles.OpenGLImageSpecificFactory [OpenGLImageSpecificFactory])
    (setv features (Features.getInstance))
    (cond
      (java_predicate AndroidUtil "isAndroid")
        None
      (features.isFeature self.openGLFeatureFactory.OPENGL_2D)
        None
      True
        (when (features.isDefault self.openGLFeatureFactory.OPENGL)
          (setv openGLImageSpecificFactory (OpenGLImageSpecificFactory.getInstance))
          (while openGLImageSpecificFactory.updating
            (time.sleep (/ self.YIELD_SLEEP 1000)))))
    None)
  (defn run [self]
    (import javax.microedition.lcdui.NullCommandListener [NullCommandListener])
    (import org.allbinary.game.GameAdState [GameAdState])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (try
      (self.logUtil.putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas.addNormalPortion 50 "Game Thread")
      (self.setCurrentThread)
      (self.setRunning True)
      (when (is (self.getCustomCommandListener) NullCommandListener.NULL_COMMAND_LISTENER)
        (time.sleep (/ self.YIELD_SLEEP 1000)))
      (self.shouldWait)
      (self.threadInit)
      (when (is (self.getCustomCommandListener) NullCommandListener.NULL_COMMAND_LISTENER)
        (time.sleep (/ self.YIELD_SLEEP 1000)))
      (self.open)
      (setv gameAdState (self.gameAdStateFactory.getCurrentInstance))
      (gameAdState.init)
      (gameAdState.setGameIsReady True)
      (self.gameBehavior.run self)
      (self.logUtil.putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None)
  (defn run2 [self]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.GraphicsStrings [GraphicsStrings])
    (import org.allbinary.graphics.opengles.CurrentDisplayableFactory [CurrentDisplayableFactory])
    (import org.allbinary.graphics.opengles.OpenGLThreadUtil [OpenGLThreadUtil])
    (setv features (Features.getInstance))
    (cond
      (or (features.isDefault self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) (java_predicate J2MEUtil "isHTML"))
        (do
          (when (features.isDefault self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
            (self.logUtil.putF (self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName) self self.commonStrings.RUN))
          (when (java_predicate J2MEUtil "isHTML")
            (self.logUtil.putF (. (GraphicsStrings.getInstance) HTML) self self.commonStrings.RUN))
          (setv currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
          (currentDisplayableFactory.setRunnable self.gameRunnable)
          (currentDisplayableFactory.setDisplayable self)
          (. (OpenGLThreadUtil.getInstance) (onResume)))
      (features.isDefault self.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
        (do
          (self.logUtil.putF (self.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName) self self.commonStrings.RUN)
          (. (OpenGLThreadUtil.getInstance) (onResume))
          (while (java_predicate self "isRunning")
            (self.run3))
          (self.end))
      True
        (do
          (self.logUtil.putF "this thread" self self.commonStrings.RUN)
          (while (java_predicate self "isRunning")
            (self.run3))
          (self.end)))
    None)
  (defn run3 [self]
    (self.loopTimeHelper.setStartTime (self.gameTickTimeDelayHelper.setStartTime))
    (self.gameTickDisplayInfoSingleton.update)
    (self.processGame)
    (self.processLoopSleep)
    None)
  (defn setRunning [self #^ bool running]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.layer.SWTUtil [SWTUtil])
    (import org.allbinary.graphics.opengles.CurrentDisplayableFactory [CurrentDisplayableFactory])
    (java_super_call (super) "setRunning" running)
    (try
      (setv features (Features.getInstance))
      (if running
        None
        (when (or (features.isDefault self.openGLFeatureFactory.OPENGL) SWTUtil.isSWT)
          (when (is-not (. (self.gameLayerManager.getGameInfo) (getGameType)) self.gameTypeFactory.BOT)
            (setv currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
            (currentDisplayableFactory.clearRunnable))
          (self.end)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.SET_RUNNING e)))
    None)
  (defn end [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (self.screenCapture.endRecording)
    (self.baseGameStatistics.add (str (. (StringMaker) (append (str self.baseGameStatistics)) (append (. (CommonSeps.getInstance) NEW_LINE)))))
    (self.baseGameStatistics.init)
    (self.gameKeyEventHandler.removeListener self.cheatProcessor)
    (self.close)
    (self.removeAllGameKeyInputListeners)
    (self.endGameThread)
    None)
  (defn endGameThread [self]
    (import org.allbinary.game.GameAdState [GameAdState])
    (import org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory [GameLevelDisplayChangeEventListenersFactory])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler [DisplayChangeEventHandler])
    (. (DisplayChangeEventHandler.getInstance) (removeListener self))
    (. (GameLevelDisplayChangeEventListenersFactory.getInstance) (clear))
    (setv gameAdState (self.gameAdStateFactory.getCurrentInstance))
    (gameAdState.notPlayingAdState)
    None)
  (defn createHighScore [self #^ long score]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.PlayerTypesFactory [PlayerTypesFactory])
    (import org.allbinary.game.score.HighScore [HighScore])
    (setv gameInfo (self.gameLayerManager.getGameInfo))
    (return (HighScore 0 "NONE" (GameInfo (gameInfo.getGameType) (gameInfo.getGameMode) (. (PlayerTypesFactory.getInstance) PLAYER_TYPE_ONE) 0 0) score)))
  (defn setHighScore [self #^ AbeClientInformationInterface abeClientInformation #^ str name #^ long score #^ bool autoSubmit #^ bool isLast]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (self.gameBehavior.setHighScore abeClientInformation self name score autoSubmit isLast)
    None)
  (defn setHighScore2 [self #^ AbeClientInformationInterface abeClientInformation #^ str name #^ long score #^ bool autoSubmit #^ bool isLast]
    (import org.allbinary.game.displayable.canvas.SaveHighScoreRunnable [SaveHighScoreRunnable])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.game.score.HighScore [HighScore])
    (import org.allbinary.game.score.displayable.HighScoreTextBox [HighScoreTextBox])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.thread.SecondaryThreadPool [SecondaryThreadPool])
    (setv highScore (self.createHighScore score))
    (setv textBox (HighScoreTextBox self.highScoresFactoryInterface self.highScoresHelper abeClientInformation (self.gameLayerManager.getGameInfo) (self.getCustomCommandListener) name highScore (self.gameLayerManager.getBackgroundBasicColor) (self.gameLayerManager.getForegroundBasicColor)))
    (when isLast
      (. (self.getCustomCommandListener) (commandAction (. (GameCommandsFactory.getInstance) SET_MENU_DISPLAYABLE) textBox)))
    (when autoSubmit
      (. (SecondaryThreadPool.getInstance) (runTask (SaveHighScoreRunnable isLast textBox))))
    None)
  (defn getGameStateTimeHelper [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (return self.gameStateTimeHelper))
  (defn setInitialized [self #^ bool initialized]
    (setv self.initialized initialized)
    None)
  (defn isInitialized [self]
    (return self.initialized))
  (defn getSourceId [self]
    (return AllBinaryGameCanvas.id))
  (defn setProgressPaintable [self #^ PaintableInterface paintable]
    (import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
    (setv self.progressPaintable paintable)
    None)
  (defn getStartIntermissionInterface [self]
    (import org.allbinary.game.IntermissionInterface [IntermissionInterface])
    (return self.startIntermissionInterface))
  (defn getEndLevelIntermissionInterface [self]
    (import org.allbinary.game.IntermissionInterface [IntermissionInterface])
    (return self.endLevelIntermissionInterface))
  (defn setTouchPaintableP [self #^ Paintable paintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.touchPaintable paintable)
    None)
  (defn getTouchPaintableP [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.touchPaintable))
  (defn setEndGamePaintable [self #^ Paintable endGamePaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.endGamePaintable endGamePaintable)
    None)
  (defn getEndGamePaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.endGamePaintable))
  (defn setIntermissionPaintable [self #^ Paintable intermissionPaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.intermissionPaintable intermissionPaintable)
    None)
  (defn getIntermissionPaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.intermissionPaintable))
  (defn getEndGameInfoP [self]
    (return self.endGameInfo))
  (defn setHighScoresPaintable [self #^ Paintable highScoresPaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.highScoresPaintable highScoresPaintable)
    None)
  (defn getHighScoresPaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.highScoresPaintable))
  (defn getRealHighScoresPaintable [self]
    (import org.allbinary.game.score.HighScoresPaintable [HighScoresPaintable])
    (return self.realHighScoresPaintable))
  (defn clearPlayerGameInputList [self]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (setv playerGameInput None)
    (for [index (range (if (and (<= (setx _jw (- (self.localPlayerGameInputList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv playerGameInput (self.localPlayerGameInputList.get index))
      (self.gameKeyEventHandler.removeListener playerGameInput))
    (self.localPlayerGameInputList.clear)
    None)
  (defn addPlayerGameInput [self #^ PlayerGameInput playerGameInput]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (self.localPlayerGameInputList.add playerGameInput)
    None)
  (defn setMenuInputProcessor [self #^ BasicMenuInputProcessor menuInputProcessor]
    (setv self.menuInputProcessor menuInputProcessor)
    None)
  (defn getMenuInputProcessor [self]
    (return self.menuInputProcessor))
  (defn getMenuForm [self]
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (return self.menuForm))
  (defn setMenuForm [self #^ ScrollSelectionForm menuForm]
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (setv self.menuForm menuForm)
    None)
  (defn getStartLevel [self]
    (return self.startLevel))
  (defn setStartLevel [self #^ int startLevel]
    (setv self.startLevel startLevel)
    None)
  (defn setTouchButtonsPaintable [self #^ Paintable touchButtonsPaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.touchButtonsPaintable touchButtonsPaintable)
    None)
  (defn getTouchButtonsPaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.touchButtonsPaintable))
  (defn setGameInputProcessor [self #^ Processor gameInputProcessor]
    (import org.allbinary.canvas.Processor [Processor])
    (setv self.gameInputProcessor gameInputProcessor)
    None)
  (defn getGameInputProcessor [self]
    (import org.allbinary.canvas.Processor [Processor])
    (return self.gameInputProcessor))
  (defn setEndGameProcessor [self #^ Processor endGameProcessor]
    (import org.allbinary.canvas.Processor [Processor])
    (setv self.endGameProcessor endGameProcessor)
    None)
  (defn getEndGameProcessor [self]
    (import org.allbinary.canvas.Processor [Processor])
    (return self.endGameProcessor))
  (defn setEndGameStatePaintable [self #^ Paintable endGameStatePaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.endGameStatePaintable endGameStatePaintable)
    None)
  (defn getEndGameStatePaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.endGameStatePaintable))
  (defn setNonBotPaintableP [self #^ Paintable nonBotPaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.nonBotPaintable nonBotPaintable)
    None)
  (defn getNonBotPaintableP [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.nonBotPaintable))
  (defn setStartIntermissionPaintable [self #^ InitUpdatePaintable startIntermissionPaintable]
    (import org.allbinary.graphics.paint.InitUpdatePaintable [InitUpdatePaintable])
    (setv self.startIntermissionPaintable startIntermissionPaintable)
    None)
  (defn getStartIntermissionPaintable [self]
    (import org.allbinary.graphics.paint.InitUpdatePaintable [InitUpdatePaintable])
    (return self.startIntermissionPaintable))
  (defn setMainStateProcessor [self #^ Processor mainStateProcessor]
    (import org.allbinary.canvas.Processor [Processor])
    (setv self.mainStateProcessor mainStateProcessor)
    None)
  (defn getMainStateProcessor [self]
    (import org.allbinary.canvas.Processor [Processor])
    (return self.mainStateProcessor))
  (defn setProcessGameProcessor [self #^ Processor processGameProcessor]
    (import org.allbinary.canvas.Processor [Processor])
    (setv self.processGameProcessor processGameProcessor)
    None)
  (defn getProcessGameProcessor [self]
    (import org.allbinary.canvas.Processor [Processor])
    (return self.processGameProcessor))
  (defn setOpenMenuPaintable [self #^ Paintable openMenuPaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.openMenuPaintable openMenuPaintable)
    None)
  (defn getOpenMenuPaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.openMenuPaintable))
  (defn setPopupMenuInputProcessor [self #^ BasicMenuInputProcessor popupMenuInputProcessor]
    (setv self.popupMenuInputProcessor popupMenuInputProcessor)
    None)
  (defn getPopupMenuInputProcessor [self]
    (return self.popupMenuInputProcessor))
  (defn getSensorGameUpdateProcessor [self]
    (import org.allbinary.input.gyro.SensorGameUpdateProcessor [SensorGameUpdateProcessor])
    (return self.sensorGameUpdateProcessor))
  (defn getRawGameInputProcessor [self]
    (import org.allbinary.game.input.InputProcessor [InputProcessor])
    (return self.rawGameInputProcessor))
  (defn getRawInputProcessor [self]
    (import org.allbinary.game.input.InputProcessor [InputProcessor])
    (return self.rawInputProcessor))
  (defn setInputProcessor [self #^ InputProcessor inputProcessor]
    (import org.allbinary.game.input.InputProcessor [InputProcessor])
    (setv self.inputProcessor inputProcessor)
    None)
  (defn getInputProcessor [self]
    (import org.allbinary.game.input.InputProcessor [InputProcessor])
    (return self.inputProcessor))
  (defn setMenuPaintable [self #^ Paintable menuPaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.menuPaintable menuPaintable)
    None)
  (defn getMenuPaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.menuPaintable))
  (defn setFormPaintable [self #^ Paintable formPaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.formPaintable formPaintable)
    None)
  (defn getFormPaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.formPaintable))
  (defn setGameSpecificPaintableP [self #^ Paintable gameSpecificPaintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.gameSpecificPaintable gameSpecificPaintable)
    None)
  (defn getGameSpecificPaintableP [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.gameSpecificPaintable))
  (defn isSingleThread [self]
    (import org.allbinary.game.layer.SWTUtil [SWTUtil])
    (import org.allbinary.graphics.opengles.OpenGLFeatureUtil [OpenGLFeatureUtil])
    (return (or (java_predicate (OpenGLFeatureUtil.getInstance) "isAnyThreed") SWTUtil.isSWT)))
  (defn isRunningInAnotherThread [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (setv features (Features.getInstance))
    (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
    (if (features.isDefault openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
      (return True)
      (return (java_predicate self "isRunning")))
    None)
  (defn getType [self]
    (return AllBinaryGameCanvas.TYPE))
  (defn getTitle [self]
    (return (java_super_call (super) "getTitle")))
  (defn isPaused [self]
    (return (java_super_call (super) "isPaused"))))

; from javax.microedition.lcdui.ChoiceGroup import ChoiceGroup
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Item import Item
; from javax.microedition.lcdui.NullCommandListener import NullCommandListener
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.business.advertisement.GameAdStateFactory import GameAdStateFactory
; from org.allbinary.canvas.BaseGameStatistics import BaseGameStatistics
; from org.allbinary.canvas.GameStatisticsFactory import GameStatisticsFactory
; from org.allbinary.canvas.Processor import Processor
; from org.allbinary.debug.DebugFactory import DebugFactory
; from org.allbinary.debug.NoDebug import NoDebug
; from org.allbinary.game.GameAdState import GameAdState
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.GameStrings import GameStrings
; from org.allbinary.game.GameTypeFactory import GameTypeFactory
; from org.allbinary.game.Intermission import Intermission
; from org.allbinary.game.IntermissionInterface import IntermissionInterface
; from org.allbinary.game.PlayerTypesFactory import PlayerTypesFactory
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.configuration.InGameFeatures import InGameFeatures
; from org.allbinary.game.configuration.InGameOptionsForm import InGameOptionsForm
; from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
; from org.allbinary.game.configuration.event.GameInitializedEvent import GameInitializedEvent
; from org.allbinary.game.configuration.event.GameInitializedEventHandler import GameInitializedEventHandler
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.game.configuration.feature.GameFeatureUtil import GameFeatureUtil
; from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.game.configuration.feature.SensorFeatureFactory import SensorFeatureFactory
; from org.allbinary.game.configuration.feature.TouchFeatureFactory import TouchFeatureFactory
; from org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory import GameLevelDisplayChangeEventListenersFactory
; from org.allbinary.game.init.BasicBuildGameInitializerFactory import BasicBuildGameInitializerFactory
; from org.allbinary.game.init.GameInitializationUtil import GameInitializationUtil
; from org.allbinary.game.input.GameInputStrings import GameInputStrings
; from org.allbinary.game.input.InputProcessor import InputProcessor
; from org.allbinary.game.input.NoPlayerGameInput import NoPlayerGameInput
; from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
; from org.allbinary.game.input.event.GameKeyEventHandler import GameKeyEventHandler
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.SWTUtil import SWTUtil
; from org.allbinary.game.paint.ColorFillBasePaintable import ColorFillBasePaintable
; from org.allbinary.game.paint.ColorFillPaintableFactory import ColorFillPaintableFactory
; from org.allbinary.game.resource.ResourceLoadingLevel import ResourceLoadingLevel
; from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
; from org.allbinary.game.score.HighScore import HighScore
; from org.allbinary.game.score.HighScoresHelperBaseInterface import HighScoresHelperBaseInterface
; from org.allbinary.game.score.HighScoresFactoryInterface import HighScoresFactoryInterface
; from org.allbinary.game.score.HighScoresPaintable import HighScoresPaintable
; from org.allbinary.game.score.NullHighScoresSingletonFactory import NullHighScoresSingletonFactory
; from org.allbinary.game.score.displayable.HighScoreTextBox import HighScoreTextBox
; from org.allbinary.game.state.GameState import GameState
; from org.allbinary.game.state.GameStateFactory import GameStateFactory
; from org.allbinary.graphics.GraphicsStrings import GraphicsStrings
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.ScreenCapture import ScreenCapture
; from org.allbinary.graphics.ScreenCaptureFactory import ScreenCaptureFactory
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
; from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
; from org.allbinary.graphics.displayable.event.DisplayChangeEventHandler import DisplayChangeEventHandler
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.graphics.form.CommandCurrentSelectionFormFactory import CommandCurrentSelectionFormFactory
; from org.allbinary.graphics.form.FormPaintable import FormPaintable
; from org.allbinary.graphics.form.FormType import FormType
; from org.allbinary.graphics.form.FormTypeFactory import FormTypeFactory
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.graphics.form.ScrollSelectionFormNoneFactory import ScrollSelectionFormNoneFactory
; from org.allbinary.graphics.form.item.CommandTextItemArrayFactory import CommandTextItemArrayFactory
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.graphics.opengles.CurrentDisplayableFactory import CurrentDisplayableFactory
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.graphics.opengles.OpenGLFeatureUtil import OpenGLFeatureUtil
; from org.allbinary.graphics.opengles.OpenGLThreadUtil import OpenGLThreadUtil
; from org.allbinary.graphics.paint.InitUpdatePaintable import InitUpdatePaintable
; from org.allbinary.graphics.paint.NullInitUpdatePaintable import NullInitUpdatePaintable
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.graphics.paint.PaintableInterface import PaintableInterface
; from org.allbinary.image.opengles.OpenGLImageSpecificFactory import OpenGLImageSpecificFactory
; from org.allbinary.input.gyro.SensorGameUpdateProcessor import SensorGameUpdateProcessor
; from org.allbinary.input.gyro.SingleSensorGameUpdateProcessor import SingleSensorGameUpdateProcessor
; from org.allbinary.input.motion.button.BaseTouchInput import BaseTouchInput
; from org.allbinary.input.motion.button.NoButtonsTouchInputFactory import NoButtonsTouchInputFactory
; from org.allbinary.input.motion.button.TouchButtonFactory import TouchButtonFactory
; from org.allbinary.input.motion.button.TouchButtonsPaintableFactory import TouchButtonsPaintableFactory
; from org.allbinary.input.motion.button.TouchScreenFactory import TouchScreenFactory
; from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
; from org.allbinary.logic.ABSystemWrapper import ABSystemWrapper
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.media.audio.AllBinaryMediaManager import AllBinaryMediaManager
; from org.allbinary.media.audio.PlayerQueue import PlayerQueue
; from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
; from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
; from org.allbinary.media.audio.SelectSound import SelectSound
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SecondaryThreadPool import SecondaryThreadPool
; from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(import org.allbinary.game.displayable.canvas.GameCanvasRunnable [GameCanvasRunnable])
(import org.allbinary.game.displayable.canvas.GameCanvasPauseRunnable [GameCanvasPauseRunnable])
(import org.allbinary.game.displayable.canvas.FormUtil [FormUtil])
(import org.allbinary.game.displayable.canvas.MyFormUtil [MyFormUtil])
(import org.allbinary.game.displayable.canvas.EndGameInfo [EndGameInfo])
(import org.allbinary.game.displayable.canvas.NoMenuInputProcessor [NoMenuInputProcessor])
(import org.allbinary.game.displayable.canvas.NullDemoPaintable [NullDemoPaintable])
(import org.allbinary.game.displayable.canvas.GameCanvasInputProcessor [GameCanvasInputProcessor])
(import org.allbinary.game.displayable.canvas.FormInputProcessor [FormInputProcessor])

