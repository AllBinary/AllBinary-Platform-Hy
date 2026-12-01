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
; package org.allbinary.business.user.modules
(import __future__ [annotations])
(import org.allbinary.business.user.UserFactoryInterface [UserFactoryInterface])
(defclass UserFactory [UserFactoryInterface]
  (defn __init__ [self]
    None)
  (defn getInstance [self hashMap]
    (import org.allbinary.business.user.modules.User [User])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (return (User hashMap))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.user.UserInterface import UserInterface

