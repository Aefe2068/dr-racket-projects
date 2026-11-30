;Predicates:
(number? 42)
(integer? 42)
(real? 42)
(integer? pi)
(real? pi)
(negative? 42)
(negative? -42)
(zero? 100)


;************************************************************************************************************
;Aritmetic on Strings
(string-length "ali")
(string-ith "hello" 2)
(string-ith "ali" (sqrt 4))
(number->string 42)
(string->number "42")
(string->number "fortytwo")
(string-length (string-append (number->string (+ 10
                               (string-length "hello"))) " years old"))

(string->number "fortytwo")
(+ (string->number "42") 5)

(substring "hello" 2 5)
(string-ith "hello" 0)
(string-ith "hello" 2)
(string-ith "hello" 4)

;************************************************************************************************************
;Relational operations
(> 2 3)
(= 2 2)
(<= 2 3)

;Boolean
(and #true #true)
(or (not #true) #true)
(and (string=? "hello" "hello") (> 5 (string-length "hello")))
;(or (> 2 3)) ;error

(and (or (= (string-length "hello world")
            (string->number "11"))
         (string=? "hello world" "good morning"))
     (>= (+ (string-length "hello world") 60) 80))

;************************************************************************************************************
;Images:

(circle 10 "solid" "red")
(rectangle 100 200 "outline" "white")
(square 50 "solid" "green")

(circle (random 500) "solid" "yellow")
(circle 100 100 (color (random 255) (random 255) (random 255)))
(circle 100 "solid" (color (random 255) (random 255) (random 255)))



(circle (random 500) ; random natural number less than some given exact natural for SIZE
        (random 255); random natural number less than some given exact natural for transparnecy of solid/outline
        (color (random 255) (random 255) (random 255))) ; random natural number less than some given exact natural for color


(above 
(square 100 "solid" "red")
(square 200 "solid" "orange"))

(beside 
(square 100 "solid" "red")
(square 200 "solid" "orange"))
;************************************************************************************************************

(overlay (circle 20 "solid" "blue")
         (rectangle 10 5 "solid" "white"))

(overlay (circle 20 "solid" "blue")
         (rectangle 100 50 "solid" "white"))

(define MYUFO (overlay(rectangle 200 10 "solid" "black")
                      (circle 50 "solid" "blue")))


;**********************************************************************************
(image-width (rectangle 50 100 "solid" "blue"))
(image-height (rectangle 50 100 "solid" "blue"))

(define MYCAT .)


(image-width MYCAT)
(image-height MYCAT)

(* (image-width MYCAT) (image-height MYCAT))

;**********************************************************************************

(empty-scene 500 500)

(define HEIGHT 400)
(define WIDTH 400)
(define MYSCN (empty-scene WIDTH HEIGHT))


(place-image (circle 50 "solid" "red") 250 250 (empty-scene 500 500))

(place-image (circle 50 "solid" "red") 250 250 MYSCN)


(define MYCIRCLE (circle 50 "solid" "red"))
(place-image MYCIRCLE 100 100 (empty-scene 200 200))
(place-image MYCAT 250 250 MYSCN)

;**********************************************************************************

(place-image (overlay (rectangle 70 5 "solid" "black")(circle 20 "solid" "blue"))
             100
             200
             (empty-scene 200 200))
(place-image (overlay (rectangle 70 5 "solid" "black")(circle 20 "solid" "blue"))
             100
             195
             (empty-scene 200 200))
(place-image (overlay (rectangle 70 5 "solid" "black")(circle 20 "solid" "blue"))
             100
             190
             (empty-scene 200 200))
(place-image (overlay (rectangle 70 5 "solid" "black")(circle 20 "solid" "blue"))
             100
             185
             (empty-scene 200 200))

(place-image MYUFO 100 100 MYSCN)
(place-image MYUFO 100 120 MYSCN)
(place-image MYUFO 100 140 MYSCN)
(place-image MYUFO 100 160 MYSCN)
(place-image MYUFO 100 180 MYSCN)

(define HALFWIDTH (/ WIDTH 2))
(place-image MYUFO HALFWIDTH 180 MYSCN)


;***************************************************************************************************************

(define MYPOLY5 (overlay (regular-polygon 20 5 "solid" (make-color (random 255) (random 255)(random 255)))
           (regular-polygon 26 5 "solid" (make-color (random 255) (random 255)(random 255)))
           (regular-polygon 32 5 "solid" (make-color (random 255) (random 255)(random 255)))
           (regular-polygon 38 5 "solid" (make-color (random 255) (random 255)(random 255)))
           (regular-polygon 44 5 "solid" (make-color (random 255) (random 255)(random 255)))))

;*******************************************************************************************************************



; empty-scene: Belirtilen ölçülerde boş sahne oluşturur.
; place-image: Görseli sahnede belirtilen koordinata yerleştirir.
; circle: Daire oluşturur.
; rectangle: Dikdörtgen oluşturur.
; overlay: Görselleri üst üste bindirir.
; regular-polygon: Düzgün çokgen oluşturur.
; make-color: RGB değerleriyle renk oluşturur.
; random: Rastgele tam sayı üretir.
 
