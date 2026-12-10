; Practice 1:
; Defination:
 
(define-struct CAR (brand price))

; Constructor:

(define car1 (make-CAR "bmw" 40))
(define car2 (make-CAR "mercedes" 45))
(define car3 (make-CAR "audi" 35))
(define car4 (make-CAR "tesle" 20))

; Selector  :

(CAR-brand car1) ; "bmw"
(CAR-price car2) ; 45
(string=? (CAR-brand car3) "audi") ;#true
(CAR-brand (make-CAR "cupra" 25)) ; string "cupra"

; Predicate:

(CAR? car1) ;#true
(CAR? car2) ;#true
(CAR? 35)   ;#false
(CAR? (CAR-price car4)) ;#false

; Practice 2:
; Purpose : produces name of that car if model of car is equal to m, otherwise #false.
; isModel? : CAR ---> string/false

(define (isModel? carst m)
  (cond
    [(string=? (CAR-brand carst) m)  m]
    [else #false]
    ))

(isModel? car1 "bmw")
(isModel? car2 "audi")
