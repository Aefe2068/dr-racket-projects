
;;=====================================================================
;; QUESTION 1 - collatzSteps
;; =====================================================================
;; The Collatz rule for a positive integer n:
;;   - if n is even, the next number is n / 2
;;   - if n is odd,  the next number is 3n + 1
;; Starting from any n, we always seem to reach 1 in the end.
;;   6 -> 3 -> 10 -> 5 -> 16 -> 8 -> 4 -> 2 -> 1      (8 steps)
;;
;; Design a function collatzSteps that takes a positive integer n and
;; returns how many steps it takes to reach 1.
;;   (collatzSteps 1) -> 0
;;   (collatzSteps 6) -> 8
;; Zero, negative numbers and non-integers are not allowed: give the error
;;   "valid only for positive integers"
;;
;; Hint: this recursion does not always go DOWN by one. The "smaller"
;;       problem is simply the NEXT number in the sequence.
;;       even? checks whether a number is even.


;*********************************************************************************************

;; ---------------------------------------------------------------------
;; SOLUTION 1 - collatzSteps
;; ---------------------------------------------------------------------
;; Contract: collatzSteps : number (n) -> number
;; Purpose : the number of Collatz steps needed to go from n to 1

(check-expect (collatzSteps 1) 0)
(check-expect (collatzSteps 2) 1)      ; 2 -> 1
(check-expect (collatzSteps 6) 8)      ; 6 3 10 5 16 8 4 2 1
(check-expect (collatzSteps 7) 16)
(check-error (collatzSteps 0) "valid only for positive integers")
(check-error (collatzSteps -4) "valid only for positive integers")
(check-error (collatzSteps 2.5) "valid only for positive integers")

;; Template:
;; (define (collatzSteps n)
;;   (cond
;;     [(or (not (integer? n)) (< n 1)) ...]
;;     [(= n 1) ...]
;;     [(even? n) (... (collatzSteps (/ n 2)) ...)]
;;     [else (... (collatzSteps (+ (* 3 n) 1)) ...)]))

(define (collatzSteps n)
  (cond
    [(or (not (integer? n)) (< n 1))
     (error "valid only for positive integers")]
    [(= n 1) 0]                                        ; base case: already at 1
    [(even? n) (+ 1 (collatzSteps (/ n 2)))]           ; one step + the rest
    [else (+ 1 (collatzSteps (+ (* 3 n) 1)))]))        ; one step + the rest

(collatzSteps 27)   ; -> 111

;; How it runs:
;; (collatzSteps 6)
;; = (+ 1 (collatzSteps 3))
;; = (+ 1 (+ 1 (collatzSteps 10)))
;; = ... (one + 1 for every arrow in 6 3 10 5 16 8 4 2 1)
;; = 8
;;
;; Note: here the input does NOT always get smaller (3 -> 10 -> 5 -> 16).
;; Nobody has ever proved that this recursion stops for EVERY n
;; (the Collatz conjecture is still open), but it has been checked
;; by computers for extremely large numbers.


;; =====================================================================
;; QUESTION 2 - countDigits
;; =====================================================================
;; Design a function countDigits that takes a natural number n and
;; returns how many digits it has.
;;   (countDigits 4728) -> 4
;;   (countDigits 0)    -> 1
;; Negative numbers are not allowed: give the error
;;   "not valid for negative numbers"
;;
;; Hint: compare with sumDigits (Question 1). What changes?


;; ---------------------------------------------------------------------
;; SOLUTION 2 - countDigits
;; ---------------------------------------------------------------------
;; Contract: countDigits : number (n) -> number
;; Purpose : how many digits n has

(check-expect (countDigits 0) 1)
(check-expect (countDigits 7) 1)
(check-expect (countDigits 45) 2)
(check-expect (countDigits 4728) 4)
(check-expect (countDigits 1000) 4)
(check-error (countDigits -5) "not valid for negative numbers")

;; Template:
;; (define (countDigits n)
;;   (cond
;;     [(< n 0) ...]
;;     [(< n 10) ...]
;;     [else (... (countDigits (quotient n 10)) ...)]))

(define (countDigits n)
  (cond
    [(< n 0) (error "not valid for negative numbers")]
    [(< n 10) 1]                                  ; base case: one digit
    [else (+ 1 (countDigits (quotient n 10)))]))  ; this digit + the rest

(countDigits 4728)   ; -> 4

;; Note: the only difference from sumDigits is WHAT we add for each
;; digit: in sumDigits the digit itself, here just 1.
;; Also, the base case is 1, not 0: the number 0 has one digit.


;; =====================================================================
;; QUESTION 3 - ;INTERACTIVE PROGRAM
;; =====================================================================

;INTERACTIVE PROGRAM
;number->square: cw ---> image
(define (number->square cw)
  (square cw "solid" "red"))



;reset: cw (WorldState) ke (key event) ---> cw
(define (reset cw ke)
  (cond
  ((string=? ke "s") 100)
  ; ((string=? ke "m") 50)
  ;((string=? ke "q") 1)
  (else cw)))

; ;fifty? : number --> boolean
; (define (fifty? n)
;   (= n 50))
; 
; ;sub5: number --> number
; (define (sub5 n)
;   (- n 5))


;WorldState (cw) ---> WorldState(cw)
(big-bang 100
    [to-draw number->square] ; cw --> image
    [on-tick sub1]           ; cw --> cw 
    [stop-when zero?]        ; cw --> boolean
    [on-key reset])          ; cw ke --> cw




;*****************************************************************************************
(define BACKGROUND (empty-scene 100 100))
(define DOT (circle 3 "solid" "red"))
;place-dot-at: cw (WorldState) ---> image
(define (place-dot-at cw)
  (place-image DOT 50 cw BACKGROUND))



;stop: cw (CurrentWorld) ke (key event:string) ---> cw
(define (stop cw ke)
  (cond
    ((string=? ke "m") 50)
    ((string=? ke "s") 100)
    (else  cw)))


; CurrentWorld Number Number String -> CurrentWorld
; places the ball at the x-coordinate if the given me is "button-down" 
(define (hyper cw x y me)
  (cond
    [(string=? "button-down" me) y]
    [else cw]))

;cw ---> cw
(define (main cw)
  (big-bang cw
    [to-draw place-dot-at]  ;cw ---> image
    [on-tick sub1]          ;cw ---> cw
    [stop-when zero?]       ;cw ---> boolean 
    [on-key stop]           ;cw ke ---> cw
    [on-mouse hyper]))      ;cw x y me ---> cw
(main 100)
