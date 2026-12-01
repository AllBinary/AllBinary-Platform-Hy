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
; package org.allbinary.data.tree.dom
(import __future__ [annotations])
(defclass SimpleTransform []
  (defn _init_fields [self]
    (when (not-in "xsltFilePath" (vars self))
      (setv self.xsltFilePath None))
    (when (not-in "dataFilePath" (vars self))
      (setv self.dataFilePath None))
    None)
  (defn __init__ [self xsltFilePath dataFilePath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (__class__._init_fields self)
    (setv self.xsltFilePath xsltFilePath)
    (setv self.dataFilePath dataFilePath)
    None)
  (defn transform [self]
    (import org.allbinary.data.tree.dom.XslHelper [XslHelper])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.io.AbFileLocalInputStream [AbFileLocalInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.w3c.dom.Document [Document])
    (setv inputStream (AbFileLocalInputStream (AbFile.createAbFileFromAbPath self.xsltFilePath)))
    (setv document (DomDocumentHelper.create (AbFileLocalInputStream (AbFile.createAbFileFromAbPath self.dataFilePath))))
    (setv result (. (XslHelper.getInstance) (translate (StreamSource inputStream) (StreamSource (StringBufferInputStream (XmlDocumentHelper.toString document))))))
    (return result)))

; from java.io.StringBufferInputStream import StringBufferInputStream
; from javax.xml.transform.stream.StreamSource import StreamSource
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.io.AbFileLocalInputStream import AbFileLocalInputStream
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.w3c.dom.Document import Document

