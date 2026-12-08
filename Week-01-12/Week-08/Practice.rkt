; Practice 1:

(define-struct PHONE (brand model price))

; Constructor:

(define p1 (make-PHONE "iphone" "17" 30))
(define p2 (make-PHONE "samsung" "s20" 20))
(define p3 (make-PHONE "vestel" "venus" 10))

; Selector:

(PHONE-brand p1)
(PHONE-model p2)
(PHONE-price p1)

; Predicate:

(PHONE? p1) ;#true
(PHONE? p2) ;#true
(PHONE? 42)   ;#false
(PHONE? (PHONE-brand p1)) ;#false
(PHONE? (make-PHONE "sony" "xperia" 15)) ;#true

; Practice 2:

; Purpose :
; isBrand?: PHONE -> boolean

; Examples:
(check-expect (isBrand? p1 "iphone") #true)
(check-expect (isBrand? p2 "samsung") #true)
(check-expect (isBrand? p3 "iphone") #false)

; Function:


(define (isBrand? p b)
  (string=? (PHONE-brand p) b))

; Practice 3:

; Purpose :
; findPrice : PHONE -> boolean

; Examples:
(check-expect (isBrand? p1 "iphone") #true)
(check-expect (isBrand? p2 "samsung") #true)
(check-expect (isBrand? p3 "iphone") #false)

; Function:

(define (findPrice p b m)
  (if (and (string=? (PHONE-brand p) b) (string=? (PHONE-model p) m)) (PHONE-price p) #false)) 

