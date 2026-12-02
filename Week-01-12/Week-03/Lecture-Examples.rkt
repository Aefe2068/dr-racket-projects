;Data definition: Number
;Purpose: to find the square of any given number
;Contract:  mySqr: number (x) --> number
;Example:
(check-expect (mySqr 2) 4)
(check-expect (mySqr 1) 1)
(check-expect (mySqr 1) 1)
(check-expect (mySqr 0) 0)
;function header:
;(define (mySqr x) 0)
;function:
(define (mySqr x)
  (* x x))
;test:
(mySqr 2)
(mySqr 4)

;*********************************************************
;Data definition: numbers
;Purpose: to calculate the distance to origin
;Contract: distToOrig: number(x) number(y) --> number
;Example:
(check-expect (distToOrig 3 4) 5)
(check-expect (distToOrig 10 0) 10)
;function header:
;(define (distToOrig x y) 10)
;function:
(define (distToOrig x y)
  ;(sqrt(+ (mySqr x)(mySqr y))))
   (sqrt(+ (sqr x)(sqr y))))
;   (sqrt(+ (* x x)(* y y))))
;    (sqrt(+ (expt x 2)(expt y 2))))

;test:
(distToOrig 3 4)
(distToOrig 7 8)


;*********************************************************
;constant
(define MYPI 3.14)
;Data Definition: Number
;Contract: areaOfCircle: number (r) ---> number
;Purpose: to calculate the area of circle
;Examples:
(check-expect (areaOfCircle 10) (* 10 10 MYPI))
(check-expect (areaOfCircle 5) 78.5)
;Function Header;
;(define (areaOfCircle r) 1)
;Template: SKIP TEMPLATE FOR THIS WEEK
(define (areaOfCircle r)
  (* r r MYPI))
;Test:
(areaOfCircle 4)


;*********************************************************
;Data definition: Number
;Purpose: to calculate the area of ring for given two circles
;Contract: areaOfRing: number (r1) number (r2) --> number
;Examples:
(check-expect (areaOfRing 4 5 ) (abs (- 50.24 78.5 )))
(check-expect (areaOfRing 4 5 ) (abs (- (* MYPI 4 4) (* MYPI 5 5))))
(check-expect (areaOfRing 4 5 ) (abs (- (areaOfCircle 4) (areaOfCircle 5))))
(check-expect (areaOfRing 7 9 ) (abs (- 153.86 254.34)))
 
;Function Header;
;(define (areaOfRing r1 r2) 1) 
;Template: SKIP TEMPLATE FOR THIS WEEK
;Function:
(define (areaOfRing r1 r2)
 (abs (- (areaOfCircle r1)(areaOfCircle r2))))
;Test:
(areaOfRing 2 6)

;*********************************************************
;Compsing Functions
;batchio.rkt
(define (letter fst lst signature-name)
  (string-append
    (opening fst)
    "\n\n"
    (body fst lst)
    "\n\n"
    (closing signature-name)))
 
(define (opening fst)
  (string-append "Dear " fst ","))
 
(define (body fst lst)
  (string-append
   "We have discovered that all people with the" "\n"
   "last name " lst " have won our lottery. So, " "\n"
   fst ", " "hurry and pick up your prize."))
 
(define (closing signature-name)
  (string-append
   "Sincerely,"
   "\n\n"
   signature-name
   "\n"))


(letter "Matthew" "Fisler" "Felleisen")
(write-file 'stdout (letter "Matt" "Fiss" "Fell"))
;(write-file "letter.txt" "Dear CMPE 100 students!")
(write-file "letter.txt" (letter "Matt" "Fiss" "Fell"))
(read-file "letter.txt")


(write-file "sample.dat" "212")
(read-file "sample.dat")
(write-file 'stdout "212\n")








(define (C f)
  (* 5/9 (- f 32)))

(C 100)
(C 212)
(C 0)
(C 32)

;*********************************************************
(define (convert in out)
  (write-file out
    (string-append
      (number->string
        (C
          (string->number
            (read-file in))))
      "\n")))


;(read-file "sample.dat") --> "212"
;(string->number "212") ---> 212
;(C 212) ---> 100
;(number->string 100) ---> "100"
;(string-append "100" "\n") ---> "100\n"
;(write-file output.dat "100\n")

;(convert in out)
(convert "sample.dat" "output.dat")


;--------------animation-----------
(define rocket .)
;picture-of-rocket : number --> image
(define (picture-of-rocket height)
  (place-image rocket 250 (- 500 height) (empty-scene 500 500)))

;(picture-of-rocket 60) ---> (250, 440)
;(picture-of-rocket 100) ---> (250, 400)
;(picture-of-rocket 250) ---> (250, 250)














;Contants:
;width
(define W 500)
;height
(define H 500)
(define MYSCN (empty-scene W H))

(define MYUFO (overlay (rectangle 60 5 "solid" "black")
         (circle 20 "solid" "blue")))
; 
; (place-image  MYUFO 100 100 MYSCN)
; (place-image  MYUFO 100 130 MYSCN)
; (place-image  MYUFO 100 140 MYSCN)
; (place-image  MYUFO 100 150 MYSCN)
; 

(define MYCAT .)
(define SNOWMAN (overlay (circle 20 "outline" "black")
                         (circle 50 "outline" "black")))

;**********************************************************
;data definition: number
;purpose: to fly Ufo
;contract: flyUfo: number(y) ---> image
;example
(check-expect (flyUfo 150) (place-image  MYUFO (/ W 2) 150 MYSCN))
(check-expect (flyUfo 0) (place-image  MYUFO (/ W 2) 0 MYSCN))
(check-expect (flyUfo 10) (place-image  MYUFO (/ W 2) 10 MYSCN))
;function header:
;(define (flyUfo y) MYSCN)
;template:
;(define (flyUfo y) (....y....))
;function:
(define (flyUfo y)
  (place-image MYUFO (/ W 2) y MYSCN))


 ;(place-image MYUFO y 100 MYSCN)) ; if you change with x coordinate
 ;(place-image MYCAT y y MYSCN)) ; should be consistent with examples
 ;(place-image MYUFO (/ W 2)(* 5 y) MYSCN)) ; should be consistent with examples
 


(flyUfo 200)
(animate flyUfo)


; 
; define: Fonksiyon veya sabit tanımlar.
; Örnek: (define MYPI 3.14)
; 
; check-expect: Bir ifadenin beklenen sonucu verip vermediğini sınar.
; Örnek: (check-expect (mySqr 2) 4)
; 
; *: Sayıları çarpar.
; 
; +: Sayıları toplar.
; 
; -: Çıkarma yapar.
; 
; /: Bölme yapar.
; 
; abs: Sayının mutlak değerini verir.
; 
; sqrt: Karekök alır.
; 
; sqr: Sayının karesini alır.
; 
; expt: Bir sayıyı belirtilen kuvvete yükseltir.
; 
; string-append: Metinleri birleştirir.
; 
; string->number: Metni sayıya çevirir.
; 
; number->string: Sayıyı metne çevirir.
; 
; read-file: Dosyanın içeriğini okur.
; 
; write-file: Metni dosyaya veya ekrana yazar.
; 
; empty-scene: Boş bir görsel sahne oluşturur.
; 
; rectangle: Dikdörtgen çizer.
; 
; circle: Daire çizer.
; 
; overlay: Görselleri üst üste koyar.
; 
; place-image: Bir görseli sahnenin belirli koordinatına yerleştirir.
; 
; animate: Verilen fonksiyonu kullanarak animasyon başlatır.



