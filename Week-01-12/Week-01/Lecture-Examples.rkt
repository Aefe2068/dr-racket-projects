;***********************************************WEEK01*******************************************************
; Numbers and number arithmetic
(+ 2 2)
(* 2 3)
(/ 42 2)
(- 4 2)
(* pi 2)

;built-in functions
(remainder 9 4)
(abs -5)
(sqrt 2)
(random 42)
(expt 2 3)

;nested expresions
(+ 2 (+ 2 3))
(/ 3 (- (* 2 2)(+ 2 3)))
(* 3 (+ (/ 4 2) (- 4 2)))
(random (+ (expt (sqr 2) (/ 9 3)) 36)) 
(+(expt 2 1)(sqrt 16))

;define 
(define MYPI 3.14)
(define radius 10)
(* MYPI (sqr radius))

(define x 3)
(define y 4)
(* x y)


;predicates
(integer? 4) ;#true
(integer? 3.14) ;#false
(even? 4)
(odd? 2)
(real? 3.4)
(negative? 10)
(positive? 10)
(zero? 1) ;#false

;Strings and arithmetics
; Strings and arithmetics

(string-append  "hello" " class")
(string-length "hello")
(* 2 (string-length "hello"))
(string->number "42")
(string->number "two")
(number->string 42)
(string-append "I am " (number->string 42) " years old")
(string-append (number->string 5) (number->string (string-length "hello")))
(string->number "100")
(string-ith "hello" 1)
(string=? "hello" "hello")
(string=? "hello" "class")


;relational operations
(> 2 3)
(= 2 2)
(<= 2 3)

;boolean
(and #true #true)
(or (not #true) #true)
(and (string=? "hello" "hello") (> 5 (string-length "hello")))

; Komut	Ne işe yarar?
; +	Sayıları toplar.
; *	Sayıları çarpar.
; /	Sayıları böler.
; -	Bir sayıdan diğerini çıkarır.
; remainder	Bölme işleminden kalanı verir.
; abs	Sayının mutlak değerini verir.
; sqrt	Sayının karekökünü hesaplar.
; random	Belirtilen sınıra kadar rastgele tam sayı üretir.
; expt	Bir sayının kuvvetini hesaplar.
; sqr	Sayının karesini hesaplar.
; define	Değişken veya sabit tanımlar.
; integer?	Değerin tam sayı olup olmadığını sınar.
; even?	Sayının çift olup olmadığını sınar.
; odd?	Sayının tek olup olmadığını sınar.
; real?	Değerin gerçek sayı olup olmadığını sınar.
; negative?	Sayının negatif olup olmadığını sınar.
; positive?	Sayının pozitif olup olmadığını sınar.
; zero?	Sayının sıfır olup olmadığını sınar.
; string-append	Metinleri birleştirir.
; string-length	Metindeki karakter sayısını verir.
; string->number	Metni sayıya dönüştürür.
; number->string	Sayıyı metne dönüştürür.
; string-ith	Metindeki belirtilen sıradaki karakteri verir.
; string=?	İki metnin aynı olup olmadığını sınar.
; >	Büyük mü diye karşılaştırır.
; =	Sayıların eşit olup olmadığını sınar.
; <=	Küçük veya eşit mi diye karşılaştırır.
; and	Tüm koşullar doğruysa doğru sonucunu verir.
; or	En az bir koşul doğruysa doğru sonucunu verir.
; not	Doğru/yanlış değerini tersine çevirir.
