
;NAME: AHMET ;SURNAME : EFE
;ID : 125200099



;Given code
(require 2htdp/image)
(require 2htdp/universe)
;constants
(define W 800) ; width of the scene
(define H 600) ; height of the scene
(define LIFE 30) ; a new spark lives for 30 ticks


(define DIRECTIONS
(list (make-posn 6 0) (make-posn -6 0) (make-posn 0 6) (make-posn 0 -6)
(make-posn 4 4) (make-posn 4 -4) (make-posn -4 4) (make-posn -4 -4)))

(define BACKGROUND
(place-image (rectangle W 40 "solid" "darkslategray")
(/ W 2) (- H 20)
(rectangle W H "solid" "midnightblue")))
;the 8 directions a spark can fly in: (make-posn dx dy)












;QUESTION 1

(define-struct spark (x y dx dy life color))

;A spark is a structure: (make-spark Number Number Number Number Number String)
;(make-spark x y dx dy life color)
; x, y   : position of the spark (Number)
; dx     : pixels moved to the right in one tick (Number)
; dy     : pixels moved down in one tick (Number)
; life   : how many ticks the spark will still live (Number)
; color  : color of the spark (String)



;Constructor

(define S1 (make-spark 400 300 6 0 30 "red"))
(define S2 (make-spark 100 100 0 -6 1 "gold"))
(define S3 (make-spark 200 250 -4 4 15 "deepskyblue"))

;Selector
(spark-x S1)
(spark-dx S3)
(spark-color S2)

;Predicate
(spark? S1)
(spark? 400)


;list of spark (LOS)::A LOS is either empty or (cons spark LOS)

(define LOS (list S1 S2 S3))

;selector

(first LOS)

;predicate
(list? LOS)



;*****************************************************************************;

;QUESTION 2
;PART A

;contract: drawSpark : spark--> Image
;purpose: draws a spark as a solid circle in its color.

;examples

(check-expect (drawSpark S1) (circle 7 "solid" "red"))
(check-expect (drawSpark S2) (circle 1 "solid" "gold"))

;template


; (define (drawSpark aspark)
;   (... (spark-life aspark) ... (spark-color aspark)))





;function

(define (drawSpark aspark)
  (circle (+ 1 (quotient (spark-life aspark) 5)) "solid" (spark-color aspark)))

(drawSpark S1)



;PART B


;contract: moveSpark : spark--> spark,
;purpose: takes a spark and returns the spark one tick later:
;x goes up by dx, y goes up by dy, dy goes up by 1 (gravity)
;and life goes down by 1.

;examples

(check-expect (moveSpark S1) (make-spark 406 300 6 1 29 "red"))
(check-expect (moveSpark S2) (make-spark 100 94 0 -5 0 "gold"))
(check-expect (moveSpark S3) (make-spark 196 254 -4 5 14 "deepskyblue"))

;template


; (define (moveSpark aspark2)
;    (... (spark-x aspark2) ... (spark-y aspark2)
;    ... (spark-dx aspark2) ... (spark-dy aspark2)
;     ... (spark-life aspark2) ... (spark-color aspark2) ...))



;function

(define (moveSpark aspark2)
  (make-spark (+ (spark-x aspark2) (spark-dx aspark2))
              (+ (spark-y aspark2) (spark-dy aspark2))
              (spark-dx aspark2)
              (+ 1 (spark-dy aspark2))
              (- (spark-life aspark2) 1)
              (spark-color aspark2)))

(moveSpark S1)


;PART C

;contract: alive?: spark--> boolean
;purpose : to check if the life of a spark is bigger than zero


;examples
(check-expect (alive? S1) #true)    
(check-expect (alive? S2) #true)
(check-expect (alive? (moveSpark S2)) #false)


;template

; (define (alive? aspark3)
;   (cond
;     ((> (spark-life aspark3) 0) ...)
;     (else ...)))




;function


(define (alive? aspark3)
  (cond
    ((> (spark-life aspark3) 0) #true)
    (else #false)))

(alive? S1)


;********************************************************************************************;


;QUESTION 3

;PART A







;contract: makeSparks : Number Number String List-of-posn --> LOS
;purpose : makes an explosion at (x, y): one new spark for every direction in dirs.


;examples

(check-expect (makeSparks 400 300 "red" empty) empty)
(check-expect (first (makeSparks 400 300 "red" DIRECTIONS))
(make-spark 400 300 6 0 30 "red"))



;template

; (define (makeSparks x y acolor adirs)
;   (cond
;     ((empty? adirs) ...)
;     (else(... x ... y ... acolor
;             ... (posn-x (first adirs)) ... (posn-y (first adirs))
;             ... (makeSparks x y acolor (rest adirs)) ...))))



;function


(define (makeSparks x y acolor adirs)
  (cond
    ((empty? adirs) empty)
    (else (cons (make-spark x y
                            (posn-x (first adirs))
                            (posn-y (first adirs))
                            LIFE
                            acolor)
                (makeSparks x y acolor (rest adirs))))))

(makeSparks 400 300 "red" DIRECTIONS)


;PART B


;Contract: placeSpark : spark Image → Image
;purpose (placeSpark): takes a spark and a scene and places the spark at its position on the scene.


;Contract: drawSparks : LOS → Image
;purpose (drawSparks) : places every spark of the list on BACKGROUND.



;examples


(check-expect (placeSpark S1 BACKGROUND)
              (place-image (circle 7 "solid" "red") 400 300 BACKGROUND))

(check-expect (drawSparks (list S1)) (placeSpark S1 BACKGROUND))

;template

 ; (define (placeSpark aspark scene)
;    (... (spark-x aspark) ... (spark-y aspark) ... (spark-life aspark)
;     ... (spark-color aspark) ... scene ...))
; 


; (define (drawSparks los)
;   (foldr placeSpark BACKGROUND los))



;function


(define (placeSpark aspark4 ascn)
  (place-image (drawSpark aspark4) (spark-x aspark4) (spark-y aspark4) ascn))

(placeSpark S1 BACKGROUND)



(define (drawSparks los)
  (foldr placeSpark BACKGROUND los))

(drawSparks LOS)
  



;PART C


;Contract: makeShow : Number → LOS
;purpose: makes n explosions at random places, joined with append.


;examples

(check-expect (makeShow 0) empty)
(check-random (makeShow 1)
              (makeSparks (random W) (random 400) "gold" DIRECTIONS))

;template


; (define (makeShow n)
;   (cond
;     ((= n 0) ...)
;     (else (... n ... (makeShow (sub1 n)) ...))))




;function


(define (makeShow n)
  (cond
    ((= n 0) empty)
    (else (append (makeSparks (random W) (random 400) (if (even? n) "red" "gold") DIRECTIONS) (makeShow (sub1 n))))))




;PART D

;Contract: countSparks : LOS Number → Number
;purpose : counts the sparks in a list with an accumulator.acc is how many
;sparks we have counted so far; we call it as (countSparks los 0).



;examples


(check-expect (countSparks (list S1 S2 S3) 0) 3)
(check-expect (countSparks (makeShow 5) 0) 40)




;template 

; (define (countSparks los1 acc)
;     (cond
;       ((empty? los1) ... acc ...)
;     (else (countSparks (rest los1) ... acc ...))))



;function


(define (countSparks los1 acc)
  (cond
    ((empty? los1) acc)
    (else (countSparks (rest los1) (+ 1 acc)))))

(countSparks LOS 0)





;************************************************************************************;



;QUESTION 4

;PART A


;Contract: tick-f : LOS → LOS
;purpose: moves every spark one tick (with map), then removes the sparks
;that are not alive (with filter).


;examples


(check-expect (tick-f (list S1 S2 S3)) (list (moveSpark S1) (moveSpark S3)))
(check-expect (tick-f (list S2)) empty)
(check-expect (tick-f empty) empty)




;template

 ; (define (tick-f alist3)
;    (filter ... (map ... alist3)))
; 


;function 

(define (tick-f alist3)
  (filter alive? (map moveSpark alist3 )))

(tick-f LOS)
  

;PART B

;Contract: mouse-f : LOS Number Number MouseEvent → LOS
;purpose: on "button-down", adds a gold explosion at the mouse position (x, y)
;to the list with append. Otherwise the list does not change.

;examples
(check-expect (countSparks (mouse-f (list S1) 50 60 "button-down") 0) 9)
(check-expect (mouse-f empty 50 60 "button-up") empty)



;template
 ; (define (mouse-f alist4 x y me)
;    (cond
;     [(string=? me "button-down") (... alist4 ... x ... y ...)]
;      [else ...]))
; 

;function 

(define (mouse-f alist4 x y me)
  (cond
    ((string=? me "button-down") (append (makeSparks x y "gold" DIRECTIONS) alist4))
    (else alist4)))

(mouse-f LOS 50 60 "button-down")
  


;PART C

;Contract: key-f : LOS KeyEvent → LOS
;purpose: adds colored explosions ("r", "g", "b") or the finale ("f"), clears the sky on "c", otherwise returns the list unchanged.

;examples

(check-expect (key-f (list S1 S2) "c") empty)
(check-expect (key-f (list S1 S2) "x") (list S1 S2))
(check-expect (countSparks (key-f (list S1) "r") 0) 9)

;template
;  (define (key-f alist5 ke)
;    (cond
;      [(key=? ke "r") ...]
;      [(key=? ke "g") ...]
;      [(key=? ke "b") ...]
;      [(key=? ke "f") ...]
;     [(key=? ke "c") ...]
;     [else ...]))


;function

(define (key-f alist5 ke)
  (cond
    ((key=? ke "r") (append (makeSparks (random W) (random 400) "red" DIRECTIONS) alist5))
    ((key=? ke "g") (append (makeSparks (random W) (random 400) "green" DIRECTIONS) alist5))
    ((key=? ke "b") (append (makeSparks (random W) (random 400) "blue" DIRECTIONS) alist5))
    ((key=? ke "f") (append (makeShow 5) alist5))
    ((key=? ke "c") empty)
    (else alist5)))

(key-f LOS "r")


;PART D

;Contract: draw-f : LOS → Image
;purpose: draws the sparks on BACKGROUND and writes the number of sparks at the top-left in white.


;examples

(check-expect (draw-f (list S1 S2 S3))
              (overlay/align "left" "top"
                             (text "Sparks: 3" 28 "white")
                             (drawSparks (list S1 S2 S3))))


;template
; (define (draw-f los)
;   (... (drawSparks alist6) ... (countSparks alist6 0) ...))


;function 

(define (draw-f alist6)
  (overlay/align
    "left" "top" (text (string-append "Sparks: " (number->string (countSparks alist6 0))) 28 "white") (drawSparks alist6)))

(draw-f LOS)


  


;Contract: main : LOS -> LOS
(define (main los)
(big-bang los
(on-tick tick-f)
(on-mouse mouse-f)
(on-key key-f)
(to-draw draw-f)))
(main empty)













