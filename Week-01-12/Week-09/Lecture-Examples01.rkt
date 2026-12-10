;************************************Review**************************************************


(define-struct movie (director genre name))
;movie is a structure like
;(make-movie string string string)
;director interp. director of movie
;genre interp. genre of movie
;name repr. the name of the movie

;Constructor
(define m1 (make-movie "George Lucas" "action" "StarWars"))
(define m2 (make-movie "James Cameron" "action" "Avatar"))
(define m3 (make-movie "Hayao Miyazaki" "anime" "My Neighbor Totoro"))
(define m4 (make-movie "Jake Kasdan" "comedy" "Jumanji"))
(define m5 (make-movie "Jon Favreau" "action" "Mandolorian"))

;Selector:
(movie-director m1) ;""George Lucas""
(movie-genre m2) ;"action
(movie-director (make-movie "Hayao Miyazaki" "anime" "Castle in the Sky")) ;"Hayao Miyazaki"
(movie-name m4) ;"Jumanji"



;Predicate
(movie? m1) ; #true
(movie? "42") ;#false

;Contract: findDirector: movie genre --> string/#false
;Purpose: to show the director name of given movie if genre is equal to given genre, otherwise give an false

















(check-expect (findDirector m1 "comedy") #false)
(check-expect (findDirector m2 "anime") #false)
(check-expect (findDirector m4 "comedy") "Jake Kasdan")

;Template:
; (define (findDirector amovie genre)
;   (cond
;   ((string=? (movie-genre amovie) genre)....(movie-director amovie)... (movie-genre amovie)....)
;   (else .... ))


;Function:
(define (findDirector amovie genre)
  (cond
  ((string=? (movie-genre amovie) genre)(movie-director amovie))
  (else #false)))

(findDirector m2 "anime")
(findDirector m4 "comedy")





;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define SCN (empty-scene 500 500))
(define rad 20)
(define-struct ball (loc color))
;ball is a structure like
;(make-ball posn string)
;loc is a posn structure that represents position of oyball
;color is the color of image

;Constructor
(define b1 (make-ball (make-posn 0 0) "red"))
(ball-loc b1) ; (make-posn 0 0)
(posn-x (make-posn 0 0)) ;0
(posn-x (ball-loc b1)) ; 0

(define b2 (make-ball (make-posn 50 50) "blue"))

(define pos1 (make-posn 100 50))
(define b3 (make-ball pos1 "black"))

(define pos2 (make-posn 200 200))
(define b4 (make-ball pos2 "green"))
(define b5 (make-ball (make-posn 25 50) "yellow")) 

;Selectors
(ball-loc b1)  ;(make-posn 0 0)
(ball-loc b2)  ;(make-posn 50 50)

(posn-x (ball-loc b1)) ; 0
(posn-y (ball-loc b2)) ; 50
(ball-color b1) ; "red"

(ball-loc b4) ; pos2 : (make-posn 200 200)
(posn-y (ball-loc b4)) ; 200

(ball-color b4); "green"
(posn-x (ball-loc b3)) ; 100

;Predicate
(ball? b1) ; #true
(posn? b1) ; #false
(posn? (make-posn 100 100)) ; #true
(posn? (ball-loc b1)) ;#true



;drawBall: ball ---> image
;purpose: draw ball on scene

(define (drawBall aball)
  (place-image (circle rad "solid" (ball-color aball)) ;image
               (posn-x (ball-loc aball)) ;x of ball
               (posn-y (ball-loc aball)) ;y of ball
               SCN)) ;scene

;change: ball---> ball
;purpose: change the position with 2 pixels from top and left




(define (change aball)
     (make-ball (make-posn (+ 2 (posn-x (ball-loc aball)))
                           (+ 2 (posn-y (ball-loc aball))))
                (ball-color aball)))


;check: ball ke---> ball
;ke can be:
;y for yellow
;o for orange
;r for red
;p for pink
;change the color of ball











(define (check aball ke)
  (cond
  ((key=? ke "y") (make-ball (ball-loc aball) "yellow"))
  ((key=? ke "o") (make-ball (ball-loc aball) "orange"))
  ((key=? ke "r") (make-ball (ball-loc aball) "red"))
  ((key=? ke "p") (make-ball (ball-loc aball) "pink"))
  (else aball)))


;ball (cw)---> ball (cw)
(define (main init)
  (big-bang init
           (to-draw drawBall) ;ball --> image
           (on-tick change)   ;ball--> ball
           (on-key check)))   ;ball ke --> ball


;(define b1 (make-ball (make-posn 0 0) "red"))
(main b1)


;;;;;;;;;;;;;;;;;;;;;LIST;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Data Definition:
;listOfNames is one of
;'()
;(cons string listOfNames)
;             (cons string listOfNames)
;                           (cons string listOfNames)
;                                           '()

;constructor
(cons "ali" (cons "veli" '()))
(define l1 (list "veli" "ali" "ayse" "tuuba" "mehmet"))
(define l2 (list "veli" "tuuba"))
(define l3 (cons "ayse" (cons "tuuba" (cons "ali" empty))))
(define l5 (list "ayse" "tuuba" "ali"))
(define l4 '("ali" "veli" "ayse")) ;(list "ali" "veli" "ayse")

;selector
(first l1) ;"veli"
(rest l1) ; (list "ali" "ayse" "tuuba" "mehmet")
(rest l2) ; (list "tuuba")

(first l1) ;"veli"
(first (rest l1)) ;"ali"
(first (rest (rest l1))) ;"ayse"
(first (rest (rest (rest l1)))) ;"tuuba"
(first (rest (rest (rest (rest l1))))) ;"mehmet"



;predicator;
(cons? l1)    ;#true
(list? l1)    ;#true
(cons? "ali") ;#false
(list? l3) ;#true
(cons? l3) ;#true


;findName: listOfNames -> Boolean
; determines whether "ali" occurs on alon
;(define (findName alon) #true)






;Examples:
(check-expect (findName l1) #true)
(check-expect (findName l2) #false)
(check-expect (findName l3) #true)

;Template:
; (define (findName alon)
; (cond
; ((empty? alon) ....)
; ((string=? (first alon) "ali") ....)
; (else (findName (rest alon))....)))


;Functions:
(define (findName alon)
(cond
((empty? alon) #false)
((string=? (first alon) "ali") #true)
(else (findName (rest alon)))))


(findName l1)
; ;(define l1 (list "veli" "ali" "ayse" "tuuba" "mehmet"))
; (findName l1)
; (findName (list "ali" "ayse" "tuuba" "mehmet"))
; #true


; ;(define l2 (list "veli" "tuuba"))
; (findName l2)
; (findName (list "tuuba"))
; (findName (list))
; #false


(findName l3)

;**********************************************************************

; findNameV2: listOfNames name -> Boolean
; determines whether given name occurs on alon
;(define (findNameV2 alon name) #true)
(check-expect (findNameV2 l1 "ali") #true)
(check-expect (findNameV2 l2 "ali" ) #false)
(check-expect (findNameV2 l2 "ayse") #false)

; (define (findNameV2 alon name)
; (cond
; ((empty? alon) ....)
; ((= (first alon) name) ....)
; (else (find (rest alon))....)))


(define (findNameV2 alon name)
(cond
((empty? alon) #false)
((string=? (first alon) name) #true)
(else (findNameV2 (rest alon) name))))


(findNameV2 l1 "ali")
(findNameV2 l2 "veli")
(findNameV2 l3 "ayse")

;**********************************************************************

