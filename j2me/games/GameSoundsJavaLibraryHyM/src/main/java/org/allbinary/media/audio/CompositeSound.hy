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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.media.audio.Sound [Sound])
(defclass [java_inherited_overloads] CompositeSound [Sound]
  (defn __init__ [self resource]
    (. (super) (__init__ resource))
    None)
  (defn init [self]
    (import org.allbinary.media.audio.PlayerComposite [PlayerComposite])
    (import org.allbinary.media.audio.AllBinaryMediaManager [AllBinaryMediaManager])
    (self.setPlayerP (PlayerComposite (AllBinaryMediaManager.createPlayer (self.getResource)) 570))
    None))


