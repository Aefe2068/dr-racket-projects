; Worksheet 1:

; Purpose : Design a recursive function named productDigit that takes a natural number and multiplies the digit/s of the given number.
; Contract: productDigit: number → number
; Function:

(define (productDigit n)
 (cond
  [(= n 0) 1]
  [(< 0 n) (* (remainder n 10) (productDigit (quotient n 10)))]
  ))

; Examples:

(check-expect (productDigit 123) 6)
(check-expect (productDigit 6412) 48)


; Worksheet 2:

; Purpose : Design a Racket function named countProperDivisor that takes a natural number and counts how many proper divisors it has. A proper divisor of a natural number
; is a divisor that is strictly less than the number.
; Contract: countProperDivisor: number → number
; Function:



  (define (countProperDivisor n)
  (countDivisors n (- n 1))
)

(define (countDivisors n d)
  (cond
    [(= d 0) 0]
    [(= (remainder n d) 0)
     (+ 1 (countDivisors n (- d 1)))]
    [else
     (countDivisors n (- d 1))]))

; Examples :
(check-expect (countProperDivisor 32)5)
