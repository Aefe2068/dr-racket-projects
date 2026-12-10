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
