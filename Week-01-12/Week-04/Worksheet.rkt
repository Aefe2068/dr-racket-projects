
; Worksheet 1 :

; Purpose : takes one parameter, the radius, and draws a solid red circle with that radius.
; Contract: drawCircle: number (radius) → image

; Function:

(define (drawCircle radius)
  (circle radius "solid" "red"))

; Purpose : takes two parameters, the radius and the color, and draws a solid circle with the given radius and color. 
; Contract: drawCircle2: number (radius) String (color) →image

; Function:

 (define (drawCircle2 radius color)
  (circle radius "solid" color))

; Tests :

   (drawCircle2 15 "blue")
   (drawCircle 15)


; Worksheet 2 :

; Purpose : takes a number between 1–12 (a month) and produces the semester of that month. If the number is not in that range, report an error.
; Contract: findSemester: number (month) →String

; Example :

(check-expect (findSemester 4) "Spring")
(check-expect (findSemester 1) "Fall")

; Function:

 (define (findSemester month)
  (cond
    [(or (<= month 0) (> month 12)) "Invalid"]
    [(and (>= month 2) (<= month 6)) "Spring"]
    [(and (>= month 7) (<= month 8)) "Summer"]
    [else "Fall"]))


; Worksheet 3 :

(define (extraUsage usg)
  (cond
    [(and (<= 0 usg) (<= usg 150)) 0]
    [(< 150 usg) (electricityBill usg)]
    [else "Invalid"]
    ))

(define (electricityBill usg)
  (+ 400 (* (- usg 150) 4)))

; Tests :

  (extraUsage 120)
  (extraUsage 162.5)  
  
                        
 ; Worksheet 4 :
