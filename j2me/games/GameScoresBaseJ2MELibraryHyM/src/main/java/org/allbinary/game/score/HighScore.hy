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
; package org.allbinary.game.score
(import __future__ [annotations])
(defclass HighScore []
  (defn _init_fields [self]
    (when (not-in "id" (vars self))
      (setv self.id 0))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "gameInfo" (vars self))
      (setv self.gameInfo None))
    (when (not-in "score" (vars self))
      (setv self.score 0))
    (when (not-in "scoreString" (vars self))
      (setv self.scoreString None))
    None)
  (defn __init__ [self id name gameInfo score]
    (import org.allbinary.game.GameInfo [GameInfo])
    (__class__._init_fields self)
    (setv self.id id)
    (setv self.name name)
    (setv self.gameInfo gameInfo)
    (setv self.score score)
    (setv self.scoreString (str self.score))
    None)
  (defn getId [self]
    (return self.id))
  (defn getName [self]
    (return self.name))
  (defn getScore [self]
    (return self.score))
  (defn getAsBytes [self]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.DataOutputStream [DataOutputStream])
    (setv byteArrayOutputStream (ByteArrayOutputStream))
    (setv outputStream (DataOutputStream byteArrayOutputStream))
    (outputStream.writeUTF (self.getName))
    (outputStream.writeLong (self.getScore))
    (return (byteArrayOutputStream.toByteArray)))
  (defn getGameInfo [self]
    (import org.allbinary.game.GameInfo [GameInfo])
    (return self.gameInfo))
  (defn getScoreString [self]
    (return self.scoreString))
  (defn setName [self name]
    (setv self.name name)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (return (str (. (StringMaker) (append self.name) (append commonSeps.COLON) (appendlong self.score) (append commonSeps.FORWARD_SLASH) (append self.scoreString)))))
  (defn __str__ [self]
    (return (self.toString))))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.DataOutputStream import DataOutputStream
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

