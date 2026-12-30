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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.canvas.RunnableCanvas [RunnableCanvas])
(import org.allbinary.graphics.displayable.event.DisplayChangeEventListener [DisplayChangeEventListener])
(import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
(import org.allbinary.game.displayable.canvas.MenuListener [MenuListener])
(import org.allbinary.game.displayable.canvas.DemoPaintableInterface [DemoPaintableInterface])
(defclass [java_inherited_overloads] DemoCanvas [#* (java_bases RunnableCanvas GameCanvasRunnableInterface MenuListener DisplayChangeEventListener DemoPaintableInterface)]
  (setv #^ int id 0)
  (setv #^ str BOT_GAME_STATS "Bot Game Statistics: ")
  (setv #^ int TYPE 3)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicColorFactory" None))
    (. (vars self) (setdefault "myCommandsFactory" None))
    (. (vars self) (setdefault "gameAdStateFactory" None))
    (. (vars self) (setdefault "gameInputStrings" None))
    (. (vars self) (setdefault "gameStateFactory" None))
    (. (vars self) (setdefault "threadFactoryUtil" None))
    (. (vars self) (setdefault "formUtil" None))
    (. (vars self) (setdefault "fullscreenPaintable" None))
    (. (vars self) (setdefault "basicGameDemoPaintable" None))
    (. (vars self) (setdefault "specialAnimationInterface" None))
    (. (vars self) (setdefault "paintedSpecialAnimationInterface" None))
    (. (vars self) (setdefault "fullScreenUtil" None))
    (. (vars self) (setdefault "gameCanvas" None))
    (. (vars self) (setdefault "demoEnded" False))
    (. (vars self) (setdefault "highScoresHelper" None))
    (. (vars self) (setdefault "realHighScoresPaintable" None))
    (. (vars self) (setdefault "highScoresPaintable" None))
    (. (vars self) (setdefault "state" 0))
    (. (vars self) (setdefault "canvasThread" None))
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "basicColor" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "highScoresFactoryInterface" None))
    (. (vars self) (setdefault "menuInputProcessor" None))
    (. (vars self) (setdefault "menuForm" None))
    (. (vars self) (setdefault "gameInitializationInterfaceFactoryInterface" None))
    (. (vars self) (setdefault "initialized" False))
    (. (vars self) (setdefault "demoGameRunnable" None))
    (. (vars self) (setdefault "defaultPaintableInterface" None))
    (. (vars self) (setdefault "paintableInterface" None))
    (. (vars self) (setdefault "overlayPaintable" None))
    (. (vars self) (setdefault "progressPaintable" None))
    (. (vars self) (setdefault "tempWait" 0))
    (. (vars self) (setdefault "inputToGameKeyMapping" None))
    (. (vars self) (setdefault "gameRunnable" None))
    (. (vars self) (setdefault "isSingleKeyRepeatableProcessing" False))
    (. (vars self) (setdefault "NONE" None))
    (. (vars self) (setdefault "gameKeyEventFactory" None))
    (. (vars self) (setdefault "lastKeyNotMapped" 0))
    (. (vars self) (setdefault "SET_STATE" None))
    (. (vars self) (setdefault "baseGameStatistics" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.animation.special.SpecialAnimation [SpecialAnimation])
    (import org.allbinary.business.advertisement.GameAdStateFactory [GameAdStateFactory])
    (import org.allbinary.canvas.FullScreenUtil [FullScreenUtil])
    (import org.allbinary.canvas.GameStatisticsFactory [GameStatisticsFactory])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.game.input.GameInputStrings [GameInputStrings])
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (import org.allbinary.game.input.PlatformInputMappingFactory [PlatformInputMappingFactory])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.game.score.HighScoresHelper [HighScoresHelper])
    (import org.allbinary.game.score.HighScoresPaintable [HighScoresPaintable])
    (import org.allbinary.game.state.GameStateFactory [GameStateFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.displayable.command.MyCommandsFactory [MyCommandsFactory])
    (import org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory [FullScreenPaintableFactory])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.graphics.paint.StatePaintableFactory [StatePaintableFactory])
    (import org.allbinary.thread.NullThread [NullThread])
    (import org.allbinary.thread.ThreadFactoryUtil [ThreadFactoryUtil])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.basicColorFactory (BasicColorFactory.getInstance))
    (setv self.myCommandsFactory (MyCommandsFactory.getInstance))
    (setv self.gameAdStateFactory (GameAdStateFactory.getInstance))
    (setv self.gameInputStrings (GameInputStrings.getInstance))
    (setv self.gameStateFactory (GameStateFactory.getInstance))
    (setv self.threadFactoryUtil (ThreadFactoryUtil.getInstance))
    (setv self.formUtil (FormUtil.getInstance))
    (setv self.fullscreenPaintable (. (FullScreenPaintableFactory.getInstance) paintable))
    (setv self.basicGameDemoPaintable (StatePaintableFactory.getInstance))
    (setv self.specialAnimationInterface (SpecialAnimation.getInstance))
    (setv self.paintedSpecialAnimationInterface (SpecialAnimation.getInstance))
    (setv self.fullScreenUtil (FullScreenUtil.getInstance))
    (setv self.gameCanvas (NullGameCanvas.getInstance))
    (when (not-in "demoEnded" (vars self))
      (setv self.demoEnded False))
    (setv self.highScoresHelper (HighScoresHelper))
    (setv self.realHighScoresPaintable (HighScoresPaintable))
    (setv self.highScoresPaintable (NullPaintable.getInstance))
    (setv self.state 0)
    (setv self.canvasThread NullThread.NULL_THREAD)
    (setv self.timeDelayHelper (TimeDelayHelper 6000))
    (setv self.basicColor self.basicColorFactory.RED)
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    (when (not-in "highScoresFactoryInterface" (vars self))
      (setv self.highScoresFactoryInterface None))
    (setv self.menuInputProcessor (NoMenuInputProcessor.getInstance))
    (setv self.menuForm (ScrollSelectionForm.getNullScrollSelectionForm))
    (when (not-in "gameInitializationInterfaceFactoryInterface" (vars self))
      (setv self.gameInitializationInterfaceFactoryInterface None))
    (when (not-in "initialized" (vars self))
      (setv self.initialized False))
    (when (not-in "demoGameRunnable" (vars self))
      (setv self.demoGameRunnable None))
    (setv self.defaultPaintableInterface (NullPaintable.getInstance))
    (setv self.paintableInterface (NullPaintable.getInstance))
    (when (not-in "overlayPaintable" (vars self))
      (setv self.overlayPaintable None))
    (setv self.progressPaintable (ProgressCanvasFactory.getLazyInstance))
    (setv self.tempWait (. (NullWaitGameRunnable.getInstance) WAIT))
    (setv self.inputToGameKeyMapping (. (PlatformInputMappingFactory.getInstance) (getPersistentInputMappingInstance) (getInputMapping)))
    (setv self.gameRunnable (NullWaitGameRunnable.getInstance))
    (setv self.isSingleKeyRepeatableProcessing (. (Features.getInstance) (isFeature (. (InputFeatureFactory.getInstance) SINGLE_KEY_REPEAT_PRESS))))
    (setv self.NONE (. (GameKeyFactory.getInstance) NONE))
    (setv self.gameKeyEventFactory (GameKeyEventFactory.getInstance))
    (setv self.lastKeyNotMapped (- 1))
    (setv self.SET_STATE "setState")
    (setv self.baseGameStatistics (GameStatisticsFactory.getInstance))
    None)
  (defn __init__ [self #^ AbeClientInformationInterface abeClientInformation #^ CommandListener commandListener #^ HighScoresFactoryInterface highScoresFactoryInterface #^ Paintable paintable #^ InitUpdatePaintable overlayPaintable #^ BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface #^ bool isContinue]
    (__class__._java_defaults self)
    (import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])
    (import org.allbinary.game.displayable.canvas.DemoGameStartupRunnable [DemoGameStartupRunnable])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.game.configuration.event.ChangedGameFeatureListener [ChangedGameFeatureListener])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.game.init.BasicBuildGameInitializerFactory [BasicBuildGameInitializerFactory])
    (import org.allbinary.game.init.GameInitializationUtil [GameInitializationUtil])
    (import org.allbinary.game.score.HighScoresFactoryInterface [HighScoresFactoryInterface])
    (import org.allbinary.graphics.ResizableListenerHandler [ResizableListenerHandler])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler [DisplayChangeEventHandler])
    (import org.allbinary.graphics.opengles.CurrentDisplayableFactory [CurrentDisplayableFactory])
    (import org.allbinary.graphics.paint.InitUpdatePaintable [InitUpdatePaintable])
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (. (super) (__init__ commandListener (. (CurrentDisplayableFactory.getInstance) DEFAULT_CHILD_NAME_LIST) True))
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    (self.setWait (. (NullWaitGameRunnable.getInstance) WAIT))
    (setv self.gameInitializationInterfaceFactoryInterface gameInitializationInterfaceFactoryInterface)
    (. (GameInitializationUtil.getInstance) (initDemo abeClientInformation self gameInitializationInterfaceFactoryInterface))
    (. (ResizableListenerHandler.getInstance) (fireEvent False))
    (setv self.overlayPaintable overlayPaintable)
    (setv self.highScoresFactoryInterface highScoresFactoryInterface)
    (self.setDefaultPaintableInterface paintable)
    (self.setPaintableInterface (self.getDefaultPaintableInterface))
    (when isContinue
      (self.addCommand (. (GameCommandsFactory.getInstance) CONTINUE_COMMAND)))
    (when (. (ChangedGameFeatureListener.getInstance) (isChangedFeature (. (GameFeatureFactory.getInstance) SOUND)))
      (self.mediaInit))
    (setv self.demoGameRunnable (DemoGameStartupRunnable self))
    (. (DisplayChangeEventHandler.getInstance) (addListenerInterface self))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onDisplayChangeEvent [self #^ DisplayChangeEvent displayChangeEvent]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (import org.allbinary.graphics.form.FormType [FormType])
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (self.logUtil.putF (str (. (StringMaker) (append self.commonLabels.START_LABEL) (append (str self.displayInfo)))) self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
      (setv scrollSelectionForm (self.getMenuForm))
      (when (is-not scrollSelectionForm None)
        (setv formType (. (FormTypeFactory.getInstance) (getFormType)))
        (setv rectangle (self.formUtil.createFormRectangle))
        (scrollSelectionForm.init rectangle formType))
      (self.overlayPaintable.init)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT e)))
    None)
  (defn getCustomCommands [self]
    (import org.allbinary.game.displayable.canvas.GameInputMappingCanvas [GameInputMappingCanvas])
    (import org.allbinary.game.displayable.canvas.GameInputMappingCanvas [GameInputMappingCanvas])
    (import org.allbinary.game.displayable.canvas.GameInputMappingCanvas [GameInputMappingCanvas])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.game.layer.SWTUtil [SWTUtil])
    (import org.allbinary.game.score.HighScoreCommands [HighScoreCommands])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (import org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory [InApplicationPurchaseFactory])
    (import org.allbinary.logic.system.security.licensing.LockableFeature [LockableFeature])
    (import org.allbinary.logic.system.security.licensing.LockableFeatureFactory [LockableFeatureFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv gameCommandsFactory (GameCommandsFactory.getInstance))
    (if (java_predicate J2MEUtil "isHTML")
      (do
        (setv commandArray [gameCommandsFactory.START_COMMAND (. (HighScoreCommands.getInstance) DISPLAY) GameInputMappingCanvas.DISPLAY gameCommandsFactory.DISPLAY_ABOUT])
        (return commandArray))
      (do
        (setv commandList (BasicArrayListD))
        (commandList.add gameCommandsFactory.START_COMMAND)
        (setv inApplicationPurchaseFactory (InApplicationPurchaseFactory.getInstance))
        (when (java_predicate inApplicationPurchaseFactory "isEnabled")
          (setv list_ (. (LockableFeatureFactory.getInstance) (getList)))
          (when (and (> (list_.size) 0) (not (inApplicationPurchaseFactory.isPurchased (list_.get 0))))
            (commandList.add gameCommandsFactory.BUY_COMMAND)))
        (commandList.add (. (HighScoreCommands.getInstance) DISPLAY))
        (try
          (setv isOverScan (java_predicate (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)) "isOverScan"))
          (cond
            SWTUtil.isSWT
              (commandList.add GameInputMappingCanvas.DISPLAY)
            (not isOverScan)
              (do
                (commandList.add gameCommandsFactory.DISPLAY_OPTIONS)
                (commandList.add gameCommandsFactory.DISPLAY_LOAD_FORM)
                (commandList.add GameInputMappingCanvas.DISPLAY)))
          (except [e Exception]
            None))
        (commandList.add gameCommandsFactory.DISPLAY_ABOUT)
        (setv commandArray (commandList.toArray))
        (return commandArray)))
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.Command [Command])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.canvas.CustomGameMenuUtil [CustomGameMenuUtil])
    (self.removeAllCommands)
    (setv commandArray (self.getCustomCommands))
    (setv size (len commandArray))
    (for [index (range 0 size)]
      (self.addCommand (get commandArray index)))
    (CustomGameMenuUtil.add self)
    (self.setCommandListener cmdListener)
    None)
  (defn initPostPaint [self]
    None)
  (defn mediaInit [self]
    (import org.allbinary.media.audio.AllBinaryMediaManager [AllBinaryMediaManager])
    (import org.allbinary.media.audio.EarlySoundsFactory [EarlySoundsFactory])
    (AllBinaryMediaManager.init (EarlySoundsFactory.getInstance))
    None)
  (defn itemStateChanged [self #^ Item item]
    (import javax.microedition.lcdui.Item [Item])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
    None)
  (defn initMenu [self]
    (import org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory [DemoLimitedCommandTextItemArrayFactory])
    (import org.allbinary.game.displayable.canvas.CommandFormInputProcessor [CommandFormInputProcessor])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.form.CommandCurrentSelectionFormFactory [CommandCurrentSelectionFormFactory])
    (import org.allbinary.graphics.form.FormType [FormType])
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.graphics.form.ScrollSelectionFormNoneFactory [ScrollSelectionFormNoneFactory])
    (import org.allbinary.graphics.form.item.CommandTextItemArrayFactory [CommandTextItemArrayFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (self.close)
    (setv commandTextItemArrayFactory (. (DemoLimitedCommandTextItemArrayFactory.getInstance) (getCommandTextItemArrayFactory)))
    (setv items (commandTextItemArrayFactory.getInstance (self.getCommandStack) self.basicColorFactory.BLACK self.basicColorFactory.WHITE))
    (setv formType (. (FormTypeFactory.getInstance) (getFormType)))
    (setv rectangle (self.formUtil.createFormRectangle))
    (PreLogUtil.put (str (. (StringMaker) (append self.commonLabels.START_LABEL) (append (str self.displayInfo)))) self "initMenu")
    (setv scrollSelectionForm (CommandCurrentSelectionFormFactory.getInstance (. (StringUtil.getInstance) EMPTY_STRING) items rectangle formType 15 True self.basicColorFactory.BLACK self.basicColorFactory.WHITE))
    (self.setMenuForm scrollSelectionForm)
    (setv formType2 (. (FormTypeFactory.getInstance) (getFormType)))
    (setv rectangle2 (self.formUtil.createFormRectangle))
    (scrollSelectionForm.init rectangle2 formType2)
    (when (is-not (self.getMenuForm) (ScrollSelectionFormNoneFactory.getInstance))
      (self.setMenuInputProcessor (CommandFormInputProcessor (BasicArrayListD) (- 1) self (self.getMenuForm))))
    (self.open)
    None)
  (defn open [self]
    (import org.allbinary.game.input.event.GameKeyEventHandler [GameKeyEventHandler])
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (. (BasicMotionGesturesHandler.getInstance) (addListenerInterface (self.getMenuInputProcessor)))
    (. (GameKeyEventHandler.getInstance) (addListener (self.getMenuInputProcessor)))
    None)
  (defn close [self]
    (import org.allbinary.game.input.event.GameKeyEventHandler [GameKeyEventHandler])
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (. (BasicMotionGesturesHandler.getInstance) (removeListener (self.getMenuInputProcessor)))
    (. (GameKeyEventHandler.getInstance) (removeListener (self.getMenuInputProcessor)))
    None)
  (defn getSourceId [self]
    (return DemoCanvas.id))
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
    (self.addGameKeyEvent keyCode False)
    None)
  (defn keyReleasedByDevice [self #^ int keyCode #^ int deviceId]
    (self.removeGameKeyEvent keyCode False)
    None)
  (defn keyRepeatedByDevice [self #^ int keyCode #^ int deviceId]
    (when self.isSingleKeyRepeatableProcessing
      (self.addGameKeyEvent keyCode True))
    None)
  (defn addGameKeyEvent [self #^ int keyCode #^ bool repeated]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.event.DownGameKeyEventHandler [DownGameKeyEventHandler])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv gameKey (self.inputToGameKeyMapping.getInstanceForCanvas self keyCode))
      (if (is-not gameKey self.NONE)
        (do
          (setv gameKeyEvent (self.gameKeyEventFactory.getInstanceForInput self gameKey))
          (. (DownGameKeyEventHandler.getInstance) (fireEvent gameKeyEvent)))
        (when (!= self.lastKeyNotMapped keyCode)
          (setv self.lastKeyNotMapped keyCode)
          (self.logUtil.putF (str (. (StringMaker) (append self.gameInputStrings.NO_KEY) (appendint keyCode))) self self.gameInputStrings.ADD_KEY_EVENT)))
      (except [e Exception]
        (self.logUtil.put "Key Event Error" self self.gameInputStrings.ADD_KEY_EVENT e)))
    None)
  (defn removeGameKeyEvent [self #^ int keyCode #^ bool repeated]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.game.input.event.UpGameKeyEventHandler [UpGameKeyEventHandler])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv gameKey (self.inputToGameKeyMapping.getInstanceForCanvas self keyCode))
      (if (is-not gameKey self.NONE)
        (do
          (setv gameKeyEvent (self.gameKeyEventFactory.getInstanceForInput self gameKey))
          (. (UpGameKeyEventHandler.getInstance) (fireEvent gameKeyEvent)))
        (self.logUtil.putF (str (. (StringMaker) (append self.gameInputStrings.NO_KEY) (appendint keyCode))) self self.gameInputStrings.REMOVE_KEY_EVENT))
      (except [e Exception]
        (self.logUtil.put "Key Event Error" self self.gameInputStrings.REMOVE_KEY_EVENT e)))
    None)
  (defn pause [self]
    (import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])
    (with [(java_monitor self.lockObject)]
      (self.close)
      (self.setPaused True)
      (setv self.gameRunnable (NullWaitGameRunnable.getInstance))
      (self.gameCanvas.pause))
    None)
  (defn unPause [self]
    (with [(java_monitor self.lockObject)]
      (self.open)
      (self.gameCanvas.unPause)
      (setv self.gameRunnable self.gameCanvas.gameRunnable)
      (self.setPaused False))
    None)
  (defn isPausable [self]
    (import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])
    (import org.allbinary.graphics.opengles.CurrentDisplayableFactory [CurrentDisplayableFactory])
    (if (is (. (CurrentDisplayableFactory.getInstance) (getUsedRunnable)) (NullWaitGameRunnable.getInstance))
      (return True)
      (return False))
    None)
  (defn isGameOver [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append self.commonStrings.NOT_IMPLEMENTED) (append " since not a game"))) self "isGameOver")
    (return False))
  (defn setLoadStateHashtable [self #^ (get ABHashtable #(object object)) hashtable]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF "Trying to continue a demo lol - only continue a game canvas not the demo" self "setLoadStateHashtable")
    None)
  (defn getLoadStateHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF "Trying to continue a demo lol - only continue a game canvas not the demo" self "getLoadStateHashtable")
    (return self.stdUtil.NULL_TABLE))
  (defn getCurrentStateHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF "Trying to save the AI lol" self "getCurrentStateHashtable")
    (return self.stdUtil.NULL_TABLE))
  (defn setHighScoreSubmitted [self #^ bool isNotUsed]
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.paintableInterface.paint graphics)
    (self.paintedSpecialAnimationInterface.paintXY graphics 0 0)
    (self.highScoresPaintable.paint graphics)
    (. (self.getBasicGameDemoPaintable) (paint graphics))
    (self.overlayPaintable.paint graphics)
    (self.fullscreenPaintable.paint graphics)
    (self.progressPaintable.paint graphics)
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.paintableInterface.paintThreed graphics)
    (self.paintedSpecialAnimationInterface.paintThreedXYZ graphics 0 0 0)
    None)
  (defn processGameOver [self]
    (with [(java_monitor self.lockObject)]
      (self.logUtil.putF "Not Implemented since not a game" self "setGameOver"))
    None)
  (defn demoStateChange [self]
    (import org.allbinary.game.score.HighScores [HighScores])
    (import org.allbinary.game.score.NullHighScoresSingletonFactory [NullHighScoresSingletonFactory])
    (setv newState (if (and (<= (setx _jw (+ self.state 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (cond
      (> newState 2)
        (setv newState 0)
      (= newState 2)
        (if (not (java_predicate self.highScoresHelper "isAnyHighScores"))
          (setv newState 0)
          (do
            (setv highScores (self.highScoresHelper.getNextHighScores))
            (if (is highScores (NullHighScoresSingletonFactory.getInstance))
              (setv newState 0)
              (. (self.getRealHighScoresPaintable) (setHighScores highScores))))))
    (self.setState newState)
    (self.updateDemoState)
    None)
  (defn updateDemoState [self]
    (import org.allbinary.animation.special.SpecialAnimation [SpecialAnimation])
    (import org.allbinary.game.GameAdState [GameAdState])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (PreLogUtil.put (str (. (SmallIntegerSingletonFactory.getInstance) (createInstance self.state))) self self.SET_STATE)
    (. (self.getBasicGameDemoPaintable) (setState self.state))
    (cond
      (= self.state 0)
        (do
          (setv self.highScoresPaintable (NullPaintable.getInstance))
          (setv self.paintedSpecialAnimationInterface (self.getSpecialAnimationInterface))
          (when (and (not (java_predicate self.demoGameRunnable "isRunning")) (java_predicate self.gameCanvas "isInitialized"))
            (. (self.getSpecialAnimationInterface) (reset))))
      (= self.state 1)
        (setv self.paintedSpecialAnimationInterface (SpecialAnimation.getInstance))
      (= self.state 2)
        (setv self.highScoresPaintable (self.getRealHighScoresPaintable)))
    (setv gameAdState (self.gameAdStateFactory.getCurrentInstance))
    (gameAdState.processPageAdState)
    None)
  (defn getNextRandom [self]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn createGameLayerManager [self #^ int randomValue]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn createRunnable [self #^ int randomLevel]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn create [self]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (PreLogUtil.put self.commonStrings.START self "create")
    (setv self.highScoresPaintable (NullPaintable.getInstance))
    (setv randomLevel (self.getNextRandom))
    (setv self.gameCanvas (self.createRunnable randomLevel))
    (setv self.basicColor (. (self.gameCanvas.getLayerManager) (getForegroundBasicColor)))
    (. (self.getRealHighScoresPaintable) (setBasicColorP self.basicColor))
    (self.gameCanvas.setGameCanvasStartListener self)
    (setv gameInfo (. (self.gameCanvas.getLayerManager) (getGameInfo)))
    (. (self.getHighScoresFactoryInterface) (fetchHighScores gameInfo self.highScoresHelper))
    None)
  (defn start [self]
    (import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv gameCanvas self.gameCanvas)
    (PreLogUtil.put (str (. (StringMaker) (append "Game Thread in DemoCanvas: ") (append (self.stringUtil.toString gameCanvas)))) self self.commonStrings.START)
    (setv self.canvasThread (self.threadFactoryUtil.getInstanceGameCanvasRunnable gameCanvas))
    (self.gameCanvas.setThread self.canvasThread)
    (self.threadFactoryUtil.start self.canvasThread)
    (when (= (self.getWait) (. (NullWaitGameRunnable.getInstance) WAIT))
      (self.setWait (self.getTempWait)))
    None)
  (defn preDemoProcess [self]
    (import org.allbinary.game.displayable.canvas.NullGameCanvas [NullGameCanvas])
    (import org.allbinary.media.audio.AllBinaryMediaManager [AllBinaryMediaManager])
    (import org.allbinary.media.audio.PrimaryPlayerQueueFactory [PrimaryPlayerQueueFactory])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (when (or (not (java_predicate self.gameCanvas "isInitialized")) (= (self.gameCanvas.getTitle) NullGameCanvas.NO_GAME))
      (when (AllBinaryMediaManager.update)
        (when (not (. (PrimaryPlayerQueueFactory.getInstance) (process)))
          (. (SecondaryPlayerQueueFactory.getInstance) (process)))))
    (self.overlayPaintable.update)
    None)
  (defn process [self]
    (import org.allbinary.game.displayable.canvas.NullGameCanvas [NullGameCanvas])
    (import org.allbinary.game.displayable.canvas.NullGameCanvas [NullGameCanvas])
    (import org.allbinary.animation.IndexedAnimationBehavior [IndexedAnimationBehavior])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.midlet.DemoGameMidlet [DemoGameMidlet])
    (java_super_call (super) "process")
    (. (self.getMenuInputProcessor) (processInputList))
    (self.preDemoProcess)
    (when (= self.state 0)
      (setv indexedAnimationBehavior (. (self.getSpecialAnimationInterface) (getAnimationBehavior)))
      (when (< indexedAnimationBehavior.loopIndex 1)
        (self.timeDelayHelper.setStartTimeTNT))
      (setv demoGameMidlet (self.getCustomCommandListener))
      (cond
        (and (is-not self.gameCanvas (NullGameCanvas.getInstance)) (java_predicate self.gameCanvas "isGameOver"))
          (do
            (self.stopGameDemo)
            (setv randomLevel (self.getNextRandom))
            (setv gameInfo (. (self.gameCanvas.getLayerManager) (getGameInfo)))
            (gameInfo.setCurrentLevel randomLevel)
            (self.gameCanvas.setGameOver False)
            (self.start))
        (and (is self.gameCanvas (NullGameCanvas.getInstance)) (java_predicate demoGameMidlet "isReady"))
          (when (not (java_predicate self.demoGameRunnable "isRunning"))
            (self.startDemoGame)
            (self.demoGameRunnable.setRunning True)
            (setv thread (self.threadFactoryUtil.getInstanceForRunnable self.demoGameRunnable))
            (self.demoGameRunnable.setThread thread)
            (self.threadFactoryUtil.start thread))))
    None)
  (defn startDemoGame [self]
    (import org.allbinary.game.displayable.canvas.DemoCanvasProgressUtil [DemoCanvasProgressUtil])
    (DemoCanvasProgressUtil.showProgress self)
    None)
  (defn stopGameDemo [self]
    (import org.allbinary.game.displayable.canvas.NullGameCanvas [NullGameCanvas])
    (import org.allbinary.thread.ThreadUtil [ThreadUtil])
    (when (is-not self.gameCanvas (NullGameCanvas.getInstance))
      (self.logUtil.putF "Set Running False" self "stopGameDemo")
      (self.gameCanvas.setRunning False))
    (. (ThreadUtil.getInstance) (join self.canvasThread))
    None)
  (defn showGamePaintable [self]
    (import org.allbinary.game.displayable.canvas.NullGameCanvas [NullGameCanvas])
    (import org.allbinary.game.displayable.canvas.NullGameCanvas [NullGameCanvas])
    (import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.game.layer.SWTUtil [SWTUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv METHOD_NAME "showGamePaintable")
    (PreLogUtil.put self.commonStrings.START self METHOD_NAME)
    (setv isDefault (java_predicate J2MEUtil "isHTML"))
    (if (and (is-not self.gameCanvas (NullGameCanvas.getInstance)) (or (java_predicate self.gameCanvas "isRunning") isDefault SWTUtil.isSWT) (not (= (self.gameCanvas.getType) NullGameCanvas.TYPE)))
      (do
        (setv self.gameRunnable self.gameCanvas.gameRunnable)
        (PreLogUtil.put "Showing Game" self METHOD_NAME)
        (self.setPaintableInterface self.gameCanvas))
      (do
        (setv self.gameRunnable (NullWaitGameRunnable.getInstance))
        (PreLogUtil.put "Not Showing Game" self METHOD_NAME)
        (self.setPaintableInterface (self.getDefaultPaintableInterface))))
    None)
  (defn isReadyForStateChange [self]
    (return (and (not (java_predicate self.demoGameRunnable "isRunning")) (java_predicate self.gameCanvas "isInitialized"))))
  (defn processGame [self]
    (self.gameRunnable.run)
    (when (and (not (java_predicate self.specialAnimationInterface "isComplete")) (java_predicate self "isReadyForStateChange"))
      (self.specialAnimationInterface.nextFrame))
    (if (and (java_predicate self.timeDelayHelper "isTimeTNT") (java_predicate self "isReadyForStateChange"))
      (self.demoStateChange)
      (self.process))
    None)
  (defn run [self]
    (import org.allbinary.game.displayable.canvas.NullGameCanvas [NullGameCanvas])
    (import org.allbinary.game.displayable.canvas.DemoGameRunnable [DemoGameRunnable])
    (import org.allbinary.game.displayable.canvas.DemoGameRunnable [DemoGameRunnable])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.opengles.CurrentDisplayableFactory [CurrentDisplayableFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLThreadUtil [OpenGLThreadUtil])
    (self.logUtil.putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
    (try
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (setv features (Features.getInstance))
      (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (progressCanvas.addNormalPortion 50 "Demo Thread")
      (self.setCurrentThread)
      (self.setRunning True)
      (if (features.isFeature (. (MainFeatureFactory.getInstance) LOAD_ONDEMAND))
        (progressCanvas.end)
        (progressCanvas.addNormalPortion 50 "Demo Thread Running"))
      (self.fullScreenUtil.initOnRun self (self.getCustomCommandListener))
      (self.initMenu)
      (self.initPostPaint)
      (self.updateDemoState)
      (when (features.isDefault openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
        (while (or (is self.gameCanvas (NullGameCanvas.getInstance)) (not (java_predicate self.gameCanvas "isInitialized")))
          (self.loopTimeHelper.setStartTimeTNT)
          (self.processGame)
          (self.processLoopSleep))
        (setv demoGameRunnable (DemoGameRunnable self))
        (setv currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
        (currentDisplayableFactory.setRunnable demoGameRunnable)
        (currentDisplayableFactory.setMyCanvas self)
        (. (OpenGLThreadUtil.getInstance) (onResume)))
      (if (or (features.isDefault openGLFeatureFactory.OPENGL_AS_GAME_THREAD) (java_predicate J2MEUtil "isHTML"))
        (do
          (setv demoGameRunnable (DemoGameRunnable self))
          (setv currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
          (currentDisplayableFactory.setRunnable demoGameRunnable)
          (currentDisplayableFactory.setMyCanvas self))
        (self.runCanvasLoop))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    (self.logUtil.putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
    None)
  (defn runCanvasLoop [self]
    (while (java_predicate self "isRunning")
      (self.run3))
    (self.end)
    None)
  (defn run3 [self]
    (self.loopTimeHelper.setStartTimeTNT)
    (self.processGame)
    (self.processLoopSleep)
    None)
  (defn setRunning [self #^ bool running]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.layer.SWTUtil [SWTUtil])
    (import org.allbinary.graphics.opengles.CurrentDisplayableFactory [CurrentDisplayableFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (when running
      (with [(java_monitor self)]
        (setv self.demoEnded False)))
    (java_super_call (super) "setRunning" running)
    (try
      (setv features (Features.getInstance))
      (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (if running
        None
        (when (or (or (features.isDefault openGLFeatureFactory.OPENGL) (java_predicate J2MEUtil "isHTML")) SWTUtil.isSWT)
          (setv currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
          (currentDisplayableFactory.clearRunnable)
          (self.end)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.SET_RUNNING e)))
    None)
  (defn end [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler [DisplayChangeEventHandler])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (with [(java_monitor self)]
      (when self.demoEnded
        (return))
      (setv self.demoEnded True))
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (setv features (Features.getInstance))
    (self.baseGameStatistics.add (str (. (StringMaker) (append DemoCanvas.BOT_GAME_STATS) (append (str self.baseGameStatistics)) (append (. (CommonSeps.getInstance) NEW_LINE)))))
    (self.baseGameStatistics.init)
    (when (features.isFeature (. (MainFeatureFactory.getInstance) LOAD_ONDEMAND))
      (progressCanvas.start))
    (self.logUtil.putF "Demo End" self self.commonStrings.RUN)
    (self.close)
    (. (DisplayChangeEventHandler.getInstance) (removeListener self))
    (self.stopGameDemo)
    None)
  (defn setGameState [self #^ GameState gameState]
    (import org.allbinary.game.state.GameState [GameState])
    None)
  (defn getGameState [self]
    (import org.allbinary.game.state.GameState [GameState])
    (return self.gameStateFactory.PLAYING_GAME_STATE))
  (defn getGameCanvasRunnableInterface [self]
    (return self.gameCanvas))
  (defn isDemoLoading [self]
    (import org.allbinary.game.displayable.canvas.NullGameCanvas [NullGameCanvas])
    (setv gameCanvas self.gameCanvas)
    (cond
      (is gameCanvas (NullGameCanvas.getInstance))
        (return True)
      (java_predicate gameCanvas "isInitialized")
        (return False))
    (return True))
  (defn getState [self]
    (return self.state))
  (defn setState [self #^ int state]
    (setv self.state state)
    None)
  (defn isHighScoreSubmitted [self]
    (self.logUtil.putF "Wow the AI got a high score!" self "isHighScoreSubmitted")
    (return False))
  (defn getRealHighScoresPaintable [self]
    (import org.allbinary.game.score.HighScoresPaintable [HighScoresPaintable])
    (return self.realHighScoresPaintable))
  (defn setSpecialAnimationInterface [self #^ SpecialAnimation specialAnimationInterface]
    (import org.allbinary.animation.special.SpecialAnimation [SpecialAnimation])
    (specialAnimationInterface.setFrame 0)
    (setv self.specialAnimationInterface specialAnimationInterface)
    None)
  (defn getSpecialAnimationInterface [self]
    (import org.allbinary.animation.special.SpecialAnimation [SpecialAnimation])
    (return self.specialAnimationInterface))
  (defn setPaintableInterface [self #^ PaintableInterface paintableInterface]
    (import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
    (setv self.paintableInterface paintableInterface)
    None)
  (defn getPaintableInterface [self]
    (import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
    (return self.paintableInterface))
  (defn setDefaultPaintableInterface [self #^ Paintable defaultPaintableInterface]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.defaultPaintableInterface defaultPaintableInterface)
    None)
  (defn getDefaultPaintableInterface [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.defaultPaintableInterface))
  (defn getHighScoresFactoryInterface [self]
    (import org.allbinary.game.score.HighScoresFactoryInterface [HighScoresFactoryInterface])
    (return self.highScoresFactoryInterface))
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
  (defn isInitialized [self]
    (return self.initialized))
  (defn getOverlayPaintable [self]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (return self.overlayPaintable))
  (defn setBasicGameDemoPaintable [self #^ StatePaintable basicGameDemoPaintable]
    (import org.allbinary.graphics.paint.StatePaintable [StatePaintable])
    (setv self.basicGameDemoPaintable basicGameDemoPaintable)
    None)
  (defn getBasicGameDemoPaintable [self]
    (import org.allbinary.graphics.paint.StatePaintable [StatePaintable])
    (return self.basicGameDemoPaintable))
  (defn setTempWait [self #^ int tempWait]
    (setv self.tempWait tempWait)
    None)
  (defn getTempWait [self]
    (return self.tempWait))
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
  (defn getGameInitializationInterfaceFactoryInterface [self]
    (import org.allbinary.game.init.BasicBuildGameInitializerFactory [BasicBuildGameInitializerFactory])
    (return self.gameInitializationInterfaceFactoryInterface))
  (defn getType [self]
    (return DemoCanvas.TYPE))
  (defn getTitle [self]
    (return (java_super_call (super) "getTitle")))
  (defn isPaused [self]
    (return (java_super_call (super) "isPaused"))))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Item import Item
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.IndexedAnimationBehavior import IndexedAnimationBehavior
; from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
; from org.allbinary.business.advertisement.GameAdStateFactory import GameAdStateFactory
; from org.allbinary.canvas.BaseGameStatistics import BaseGameStatistics
; from org.allbinary.canvas.CustomGameMenuUtil import CustomGameMenuUtil
; from org.allbinary.canvas.FullScreenUtil import FullScreenUtil
; from org.allbinary.canvas.GameStatisticsFactory import GameStatisticsFactory
; from org.allbinary.game.GameAdState import GameAdState
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.game.init.BasicBuildGameInitializerFactory import BasicBuildGameInitializerFactory
; from org.allbinary.game.init.GameInitializationUtil import GameInitializationUtil
; from org.allbinary.game.input.GameInputStrings import GameInputStrings
; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.PlatformInputMappingFactory import PlatformInputMappingFactory
; from org.allbinary.game.input.event.DownGameKeyEventHandler import DownGameKeyEventHandler
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.input.event.GameKeyEventHandler import GameKeyEventHandler
; from org.allbinary.game.input.event.UpGameKeyEventHandler import UpGameKeyEventHandler
; from org.allbinary.game.input.mapping.InputToGameKeyMapping import InputToGameKeyMapping
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.SWTUtil import SWTUtil
; from org.allbinary.game.midlet.DemoGameMidlet import DemoGameMidlet
; from org.allbinary.game.score.HighScoreCommands import HighScoreCommands
; from org.allbinary.game.score.HighScores import HighScores
; from org.allbinary.game.score.HighScoresFactoryInterface import HighScoresFactoryInterface
; from org.allbinary.game.score.HighScoresHelper import HighScoresHelper
; from org.allbinary.game.score.HighScoresHelperBase import HighScoresHelperBase
; from org.allbinary.game.score.HighScoresPaintable import HighScoresPaintable
; from org.allbinary.game.score.NullHighScoresSingletonFactory import NullHighScoresSingletonFactory
; from org.allbinary.game.state.GameState import GameState
; from org.allbinary.game.state.GameStateFactory import GameStateFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.ResizableListenerHandler import ResizableListenerHandler
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
; from org.allbinary.graphics.displayable.event.DisplayChangeEventHandler import DisplayChangeEventHandler
; from org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory import FullScreenPaintableFactory
; from org.allbinary.graphics.form.CommandCurrentSelectionFormFactory import CommandCurrentSelectionFormFactory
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
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.graphics.paint.PaintableInterface import PaintableInterface
; from org.allbinary.graphics.paint.StatePaintable import StatePaintable
; from org.allbinary.graphics.paint.StatePaintableFactory import StatePaintableFactory
; from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory import InApplicationPurchaseFactory
; from org.allbinary.logic.system.security.licensing.LockableFeature import LockableFeature
; from org.allbinary.logic.system.security.licensing.LockableFeatureFactory import LockableFeatureFactory
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.media.audio.AllBinaryMediaManager import AllBinaryMediaManager
; from org.allbinary.media.audio.EarlySoundsFactory import EarlySoundsFactory
; from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
; from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.thread.NullThread import NullThread
; from org.allbinary.thread.ThreadFactoryUtil import ThreadFactoryUtil
; from org.allbinary.thread.ThreadUtil import ThreadUtil
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(import org.allbinary.game.displayable.canvas.FormUtil [FormUtil])
(import org.allbinary.game.displayable.canvas.NullGameCanvas [NullGameCanvas])
(import org.allbinary.game.displayable.canvas.NoMenuInputProcessor [NoMenuInputProcessor])
(import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])

