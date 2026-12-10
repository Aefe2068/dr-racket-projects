; Contract: List-of-numbers -> Number
; Purpose: count the elements on the given list
; Header: (define (how-many alot) 0) 
; Test:
(check-expect(howmany (list 1 2 3)) 3)
 
;Template: 
 ;  (define (howmany alot)
;     (cond
;       [(empty? alot) ...]
;       [(cons? alot)
;        (... (first alot) ... (howmany (rest alot)) ...)]))
; 


;Code:
 (define (howmany alot)
    (cond 
      [(empty? alot) 0]
      [(cons? alot)
       (+ 1 (howmany (rest alot)))]))





;********************************************************************

; contract: n LON---> LON
; purpose: to remove an item from a list
(check-expect (rm 3 (list 1 2 3 4 5)) (list 1 2 4 5))
(check-expect (rm 1 (list 1 2 3 1 4 5 1)) (list 2 3 4 5))


(define (rm n lon)
  (cond
    [(empty? lon) empty]
    [(= n (first lon)) (rm n (rest lon))]
    [else (cons (first lon) (rm n (rest lon)))]
    ))

(rm 3 (list 1 2 3 4 5))
(rm 3 (list 1 2 3 4 3))


;****************************************************************
;findTail: lon--->number/error
;purpose: to find the tail of the list
(define nl1 (list 10 20 30 40))

(check-expect (findTail nl1) 40)
(check-expect (findTail (list 1 2 3)) 3)
(check-expect (findTail (list 10 20 30 40 50)) 50)

; (define (findTail list)
;         (cond 
;             ((empty? list) ...)
;             ((empty? (rest list)) ...)
;             (else ....(first list) ...(findTail (rest list))...))))



(define (findTail list)
(cond
((empty? list) (error "empty list"))
((empty? (rest list)) (first list))
(else (findTail (rest list)))))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; contract: LON->number
; purpose: to find max number in given list (if it is empty list then 0)
(check-expect (find-max (list 2 4 1 6 5)) 6)
(check-expect (find-max (list 12 4 1 6 5)) 12)
(check-expect (find-max (list 12 4 1 6 50)) 50)
(check-expect (find-max '()) 0)

(define (find-max lon)
  (cond 
    [(empty? lon)  0]
    [(empty? (rest lon)) (first lon)]
    [(< (first lon) (second lon)) (find-max (cons (second lon) (rest(rest lon)))) ]
    [else (find-max (cons (first lon) (rest(rest lon)))) ]))


(find-max (list 2 4 1 6 5)) 



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; LON->LOB
; element of list is even then put true in list otherwise false put false in list.
; (define (checkeven alon) (list true))
(check-expect (checkeven (list 1 2 3 4 5)) (list #false #true #false #true #false))
(check-expect (checkeven (list 13 21 33)) (list #false #false #false))
(check-expect (checkeven (list 10 22 35)) (list #true #true #false))


; (define (checkeven alon)
;   (cond
;     ((empty? alon) ...)
;     (else ...(first alon)... (checkeven (rest alon))...))))



(define (checkeven alon)
  (cond
    ((empty? alon) empty)
    ((even? (first alon)) (cons #true (checkeven (rest alon))))
    (else (cons #false (checkeven (rest alon))))))

(checkeven (list 1 2 3))




;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


; ListOfList(LOL) is one of
; empty
; (cons List ListOfList)
; ListOfList repr...


; LOL->LON
; to calculate length of ecah list and put into a new list
; (define (lengthlist alol) alon)
(check-expect (lengthlist (list (list 1 2 3) (list 1 2) (list 1 2))) (list 3 2 2))
(check-expect (lengthlist (list (list 1) (list 1 2) (list 1 2 3))) (list 1 2 3))
(check-expect (lengthlist (list empty empty (list 1) (list 2 3 4) empty)) (list 0 0 1 3 0))



; (define (lengthlist alol)
;   (cond
;     ((empty? (first alol)) ...)
;     (else ...(first alol) ... (lengthlist (rest alol)))))


(define (lengthlist alol)
  (cond
    ((empty? alol) empty)
    ;((empty? (first alol)) (cons 0 (lengthlist (rest alol)))) 
    (else (cons (howmany (first alol)) (lengthlist (rest alol))))))


(lengthlist (list (list 1 2 3) (list 1 2) (list 1 2)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;makeRandomList: number(length of list) number ---> LON
;The command (random k) can be used to create to get a random integer in range 1-k.
;We can use this command to build random lists of any size


(define (makeRandomList n k)
      (cond
        ((or (< n 0) (< k 0)) (error "invalid input"))
        ((= n 0) empty)
        (else (cons (random k) (makeRandomList (- n 1) k)))))


(makeRandomList 5 10)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; n String -> List-of-strings
; create a list of n strings s
(check-expect (copier 2 "hello") (cons "hello" (cons "hello" empty)))
(check-expect (copier 0 "hello") empty)
(check-expect (copier 5 "h") (cons "h" (cons "h" (cons "h" (cons "h" (cons "h" empty))))))


;(define (copier n s) empty)
  
; (define (copier n s)
;     (cond
;       [(zero? n) ...]
;       [(positive? n) (... (copier (sub1 n) s) ...)]))


(define (copier n s)
     (cond
         [(zero? n) empty]
         [(positive? n) (cons s (copier (sub1 n) s))]))

(copier 3 "ali")




; (make-list 2 "hello")
; (cons "hello" (cons "hello" empty))
; (make-list 3 true)
; (cons true (cons true (cons true empty)))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; A n is one of: 
; – 0
; – (add1 n)
; interpretation represents the counting numbers



;number---> LON
; create a sorted list including  numbers strating from n to 1 
(check-expect (csl-des 5) (list 5 4 3 2 1))
(check-expect (csl-des 3) (list 3 2 1))




; (define (csl-des n)
;   (cond
;     [(= 0 n) ...]
;     [else
;      ...n
;      ...(csl-des (sub1 n))]))




(define (csl-des n)
  (cond
    [(= n 0) empty]
    [else (cons n (csl-des (- n 1)))]
    ))

(csl-des 5)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(append (list 1 2) (list 3 4))
;(list 1 2 3 4)
(append empty (cons 1 empty))
;(list 1)
(append (list 1 2 3) empty (list 1 2 3))
;(list 1 2 3 1 2 3)




;contract: csl-asc : num -> lon
; create a sorted list in ascending order from 1 to n
(check-expect (csl-asc 5)(list 1 2 3 4 5))
(check-expect (csl-asc 3)(list 1 2 3))



(define (csl-asc n)
  (cond 
    [(= n 0) empty]
   [else (append (csl-asc (- n 1)) (cons n empty))]))

(csl-asc 5)



;reverseList: LON ---> LON
;purpose: to reverse the given list
(check-expect (reverseList (list 1 2 3)) (list 3 2 1))
(check-expect (reverseList (list 10 20 30 40 50)) (list 50 40 30 20 10))


(define (reverseList l)
      (cond
        ((empty? l) empty)
        (else (append (reverseList (rest l)) (list (first l))))))

(reverseList (list 1 2 3))






;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Abstract List Functions
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; A List of Number (LoN) is one of
; - empty
; - (cons Number LoN)

; A List of Symbol (LoS) is one of
; - empty
; - (cons Symbol LoS)

; A List of X (LoX) 
; - empty
; - (cons X LoX)

; LoX --> ...
; (define (f-for-lox lox)
;   (cond
;     [(empty? lox) ...]
;     [else
;      ...(first lox) ; X
;      ...(f-for-lox (rest lox)) ; ...
;      ]))


; LoN --> LoN
; to extract negatives
(check-expect (extract-e (list -2 -8 5)) (list -2 -8))
(define (extract-e lox)
  (cond
    [(empty? lox) empty]
    [(neg? (first lox))(cons (first lox) (extract-e (rest lox)))]
    (else (extract-e (rest lox)))))

; Number --> Boolean
(define (neg? n) (< n 0))
;(lambda (x) (< x 0))

; ABSTRACTION

; (X --> Boolean) LoX --> LoX
; to extract items based on a p?
(check-expect (extract even? (list 2 8 5 0)) (list 2 8 0))
(check-expect (extract odd? (list 2 8 5 0)) (list 5))
(check-expect (extract neg? (list -2 8 -5 0)) (list -2 -5))
(check-expect (extract positive? (list -2 8 -5 0)) (list 8))


(define (extract pred? lox)
  (cond
    [(empty? lox) empty]
    [(pred? (first lox))(cons (first lox) (extract  pred? (rest lox)))]
    (else (extract pred? (rest lox)))))

;; filter : (X  ->  boolean) (listof X)  ->  (listof X)
;; filter : odd? (list 1 2 3 4)  ->  (list 1 3)

;; to construct a list from all those items on alox for which p holds 
;;(define (filter p alox) ...)

(filter odd? (list 1 2 3 4 5)) ; (list 1 3 5)
(filter even? (list 1 2 3 4 5)) ; (list 2 4)
(filter positive? (list 1 2 3 4 5)) ; (list 1 2 3 4 5)
(filter neg? (list 1 -2 3 -4 5))
;(filter (lambda (x) (= (remainder x 2) 0)) (list 1 2 3 4 5)) ; (list 2 4)
;(filter (lambda (x) (< x 10)) (list 1 23 4 25)) ; (list 1 4)
;(filter (lambda (x) (not (= x 23))) (list 1 23 4 25)) ; (list 1 4 25) 

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;,

; LoN --> LoN
; to transform every number in the list taking squares 

(check-expect (transform1 (list 1 2 3 4)) (list 1 4 9 16))
(define (transform1 alon)
  (cond 
    ((empty? alon) empty)
    (else (cons (sqr (first alon)) (transform1 (rest alon))))))

(transform1 (list 10 20 30)) ; (list 100 400 900)



; LoN --> LoN
; to transform every number in the list taking squares 
(check-expect (transform2 sqr (list 1 2 3 4)) (list 1 4 9 16))
;(check-expect (tra nsform2 (lambda (n) (sqr n))  (list 1 2 3 5)) (list 1 4 9 16))

; LoN --> LoS
; to transform every number in the list taking squares
(check-expect (transform2 number->string (list 1 2 3 4)) (list "1" "2" "3" "4"))
;(check-expect (transform2 (lambda (n) (number->string (sqr n)))  (list 1 2 3 4)) (list "1" "4" "9" "25"))

;(X --> Y) LoX --> LoY
(define (transform2 f lox)
  (cond
    [(empty? lox) empty]
    [else (cons (f (first lox))(transform2 f (rest lox)))]))
         
(transform2 sqr (list 1 2 3 4)) ; (list 1 4 9 16)
(transform2 number->string (list 1 2 3 4)) ; (list "1" "2" "3" "4")






;; map : (X  ->  Y) (listof X)  ->  (listof Y)
;; map : sqr (list 10 20 30) --> (list 100 400 900)
;; to construct a list by applying f to each item on alox
;; that is, (map f (list x-1 ... x-n)) = (list (f x-1) ... (f x-n))
;(define (map f alox) ...)

(map sqr (list 1 2 3 4))
(map number->string (list 1 2 3 4))
(map abs (list -1 2 -3 4)) ; (list 1 2 3 4)

(define (f x) (+ (* 2 x) 1))
;(lambda (x) (+ (* 2 x) 1))

(map (lambda (x) (+ (* 2 x) 1)) (list 1 2 3 4 5)) ; (list 3 5 7 9 11)
(map (lambda (x) (* x x x)) (list 1 2 3 4 5) ) ; (list 1 8 27 64 125)
;(map (lambda (x) (* x x x)) (build-list 5 (lambda (x) x)) )

(map sqr (filter even? (list 1 2 3 4))); (list 4 16)
(filter (lambda (x) (> x 10))(map sqr (filter even? (list 1 2 3 4)))) ; (list 16)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; LoN --> Number
(check-expect (sum empty) 0)
(check-expect (sum (list 1 2)) 3)

(define (sum lon)
  (cond
    [(empty? lon) 0]
    [else
     (+ (first lon) ; Number
     (sum (rest lon))) ; Number
     ]))

; LoN --> Number
(check-expect (mult (list)) 1)
(check-expect (mult (list 1 2)) 2)
(check-expect (mult (list 1 2 3)) 6)

(define (mult lon)
  (cond
    [(empty? lon) 1]
    [else
     (*
      (first lon) ; Number
      (mult (rest lon))) ; Number
     ]))

; (Number Number --> Number) Number LoN -->  Number
; to reduce items in the list to a single value
(check-expect (reduce + 0 (list 1 2 3 4)) 10)
(check-expect (reduce * 1 (list 1 2 3 4)) 24)

;(X Y --> Y) Y LoX --> Y
(define (reduce combiner init lon)
  (cond
    [(empty? lon) init]
    [else
     (combiner
      (first lon) ; Number
      (reduce combiner init (rest lon))) ; Number
     ]))

(reduce + 0 (list 1 2 3 4))
(reduce * 1 (list 1 2 3 4))

;; foldr : (X Y  ->  Y) Y (listof X)  ->  Y
;; foldr :      +       1 (list 1 2 3)  ->  7

;; (foldr f base (list x-1 ... x-n)) = (f x-1 ... (f x-n base)) 
;(define (foldr f base alox) ...)

(foldr + 0 (list 1 2 3 4)) ;10
(foldr * 1 (list 1 2 3 4)) ;24

(foldr + 0 (map sqrt (filter (lambda (x) (> x 20)) (list 16 25 9 100))))
;filter : (list 16 25 9 100) --> (list 25 100)
;map: (list 25 100)-->(list 5 10)
;foldr: (list 5 10) --> 15



