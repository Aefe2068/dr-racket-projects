; Worksheet 1:

(define-struct song (title artist duration))

(define my-fav (make-song "Africa" "TOTO" 288))

(define (song-duration-mins s)
  (quotient (song-duration s) 60))

(song-duration-mins my-fav)

; Worksheet 2:

(define-struct hero(name hp power))

(define h1 (make-hero "Mario"  100 45))
(define h2 (make-hero "Bowser" 120 40))

(define (battle hero1 hero2)
  (if (< (+ (hero-hp hero1) (* 2 (hero-power hero1))) (+ (hero-hp hero2) (* 2 (hero-power hero2))))
      (hero-name hero2)
      (hero-name hero1)
      ))

(battle h1 h2)
