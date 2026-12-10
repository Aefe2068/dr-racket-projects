; Worksheet 1:

; Purpose : takes a list of numbers and multiplies the numbers in the list.
; Contract: productNums : LON → Number

; Example :

(check-expect (productNums (list 1 2 3 4 5)) 120)
(check-expect (productNums (list 2 10 7)) 140)
(check-expect (productNums (list 5 0 3)) 0)
(check-expect (productNums (list)) 1)

; Function:

(define (productNums LON)
  (cond
    [(empty? LON) 1]
    [else (* (first LON) (productNums (rest LON)))]
    ))

; Worksheet 2:

; Purpose : takes a list of numbers and constructs the list of the positive numbers (numbers greater than 0).
; Contract: positiveList : LON → LON

; Example :

(check-expect (positiveList (list -1 2 0 4 -5 6)) (list 2 4 6))
(check-expect (positiveList (list -1 -3 0))'())
(check-expect (positiveList (list 12 16 100)) (list 12 16 100))

; Function:

(define (positiveList LON)
  (cond
    [(empty? LON) empty]
    [else (if
           (positive? (first LON))
            (cons (first LON) (positiveList (rest LON)))
           (positiveList (rest LON))
           )]))

; Worksheet 3:

(define-struct SONG (title artist duration))

; Constructors:

(define s1 (make-SONG "Africa" "TOTO" 295))
(define s2 (make-SONG "Hey Jude" "The Beatles" 431))
(define s3 (make-SONG "Bohemian" "Queen" 354))
(define s4 (make-SONG "Yesterday" "The Beatles" 125))

; Selector:

(SONG-title s1) ; "Africa"

; Predicate:

(SONG? s1) ; #true

(define mySongs (list s1 s2 s3 s4))

; Purpose : takes a list of songs and a title and produces the artist of that song, or #false if it is not in the list.
; Contract: findArtist : LOS String → String/false

; Example :

(check-expect (findArtist mySongs "Yesterday") "The Beatles")
(check-expect (findArtist mySongs "Thriller") #false)

; Function:

(define (findArtist LOS atitle)
  (cond
    [(empty? LOS) #false]
    [(string=? (SONG-title (first LOS)) atitle) (SONG-artist (first LOS))]
    [else (findArtist (rest LOS) atitle)]
  ))
