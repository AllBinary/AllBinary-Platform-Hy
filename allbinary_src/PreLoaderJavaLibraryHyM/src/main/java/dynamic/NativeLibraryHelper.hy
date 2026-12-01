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
; package dynamic
(import __future__ [annotations])
(defclass NativeLibraryHelper []
  (defn _init_fields [self]
    (when (not-in "library" (vars self))
      (setv self.library None))
    None)
  (defn __init__ [self library]
    (__class__._init_fields self)
    (setv self.library library)
    None)
  (defn load [self]
    None
    None))


