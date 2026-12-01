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
; package org.allbinary.data.tree.dom.document
(import __future__ [annotations])
(defclass DocumentToNode []
  (setv #^ str XMLROOT "<?xml version=\"1.0\" encoding=\"UTF-8\"?>")
  (setv #^ str XMLROOTSTART "<?xml")
  (setv #^ str XMLROOTEND "?>")
  (setv #^ str XMLJSPROOTSTART "<jsp:root")
  (setv #^ str XMLEND ">")
  (setv #^ str XMLJSPROOTENDSTART "</jsp:root")
  (defn __init__ [self]
    None)
  (defn [staticmethod] convertDocumentToNodeString [documentString]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (setv documentString (DocumentToNode.remove documentString DocumentToNode.XMLJSPROOTSTART DocumentToNode.XMLEND))
    (setv documentString (DocumentToNode.remove documentString DocumentToNode.XMLJSPROOTENDSTART DocumentToNode.XMLEND))
    (setv replaceXmlRoot (Replace DocumentToNode.XMLROOT (. (StringUtil.getInstance) EMPTY_STRING)))
    (return (replaceXmlRoot.all documentString)))
  (defn [staticmethod] removeXmlDefinitionFromDocumentString [documentString]
    (return (DocumentToNode.remove documentString DocumentToNode.XMLROOTSTART DocumentToNode.XMLROOTEND)))
  (defn [staticmethod] remove [documentString start end]
    (setv startIndex 0)
    (while (!= (setx startIndex (documentString.find start)) (- 1))
      (when (>= startIndex 0)
        (setv endIndex (documentString.find end startIndex))
        (when (>= endIndex 0)
          (setv startString (cut documentString 0 startIndex None))
          (setv resultString (cut documentString (+ endIndex 1) None None))
          (return (+ startString resultString)))))
    (return documentString)))

; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace

