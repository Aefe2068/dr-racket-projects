; Practice 1:

; Purpose : Design a Racket function named multiply that consumes two positive integers, n and m. The function multiplies n by m. Note: Use the + or - operators.
; Contract: number (n) (m) -> number
; Function:

(define (multiply n m)
  (cond
    ((= m 0) 0)
    ((< 0 m) (+ n (multiply n (- m 1))))))

; Examples:

(check-expect (multiply 5 3)15)
(check-expect (multiply 15 45)675)


; Practice 2:

; Purpose : Design a Racket function named sumSqrOfDivByM that consumes two positive integers, n and m. The function checks the numbers between 1 and n. If it is divisible by m, then sum the squre of those numbers.
; Contract: number (n) (m) -> number
; Function:

(define (sumSqrOfDivByM n m)
  (cond
    ((= 1 n) 0)
    ((< 1 n) (if (= (remainder n m) 0) (+ (sqr n) (sumSqrOfDivByM (- n 1) m))
                 (sumSqrOfDivByM (- n 1) m)
                 ))))
  
; Examples:

(check-expect (sumSqrOfDivByM 6 2) 56)
(check-expect (sumSqrOfDivByM 10 3) 126)
