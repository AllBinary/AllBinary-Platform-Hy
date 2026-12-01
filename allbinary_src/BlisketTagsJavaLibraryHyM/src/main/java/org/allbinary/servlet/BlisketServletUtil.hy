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
; package org.allbinary.servlet
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BlisketServletUtil []
  (setv #^ BlisketServletUtil instance None)
  (defn [staticmethod] getInstance []
    (return BlisketServletUtil.instance))
  (defn init [self request]
    (import org.allbinary.globals.AppUrlGlobals [AppUrlGlobals])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.system.loader.WebappClassLoaderInfo [WebappClassLoaderInfo])
    (setv urlGlobals (AppUrlGlobals))
    (urlGlobals.setWebappPath (. (request.getServletContext) (getRealPath (. (AbPathData.getInstance) SEPARATOR))))
    (URLGLOBALS.init urlGlobals)
    (WebappClassLoaderInfo.setLoader (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (getSystemClassLoader)))
    None))

; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.globals.AppUrlGlobals import AppUrlGlobals
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.system.loader.WebappClassLoaderInfo import WebappClassLoaderInfo
(defn _BlisketServletUtil_instance []
  (return (BlisketServletUtil)))

(lazy_static BlisketServletUtil "instance" _BlisketServletUtil_instance)

