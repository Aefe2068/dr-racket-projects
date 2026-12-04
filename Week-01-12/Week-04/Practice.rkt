; Practice 1 :

; Purpose : to convert average notes to point depend on 1
; Contract: calcWeight: number (mg) number (fg) -> number

; Example :

(check-expect (calcWeight 100 100) 1.0)
(check-expect (calcWeight 70 40) 0.6)
(check-expect (calcWeight 35 35) 0.4)
(check-expect (calcWeight 110 110) "not defined value")

; Function :

(define (calcWeight mg fg)
  (cond
    [(and (<= 60 (/ (+ mg fg) 2)) (<= (/ (+ mg fg) 2) 100)) 1.0]
    [(and (<= 40 (/ (+ mg fg) 2)) (<= (/ (+ mg fg) 2) 59)) 0.6]
    [(and (<= 0 (/ (+ mg fg) 2)) (<= (/ (+ mg fg) 2) 39)) 0.4]
    [else "not defined value"]
    ))



; Practice 2 :

; Purpose : The function calculates the term grade of each student.
; Contract: calcTermGrade: number (mg) number (fg) number (pg) -> number

; Example :

(check-expect (calcTermGrade 40 50 60) 44.2)
; Function:

(define (calcTermGrade mg fg pg)
  (+ (* mg 0.3) (* fg 0.5) (* pg (calcWeight mg fg) 0.2)))

 
