; Exercise 1

; Contract: findAvg number -> number
; Purpose : The function finds the average of given two numbers.

; Examples:
(check-expect (findAvg 10 20) 15)

; Function:

(define (findAvg num1 num2)
  (/  (+ num1 num2) 2))



; Exercise 2

; Contract: myFunc number -> number
; Purpose : The function calculate the following formula using findAvg function that is defined above.

; Examples:
(check-expect (myFunc 3 2 1) 2)

; Function:

(define (myFunc x y n)
  (/ (+ (expt x n) (expt y n)) (/ (+ x y) 2)))



