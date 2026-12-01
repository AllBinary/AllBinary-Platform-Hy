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
; package org.allbinary.business.init.db
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.business.init.db.DbInitInfo [DbInitInfo])
(defclass [java_inherited_overloads] StaticPagesDbInitInfo [DbInitInfo]
  (setv #^ str INITFILE "staticpagesbinitdata.dat")
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (. (super) (__init__ StaticPagesDbInitInfo.INITFILE True))
    None)
  (defn _constructor1 [self read]
    (. (super) (__init__ StaticPagesDbInitInfo.INITFILE read))
    None))


