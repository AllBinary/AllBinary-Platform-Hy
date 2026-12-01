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
; package org.allbinary.data.resource
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
;J2ME
(defclass ResourceUtil []
  (setv #^ ResourceUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ResourceUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setLoadingPaths [self path ext]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (self.logUtil.putF (. (CommonStrings.getInstance) NOT_IMPLEMENTED) self "setLoadingPaths")
    None)
  (defn getResourceAsStream [self resource]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resource True)))
    (when (is inputStream None)
      (setv inputStream (self.getResourceAsStreamAtStart resource 2))
      (when (is inputStream None)
        (setv inputStream (self.getResourceAsStreamAtStart resource 1))
        (when (is inputStream None)
          (setv stringMaker (StringMaker))
          (setv index (resource.rfind "/"))
          (setv resourcePath (cut resource (+ index 1) None None))
          (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resourcePath True)))
          (when (is inputStream None)
            (setv resourcePath (cut resource index None None))
            (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resourcePath True)))
            (when (is inputStream None)
              (setv RES "res")
              (setv resourcePath (str (. (stringMaker.append RES) (append (cut resource index None None)))))
              (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resourcePath True)))
              (when (is inputStream None)
                (stringMaker.delete 0 (stringMaker.length))
                (setv resourcePath (str (. (stringMaker.append "/") (append RES) (append (cut resource index None None)))))
                (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resourcePath True)))
                (setv COLON (. (CommonSeps.getInstance) COLON))
                (when (is inputStream None)
                  (stringMaker.delete 0 (stringMaker.length))
                  (setv resourcePath (str (. (stringMaker.append RES) (append COLON) (append (cut resource index None None)))))
                  (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resourcePath True)))
                  (when (is inputStream None)
                    (stringMaker.delete 0 (stringMaker.length))
                    (setv resourcePath (str (. (stringMaker.append RES) (append COLON) (append (cut resource (+ index 1) None None)))))
                    (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resourcePath True)))
                    (when (is inputStream None)
                      (setv RESOURCE_STRING "resource")
                      (stringMaker.delete 0 (stringMaker.length))
                      (setv resourcePath (str (. (stringMaker.append RESOURCE_STRING) (append COLON) (append (cut resource index None None)))))
                      (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resourcePath True)))
                      (when (is inputStream None)
                        (stringMaker.delete 0 (stringMaker.length))
                        (setv resourcePath (str (. (stringMaker.append RESOURCE_STRING) (append COLON) (append (cut resource (+ index 1) None None)))))
                        (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resourcePath True)))
                        (when (is inputStream None)
                          (stringMaker.delete 0 (stringMaker.length))
                          (raise (Exception (str (. (stringMaker.append "Unable to obtain: ") (append resource))))))))))))))))
    (return inputStream))
  (defn getResourceAsStreamAtStart [self resource startIndex]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringMaker (StringMaker))
    (setv index (resource.find (. (CommonSeps.getInstance) COLON)))
    (setv resourcePath (cut resource (+ index startIndex) None None))
    (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resourcePath True)))
    (when (is-not inputStream None)
      (return inputStream))
    (return inputStream))
  (defn addResource [self resource value]
    None))

; from java.io.InputStream import InputStream
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ResourceUtil_instance []
  (return (ResourceUtil)))

(lazy_static ResourceUtil "instance" _ResourceUtil_instance)

