;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-beginner-reader.ss" "lang")((modname CMPE100_LectureExamples05) (read-case-sensitive #t) (teachpacks ((lib "image.rkt" "teachpack" "2htdp") (lib "universe.rkt" "teachpack" "2htdp"))) (htdp-settings #(#t constructor repeating-decimal #f #t none #f ((lib "image.rkt" "teachpack" "2htdp") (lib "universe.rkt" "teachpack" "2htdp")) #f)))
;;  RECURSION 
;;  
;;    - BASE CASE - when do we stop, and what is the answer there?
;;    - SMALLER   - which call solves a smaller version of the problem?
;;    - COMBINE   - how do we turn the smaller answer into the full answer?

(add1 2)        ; -> 3    
(sub1 3)        ; -> 2   
(zero? 0)       ; -> #true   
(positive? 3)   ; -> #true  

; An N (natural number) is one of:
; - 0
; - (add1 N)

;; (define (fn-for-N n)
;;   (cond
;;     [(zero? n) ...]                                       
;;     [(positive? n) (... n ... (fn-for-N (sub1 n)) ...)])) 


;; mySum 
;; Contract: mySum : number (n) -> number
;; Purpose : adds the numbers 0 + 1 + 2 + ... + n

(check-expect (mySum 0) 0)
(check-expect (mySum 1) 1)
(check-expect (mySum 4) 10)
(check-expect (mySum 5) 15)
(check-error (mySum -5) "not valid for negative numbers")

;; Template:
;; (define (mySum n)
;;   (cond
;;     [(< n 0) ...]
;;     [(= n 0) ...]
;;     [else (... n ... (mySum (- n 1)) ...)]))

(define (mySum n)
  (cond
    [(< n 0) (error "not valid for negative numbers")]
    [(= n 0) 0]                          ; base case
    [else (+ n (mySum (- n 1)))]))       ; n + (the sum of everything below n)

(mySum 4)


;; Task: add a natural number n to pi WITHOUT using +. Only add1 is allowed.
;; Contract and purpose
;;   add-to-pi : N -> number
;;   adds n to pi, using only add1
;; Examples (pi is not exact, so check-within)
(check-within (add-to-pi 0) pi 0.001)
(check-within (add-to-pi 3) (+ 3 pi) 0.001)       ; 6.14159...

;; Solution
(define (add-to-pi n)
  (cond
    [(zero? n) pi]                                    ; 0 + pi is pi
    [(positive? n) (add1 (add-to-pi (sub1 n)))]))     ; one more than (n-1) + pi

(add-to-pi 2)

;; add n to ANY number x, not only pi.
;; add : N number -> number
(check-expect (add 0 10) 10)
(check-expect (add 3 10) 13)

(define (add n x)
  (cond
    [(zero? n) x]                                     ; 0 + x is x
    [(positive? n) (add1 (add (sub1 n) x))]))         ; one more than (n-1) + x




(quotient 17 5)    
(remainder 17 5)   
(modulo 18 3)       



;; myEven (three ways to write the same function)
;; Contract: myEven : number -> boolean
;; Purpose : checks whether the given number is even
(check-expect (myEven 5) #false)
(check-expect (myEven 4) #true)
(check-expect (myEven 0) #true)
(check-error (myEven -5) "not valid for negative numbers")

;; Template:
;; (define (myEven n)
;;   (cond
;;     [(not (integer? n)) ...]
;;     [(< n 0) ...]
;;     [(= (modulo n 2) 0) ...]
;;     [else ...]))

;; Version 1: with cond, and it checks for wrong input
(define (myEven n)
  (cond
    [(not (integer? n)) (error "not valid for non-integers")]
    [(< n 0) (error "not valid for negative numbers")]
    [(= (modulo n 2) 0) #true]
    [else #false]))

;; Version 2
(define (myEven.v2 n)
  (if (= (modulo n 2) 0) #true #false))

;; Version 3
(define (myEven.v3 n)
  (= (modulo n 2) 0))

(check-expect (myEven.v2 12) #true)
(check-expect (myEven.v2 13) #false)
(check-expect (myEven.v3 12) #true)
(check-expect (myEven.v3 13) #false)



;; factorial 
;; Contract: factorial : number (n) -> number
;; Purpose : n! = n * (n-1) * ... * 1, and 0! = 1

(check-expect (factorial 0) 1)
(check-expect (factorial 1) 1)
(check-expect (factorial 3) 6)
(check-expect (factorial 5) 120)
(check-error (factorial 3.14) "no factorial for non-integers")
(check-error (factorial -1) "no factorial for negative numbers")

;; Template:
;; (define (factorial n)
;;   (cond
;;     [(not (integer? n)) ...]
;;     [(< n 0) ...]
;;     [(= n 0) ...]
;;     [else (... n ... (factorial (- n 1)) ...)]))

(define (factorial n)
  (cond
    [(not (integer? n)) (error "no factorial for non-integers")]
    [(< n 0) (error "no factorial for negative numbers")]
    [(= n 0) 1]                              ; base case
    [else (* n (factorial (- n 1)))]))       ; n * (n-1)!

(factorial 4)




;; power: x^n using only * (without expt)
;; Contract: power : number (x) number (n) -> number
;; Purpose : computes x^n
;;    x^0 = 1
;;    x^n = x * x^(n-1)


(check-expect (power 2 5) 32)
(check-expect (power 3 0) 1)
(check-expect (power 7 1) 7)
(check-expect (power 10 3) 1000)

;; Template:
;; (define (power x n)
;;   (cond
;;     [(= n 0) ...]
;;     [else (... x ... (power x (- n 1)) ...)]))

(define (power x n)
  (cond
    [(= n 0) 1]                          ; base case: x^0 = 1
    [else (* x (power x (- n 1)))]))     ; one x times x^(n-1)

(power 2 10)   



;; debt: compound interest, month by month
;; Contract: debt : number (amount) number (interestRate, %) number (months)
;;                  -> number
;; Purpose : the debt after the given number of months when the interest
;;           is added every month

(check-expect (debt 1000 10 0) 1000)
(check-expect (debt 1000 10 1) 1100)
(check-expect (debt 1000 10 2) 1210)
(check-expect (debt 500 20 3) 864)
(check-error (debt 1000 10 -1) "invalid input value")

;; Template:
;; (define (debt amount interestRate months)
;;   (cond
;;     [(or (not (integer? months)) (< amount 0) (< interestRate 0) (< months 0)) ...]
;;     [(= months 0) ...]
;;     [else (... (debt amount interestRate (- months 1)) ...)]))

(define (debt amount interestRate months)
  (cond
    [(or (not (integer? months)) (< amount 0) (< interestRate 0) (< months 0))
     (error "invalid input value")]
    [(= months 0) amount]                                  ; base case
    [else (* (debt amount interestRate (- months 1))       ; last month's debt
             (/ (+ 100 interestRate) 100))]))              ; plus interest


(debt 1000 10 7)   ; -> 1948.7171
(debt 1000 10 8)   ; -> 2143.58881



;; sumEvens  - uses myEven 
;; Contract: sumEvens : number -> number
;; Purpose : adds the even numbers between 0 and n

(check-expect (sumEvens 4) 6)      ; 2 + 4
(check-expect (sumEvens 5) 6)      ; 5 is odd, so the same as 4
(check-expect (sumEvens 10) 30)    ; 2 + 4 + 6 + 8 + 10
(check-expect (sumEvens 0) 0)
(check-error (sumEvens -5) "not valid for negative numbers")

;; Template:
;; (define (sumEvens n)
;;   (cond
;;     [(not (integer? n)) ...]
;;     [(< n 0) ...]
;;     [(= n 0) ...]
;;     [(myEven n) (... n ... (sumEvens (- n 1)) ...)]
;;     [else (... (sumEvens (- n 1)) ...)]))

(define (sumEvens n)
  (cond
    [(not (integer? n)) (error "not valid for non-integers")]
    [(< n 0) (error "not valid for negative numbers")]
    [(= n 0) 0]                                  ; base case
    [(myEven n) (+ n (sumEvens (- n 1)))]        ; n is even: add it
    [else (sumEvens (- n 1))]))                  ; n is odd: skip it


(sumEvens 4)
(sumEvens 5)
(sumEvens 10)



;; countMultiples
;; Contract: countMultiples : number (n) number (k) -> number
;; Purpose : counts how many numbers in [1, n] are divisible by k

(check-expect (countMultiples 10 3) 3)    ; 3, 6, 9
(check-expect (countMultiples 20 5) 4)    ; 5, 10, 15, 20
(check-expect (countMultiples 4 7) 0)
(check-expect (countMultiples 0 3) 0)

;; Template:
;; (define (countMultiples n k)
;;   (cond
;;     [(= n 0) ...]
;;     [(= (remainder n k) 0) (... (countMultiples (- n 1) k) ...)]
;;     [else (... (countMultiples (- n 1) k) ...)]))

(define (countMultiples n k)
  (cond
    [(= n 0) 0]                                                  ; base case
    [(= (remainder n k) 0) (+ 1 (countMultiples (- n 1) k))]    ; n counts
    [else (countMultiples (- n 1) k)]))                         ; n does not

(countMultiples 100 7)   ; -> 14




;; repeatString - recursion that builds a STRING
;; Contract: repeatString : String number -> String
;; Purpose : puts n copies of s one after the other

(check-expect (repeatString "hi" 3) "hihihi")
(check-expect (repeatString "ab" 1) "ab")
(check-expect (repeatString "hi" 0) "")

;; Template:
;; (define (repeatString s n)
;;   (cond
;;     [(= n 0) ...]
;;     [else (... s ... (repeatString s (- n 1)) ...)]))

(define (repeatString s n)
  (cond
    [(= n 0) ""]                                          ; base case: empty string
    [else (string-append s (repeatString s (- n 1)))]))   ; one copy + the rest

(repeatString "hi" 3)


(define BALL (circle 10 "solid" "red"))      ; 20 x 20 pixels




;; drawRow
;; Contract: drawRow : number -> image
;; Purpose : n balls side by side

(check-expect (drawRow 0) empty-image)
(check-expect (image-width (drawRow 3)) 60)
(check-expect (drawRow 2) (beside BALL BALL))

(define (drawRow n)
  (cond
    [(= n 0) empty-image]                     ; nothing to draw
    [else (beside BALL (drawRow (- n 1)))]))  ; one ball + the rest of the row

(drawRow 5)




;; drawStairs - uses drawRow as a helper
;; Contract: drawStairs : number -> image
;; Purpose : rows of 1, 2, ..., n balls on top of each other, left-aligned

(check-expect (drawStairs 0) empty-image)
(check-expect (image-width (drawStairs 4)) 80)
(check-expect (image-height (drawStairs 4)) 80)

(define (drawStairs n)
  (cond
    [(= n 0) empty-image]
    [else (above/align "left"
                       (drawStairs (- n 1))      ; the smaller stairs on top
                       (drawRow n))]))           ; the longest row at the bottom

(drawStairs 5)



;; target
;; Contract: target : number -> image
;; Purpose : n circles inside each other; circle i has radius 10 * i,
;;           odd circles are red, even circles are white

(check-expect (target 0) empty-image)
(check-expect (image-width (target 5)) 100)
(check-expect (target 1) (circle 10 "solid" "red"))

(define (target n)
  (cond
    [(= n 0) empty-image]
    [else (overlay (target (- n 1))                       ; smaller circles on top
                   (circle (* 10 n) "solid"
                           (if (odd? n) "red" "white")))]))

(target 5)






;; hasDigit - the answer is a boolean
;; Contract: hasDigit : number (n) number (d) -> boolean
;; Purpose : #true if the digit d (0-9) appears in n

(check-expect (hasDigit 4728 7) #true)
(check-expect (hasDigit 4728 5) #false)
(check-expect (hasDigit 9 9) #true)
(check-expect (hasDigit 1000 0) #true)

(define (hasDigit n d)
  (cond
    [(< n 10) (= n d)]                               ; one digit: is it d?
    [else (or (= (remainder n 10) d)                 ; last digit is d, or
              (hasDigit (quotient n 10) d))]))       ; d is in the rest




;; fibonacci : 1 1 2 3 5 8 13 ...
;; Contract: fibonacci : number -> number
;; Purpose : the nth fibonacci number

(check-expect (fibonacci 1) 1)
(check-expect (fibonacci 2) 1)
(check-expect (fibonacci 7) 13)
(check-expect (fibonacci 12) 144)
(check-error (fibonacci -5) "cannot be computed for non-positive numbers")

;; Template:
;; (define (fibonacci n)
;;   (cond
;;     [(<= n 0) ...]
;;     [(<= n 2) ...]
;;     [else (... (fibonacci (- n 1)) ... (fibonacci (- n 2)) ...)]))

(define (fibonacci n)
  (cond
    [(<= n 0) (error "cannot be computed for non-positive numbers")]
    [(<= n 2) 1]                                            ; two base cases
    [else (+ (fibonacci (- n 1)) (fibonacci (- n 2)))]))   ; two calls








;; a shrinking square
;; The world state (cw) is a number: the size of the square.

;; number->square : cw -> image
(define (number->square cw)
  (square cw "solid" "red"))


;; countdownSquare : WorldState (current state) -> WorldState (final state)
(define (countdownSquare start)
  (big-bang start
    [to-draw number->square]  ; cw -> image
    [on-tick sub1]            ; cw -> cw
    [stop-when zero?] ))        ; cw -> boolean

;(countdownSquare 100)


     
