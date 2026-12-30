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
; package org.allbinary.game.midlet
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
(import javax.microedition.lcdui.CommandListener [CommandListener])
(import org.allbinary.midlet.ProgressMidlet [ProgressMidlet])
(defclass [java_inherited_overloads] GameMidlet [#* (java_bases ProgressMidlet CommandListener)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "enumerationUtil" None))
    (. (vars self) (setdefault "basicColorFactory" None))
    (. (vars self) (setdefault "features" None))
    (. (vars self) (setdefault "midletStrings" None))
    (. (vars self) (setdefault "myCommandsFactory" None))
    (. (vars self) (setdefault "gameStrings" None))
    (. (vars self) (setdefault "gameAdStateFactory" None))
    (. (vars self) (setdefault "gameStateFactory" None))
    (. (vars self) (setdefault "tsUtil" None))
    (. (vars self) (setdefault "DISPLAYABLE" None))
    (. (vars self) (setdefault "COMMAND_NAME" None))
    (. (vars self) (setdefault "NO_COMMAND" None))
    (. (vars self) (setdefault "NO_DISPLAYABLE" None))
    (. (vars self) (setdefault "COMMAND_ACTION" None))
    (. (vars self) (setdefault "PAUSE_APP_BACKGROUND" None))
    (. (vars self) (setdefault "UN_PAUSE_APP_BACKGROUND" None))
    (. (vars self) (setdefault "aboutCommandProcessor" None))
    (. (vars self) (setdefault "webCommandProcessor" None))
    (. (vars self) (setdefault "gameMidletStateFactory" None))
    (. (vars self) (setdefault "gameStartTimeHelper" None))
    (. (vars self) (setdefault "fullScreenUtil" None))
    (. (vars self) (setdefault "debugInterface" None))
    (. (vars self) (setdefault "allbinaryGameCanvasRunnableInterface" None))
    (. (vars self) (setdefault "thread" None))
    (. (vars self) (setdefault "loadGameForm" None))
    (. (vars self) (setdefault "isFullScreen" False))
    (. (vars self) (setdefault "resized" False))
    (. (vars self) (setdefault "startedBefore" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.business.advertisement.GameAdStateFactory [GameAdStateFactory])
    (import org.allbinary.canvas.FullScreenUtil [FullScreenUtil])
    (import org.allbinary.game.GameStrings [GameStrings])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable [NullGameCanvasRunnable])
    (import org.allbinary.game.state.GameStateFactory [GameStateFactory])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.displayable.command.MyCommandsFactory [MyCommandsFactory])
    (import org.allbinary.graphics.displayable.screen.AboutCommandProcessor [AboutCommandProcessor])
    (import org.allbinary.graphics.displayable.screen.WebCommandProcessor [WebCommandProcessor])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.midlet.MidletStrings [MidletStrings])
    (import org.allbinary.thread.NullThread [NullThread])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.allbinary.util.EnumerationUtil [EnumerationUtil])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.enumerationUtil (EnumerationUtil.getInstance))
    (setv self.basicColorFactory (BasicColorFactory.getInstance))
    (setv self.features (Features.getInstance))
    (setv self.midletStrings (MidletStrings.getInstance))
    (setv self.myCommandsFactory (MyCommandsFactory.getInstance))
    (setv self.gameStrings (GameStrings.getInstance))
    (setv self.gameAdStateFactory (GameAdStateFactory.getInstance))
    (setv self.gameStateFactory (GameStateFactory.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
    (setv self.DISPLAYABLE " Displayable: ")
    (setv self.COMMAND_NAME "command Name/Label: ")
    (setv self.NO_COMMAND "No Command")
    (setv self.NO_DISPLAYABLE "No Displayable")
    (setv self.COMMAND_ACTION (str (. (StringMaker) (append "GameMidlet::") (append self.midletStrings.COMMAND_ACTION))))
    (setv self.PAUSE_APP_BACKGROUND "pauseAppBackground")
    (setv self.UN_PAUSE_APP_BACKGROUND "unPauseAppBackground")
    (setv self.aboutCommandProcessor (AboutCommandProcessor.getInstance))
    (setv self.webCommandProcessor (WebCommandProcessor.getInstance))
    (setv self.gameMidletStateFactory (GameMidletStateFactory.getInstance))
    (setv self.gameStartTimeHelper (TimeDelayHelper 240))
    (setv self.fullScreenUtil (FullScreenUtil.getInstance))
    (when (not-in "debugInterface" (vars self))
      (setv self.debugInterface None))
    (setv self.allbinaryGameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
    (setv self.thread NullThread.NULL_THREAD)
    (when (not-in "loadGameForm" (vars self))
      (setv self.loadGameForm None))
    (when (not-in "isFullScreen" (vars self))
      (setv self.isFullScreen False))
    (when (not-in "resized" (vars self))
      (setv self.resized False))
    (setv self.startedBefore False)
    None)
  (defn __init__ [self #^ ClientInformationFactory clientInformationFactory]
    (__class__._java_defaults self)
    (import org.allbinary.debug.DebugFactory [DebugFactory])
    (import org.allbinary.game.configuration.event.ChangedGameFeatureListener [ChangedGameFeatureListener])
    (import org.allbinary.game.configuration.event.GameFeatureEventHandler [GameFeatureEventHandler])
    (import org.allbinary.game.configuration.persistance.GamePersistanceSingleton [GamePersistanceSingleton])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.system.security.licensing.ClientInformationFactory [ClientInformationFactory])
    (. (super) (__init__ clientInformationFactory))
    (__class__._init_fields self)
    (. (SmallIntegerSingletonFactory.getInstance) (initWithRange 0x291 6))
    (setv self.loadGameForm (CommandForm.getNullCommandForm))
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (progressCanvas.init self)
    (. (GameFeatureEventHandler.getInstance) (addListenerInterface (ChangedGameFeatureListener.getInstance)))
    (. (GamePersistanceSingleton.getInstance) (clear))
    (setv self.debugInterface (DebugFactory.getInstance))
    (self.init)
    None)
  (defn init [self]
    None)
  (defn setDemo [self]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn createGame [self]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn mediaShutdown [self]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn stopAll [self]
    None)
  (defn pauseApp [self]
    (import org.allbinary.game.GameAdState [GameAdState])
    (self.pauseAppBackground True)
    (setv gameAdState (self.gameAdStateFactory.getCurrentInstance))
    (. (gameAdState.getAdvertisements) (stopAll))
    None)
  (defn pauseAppBackground [self #^ bool background]
    (import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable [NullGameCanvasRunnable])
    (import org.allbinary.input.AllBinarySensorManager [AllBinarySensorManager])
    (self.logUtil.putF self.commonStrings.START self self.PAUSE_APP_BACKGROUND)
    (if (is-not self.allbinaryGameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
      (self.allbinaryGameCanvasRunnableInterface.pause)
      (self.logUtil.putF "<<<<<< Null" self self.PAUSE_APP_BACKGROUND))
    (. (AllBinarySensorManager.getInstance) (shutdown))
    None)
  (defn unPauseApp [self]
    (import org.allbinary.game.GameAdState [GameAdState])
    (self.unPauseAppBackground True)
    (setv gameAdState (self.gameAdStateFactory.getCurrentInstance))
    (. (gameAdState.getAdvertisements) (startAll))
    None)
  (defn unPauseAppBackground [self #^ bool background]
    (import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
    (import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable [NullGameCanvasRunnable])
    (import org.allbinary.input.AllBinarySensorManager [AllBinarySensorManager])
    (self.logUtil.putF self.commonStrings.START self self.UN_PAUSE_APP_BACKGROUND)
    (. (AllBinarySensorManager.getInstance) (init))
    (setv gameCanvasRunnableInterface self.allbinaryGameCanvasRunnableInterface)
    (if (is-not gameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
      (gameCanvasRunnableInterface.unPause)
      (self.logUtil.putF "<<<<<< Null" self self.UN_PAUSE_APP_BACKGROUND))
    None)
  (defn destroyAppInRunnable [self #^ bool unconditional #^ bool isProgress]
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (when isProgress
      (progressCanvas.start)
      (self.commandAction self.myCommandsFactory.SET_DISPLAYABLE progressCanvas))
    (self.destroyApp unconditional)
    (when isProgress
      (progressCanvas.end))
    None)
  (defn destroyApp [self #^ bool unconditional]
    (import org.allbinary.canvas.GameStatisticsFactory [GameStatisticsFactory])
    (import org.allbinary.game.GameAdState [GameAdState])
    (import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable [NullGameCanvasRunnable])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv METHOD_NAME "GameMidlet::destroyApp")
    (try
      (PreLogUtil.put (str (GameStatisticsFactory.getInstance)) self METHOD_NAME)
      (setv gameAdState (self.gameAdStateFactory.getCurrentInstance))
      (. (gameAdState.getAdvertisements) (stopAll))
      (if (not (java_predicate self "isDestroyed"))
        (do
          (self.stopGameCanvasRunnableInterface)
          (self.setGameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
          (self.mediaShutdown))
        (self.logUtil.putF "Midlet Managment Error: Midlet Should Only Be Destroyed Once" self METHOD_NAME))
      (java_super_call (super) "destroyApp" True)
      (PreLogUtil.put self.commonStrings.END self METHOD_NAME)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self METHOD_NAME e)))
    (self.logUtil.putF self.commonStrings.END self METHOD_NAME)
    None)
  (defn startApp [self]
    (import javax.microedition.midlet.MIDletStateChangeException [MIDletStateChangeException])
    (import org.allbinary.game.GameAdState [GameAdState])
    (import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable [NullGameCanvasRunnable])
    (try
      (setv gameAdState (self.gameAdStateFactory.getCurrentInstance))
      (. (gameAdState.getAdvertisements) (startAll))
      (setv START_APP "startApp")
      (self.logUtil.putF self.commonStrings.START self START_APP)
      (setv gameCanvasRunnableInterface self.allbinaryGameCanvasRunnableInterface)
      (if (is gameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
        (do
          (self.gameMidletStateFactory.setCurrentGameState self.gameStateFactory.NO_GAME_STATE)
          (self.setDemo))
        (do
          (self.logUtil.putF "GameCanvasRunnableInterface is available" self START_APP)
          (if (is gameCanvasRunnableInterface (self.getCurrentDisplayable))
            (self.unPauseAppBackground False)
            (self.logUtil.putF "GameCanvasRunnableInterface is not current displayable" self START_APP))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "startApp" e)
        (self.destroyApp False)
        (self.notifyDestroyed)))
    None)
  (defn commandAction [self #^ Command command #^ Displayable displayable]
    (import org.allbinary.game.midlet.GameMidletEventHandler [GameMidletEventHandler])
    (import org.allbinary.game.midlet.GameMidletEventHandler [GameMidletEventHandler])
    (import org.allbinary.game.midlet.DemoGameMidletEvent [DemoGameMidletEvent])
    (import org.allbinary.game.midlet.DemoGameMidletStateFactory [DemoGameMidletStateFactory])
    (import javax.microedition.lcdui.Command [Command])
    (import javax.microedition.lcdui.Displayable [Displayable])
    (import javax.microedition.lcdui.NullCanvas [NullCanvas])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.game.configuration.GameOptionsForm [GameOptionsForm])
    (import org.allbinary.game.configuration.InGameFeatures [InGameFeatures])
    (import org.allbinary.game.configuration.InGameOptionsForm [InGameOptionsForm])
    (import org.allbinary.game.configuration.InGameOptionsFormFactory [InGameOptionsFormFactory])
    (import org.allbinary.game.configuration.LoadGameForm [LoadGameForm])
    (import org.allbinary.game.configuration.feature.GameFeatureFormUtil [GameFeatureFormUtil])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.game.configuration.persistance.GamePersistanceSingleton [GamePersistanceSingleton])
    (import org.allbinary.game.configuration.persistance.KeyValuePersistance [KeyValuePersistance])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
    (import org.allbinary.game.displayable.canvas.GameInputMappingCanvas [GameInputMappingCanvas])
    (import org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas [GameInputMappingInstructionsCanvas])
    (import org.allbinary.game.displayable.canvas.MenuListener [MenuListener])
    (import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable [NullGameCanvasRunnable])
    (import org.allbinary.game.input.TextNotificationUtil [TextNotificationUtil])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.score.HighScoreCommands [HighScoreCommands])
    (import org.allbinary.game.score.HighScoreCommandsFactory [HighScoreCommandsFactory])
    (import org.allbinary.game.score.displayable.HighScoreTextBox [HighScoreTextBox])
    (import org.allbinary.game.score.displayable.HighScoreUtil [HighScoreUtil])
    (import org.allbinary.game.score.displayable.HighScoresCanvas [HighScoresCanvas])
    (import org.allbinary.graphics.ResizableListenerHandler [ResizableListenerHandler])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (import org.allbinary.input.event.VirtualKeyboardEventHandler [VirtualKeyboardEventHandler])
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory [InApplicationPurchaseFactory])
    (import org.allbinary.logic.system.security.licensing.LockableFeature [LockableFeature])
    (import org.allbinary.logic.system.security.licensing.LockableFeatureFactory [LockableFeatureFactory])
    (import org.allbinary.media.audio.AllBinaryMediaManager [AllBinaryMediaManager])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor self.lockObject)]
      (try
        (setv displayableAsString self.NO_DISPLAYABLE)
        (when (is-not displayable None)
          (setv displayableAsString (str displayable)))
        (setv label self.NO_COMMAND)
        (when (is-not command None)
          (setv label (command.getLabel)))
        (PreLogUtil.put (str (. (StringMaker) (append self.COMMAND_NAME) (append label) (append self.DISPLAYABLE) (append displayableAsString))) self self.COMMAND_ACTION)
        (setv gameCommandsFactory (GameCommandsFactory.getInstance))
        (setv allbinaryGameCanvasRunnableInterface self.allbinaryGameCanvasRunnableInterface)
        (setv gameCanvasRunnableInterface allbinaryGameCanvasRunnableInterface)
        (cond
          (is command gameCommandsFactory.SHOW_GAME_CANVAS)
            (do
              (when (and (is-not (. (self.getDisplay) (getCurrent)) gameCanvasRunnableInterface) (!= (allbinaryGameCanvasRunnableInterface.getType) (NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE.getType)))
                (self.setDisplay gameCanvasRunnableInterface))
              (self.unPauseAppBackground False))
          (is command gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
            (do
              (setv menuListener displayable)
              (menuListener.close)
              (self.setDisplay gameCanvasRunnableInterface)
              (self.unPauseAppBackground False))
          (is command gameCommandsFactory.EXIT_COMMAND)
            (do
              (when (= (. (GameMidletEventHandler.getInstance) (getEventListenerInterfaceListP) (size)) 0)
                (self.exitProgress True))
              (. (GameMidletEventHandler.getInstance) (fireEvent (DemoGameMidletEvent self (. (DemoGameMidletStateFactory.getInstance) NONE)))))
          (is command gameCommandsFactory.EXIT_WITHOUT_PROGRESS_COMMAND)
            (self.exitProgress False)
          (or (is command gameCommandsFactory.START_COMMAND) (is command gameCommandsFactory.RESTART_COMMAND) (is command gameCommandsFactory.CONTINUE_COMMAND))
            (if (or (is-not (self.gameMidletStateFactory.getCurrentGameState) self.gameStateFactory.PLAYING_GAME_STATE) (is command gameCommandsFactory.RESTART_COMMAND))
              (if (java_predicate self.gameStartTimeHelper "isTimeTNT")
                (if (and (is command gameCommandsFactory.START_COMMAND) (java_predicate self "isDemoLoading"))
                  (self.logUtil.putF "Trying to Start Game Before Loading Complete" self self.midletStrings.COMMAND_ACTION)
                  (do
                    (setv self.startedBefore True)
                    (self.createGame)
                    (self.gameMidletStateFactory.setCurrentGameState self.gameStateFactory.PLAYING_GAME_STATE)))
                (self.logUtil.putF "Starting Game Too Often" self self.midletStrings.COMMAND_ACTION))
              (self.logUtil.putF "Already in playing state" self self.COMMAND_ACTION))
          (is command gameCommandsFactory.BUY_COMMAND)
            (do
              (setv inApplicationPurchaseFactory (InApplicationPurchaseFactory.getInstance))
              (setv list_ (. (LockableFeatureFactory.getInstance) (getList)))
              (setv lockableFeature (list_.get 0))
              (if (and (> (list_.size) 0) (not (inApplicationPurchaseFactory.isPurchased lockableFeature)))
                (inApplicationPurchaseFactory.purchase lockableFeature)
                (. (TextNotificationUtil.getInstance) (fireSuccess "Already Purchased"))))
          (is command gameCommandsFactory.QUIT_COMMAND)
            (when (java_predicate self.gameStartTimeHelper "isTimeTNT")
              (when (isinstance displayable HighScoreTextBox)
                (setv menuListener displayable)
                (menuListener.close))
              (self.stopGameCanvasRunnableInterface)
              (self.gameMidletStateFactory.setCurrentGameState self.gameStateFactory.NO_GAME_STATE)
              (self.setDemo))
          (is command self.myCommandsFactory.RESUME_COMMAND)
            (self.unPauseAppBackground False)
          (is command self.myCommandsFactory.PAUSE_COMMAND)
            (self.pauseAppBackground False)
          (is command self.myCommandsFactory.SET_DISPLAYABLE)
            (do
              (self.pauseAppBackground False)
              (self.setDisplay displayable))
          (is command gameCommandsFactory.SET_MENU_DISPLAYABLE)
            (do
              (self.pauseAppBackground False)
              (setv menuListener displayable)
              (menuListener.open)
              (self.setDisplay displayable))
          (is command gameCommandsFactory.START_TRACE)
            (do
              (self.debugInterface.start)
              (setv gameCanvas allbinaryGameCanvasRunnableInterface)
              (gameCanvas.addCommand gameCommandsFactory.STOP_TRACE)
              (gameCanvas.removeCommand gameCommandsFactory.START_TRACE))
          (is command gameCommandsFactory.STOP_TRACE)
            (do
              (self.pauseAppBackground False)
              (self.debugInterface.stop)
              (self.unPauseAppBackground False)
              (setv gameCanvas allbinaryGameCanvasRunnableInterface)
              (gameCanvas.addCommand gameCommandsFactory.START_TRACE)
              (gameCanvas.removeCommand gameCommandsFactory.STOP_TRACE))
          (is command gameCommandsFactory.DEFAULT_OPTIONS)
            (do
              (setv tempDisplayable displayable)
              (when (isinstance tempDisplayable GameOptionsForm)
                (. (GameFeatureFormUtil.getInstance) (setDefault tempDisplayable))))
          (is command GameInputMappingInstructionsCanvas.DISPLAY)
            (do
              (setv tempDisplayable displayable)
              (when (isinstance tempDisplayable GameInputMappingCanvas)
                (setv gameInputMappingCanvas tempDisplayable)
                (gameInputMappingCanvas.update))
              (self.commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE (self.getInputMappingInstructionsCanvas)))
          (. (HighScoreCommandsFactory.getInstance) (isHighScoreCommand command))
            (do
              (setv tempDisplayable displayable)
              (when (isinstance tempDisplayable HighScoresCanvas)
                (setv highScoresCanvas tempDisplayable)
                (highScoresCanvas.updateCommand command)))
          (is command (. (HighScoreCommands.getInstance) DISPLAY))
            (self.commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE (self.createHighScoresCanvas))
          (is command GameInputMappingInstructionsCanvas.CLOSE)
            (do
              (setv menuListener displayable)
              (menuListener.close)
              (self.commandAction GameInputMappingCanvas.DISPLAY NullCanvas.NULL_CANVAS))
          (is command GameInputMappingCanvas.DISPLAY)
            (do
              (when (java_predicate J2MEUtil "isHTML")
                (self.pauseAppBackground False))
              (self.commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE (self.getInputMappingCanvas)))
          (is command GameInputMappingCanvas.DEFAULT)
            (do
              (setv tempDisplayable displayable)
              (when (isinstance tempDisplayable GameInputMappingCanvas)
                (setv gameInputMappingCanvas tempDisplayable)
                (gameInputMappingCanvas.setDefault)))
          (is command InGameOptionsForm.DISPLAY)
            (do
              (self.pauseAppBackground False)
              (setv progressCanvas (ProgressCanvasFactory.getInstance))
              (progressCanvas.addNormalPortion 50 "In Game Options")
              (setv layerManager (self.createGameLayerManager))
              (setv inGameOptionsFormFactory (InGameOptionsFormFactory.getInstance))
              (inGameOptionsFormFactory.init self (InGameFeatures) "Options In Game" (layerManager.getBackgroundBasicColor) (layerManager.getForegroundBasicColor))
              (setv inGameOptionsForm (inGameOptionsFormFactory.get))
              (inGameOptionsForm.setItemStateListener allbinaryGameCanvasRunnableInterface)
              (self.commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE inGameOptionsForm))
          (is command InGameOptionsForm.DEFAULT)
            (do
              (setv inGameOptionsForm (. (InGameOptionsFormFactory.getInstance) (get)))
              (. (GameFeatureFormUtil.getInstance) (setDefault inGameOptionsForm)))
          (is command gameCommandsFactory.DISPLAY_OPTIONS)
            (do
              (AllBinaryMediaManager.setMuted True)
              (self.stopAll)
              (setv mainFeatureFactory (MainFeatureFactory.getInstance))
              (setv self.isFullScreen (self.features.isFeature mainFeatureFactory.FULL_SCREEN))
              (. (ResizableListenerHandler.getInstance) (fireEvent True))
              (self.setResized False)
              (self.commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE (self.getGameOptionsForm)))
          (is command gameCommandsFactory.CLOSE_OPTIONS)
            (do
              (. (ResizableListenerHandler.getInstance) (fireEvent False))
              (self.commandAction gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS displayable)
              (setv stringBuffer (StringMaker))
              (stringBuffer.append "Close isFullScreen/change: ")
              (stringBuffer.appendboolean self.isFullScreen)
              (stringBuffer.appendboolean (self.fullScreenUtil.isScreenChange self.isFullScreen))
              (stringBuffer.append " isResized: ")
              (stringBuffer.appendboolean (java_predicate self "isResized"))
              (PreLogUtil.put (str stringBuffer) self self.COMMAND_ACTION)
              (when (or (java_predicate self "isResized") (self.fullScreenUtil.isScreenChange self.isFullScreen))
                (self.updateFullScreen))
              (AllBinaryMediaManager.setMuted False))
          (is command gameCommandsFactory.DISPLAY_LOAD_FORM)
            (do
              (self.pauseAppBackground False)
              (setv keyValuePersistance (GamePersistanceSingleton.getInstance))
              (keyValuePersistance.clear)
              (keyValuePersistance.loadAll self.abeClientInformation)
              (if (is (self.getLoadGameForm) (CommandForm.getNullCommandForm))
                (do
                  (setv layerManager (self.createGameLayerManager))
                  (self.setLoadGameForm (LoadGameForm self "Load Game" (layerManager.getBackgroundBasicColor) (layerManager.getForegroundBasicColor))))
                (. (self.getLoadGameForm) (update)))
              (self.commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE (self.getLoadGameForm)))
          (is command gameCommandsFactory.LOAD_FILE)
            (do
              (setv loadGameForm (self.getLoadGameForm))
              (setv index (loadGameForm.getSelectedId))
              (when (!= index (- 1))
                (setv keyValuePersistance (GamePersistanceSingleton.getInstance))
                (self.setStartStateHashtable (keyValuePersistance.get index))
                (setv menuListener (self.getLoadGameForm))
                (menuListener.close)
                (PreLogUtil.put (str (BasicMotionGesturesHandler.getInstance)) self self.COMMAND_ACTION)
                (self.commandAction gameCommandsFactory.START_COMMAND NullCanvas.NULL_CANVAS)
                (PreLogUtil.put (str (BasicMotionGesturesHandler.getInstance)) self self.COMMAND_ACTION)))
          (is command gameCommandsFactory.DELETE_FILE)
            (do
              (setv loadGameForm (self.getLoadGameForm))
              (setv index (loadGameForm.getSelectedText))
              (when (!= index (- 1))
                (setv keyValuePersistance (GamePersistanceSingleton.getInstance))
                (keyValuePersistance.delete self.abeClientInformation index)
                (keyValuePersistance.clear)
                (keyValuePersistance.loadAllSize self.abeClientInformation 1)
                (. (self.getLoadGameForm) (update))))
          (is command gameCommandsFactory.SAVE)
            (do
              (setv keyValuePersistance (GamePersistanceSingleton.getInstance))
              (self.pauseAppBackground False)
              (keyValuePersistance.save self.abeClientInformation (self.getCurrentStateHashtable))
              (self.unPauseAppBackground False))
          (is command HighScoreUtil.SUBMIT_TEXTBOX_COMMAND)
            (do
              (self.logUtil.putF "Submitted Score" self self.COMMAND_ACTION)
              (when (isinstance displayable HighScoreTextBox)
                (setv highScoreTextBox displayable)
                (setv highScoreTextBox.submitted True))
              (allbinaryGameCanvasRunnableInterface.setHighScoreSubmitted True)
              (self.commandAction gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS displayable))
          (is command gameCommandsFactory.DISPLAY_ABOUT)
            (self.aboutCommandProcessor.process self gameCommandsFactory.SET_MENU_DISPLAYABLE (self.getAboutCanvas))
          (is command gameCommandsFactory.OPEN_WEB_URL)
            (self.webCommandProcessor.process self gameCommandsFactory.OPEN_WEB_URL NullCanvas.NULL_CANVAS)
          (is command gameCommandsFactory.TOGGLE_KEYBOARD)
            (do
              (setv virtualKeyboardEventHandler (VirtualKeyboardEventHandler.getInstance))
              (virtualKeyboardEventHandler.fireEvent virtualKeyboardEventHandler.SHOW_EVENT))
          (= (- (> (command.getLabel) (gameCommandsFactory.TOGGLE_FULLSCREEN.getLabel)) (< (command.getLabel) (gameCommandsFactory.TOGGLE_FULLSCREEN.getLabel))) 0)
            (do
              (setv mainFeatureFactory (MainFeatureFactory.getInstance))
              (setv isFullScreen (self.features.isFeature mainFeatureFactory.FULL_SCREEN))
              (if isFullScreen
                (self.features.removeDefault mainFeatureFactory.FULL_SCREEN)
                (self.features.addDefault mainFeatureFactory.FULL_SCREEN))
              (self.updateFullScreen)))
        (except [e Exception]
          (self.logUtil.put (str (. (StringMaker) (append self.commonStrings.EXCEPTION_LABEL) (append (command.getLabel)))) self self.midletStrings.COMMAND_ACTION e)
          (when (is-not command (. (GameCommandsFactory.getInstance) EXIT_COMMAND))
            (self.exitProgress False)))))
    None)
  (defn updateFullScreen [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import javax.microedition.lcdui.Displayable [Displayable])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (setv mainFeatureFactory (MainFeatureFactory.getInstance))
    (setv isFullScreen (self.features.isFeature mainFeatureFactory.FULL_SCREEN))
    (setv displayable (. (self.getDisplay) (getCurrent)))
    (when (isinstance displayable Canvas)
      (setv canvas displayable)
      (canvas.setFullScreenMode isFullScreen))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn getInputMappingInstructionsCanvas [self]
    (import org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas [GameInputMappingInstructionsCanvas])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (return (GameInputMappingInstructionsCanvas self (self.createGameLayerManager))))
  (defn getInputMappingCanvas [self]
    (import org.allbinary.game.displayable.canvas.GameInputMappingCanvas [GameInputMappingCanvas])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (return (GameInputMappingCanvas self.abeClientInformation self (self.createGameLayerManager) (self.getHelpPaintable))))
  (defn getAboutCanvas [self]
    (import org.allbinary.game.displayable.canvas.BasicPaintablesCanvas [BasicPaintablesCanvas])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (import org.allbinary.graphics.displayable.screen.AboutPaintableFactory [AboutPaintableFactory])
    (return (BasicPaintablesCanvas self (. (CanvasStrings.getInstance) ABOUT) (self.createGameLayerManager) (. (AboutPaintableFactory.getInstance) paintableArray))))
  (defn getHelpPaintable [self]
    (import org.allbinary.game.paint.help.HelpPaintable [HelpPaintable])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn createHighScoresCanvas [self]
    (import org.allbinary.game.score.displayable.HighScoresCanvas [HighScoresCanvas])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn startGameCanvasRunnableInterface [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.thread.ThreadFactoryUtil [ThreadFactoryUtil])
    (setv threadFactoryUtil (ThreadFactoryUtil.getInstance))
    (setv self.thread (threadFactoryUtil.getInstanceGameCanvasRunnable self.allbinaryGameCanvasRunnableInterface))
    (self.logUtil.putF (str (. (StringMaker) (append "Thread Priority: ") (appendint (int (self.thread.getPriority))))) self "startGameCanvasRunnableInterface")
    (self.allbinaryGameCanvasRunnableInterface.setThread self.thread)
    (threadFactoryUtil.start self.thread)
    None)
  (defn stopGameCanvasRunnableInterface [self]
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
    (import org.allbinary.game.displayable.canvas.GameEventHandlerUtil [GameEventHandlerUtil])
    (import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable [NullGameCanvasRunnable])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.graphics.color.ColorChangeEventHandler [ColorChangeEventHandler])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.thread.ThreadUtil [ThreadUtil])
    (self.logUtil.putF self.commonStrings.START self self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
    (. (GameNotificationEventHandler.getInstance) (removeAllListeners))
    (. (ColorChangeEventHandler.getInstance) (removeAllListeners))
    (GameEventHandlerUtil.removeAllListeners)
    (setv gameCanvasRunnableInterface self.allbinaryGameCanvasRunnableInterface)
    (if (is-not gameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
      (do
        (self.logUtil.putF (str (. (StringMaker) (append "Set Running False: ") (append (str gameCanvasRunnableInterface)))) self self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
        (gameCanvasRunnableInterface.setRunning False))
      (self.logUtil.putF "StopGame - Could Not Stop" self self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE))
    (. (ThreadUtil.getInstance) (join self.thread))
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (if (self.features.isFeature (. (MainFeatureFactory.getInstance) LOAD_ALL))
      (progressCanvas.addNormalPortion 50 "Stopped Game Runnable")
      (progressCanvas.addNormalPortion 50 "Stopped Main Runnable"))
    (self.logUtil.putF self.commonStrings.END self self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
    None)
  (defn getGameCanvasRunnableInterface [self]
    (import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
    (return self.allbinaryGameCanvasRunnableInterface))
  (defn setGameCanvasRunnableInterface [self #^ GameCanvasRunnableInterface gameCanvasRunnableInterface]
    (import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
    (setv self.allbinaryGameCanvasRunnableInterface gameCanvasRunnableInterface)
    None)
  (defn createGameLayerManager [self]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.GameMode [GameMode])
    (import org.allbinary.game.GameTypeFactory [GameTypeFactory])
    (import org.allbinary.game.PlayerTypesFactory [PlayerTypesFactory])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (setv gameInfo (GameInfo (. (GameTypeFactory.getInstance) SINGLE_PLAYER) GameMode.SERVER (. (PlayerTypesFactory.getInstance) PLAYER_TYPE_ONE) 1 1))
    (return (AllBinaryGameLayerManager self.basicColorFactory.BLACK self.basicColorFactory.WHITE gameInfo)))
  (defn getGameOptionsForm [self]
    (import org.allbinary.game.configuration.GameOptionsFormFactory [GameOptionsFormFactory])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (setv layerManager (self.createGameLayerManager))
    (return (. (GameOptionsFormFactory.getInstance) (init self "Game Options" (layerManager.getBackgroundBasicColor) (layerManager.getForegroundBasicColor)))))
  (defn save [self]
    (import org.allbinary.game.configuration.persistance.GamePersistanceSingleton [GamePersistanceSingleton])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.SAVE)
    (setv hashtable (self.getCurrentStateHashtable))
    (. (GamePersistanceSingleton.getInstance) (save self.abeClientInformation hashtable))
    None)
  (defn getCurrentStateHashtable [self]
    (import java.util.Enumeration [Enumeration])
    (import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable [NullGameCanvasRunnable])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF self.commonStrings.START self "getCurrentStateHashtable")
    (setv hashtable (. (StdUtil.getInstance) (createHashtable)))
    (when (is-not self.allbinaryGameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
      (setv currentHashtable (self.allbinaryGameCanvasRunnableInterface.getCurrentStateHashtable))
      (setv enumeration (currentHashtable.keys))
      (setv key None)
      (while (self.enumerationUtil.hasMoreElements enumeration)
        (setv key (self.enumerationUtil.nextElement enumeration))
        (hashtable.put key (currentHashtable.get key))))
    (return hashtable))
  (defn setLoadGameForm [self #^ LoadGameForm loadGameForm]
    (import org.allbinary.game.configuration.LoadGameForm [LoadGameForm])
    (setv self.loadGameForm loadGameForm)
    None)
  (defn getLoadGameForm [self]
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (return self.loadGameForm))
  (defn setResized [self #^ bool resized]
    (setv self.resized resized)
    None)
  (defn isResized [self]
    (return self.resized))
  (defn isDemoLoading [self]
    (import javax.microedition.lcdui.Displayable [Displayable])
    (import org.allbinary.game.displayable.canvas.DemoCanvas [DemoCanvas])
    (when self.startedBefore
      (return False))
    (setv displayable (. (self.getDisplay) (getCurrent)))
    (when (isinstance displayable DemoCanvas)
      (setv demoCanvas displayable)
      (when (java_predicate demoCanvas "isDemoLoading")
        (return True)))
    (return False)))

; from java.util.Enumeration import Enumeration
; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.Displayable import Displayable
; from javax.microedition.lcdui.NullCanvas import NullCanvas
; from javax.microedition.midlet.MIDletStateChangeException import MIDletStateChangeException
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.business.advertisement.GameAdStateFactory import GameAdStateFactory
; from org.allbinary.canvas.FullScreenUtil import FullScreenUtil
; from org.allbinary.canvas.GameStatisticsFactory import GameStatisticsFactory
; from org.allbinary.debug.DebugFactory import DebugFactory
; from org.allbinary.debug.DebugInterface import DebugInterface
; from org.allbinary.game.GameAdState import GameAdState
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.GameMode import GameMode
; from org.allbinary.game.GameStrings import GameStrings
; from org.allbinary.game.GameTypeFactory import GameTypeFactory
; from org.allbinary.game.PlayerTypesFactory import PlayerTypesFactory
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.configuration.GameOptionsForm import GameOptionsForm
; from org.allbinary.game.configuration.GameOptionsFormFactory import GameOptionsFormFactory
; from org.allbinary.game.configuration.InGameFeatures import InGameFeatures
; from org.allbinary.game.configuration.InGameOptionsForm import InGameOptionsForm
; from org.allbinary.game.configuration.InGameOptionsFormFactory import InGameOptionsFormFactory
; from org.allbinary.game.configuration.LoadGameForm import LoadGameForm
; from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
; from org.allbinary.game.configuration.event.GameFeatureEventHandler import GameFeatureEventHandler
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFormUtil import GameFeatureFormUtil
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.game.configuration.persistance.GamePersistanceSingleton import GamePersistanceSingleton
; from org.allbinary.game.configuration.persistance.KeyValuePersistance import KeyValuePersistance
; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.game.displayable.canvas.BasicPaintablesCanvas import BasicPaintablesCanvas
; from org.allbinary.game.displayable.canvas.DemoCanvas import DemoCanvas
; from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
; from org.allbinary.game.displayable.canvas.GameEventHandlerUtil import GameEventHandlerUtil
; from org.allbinary.game.displayable.canvas.GameInputMappingCanvas import GameInputMappingCanvas
; from org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas import GameInputMappingInstructionsCanvas
; from org.allbinary.game.displayable.canvas.MenuListener import MenuListener
; from org.allbinary.game.displayable.canvas.NullGameCanvasRunnable import NullGameCanvasRunnable
; from org.allbinary.game.input.TextNotificationUtil import TextNotificationUtil
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
; from org.allbinary.game.paint.help.HelpPaintable import HelpPaintable
; from org.allbinary.game.score.HighScoreCommands import HighScoreCommands
; from org.allbinary.game.score.HighScoreCommandsFactory import HighScoreCommandsFactory
; from org.allbinary.game.score.displayable.HighScoreTextBox import HighScoreTextBox
; from org.allbinary.game.score.displayable.HighScoreUtil import HighScoreUtil
; from org.allbinary.game.score.displayable.HighScoresCanvas import HighScoresCanvas
; from org.allbinary.game.state.GameStateFactory import GameStateFactory
; from org.allbinary.graphics.ResizableListenerHandler import ResizableListenerHandler
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.ColorChangeEventHandler import ColorChangeEventHandler
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
; from org.allbinary.graphics.displayable.screen.AboutCommandProcessor import AboutCommandProcessor
; from org.allbinary.graphics.displayable.screen.AboutPaintableFactory import AboutPaintableFactory
; from org.allbinary.graphics.displayable.screen.CommandForm import CommandForm
; from org.allbinary.graphics.displayable.screen.WebCommandProcessor import WebCommandProcessor
; from org.allbinary.input.AllBinarySensorManager import AllBinarySensorManager
; from org.allbinary.input.event.VirtualKeyboardEventHandler import VirtualKeyboardEventHandler
; from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.ClientInformationFactory import ClientInformationFactory
; from org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory import InApplicationPurchaseFactory
; from org.allbinary.logic.system.security.licensing.LockableFeature import LockableFeature
; from org.allbinary.logic.system.security.licensing.LockableFeatureFactory import LockableFeatureFactory
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.media.audio.AllBinaryMediaManager import AllBinaryMediaManager
; from org.allbinary.midlet.MidletStrings import MidletStrings
; from org.allbinary.thread.NullThread import NullThread
; from org.allbinary.thread.ThreadFactoryUtil import ThreadFactoryUtil
; from org.allbinary.thread.ThreadUtil import ThreadUtil
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.EnumerationUtil import EnumerationUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.ABHashtable import ABHashtable
(import org.allbinary.game.midlet.GameMidletStateFactory [GameMidletStateFactory])

