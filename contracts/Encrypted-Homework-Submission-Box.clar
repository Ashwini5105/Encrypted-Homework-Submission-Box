;; Encrypted Homework Submission Box
;; Stores encrypted homework hashes securely on-chain

;; Constants
(define-constant err-already-submitted (err u100))
(define-constant err-no-homework (err u101))

;; Map to store encrypted homework (hashes) per student
(define-map homework-submissions principal (buff 64))

;; Submit encrypted homework
(define-public (submit-homework (student principal) (encrypted-hash (buff 64)))
  (begin
    ;; Ensure no double submission by the same student
    (asserts! (is-none (map-get? homework-submissions student)) err-already-submitted)
    ;; Store encrypted hash
    (map-set homework-submissions student encrypted-hash)
    (ok true)
  )
)

;; Retrieve encrypted homework for a student
(define-read-only (get-homework (student principal))
  (match (map-get? homework-submissions student)
    encrypted-hash (ok encrypted-hash)   ;; If value exists, return it
    (err err-no-homework)                ;; If none, return error
  )
)