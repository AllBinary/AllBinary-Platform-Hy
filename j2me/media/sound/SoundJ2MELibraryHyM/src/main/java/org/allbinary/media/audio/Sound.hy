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
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.media.audio.SoundInterface [SoundInterface])
(defclass Sound [#* (java_bases SoundInterface object)]
  (defn _init_fields [self]
    (when (not-in "resource" (vars self))
      (setv self.resource None))
    (setv self.player NoPlayer.NO_PLAYER)
    None)
  (defn __init__ [self resource]
    (__class__._init_fields self)
    (setv self.resource resource)
    None)
  (defn getResource [self]
    (return self.resource))
  (defn getPlayerP [self]
    (import javax.microedition.media.Player [Player])
    (return self.player))
  (defn setPlayerP [self player]
    (import javax.microedition.media.Player [Player])
    (setv self.player player)
    None)
  (defn init [self]
    None)
  (defn getDuration [self]
    (return (- 1)))
  (defn run [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.player.start)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.put commonStrings.EXCEPTION self commonStrings.RUN)))
    None))

; from javax.microedition.media.Player import Player
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.media.audio.NoPlayer [NoPlayer])

