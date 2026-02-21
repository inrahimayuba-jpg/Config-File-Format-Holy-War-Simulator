;; Bikeshedding Time Investment Calculator
;; Tracks the ratio of time spent debating config formats vs building features
;; A humorous but pointed commentary on developer productivity

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-invalid-time (err u101))
(define-constant err-not-found (err u102))
(define-constant err-already-exists (err u103))
(define-constant err-division-by-zero (err u104))
(define-constant err-invalid-project (err u105))

;; Minimum time values in minutes
(define-constant min-time-value u1)
(define-constant max-time-value u525600) ;; One year in minutes

;; Data Variables
(define-data-var total-debate-time uint u0)
(define-data-var total-feature-time uint u0)
(define-data-var total-projects uint u0)
(define-data-var global-efficiency-score uint u100)

;; Data Maps
;; Track individual developer metrics
(define-map developer-stats
  { developer: principal }
  {
    debate-time: uint,
    feature-time: uint,
    total-sessions: uint,
    last-updated: uint,
    productivity-score: uint
  }
)

;; Track project-level metrics
(define-map project-metrics
  { project-id: uint }
  {
    project-name: (string-ascii 50),
    debate-hours: uint,
    feature-hours: uint,
    team-size: uint,
    created-by: principal,
    created-at: uint,
    is-active: bool
  }
)

;; Track debate sessions
(define-map debate-sessions
  { session-id: uint }
  {
    developer: principal,
    duration: uint,
    topic: (string-ascii 100),
    timestamp: uint,
    resolved: bool
  }
)

;; Session counter
(define-data-var session-counter uint u0)

;; Read-only functions

;; Get developer statistics
(define-read-only (get-developer-stats (developer principal))
  (ok (map-get? developer-stats { developer: developer }))
)

;; Get project metrics
(define-read-only (get-project-metrics (project-id uint))
  (ok (map-get? project-metrics { project-id: project-id }))
)

;; Calculate productivity ratio for a developer
(define-read-only (calculate-productivity-ratio (developer principal))
  (let
    (
      (stats (unwrap! (map-get? developer-stats { developer: developer }) err-not-found))
      (debate-time (get debate-time stats))
      (feature-time (get feature-time stats))
    )
    (if (is-eq feature-time u0)
      (ok u0)
      (ok (/ (* debate-time u100) feature-time))
    )
  )
)

;; Get global statistics
(define-read-only (get-global-stats)
  (ok {
    total-debate-time: (var-get total-debate-time),
    total-feature-time: (var-get total-feature-time),
    total-projects: (var-get total-projects),
    efficiency-score: (var-get global-efficiency-score)
  })
)

;; Calculate waste percentage
(define-read-only (calculate-waste-percentage (developer principal))
  (let
    (
      (stats (unwrap! (map-get? developer-stats { developer: developer }) err-not-found))
      (debate-time (get debate-time stats))
      (total-time (+ debate-time (get feature-time stats)))
    )
    (if (is-eq total-time u0)
      (ok u0)
      (ok (/ (* debate-time u100) total-time))
    )
  )
)

;; Get debate session details
(define-read-only (get-session-details (session-id uint))
  (ok (map-get? debate-sessions { session-id: session-id }))
)

;; Public functions

;; Initialize developer profile
(define-public (initialize-developer)
  (let
    (
      (existing (map-get? developer-stats { developer: tx-sender }))
    )
    (if (is-some existing)
      err-already-exists
      (ok (map-set developer-stats
        { developer: tx-sender }
        {
          debate-time: u0,
          feature-time: u0,
          total-sessions: u0,
          last-updated: stacks-block-height,
          productivity-score: u100
        }
      ))
    )
  )
)

;; Record debate time
(define-public (record-debate-time (minutes uint))
  (let
    (
      (stats (default-to
        {
          debate-time: u0,
          feature-time: u0,
          total-sessions: u0,
          last-updated: u0,
          productivity-score: u100
        }
        (map-get? developer-stats { developer: tx-sender })
      ))
      (new-debate-time (+ (get debate-time stats) minutes))
    )
    (asserts! (and (>= minutes min-time-value) (<= minutes max-time-value)) err-invalid-time)
    (var-set total-debate-time (+ (var-get total-debate-time) minutes))
    (ok (map-set developer-stats
      { developer: tx-sender }
      (merge stats {
        debate-time: new-debate-time,
        total-sessions: (+ (get total-sessions stats) u1),
        last-updated: stacks-block-height
      })
    ))
  )
)

;; Record feature development time
(define-public (record-feature-time (minutes uint))
  (let
    (
      (stats (default-to
        {
          debate-time: u0,
          feature-time: u0,
          total-sessions: u0,
          last-updated: u0,
          productivity-score: u100
        }
        (map-get? developer-stats { developer: tx-sender })
      ))
      (new-feature-time (+ (get feature-time stats) minutes))
    )
    (asserts! (and (>= minutes min-time-value) (<= minutes max-time-value)) err-invalid-time)
    (var-set total-feature-time (+ (var-get total-feature-time) minutes))
    (ok (map-set developer-stats
      { developer: tx-sender }
      (merge stats {
        feature-time: new-feature-time,
        last-updated: stacks-block-height
      })
    ))
  )
)

;; Create a new project
(define-public (create-project (project-name (string-ascii 50)) (team-size uint))
  (let
    (
      (project-id (+ (var-get total-projects) u1))
    )
    (var-set total-projects project-id)
    (ok (map-set project-metrics
      { project-id: project-id }
      {
        project-name: project-name,
        debate-hours: u0,
        feature-hours: u0,
        team-size: team-size,
        created-by: tx-sender,
        created-at: stacks-block-height,
        is-active: true
      }
    ))
  )
)

;; Record a debate session
(define-public (record-debate-session (duration uint) (topic (string-ascii 100)))
  (let
    (
      (session-id (+ (var-get session-counter) u1))
    )
    (asserts! (and (>= duration min-time-value) (<= duration max-time-value)) err-invalid-time)
    (var-set session-counter session-id)
    (try! (record-debate-time duration))
    (ok (map-set debate-sessions
      { session-id: session-id }
      {
        developer: tx-sender,
        duration: duration,
        topic: topic,
        timestamp: stacks-block-height,
        resolved: false
      }
    ))
  )
)

;; Mark debate session as resolved
(define-public (resolve-debate-session (session-id uint))
  (let
    (
      (session (unwrap! (map-get? debate-sessions { session-id: session-id }) err-not-found))
    )
    (asserts! (is-eq (get developer session) tx-sender) err-owner-only)
    (ok (map-set debate-sessions
      { session-id: session-id }
      (merge session { resolved: true })
    ))
  )
)

;; Update project metrics
(define-public (update-project-hours (project-id uint) (debate-hours uint) (feature-hours uint))
  (let
    (
      (project (unwrap! (map-get? project-metrics { project-id: project-id }) err-invalid-project))
    )
    (asserts! (is-eq (get created-by project) tx-sender) err-owner-only)
    (ok (map-set project-metrics
      { project-id: project-id }
      (merge project {
        debate-hours: (+ (get debate-hours project) debate-hours),
        feature-hours: (+ (get feature-hours project) feature-hours)
      })
    ))
  )
)

;; Calculate and update productivity score
(define-public (update-productivity-score)
  (let
    (
      (stats (unwrap! (map-get? developer-stats { developer: tx-sender }) err-not-found))
      (debate-time (get debate-time stats))
      (feature-time (get feature-time stats))
      (total-time (+ debate-time feature-time))
      (new-score (if (is-eq total-time u0)
        u100
        (if (> feature-time debate-time)
          u100
          (/ (* feature-time u100) total-time)
        )
      ))
    )
    (ok (map-set developer-stats
      { developer: tx-sender }
      (merge stats { productivity-score: new-score })
    ))
  )
)

;; Admin function to update global efficiency
(define-public (update-global-efficiency (new-score uint))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (<= new-score u100) err-invalid-time)
    (ok (var-set global-efficiency-score new-score))
  )
)

;; title: bikeshedding-time-investment-calculator
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

