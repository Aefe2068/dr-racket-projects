; Pratice 1:

(define (inchTocm inch)
  (* inch 2.54))

(check-expect (inchTocm 5) 12.7)
(check-expect (inchTocm 1) 2.54)


; Practice 2:

(define (footToinch foot)
  (* foot 12))

(check-expect (footToinch 3) 36)
(check-expect (footToinch 1) 12)

; Practice 3:

(define (convertTocm inch foot cm)
 (+ (inchTocm inch) (inchTocm (footToinch foot)) cm ))

(convertTocm 12 12 12)

; Practice 4:

(define (threeCircle radius)
  (overlay
   (circle (* 4 radius) "outline" "white")
   (circle (* 2 radius) "outline" "white")
   (circle radius "outline" "white ")))


(threeCircle 4)
 
