; Worksheet 1:

(define myPlaylist (list "Africa" "Hey Jude" "Yesterday" "Help"))

; Purpose : takes a playlist and a title and removes that song from the playlist.
; Contract: removeSong : list-of-strings String → list-of-strings

; Example :

(check-expect (removeSong myPlaylist "Hey Jude") (list "Africa" "Yesterday" "Help"))

; Function:

(define (removeSong alist sname)
  (cond
    [(empty? alist) empty]
    [(string=? (first alist) sname) (removeSong (rest alist) sname)]
    [else (cons (first alist) (removeSong (rest alist) sname))]))

; Purpose : takes a playlist and produces it in reverse order. Use append.
; Contract: reversePlaylist : list-of-strings → list-of-strings

; Example :

(check-expect (reversePlaylist myPlaylist) (list "Help" "Yesterday" "Hey Jude" "Africa"))

; Function:

(define (reversePlaylist alist)
  (cond
    [(empty? alist) empty]
    [else (append (reversePlaylist (rest alist)) (list (first alist)))]))


; Worksheet 2:

; Contract: transform : (X -> Y) (listof X) -> (listof Y)
; Purpose : applies f to every item of the list

; Example :

(check-expect (transform sqr (list 1 2 3)) (list 1 4 9))

; Function:

(define (transform f alist)
  (cond
    [(empty? alist) empty]
    [else (cons (f (first alist))
                (transform f (rest alist)))]))

; Contract: doubleAll : (listof Number) -> (listof Number)
; Purpose : doubles every number

; Example :

(check-expect (doubleAll (list 1 2 3)) (list 2 4 6))

; Function:

(define (doubleAll alon)
  (transform (lambda (x) (* 2 x)) alon))

; Contract: checkEven : (listof Number) -> (listof Boolean)
; Purpose : tells for every number whether it is even
; Example :

(check-expect (checkEven (list 1 2 3)) (list #false #true #false))

; Function:

(define (checkEven alon)
  (transform even? alon))

; Worksheet 3:

(define-struct song (title artist duration))
(define s1 (make-song "Africa" "TOTO" 295))
(define s2 (make-song "Hey Jude" "The Beatles" 431))
(define s3 (make-song "Bohemian Rhapsody" "Queen" 354))
(define s4 (make-song "Yesterday" "The Beatles" 125))
(define mySongs (list s1 s2 s3 s4))

; Purpose : produces the list of the titles.
; Contract: allTitles : LOS → list-of-strings

; Example :

(check-expect (allTitles (list s1 s4)) (list "Africa" "Yesterday"))

; Function:

(define (allTitles alist)
  (map song-title alist))


; Purpose : keeps the songs longer than 300 s.
; Contract: longSongs : LOS → LOS

; Example :

(check-expect (longSongs mySongs) (list s2 s3))

; Function:

(define (longSongs alist)
  (filter (lambda (x) (< 300 (song-duration x))) alist))

 
; Purpose : adds up the durations of the songs by an artist.
; Contract: artistTime : LOS String → Number

; Example :

(check-expect (artistTime mySongs "The Beatles") 556)

; Function:

(define (artistTime alist s)
  (foldr + 0
         (map song-duration
              (filter (lambda (x) (string=? s (song-artist x))) alist))))

; Worksheet 4:

; Purpose : takes a list of song durations and the time already played (the accumulator) and produces the start time of each song.
; Contract: startTimes : LON number -> LON

; Example :

(check-expect (startTimes (list 295 431 354 125) 0) (list 0 295 726 1080))

; Function:

(define (startTimes alist acc)
  (cond
    [(empty? alist) empty]
    [else (cons acc (startTimes (rest alist) (+ acc (first alist))))]))


; Purpose : takes a playlist and the songs seen so far, reversed (the accumulator), and reverses the playlist without append.
; Contract: reverseAcc : list-of-strings list-of-strings → list-of-strings

; Example :

(check-expect (reverseAcc myPlaylist '())(list "Help" "Yesterday" "Hey Jude" "Africa"))

; Function:

(define (reverseAcc alist acc)
  (cond
    [(empty? alist) acc]
    [else (reverseAcc (rest alist) (cons (first alist) acc))]))

