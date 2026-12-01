; 
; To change this license header, choose License Headers in Project Properties. 
; To change this template file, choose Tools | Templates 
; and open the template in the editor.  
; Generated Code Do Not Modify
; package org.allbinary.game.multiplayer.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RemoteInfo []
  (setv #^ int NEW_PLAYER_ID 0)
  (setv #^ RemoteInfo REMOTE_INFO None)
  (defn __init__ [self username actorSessionId playerInputId id]
    None))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _RemoteInfo_REMOTE_INFO []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (RemoteInfo (. (StringUtil.getInstance) EMPTY_STRING) (- 1) (- 1) RemoteInfo.NEW_PLAYER_ID)))

(lazy_static RemoteInfo "REMOTE_INFO" _RemoteInfo_REMOTE_INFO)

