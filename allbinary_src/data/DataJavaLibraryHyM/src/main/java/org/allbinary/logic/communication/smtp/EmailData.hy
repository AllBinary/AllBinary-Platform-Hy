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
; package org.allbinary.logic.communication.smtp
(import __future__ [annotations])
(defclass EmailData []
  (setv #^ str SERVER "EMAIL_SERVER")
  (setv #^ str NAME "EMAIL_NAME")
  (setv #^ str FROM "EMAIL_FROM")
  (setv #^ str TO "EMAIL_TO")
  (setv #^ str CC "EMAIL_CC")
  (setv #^ str BCC "EMAIL_BCC")
  (setv #^ str SUBJECT "EMAIL_SUBJECT")
  (setv #^ str CONTENT "EMAIL_CONTENT")
  (defn __init__ [self]
    None))


