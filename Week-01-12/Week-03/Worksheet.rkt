; Worksheet 1
; Draw the following image (a traffic light standing on a pole):

(define gap
  (rectangle 5 5 "solid" "black" ))
  

(define trafficeLight
  (above
   (overlay
     (above
                (circle 10 "solid" "red")
                 gap
                (circle 10 "solid" "yellow")
                 gap
                (circle 10 "solid" "green"))
               
       (rectangle 30 80 "solid" "black"))
       (rectangle 5  50  "solid" "gray")))

; Worksheet 2:
; Draw a simple car: a rectangular body, a smaller rectangular cabin on top of
; the body, a window on the cabin and two wheels under the body.
; Name your image CAR-IMG (car is already a built-in name in Racket).
 
(define CAR-IMG
  (overlay
   (above
    (rectangle 50 20 "solid" "blue")
    (rectangle 100 20 "solid" "grey"))
   (above
    (rectangle 0 30 "solid" "grey")
    (beside
     (circle 15 "solid" "white")
     (rectangle 20 1"solid" "black")
     (circle 15 "solid" "white")))
))
CAR-IMG

; Worksheet 3:
; Write a function named areaOfTriangle that takes two numbers as parameters.
; One represents the base of a triangle, the other represents its height. You should
; calculate the area of the triangle.

(define (areaOfTriangle h d)
  (/  (* h d) 2))

(check-expect (areaOfTriangle 10 4) 20)

; Worksheet 4:
; Write a function named insertUnderscore that takes a string and a position i as
; parameters, and inserts "_" at position i using proper string primitives.

(define (insertUnderscore word i)
  (string-append
   (substring word 0 i)
   "_"
   (substring word i (string-length word))))

; Worksheet 5:
; Write a function named drawCarAt that takes a number x and places your car from
; Task 2 at the point (x, 100) on an empty 600 ×200 scene. Then use big-bang and
; drawCarAt to animate the car driving from the left side of the scene to the right.

(define (nextX x)
  (+ x 5))

(define (drawCarAt x)
  (place-image CAR-IMG x 100
               (empty-scene 600 200 "black" )))

(big-bang 0
  (on-tick nextX)
  (to-draw drawCarAt))
