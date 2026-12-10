; Practice 1:
; Purpose : consumes a list of strings (los) and produces a list of numbers containing the length of each string in los.

; Function:

(define (word-lengths los)
  (map string-length los))

; Example :
(check-expect (word-lengths empty) empty)
(check-expect (word-lengths (list "racket")) (list 6))
(check-expect (word-lengths (list "hi" "" "lambda")) (list 2 0 6))



; Practice 2:
; Purpose : consumes a list of strings (los) and produces a single string by concatenating all the strings in los in order.

; Example :
(check-expect (combine-words empty) "")
(check-expect (combine-words (list "racket")) "racket")
(check-expect (combine-words (list "lam" "b" "da")) "lambda")

; Function:

(define (combine-words los)
  (foldr string-append "" los))



; Practice 3:
; Purpose :  consumes a list of numbers (lon) and produces a list containing only the negative numbers in lon.

; Example :
(check-expect (only-negatives empty) empty)
(check-expect (only-negatives (list 3 0 5)) empty)
(check-expect (only-negatives (list -2 7 0 -9)) (list -2 -9))

; Function:

(define (only-negatives lon)
  (filter negative? lon))



; Practice 4:
; Purpose : consumes a list of strings (los) and produces a list containing only the strings in los that have strictly more than 4 characters

; Example :
(check-expect (long-words empty) empty)
(check-expect (long-words (list "cat" "tree")) empty)
(check-expect (long-words (list "apple" "dog" "racket" "four"))(list "apple" "racket"))
              
; Function:

(define (long-word? x)
  (< 4 (string-length x)))

(define (long-words los)
  (filter long-word? los))



; Practice 5:
; Purpose : consumes a list of integers (loi) and produces the product of all odd numbers in loi. If there are no odd numbers in the list, it should produce 1.

; Example :
(check-expect (product-of-odds empty) 1)
(check-expect (product-of-odds (list 2 4 6)) 1)
(check-expect (product-of-odds (list 3 4 5)) 15)
(check-expect (product-of-odds (list -3 2 7)) -21)

; Function:

(define (product-of-odds loi)
  (foldr * 1 (filter odd? loi)))



; Practice 6:
; Example :
(check-expect (add-one-all empty) empty)
(check-expect (add-one-all (list 5)) (list 6))
(check-expect (add-one-all (list -1 0 2.5)) (list 0 1 3.5))

; Function:

(define (add-one-all lon)
  (map add1 lon))



; Practice 7:
; Example :
(check-expect (only-non-empty empty) empty)
(check-expect (only-non-empty (list "" "")) empty)
(check-expect (only-non-empty (list "hi" "" " " "racket"))(list "hi" " " "racket"))

; Function:

(define (non-empty? s)
  (> (string-length s) 0))

(define (only-non-empty los)
  (filter non-empty? los))

; Practice 8:
; Example :
(check-expect (shout-all empty) empty)
(check-expect (shout-all (list "hey" "kuzen")) (list "hey!" "kuzen!"))

; Function:

(define (ekle s)
  (string-append s "!"))

(define (shout-all los)
  (map ekle los))



; Practice 9:
; Example :

; Function:


; Practice 10:
; Example :
(check-expect (abs-of-negatives empty) empty)
(check-expect (abs-of-negatives (list 4 0 7)) empty)
(check-expect (abs-of-negatives (list -3 5 0 -8)) (list 3 8))

; Function:

(define (abs-of-negatives lon)

(map abs (filter negative? lon)))

