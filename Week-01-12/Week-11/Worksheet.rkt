; Worksheet 1:

; Purpose : takes a list of words and a letter
; Contract: countStartsWith : list-of-strings String → Number

; Examples:
(check-expect (countStartsWith titles "H") 2)
(check-expect (countStartsWith titles "Z") 0)
(check-expect (countStartsWith (list) "H") 0)

; Function:

(define titles (list "Help" "Africa" "Hey Jude" "Yesterday"))

(define (countStartsWith alist w)
  (cond
    [(empty? alist) 0]
    [(string=? (string-ith (first alist) 0) w) (+ 1 (countStartsWith (rest alist) w))]
    [else (countStartsWith (rest alist) w)]))

; Worksheet 2:

; Purpose : takes a natural number n and creates list of the numbers from n down to 1.
; Contract: countDown : Number → LON

; Examples:

(check-expect (countDown 5) (list 5 4 3 2 1))
(check-expect (countDown 0)'())

; Function:


(define (countDown n)
  (cond
    [(= n 0) empty]
    [(< 0 n) (cons n (countDown (- n 1)))]))

; Worksheet 3:

; Purpose : The bar is red if n is even and blue if n is odd.
; Contract: drawBar  : Number → Image
; Contract: drawBars : LON → Image

; Examples:

(check-expect (drawBar 3) (rectangle 20 30 "solid" "blue"))
(check-expect (drawBars'()) empty-image)

; Function:
(define (drawBar n)
 (cond
  [(even? n) (rectangle 20 (* n 10) "solid" "red" )]
  [(odd?  n) (rectangle 20 (* n 10) "solid" "blue")]
))

(define (drawBars lon)
  (cond
    [(empty? lon) empty-image]
    [else (beside/align "bottom"
                        (drawBar (first lon))
                        (drawBars (rest lon)))]))

; Worksheet 4:

(define ali   (list 90 70))
(define ayse  (list 100 80 60))
(define can   (list 50))
(define deniz (list 80 90))

(define classA (list ali ayse))
(define classB (list can deniz))

(define mySchool (list classA classB))

; Purpose : that adds up all the grades in the school.
; Contract: sumSchool : list-of-classes → Number

; Examples:
(check-expect (sumStudent ali) 160)
(check-expect (sumClass classA) 400)
(check-expect (sumSchool mySchool) 620)

; Function:

(define (sumStudent alist)
  (cond
    [(empty? alist) 0]
    [else (+ (first alist) (sumStudent (rest alist)) )]))


(define (sumClass alist)
  (cond
    [(empty? alist) 0]
    [else (+ (sumStudent (first alist)) (sumClass (rest alist)) )]))


(define (sumSchool alist)
  (cond
    [(empty? alist) 0]
    [else (+ (sumClass (first alist)) (sumSchool (rest alist)) )]))
