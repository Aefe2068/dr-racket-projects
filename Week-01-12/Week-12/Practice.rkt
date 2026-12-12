; Practice 1:

(define-struct CDs ( artist genre price))

; Contructors:

(define cd1 (make-CDs "Ali" "Arabesk" 20))
(define cd2 (make-CDs "Selim" "Halk" 50))
(define cd3 (make-CDs "Efe" "Pop" 25))
(define cd4 (make-CDs "Ahmet" "Rap" 60))

; Selectors :

(CDs-artist cd1)
(CDs-genre cd2)
(CDs-price cd3)

; Predicates:

(CDs? cd1)
(CDs? (CDs-artist cd1))


(define loCD (list cd1 cd2 cd3 cd4))

; Purpose : produces a music album collection of only those CDs whose genre is g.
; Contract: fgenre : loCD string (g) -> loCD

; Examples:

(check-expect (fgenre loCD "Arabesk") (list cd1))
(check-expect (fgenre loCD "Pop") (list cd3))
(check-expect (fgenre loCD "Jazz") empty)

; Function:

(define (fgenre alist g)
  (filter (lambda (c) (string=? g (CDs-genre c))) alist))



; Purpose : produces total price value of mac.
; Contract: totalprice : loCD  -> number

; Examples:

(check-expect (totalprice loCD ) 155)

; Function:

(define (totalprice alist)
  (foldr + 0 (map CDs-price alist)))



; Purpose : produces a list containing all the artist names of CDs.
; Contract: artistList : loCD -> loCD

; Examples:

(check-expect (artistList loCD) (list "Ali" "Selim" "Efe" "Ahmet"))


; Function:

(define (artistList alist)
  (map CDs-artist alist))
