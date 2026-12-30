; Generated Code Do Not Modify
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PolygonRasterizer []
  (setv #^ PolygonRasterizer instance None)
  (defn [staticmethod] getInstance []
    (return PolygonRasterizer.instance))
  (defn getPixelBuffer [self #^ str svgPath #^ (get list int) pathX #^ (get list int) pathY #^ (get list int) pixelBuffer #^ int width #^ int height]
    (import org.allbinary.animation.PathParser [PathParser])
    (setv pointCount (PathParser.parsePath svgPath pathX pathY (len pathX)))
    (for [i (range 0 (len pixelBuffer))]
      (setv (get pixelBuffer i) (- 0xffffffff 0x100000000)))
    (. (PolygonRasterizer.getInstance) (fillPolygon pathX pathY pointCount pixelBuffer width height (- 0xffff00ff 0x100000000)))
    (return pixelBuffer))
  (defn fillPolygon [self #^ (get list int) polyX #^ (get list int) polyY #^ int numPoints #^ (get list int) buffer #^ int width #^ int height #^ int colorRGB]
    (import org.allbinary.animation.FixedPoint [FixedPoint])
    (when (< numPoints 3)
      (return))
    (setv fixedPoint (FixedPoint.getInstance))
    (setv x (* [0] numPoints))
    (setv y (* [0] numPoints))
    (setv minY height)
    (setv maxY 0)
    (for [i (range 0 numPoints)]
      (setv (get x i) (fixedPoint.toInt (get polyX i)))
      (setv (get y i) (fixedPoint.toInt (get polyY i)))
      (when (< (get y i) minY)
        (setv minY (get y i)))
      (when (> (get y i) maxY)
        (setv maxY (get y i))))
    (when (< minY 0)
      (setv minY 0))
    (when (>= maxY height)
      (setv maxY (if (and (<= (setx _jw (- height 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv scanlineX (* [0] numPoints))
    (for [scanY (range minY (+ maxY 1))]
      (setv intersectCount 0)
      (for [i (range 0 numPoints)]
        (setv next (java_irem (if (and (<= (setx _jw (+ i 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) numPoints))
        (setv x1 (get x i))
        (setv y1 (get y i))
        (setv x2 (get x next))
        (setv y2 (get y next))
        (when (or (and (< y1 scanY) (>= y2 scanY)) (and (< y2 scanY) (>= y1 scanY)))
          (when (!= y2 y1)
            (setv interX (if (and (<= (setx _jw (+ x1 (java_idiv (if (and (<= (setx _jw (* (- scanY y1) (- x2 x1))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- y2 y1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (setv (get scanlineX (if (< intersectCount 1073741823) (- (setx intersectCount (+ intersectCount 1)) 1) (if (!= intersectCount 2147483647) (- (setx intersectCount (+ intersectCount 1)) 1) (+ (setx intersectCount (- 2147483648)) 4294967295)))) interX))))
      (for [i (range 0 (if (and (<= (setx _jw (- intersectCount 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))]
        (for [j (range (if (and (<= (setx _jw (+ i 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) intersectCount)]
          (when (> (get scanlineX i) (get scanlineX j))
            (setv temp (get scanlineX i))
            (setv (get scanlineX i) (get scanlineX j))
            (setv (get scanlineX j) temp))))
      (for [i (range 0 intersectCount 2)]
        (when (>= (if (and (<= (setx _jw (+ i 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) intersectCount)
          (break))
        (setv startX (get scanlineX i))
        (setv endX (get scanlineX (+ i 1)))
        (when (< startX 0)
          (setv startX 0))
        (when (>= endX width)
          (setv endX (if (and (<= (setx _jw (- width 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (setv rowOffset (if (and (<= (setx _jw (* scanY width)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (for [pixelX (range startX (+ endX 1))]
          (setv (get buffer (+ rowOffset pixelX)) colorRGB))))
    None)
  (defn main [self #^ (get list str) args]
    (setv width 100)
    (setv height 100)
    (setv pathX (* [0] 200))
    (setv pathY (* [0] 200))
    (setv pixelBuffer (* [0] (- (& (+ (* width height) 0x80000000) 0xffffffff) 0x80000000)))
    (setv svgPath "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z")
    (. (PolygonRasterizer.getInstance) (getPixelBuffer svgPath pathX pathY pixelBuffer width height))
    None))

(defn _PolygonRasterizer_instance []
  (return (PolygonRasterizer)))

(lazy_static PolygonRasterizer "instance" _PolygonRasterizer_instance)

