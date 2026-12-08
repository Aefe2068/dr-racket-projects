; Practice 1:

; Purpose : Euler's number sum
; Convert : finde: number -> number
; Function:

(define (factorial n)
  (cond
    [(= n 0) 1]
    [(> n 0) (* n (factorial (- n 1)))]))


(define (finde n)
 (cond
   [(= 0 n) 1]
   [(< 0 n) (+ (/ 1 (factorial (- n 1))) (finde (- n 1)))]
   ))

; Example:

(finde 10)


; Practice 2:

; Purpose : to find greatest common divisor for two integers
; Convert : gcd1: number (l) number (k)-> number
; Function:

(define (gcd1 l k)
  (cond
    ((< k l) (gcd1 k l))
    ((or (= l 1) (= 0 (modulo k l))) l)
    (else (gcd1 l (- k l)))))

; Example:

(gcd1 12 4)
