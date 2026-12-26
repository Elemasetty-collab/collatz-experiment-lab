import Lean
import CollatzGeneratedCertificates

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CollatzLab

theorem bounded_descent_to_1000
    (n : Nat)
    (hn : n <= 1000)
    (hr : n % 4 = 3) :
    exists t : Nat, iterate t n < n := by
  by_cases h : n <= 499
  ·
    by_cases h : n <= 247
    ·
      by_cases h : n <= 123
      ·
        by_cases h : n <= 59
        ·
          by_cases h : n <= 27
          ·
            by_cases h : n <= 11
            ·
              by_cases h : n <= 3
              ·
                have he : n = 3 := by omega
                subst n
                exact generated_descent_3
              ·
                by_cases h : n <= 7
                ·
                  have he : n = 7 := by omega
                  subst n
                  exact generated_descent_7
                ·
                  have he : n = 11 := by omega
                  subst n
                  exact generated_descent_11
            ·
              by_cases h : n <= 19
              ·
                by_cases h : n <= 15
                ·
                  have he : n = 15 := by omega
                  subst n
                  exact generated_descent_15
                ·
                  have he : n = 19 := by omega
                  subst n
                  exact generated_descent_19
              ·
                by_cases h : n <= 23
                ·
                  have he : n = 23 := by omega
                  subst n
                  exact generated_descent_23
                ·
                  have he : n = 27 := by omega
                  subst n
                  exact generated_descent_27
          ·
            by_cases h : n <= 43
            ·
              by_cases h : n <= 35
              ·
                by_cases h : n <= 31
                ·
                  have he : n = 31 := by omega
                  subst n
                  exact generated_descent_31
                ·
                  have he : n = 35 := by omega
                  subst n
                  exact generated_descent_35
              ·
                by_cases h : n <= 39
                ·
                  have he : n = 39 := by omega
                  subst n
                  exact generated_descent_39
                ·
                  have he : n = 43 := by omega
                  subst n
                  exact generated_descent_43
            ·
              by_cases h : n <= 51
              ·
                by_cases h : n <= 47
                ·
                  have he : n = 47 := by omega
                  subst n
                  exact generated_descent_47
                ·
                  have he : n = 51 := by omega
                  subst n
                  exact generated_descent_51
              ·
                by_cases h : n <= 55
                ·
                  have he : n = 55 := by omega
                  subst n
                  exact generated_descent_55
                ·
                  have he : n = 59 := by omega
                  subst n
                  exact generated_descent_59
        ·
          by_cases h : n <= 91
          ·
            by_cases h : n <= 75
            ·
              by_cases h : n <= 67
              ·
                by_cases h : n <= 63
                ·
                  have he : n = 63 := by omega
                  subst n
                  exact generated_descent_63
                ·
                  have he : n = 67 := by omega
                  subst n
                  exact generated_descent_67
              ·
                by_cases h : n <= 71
                ·
                  have he : n = 71 := by omega
                  subst n
                  exact generated_descent_71
                ·
                  have he : n = 75 := by omega
                  subst n
                  exact generated_descent_75
            ·
              by_cases h : n <= 83
              ·
                by_cases h : n <= 79
                ·
                  have he : n = 79 := by omega
                  subst n
                  exact generated_descent_79
                ·
                  have he : n = 83 := by omega
                  subst n
                  exact generated_descent_83
              ·
                by_cases h : n <= 87
                ·
                  have he : n = 87 := by omega
                  subst n
                  exact generated_descent_87
                ·
                  have he : n = 91 := by omega
                  subst n
                  exact generated_descent_91
          ·
            by_cases h : n <= 107
            ·
              by_cases h : n <= 99
              ·
                by_cases h : n <= 95
                ·
                  have he : n = 95 := by omega
                  subst n
                  exact generated_descent_95
                ·
                  have he : n = 99 := by omega
                  subst n
                  exact generated_descent_99
              ·
                by_cases h : n <= 103
                ·
                  have he : n = 103 := by omega
                  subst n
                  exact generated_descent_103
                ·
                  have he : n = 107 := by omega
                  subst n
                  exact generated_descent_107
            ·
              by_cases h : n <= 115
              ·
                by_cases h : n <= 111
                ·
                  have he : n = 111 := by omega
                  subst n
                  exact generated_descent_111
                ·
                  have he : n = 115 := by omega
                  subst n
                  exact generated_descent_115
              ·
                by_cases h : n <= 119
                ·
                  have he : n = 119 := by omega
                  subst n
                  exact generated_descent_119
                ·
                  have he : n = 123 := by omega
                  subst n
                  exact generated_descent_123
      ·
        by_cases h : n <= 183
        ·
          by_cases h : n <= 151
          ·
            by_cases h : n <= 135
            ·
              by_cases h : n <= 127
              ·
                have he : n = 127 := by omega
                subst n
                exact generated_descent_127
              ·
                by_cases h : n <= 131
                ·
                  have he : n = 131 := by omega
                  subst n
                  exact generated_descent_131
                ·
                  have he : n = 135 := by omega
                  subst n
                  exact generated_descent_135
            ·
              by_cases h : n <= 143
              ·
                by_cases h : n <= 139
                ·
                  have he : n = 139 := by omega
                  subst n
                  exact generated_descent_139
                ·
                  have he : n = 143 := by omega
                  subst n
                  exact generated_descent_143
              ·
                by_cases h : n <= 147
                ·
                  have he : n = 147 := by omega
                  subst n
                  exact generated_descent_147
                ·
                  have he : n = 151 := by omega
                  subst n
                  exact generated_descent_151
          ·
            by_cases h : n <= 167
            ·
              by_cases h : n <= 159
              ·
                by_cases h : n <= 155
                ·
                  have he : n = 155 := by omega
                  subst n
                  exact generated_descent_155
                ·
                  have he : n = 159 := by omega
                  subst n
                  exact generated_descent_159
              ·
                by_cases h : n <= 163
                ·
                  have he : n = 163 := by omega
                  subst n
                  exact generated_descent_163
                ·
                  have he : n = 167 := by omega
                  subst n
                  exact generated_descent_167
            ·
              by_cases h : n <= 175
              ·
                by_cases h : n <= 171
                ·
                  have he : n = 171 := by omega
                  subst n
                  exact generated_descent_171
                ·
                  have he : n = 175 := by omega
                  subst n
                  exact generated_descent_175
              ·
                by_cases h : n <= 179
                ·
                  have he : n = 179 := by omega
                  subst n
                  exact generated_descent_179
                ·
                  have he : n = 183 := by omega
                  subst n
                  exact generated_descent_183
        ·
          by_cases h : n <= 215
          ·
            by_cases h : n <= 199
            ·
              by_cases h : n <= 191
              ·
                by_cases h : n <= 187
                ·
                  have he : n = 187 := by omega
                  subst n
                  exact generated_descent_187
                ·
                  have he : n = 191 := by omega
                  subst n
                  exact generated_descent_191
              ·
                by_cases h : n <= 195
                ·
                  have he : n = 195 := by omega
                  subst n
                  exact generated_descent_195
                ·
                  have he : n = 199 := by omega
                  subst n
                  exact generated_descent_199
            ·
              by_cases h : n <= 207
              ·
                by_cases h : n <= 203
                ·
                  have he : n = 203 := by omega
                  subst n
                  exact generated_descent_203
                ·
                  have he : n = 207 := by omega
                  subst n
                  exact generated_descent_207
              ·
                by_cases h : n <= 211
                ·
                  have he : n = 211 := by omega
                  subst n
                  exact generated_descent_211
                ·
                  have he : n = 215 := by omega
                  subst n
                  exact generated_descent_215
          ·
            by_cases h : n <= 231
            ·
              by_cases h : n <= 223
              ·
                by_cases h : n <= 219
                ·
                  have he : n = 219 := by omega
                  subst n
                  exact generated_descent_219
                ·
                  have he : n = 223 := by omega
                  subst n
                  exact generated_descent_223
              ·
                by_cases h : n <= 227
                ·
                  have he : n = 227 := by omega
                  subst n
                  exact generated_descent_227
                ·
                  have he : n = 231 := by omega
                  subst n
                  exact generated_descent_231
            ·
              by_cases h : n <= 239
              ·
                by_cases h : n <= 235
                ·
                  have he : n = 235 := by omega
                  subst n
                  exact generated_descent_235
                ·
                  have he : n = 239 := by omega
                  subst n
                  exact generated_descent_239
              ·
                by_cases h : n <= 243
                ·
                  have he : n = 243 := by omega
                  subst n
                  exact generated_descent_243
                ·
                  have he : n = 247 := by omega
                  subst n
                  exact generated_descent_247
    ·
      by_cases h : n <= 371
      ·
        by_cases h : n <= 307
        ·
          by_cases h : n <= 275
          ·
            by_cases h : n <= 259
            ·
              by_cases h : n <= 251
              ·
                have he : n = 251 := by omega
                subst n
                exact generated_descent_251
              ·
                by_cases h : n <= 255
                ·
                  have he : n = 255 := by omega
                  subst n
                  exact generated_descent_255
                ·
                  have he : n = 259 := by omega
                  subst n
                  exact generated_descent_259
            ·
              by_cases h : n <= 267
              ·
                by_cases h : n <= 263
                ·
                  have he : n = 263 := by omega
                  subst n
                  exact generated_descent_263
                ·
                  have he : n = 267 := by omega
                  subst n
                  exact generated_descent_267
              ·
                by_cases h : n <= 271
                ·
                  have he : n = 271 := by omega
                  subst n
                  exact generated_descent_271
                ·
                  have he : n = 275 := by omega
                  subst n
                  exact generated_descent_275
          ·
            by_cases h : n <= 291
            ·
              by_cases h : n <= 283
              ·
                by_cases h : n <= 279
                ·
                  have he : n = 279 := by omega
                  subst n
                  exact generated_descent_279
                ·
                  have he : n = 283 := by omega
                  subst n
                  exact generated_descent_283
              ·
                by_cases h : n <= 287
                ·
                  have he : n = 287 := by omega
                  subst n
                  exact generated_descent_287
                ·
                  have he : n = 291 := by omega
                  subst n
                  exact generated_descent_291
            ·
              by_cases h : n <= 299
              ·
                by_cases h : n <= 295
                ·
                  have he : n = 295 := by omega
                  subst n
                  exact generated_descent_295
                ·
                  have he : n = 299 := by omega
                  subst n
                  exact generated_descent_299
              ·
                by_cases h : n <= 303
                ·
                  have he : n = 303 := by omega
                  subst n
                  exact generated_descent_303
                ·
                  have he : n = 307 := by omega
                  subst n
                  exact generated_descent_307
        ·
          by_cases h : n <= 339
          ·
            by_cases h : n <= 323
            ·
              by_cases h : n <= 315
              ·
                by_cases h : n <= 311
                ·
                  have he : n = 311 := by omega
                  subst n
                  exact generated_descent_311
                ·
                  have he : n = 315 := by omega
                  subst n
                  exact generated_descent_315
              ·
                by_cases h : n <= 319
                ·
                  have he : n = 319 := by omega
                  subst n
                  exact generated_descent_319
                ·
                  have he : n = 323 := by omega
                  subst n
                  exact generated_descent_323
            ·
              by_cases h : n <= 331
              ·
                by_cases h : n <= 327
                ·
                  have he : n = 327 := by omega
                  subst n
                  exact generated_descent_327
                ·
                  have he : n = 331 := by omega
                  subst n
                  exact generated_descent_331
              ·
                by_cases h : n <= 335
                ·
                  have he : n = 335 := by omega
                  subst n
                  exact generated_descent_335
                ·
                  have he : n = 339 := by omega
                  subst n
                  exact generated_descent_339
          ·
            by_cases h : n <= 355
            ·
              by_cases h : n <= 347
              ·
                by_cases h : n <= 343
                ·
                  have he : n = 343 := by omega
                  subst n
                  exact generated_descent_343
                ·
                  have he : n = 347 := by omega
                  subst n
                  exact generated_descent_347
              ·
                by_cases h : n <= 351
                ·
                  have he : n = 351 := by omega
                  subst n
                  exact generated_descent_351
                ·
                  have he : n = 355 := by omega
                  subst n
                  exact generated_descent_355
            ·
              by_cases h : n <= 363
              ·
                by_cases h : n <= 359
                ·
                  have he : n = 359 := by omega
                  subst n
                  exact generated_descent_359
                ·
                  have he : n = 363 := by omega
                  subst n
                  exact generated_descent_363
              ·
                by_cases h : n <= 367
                ·
                  have he : n = 367 := by omega
                  subst n
                  exact generated_descent_367
                ·
                  have he : n = 371 := by omega
                  subst n
                  exact generated_descent_371
      ·
        by_cases h : n <= 435
        ·
          by_cases h : n <= 403
          ·
            by_cases h : n <= 387
            ·
              by_cases h : n <= 379
              ·
                by_cases h : n <= 375
                ·
                  have he : n = 375 := by omega
                  subst n
                  exact generated_descent_375
                ·
                  have he : n = 379 := by omega
                  subst n
                  exact generated_descent_379
              ·
                by_cases h : n <= 383
                ·
                  have he : n = 383 := by omega
                  subst n
                  exact generated_descent_383
                ·
                  have he : n = 387 := by omega
                  subst n
                  exact generated_descent_387
            ·
              by_cases h : n <= 395
              ·
                by_cases h : n <= 391
                ·
                  have he : n = 391 := by omega
                  subst n
                  exact generated_descent_391
                ·
                  have he : n = 395 := by omega
                  subst n
                  exact generated_descent_395
              ·
                by_cases h : n <= 399
                ·
                  have he : n = 399 := by omega
                  subst n
                  exact generated_descent_399
                ·
                  have he : n = 403 := by omega
                  subst n
                  exact generated_descent_403
          ·
            by_cases h : n <= 419
            ·
              by_cases h : n <= 411
              ·
                by_cases h : n <= 407
                ·
                  have he : n = 407 := by omega
                  subst n
                  exact generated_descent_407
                ·
                  have he : n = 411 := by omega
                  subst n
                  exact generated_descent_411
              ·
                by_cases h : n <= 415
                ·
                  have he : n = 415 := by omega
                  subst n
                  exact generated_descent_415
                ·
                  have he : n = 419 := by omega
                  subst n
                  exact generated_descent_419
            ·
              by_cases h : n <= 427
              ·
                by_cases h : n <= 423
                ·
                  have he : n = 423 := by omega
                  subst n
                  exact generated_descent_423
                ·
                  have he : n = 427 := by omega
                  subst n
                  exact generated_descent_427
              ·
                by_cases h : n <= 431
                ·
                  have he : n = 431 := by omega
                  subst n
                  exact generated_descent_431
                ·
                  have he : n = 435 := by omega
                  subst n
                  exact generated_descent_435
        ·
          by_cases h : n <= 467
          ·
            by_cases h : n <= 451
            ·
              by_cases h : n <= 443
              ·
                by_cases h : n <= 439
                ·
                  have he : n = 439 := by omega
                  subst n
                  exact generated_descent_439
                ·
                  have he : n = 443 := by omega
                  subst n
                  exact generated_descent_443
              ·
                by_cases h : n <= 447
                ·
                  have he : n = 447 := by omega
                  subst n
                  exact generated_descent_447
                ·
                  have he : n = 451 := by omega
                  subst n
                  exact generated_descent_451
            ·
              by_cases h : n <= 459
              ·
                by_cases h : n <= 455
                ·
                  have he : n = 455 := by omega
                  subst n
                  exact generated_descent_455
                ·
                  have he : n = 459 := by omega
                  subst n
                  exact generated_descent_459
              ·
                by_cases h : n <= 463
                ·
                  have he : n = 463 := by omega
                  subst n
                  exact generated_descent_463
                ·
                  have he : n = 467 := by omega
                  subst n
                  exact generated_descent_467
          ·
            by_cases h : n <= 483
            ·
              by_cases h : n <= 475
              ·
                by_cases h : n <= 471
                ·
                  have he : n = 471 := by omega
                  subst n
                  exact generated_descent_471
                ·
                  have he : n = 475 := by omega
                  subst n
                  exact generated_descent_475
              ·
                by_cases h : n <= 479
                ·
                  have he : n = 479 := by omega
                  subst n
                  exact generated_descent_479
                ·
                  have he : n = 483 := by omega
                  subst n
                  exact generated_descent_483
            ·
              by_cases h : n <= 491
              ·
                by_cases h : n <= 487
                ·
                  have he : n = 487 := by omega
                  subst n
                  exact generated_descent_487
                ·
                  have he : n = 491 := by omega
                  subst n
                  exact generated_descent_491
              ·
                by_cases h : n <= 495
                ·
                  have he : n = 495 := by omega
                  subst n
                  exact generated_descent_495
                ·
                  have he : n = 499 := by omega
                  subst n
                  exact generated_descent_499
  ·
    by_cases h : n <= 747
    ·
      by_cases h : n <= 623
      ·
        by_cases h : n <= 559
        ·
          by_cases h : n <= 527
          ·
            by_cases h : n <= 511
            ·
              by_cases h : n <= 503
              ·
                have he : n = 503 := by omega
                subst n
                exact generated_descent_503
              ·
                by_cases h : n <= 507
                ·
                  have he : n = 507 := by omega
                  subst n
                  exact generated_descent_507
                ·
                  have he : n = 511 := by omega
                  subst n
                  exact generated_descent_511
            ·
              by_cases h : n <= 519
              ·
                by_cases h : n <= 515
                ·
                  have he : n = 515 := by omega
                  subst n
                  exact generated_descent_515
                ·
                  have he : n = 519 := by omega
                  subst n
                  exact generated_descent_519
              ·
                by_cases h : n <= 523
                ·
                  have he : n = 523 := by omega
                  subst n
                  exact generated_descent_523
                ·
                  have he : n = 527 := by omega
                  subst n
                  exact generated_descent_527
          ·
            by_cases h : n <= 543
            ·
              by_cases h : n <= 535
              ·
                by_cases h : n <= 531
                ·
                  have he : n = 531 := by omega
                  subst n
                  exact generated_descent_531
                ·
                  have he : n = 535 := by omega
                  subst n
                  exact generated_descent_535
              ·
                by_cases h : n <= 539
                ·
                  have he : n = 539 := by omega
                  subst n
                  exact generated_descent_539
                ·
                  have he : n = 543 := by omega
                  subst n
                  exact generated_descent_543
            ·
              by_cases h : n <= 551
              ·
                by_cases h : n <= 547
                ·
                  have he : n = 547 := by omega
                  subst n
                  exact generated_descent_547
                ·
                  have he : n = 551 := by omega
                  subst n
                  exact generated_descent_551
              ·
                by_cases h : n <= 555
                ·
                  have he : n = 555 := by omega
                  subst n
                  exact generated_descent_555
                ·
                  have he : n = 559 := by omega
                  subst n
                  exact generated_descent_559
        ·
          by_cases h : n <= 591
          ·
            by_cases h : n <= 575
            ·
              by_cases h : n <= 567
              ·
                by_cases h : n <= 563
                ·
                  have he : n = 563 := by omega
                  subst n
                  exact generated_descent_563
                ·
                  have he : n = 567 := by omega
                  subst n
                  exact generated_descent_567
              ·
                by_cases h : n <= 571
                ·
                  have he : n = 571 := by omega
                  subst n
                  exact generated_descent_571
                ·
                  have he : n = 575 := by omega
                  subst n
                  exact generated_descent_575
            ·
              by_cases h : n <= 583
              ·
                by_cases h : n <= 579
                ·
                  have he : n = 579 := by omega
                  subst n
                  exact generated_descent_579
                ·
                  have he : n = 583 := by omega
                  subst n
                  exact generated_descent_583
              ·
                by_cases h : n <= 587
                ·
                  have he : n = 587 := by omega
                  subst n
                  exact generated_descent_587
                ·
                  have he : n = 591 := by omega
                  subst n
                  exact generated_descent_591
          ·
            by_cases h : n <= 607
            ·
              by_cases h : n <= 599
              ·
                by_cases h : n <= 595
                ·
                  have he : n = 595 := by omega
                  subst n
                  exact generated_descent_595
                ·
                  have he : n = 599 := by omega
                  subst n
                  exact generated_descent_599
              ·
                by_cases h : n <= 603
                ·
                  have he : n = 603 := by omega
                  subst n
                  exact generated_descent_603
                ·
                  have he : n = 607 := by omega
                  subst n
                  exact generated_descent_607
            ·
              by_cases h : n <= 615
              ·
                by_cases h : n <= 611
                ·
                  have he : n = 611 := by omega
                  subst n
                  exact generated_descent_611
                ·
                  have he : n = 615 := by omega
                  subst n
                  exact generated_descent_615
              ·
                by_cases h : n <= 619
                ·
                  have he : n = 619 := by omega
                  subst n
                  exact generated_descent_619
                ·
                  have he : n = 623 := by omega
                  subst n
                  exact generated_descent_623
      ·
        by_cases h : n <= 683
        ·
          by_cases h : n <= 651
          ·
            by_cases h : n <= 635
            ·
              by_cases h : n <= 627
              ·
                have he : n = 627 := by omega
                subst n
                exact generated_descent_627
              ·
                by_cases h : n <= 631
                ·
                  have he : n = 631 := by omega
                  subst n
                  exact generated_descent_631
                ·
                  have he : n = 635 := by omega
                  subst n
                  exact generated_descent_635
            ·
              by_cases h : n <= 643
              ·
                by_cases h : n <= 639
                ·
                  have he : n = 639 := by omega
                  subst n
                  exact generated_descent_639
                ·
                  have he : n = 643 := by omega
                  subst n
                  exact generated_descent_643
              ·
                by_cases h : n <= 647
                ·
                  have he : n = 647 := by omega
                  subst n
                  exact generated_descent_647
                ·
                  have he : n = 651 := by omega
                  subst n
                  exact generated_descent_651
          ·
            by_cases h : n <= 667
            ·
              by_cases h : n <= 659
              ·
                by_cases h : n <= 655
                ·
                  have he : n = 655 := by omega
                  subst n
                  exact generated_descent_655
                ·
                  have he : n = 659 := by omega
                  subst n
                  exact generated_descent_659
              ·
                by_cases h : n <= 663
                ·
                  have he : n = 663 := by omega
                  subst n
                  exact generated_descent_663
                ·
                  have he : n = 667 := by omega
                  subst n
                  exact generated_descent_667
            ·
              by_cases h : n <= 675
              ·
                by_cases h : n <= 671
                ·
                  have he : n = 671 := by omega
                  subst n
                  exact generated_descent_671
                ·
                  have he : n = 675 := by omega
                  subst n
                  exact generated_descent_675
              ·
                by_cases h : n <= 679
                ·
                  have he : n = 679 := by omega
                  subst n
                  exact generated_descent_679
                ·
                  have he : n = 683 := by omega
                  subst n
                  exact generated_descent_683
        ·
          by_cases h : n <= 715
          ·
            by_cases h : n <= 699
            ·
              by_cases h : n <= 691
              ·
                by_cases h : n <= 687
                ·
                  have he : n = 687 := by omega
                  subst n
                  exact generated_descent_687
                ·
                  have he : n = 691 := by omega
                  subst n
                  exact generated_descent_691
              ·
                by_cases h : n <= 695
                ·
                  have he : n = 695 := by omega
                  subst n
                  exact generated_descent_695
                ·
                  have he : n = 699 := by omega
                  subst n
                  exact generated_descent_699
            ·
              by_cases h : n <= 707
              ·
                by_cases h : n <= 703
                ·
                  have he : n = 703 := by omega
                  subst n
                  exact generated_descent_703
                ·
                  have he : n = 707 := by omega
                  subst n
                  exact generated_descent_707
              ·
                by_cases h : n <= 711
                ·
                  have he : n = 711 := by omega
                  subst n
                  exact generated_descent_711
                ·
                  have he : n = 715 := by omega
                  subst n
                  exact generated_descent_715
          ·
            by_cases h : n <= 731
            ·
              by_cases h : n <= 723
              ·
                by_cases h : n <= 719
                ·
                  have he : n = 719 := by omega
                  subst n
                  exact generated_descent_719
                ·
                  have he : n = 723 := by omega
                  subst n
                  exact generated_descent_723
              ·
                by_cases h : n <= 727
                ·
                  have he : n = 727 := by omega
                  subst n
                  exact generated_descent_727
                ·
                  have he : n = 731 := by omega
                  subst n
                  exact generated_descent_731
            ·
              by_cases h : n <= 739
              ·
                by_cases h : n <= 735
                ·
                  have he : n = 735 := by omega
                  subst n
                  exact generated_descent_735
                ·
                  have he : n = 739 := by omega
                  subst n
                  exact generated_descent_739
              ·
                by_cases h : n <= 743
                ·
                  have he : n = 743 := by omega
                  subst n
                  exact generated_descent_743
                ·
                  have he : n = 747 := by omega
                  subst n
                  exact generated_descent_747
    ·
      by_cases h : n <= 871
      ·
        by_cases h : n <= 807
        ·
          by_cases h : n <= 775
          ·
            by_cases h : n <= 759
            ·
              by_cases h : n <= 751
              ·
                have he : n = 751 := by omega
                subst n
                exact generated_descent_751
              ·
                by_cases h : n <= 755
                ·
                  have he : n = 755 := by omega
                  subst n
                  exact generated_descent_755
                ·
                  have he : n = 759 := by omega
                  subst n
                  exact generated_descent_759
            ·
              by_cases h : n <= 767
              ·
                by_cases h : n <= 763
                ·
                  have he : n = 763 := by omega
                  subst n
                  exact generated_descent_763
                ·
                  have he : n = 767 := by omega
                  subst n
                  exact generated_descent_767
              ·
                by_cases h : n <= 771
                ·
                  have he : n = 771 := by omega
                  subst n
                  exact generated_descent_771
                ·
                  have he : n = 775 := by omega
                  subst n
                  exact generated_descent_775
          ·
            by_cases h : n <= 791
            ·
              by_cases h : n <= 783
              ·
                by_cases h : n <= 779
                ·
                  have he : n = 779 := by omega
                  subst n
                  exact generated_descent_779
                ·
                  have he : n = 783 := by omega
                  subst n
                  exact generated_descent_783
              ·
                by_cases h : n <= 787
                ·
                  have he : n = 787 := by omega
                  subst n
                  exact generated_descent_787
                ·
                  have he : n = 791 := by omega
                  subst n
                  exact generated_descent_791
            ·
              by_cases h : n <= 799
              ·
                by_cases h : n <= 795
                ·
                  have he : n = 795 := by omega
                  subst n
                  exact generated_descent_795
                ·
                  have he : n = 799 := by omega
                  subst n
                  exact generated_descent_799
              ·
                by_cases h : n <= 803
                ·
                  have he : n = 803 := by omega
                  subst n
                  exact generated_descent_803
                ·
                  have he : n = 807 := by omega
                  subst n
                  exact generated_descent_807
        ·
          by_cases h : n <= 839
          ·
            by_cases h : n <= 823
            ·
              by_cases h : n <= 815
              ·
                by_cases h : n <= 811
                ·
                  have he : n = 811 := by omega
                  subst n
                  exact generated_descent_811
                ·
                  have he : n = 815 := by omega
                  subst n
                  exact generated_descent_815
              ·
                by_cases h : n <= 819
                ·
                  have he : n = 819 := by omega
                  subst n
                  exact generated_descent_819
                ·
                  have he : n = 823 := by omega
                  subst n
                  exact generated_descent_823
            ·
              by_cases h : n <= 831
              ·
                by_cases h : n <= 827
                ·
                  have he : n = 827 := by omega
                  subst n
                  exact generated_descent_827
                ·
                  have he : n = 831 := by omega
                  subst n
                  exact generated_descent_831
              ·
                by_cases h : n <= 835
                ·
                  have he : n = 835 := by omega
                  subst n
                  exact generated_descent_835
                ·
                  have he : n = 839 := by omega
                  subst n
                  exact generated_descent_839
          ·
            by_cases h : n <= 855
            ·
              by_cases h : n <= 847
              ·
                by_cases h : n <= 843
                ·
                  have he : n = 843 := by omega
                  subst n
                  exact generated_descent_843
                ·
                  have he : n = 847 := by omega
                  subst n
                  exact generated_descent_847
              ·
                by_cases h : n <= 851
                ·
                  have he : n = 851 := by omega
                  subst n
                  exact generated_descent_851
                ·
                  have he : n = 855 := by omega
                  subst n
                  exact generated_descent_855
            ·
              by_cases h : n <= 863
              ·
                by_cases h : n <= 859
                ·
                  have he : n = 859 := by omega
                  subst n
                  exact generated_descent_859
                ·
                  have he : n = 863 := by omega
                  subst n
                  exact generated_descent_863
              ·
                by_cases h : n <= 867
                ·
                  have he : n = 867 := by omega
                  subst n
                  exact generated_descent_867
                ·
                  have he : n = 871 := by omega
                  subst n
                  exact generated_descent_871
      ·
        by_cases h : n <= 935
        ·
          by_cases h : n <= 903
          ·
            by_cases h : n <= 887
            ·
              by_cases h : n <= 879
              ·
                by_cases h : n <= 875
                ·
                  have he : n = 875 := by omega
                  subst n
                  exact generated_descent_875
                ·
                  have he : n = 879 := by omega
                  subst n
                  exact generated_descent_879
              ·
                by_cases h : n <= 883
                ·
                  have he : n = 883 := by omega
                  subst n
                  exact generated_descent_883
                ·
                  have he : n = 887 := by omega
                  subst n
                  exact generated_descent_887
            ·
              by_cases h : n <= 895
              ·
                by_cases h : n <= 891
                ·
                  have he : n = 891 := by omega
                  subst n
                  exact generated_descent_891
                ·
                  have he : n = 895 := by omega
                  subst n
                  exact generated_descent_895
              ·
                by_cases h : n <= 899
                ·
                  have he : n = 899 := by omega
                  subst n
                  exact generated_descent_899
                ·
                  have he : n = 903 := by omega
                  subst n
                  exact generated_descent_903
          ·
            by_cases h : n <= 919
            ·
              by_cases h : n <= 911
              ·
                by_cases h : n <= 907
                ·
                  have he : n = 907 := by omega
                  subst n
                  exact generated_descent_907
                ·
                  have he : n = 911 := by omega
                  subst n
                  exact generated_descent_911
              ·
                by_cases h : n <= 915
                ·
                  have he : n = 915 := by omega
                  subst n
                  exact generated_descent_915
                ·
                  have he : n = 919 := by omega
                  subst n
                  exact generated_descent_919
            ·
              by_cases h : n <= 927
              ·
                by_cases h : n <= 923
                ·
                  have he : n = 923 := by omega
                  subst n
                  exact generated_descent_923
                ·
                  have he : n = 927 := by omega
                  subst n
                  exact generated_descent_927
              ·
                by_cases h : n <= 931
                ·
                  have he : n = 931 := by omega
                  subst n
                  exact generated_descent_931
                ·
                  have he : n = 935 := by omega
                  subst n
                  exact generated_descent_935
        ·
          by_cases h : n <= 967
          ·
            by_cases h : n <= 951
            ·
              by_cases h : n <= 943
              ·
                by_cases h : n <= 939
                ·
                  have he : n = 939 := by omega
                  subst n
                  exact generated_descent_939
                ·
                  have he : n = 943 := by omega
                  subst n
                  exact generated_descent_943
              ·
                by_cases h : n <= 947
                ·
                  have he : n = 947 := by omega
                  subst n
                  exact generated_descent_947
                ·
                  have he : n = 951 := by omega
                  subst n
                  exact generated_descent_951
            ·
              by_cases h : n <= 959
              ·
                by_cases h : n <= 955
                ·
                  have he : n = 955 := by omega
                  subst n
                  exact generated_descent_955
                ·
                  have he : n = 959 := by omega
                  subst n
                  exact generated_descent_959
              ·
                by_cases h : n <= 963
                ·
                  have he : n = 963 := by omega
                  subst n
                  exact generated_descent_963
                ·
                  have he : n = 967 := by omega
                  subst n
                  exact generated_descent_967
          ·
            by_cases h : n <= 983
            ·
              by_cases h : n <= 975
              ·
                by_cases h : n <= 971
                ·
                  have he : n = 971 := by omega
                  subst n
                  exact generated_descent_971
                ·
                  have he : n = 975 := by omega
                  subst n
                  exact generated_descent_975
              ·
                by_cases h : n <= 979
                ·
                  have he : n = 979 := by omega
                  subst n
                  exact generated_descent_979
                ·
                  have he : n = 983 := by omega
                  subst n
                  exact generated_descent_983
            ·
              by_cases h : n <= 991
              ·
                by_cases h : n <= 987
                ·
                  have he : n = 987 := by omega
                  subst n
                  exact generated_descent_987
                ·
                  have he : n = 991 := by omega
                  subst n
                  exact generated_descent_991
              ·
                by_cases h : n <= 995
                ·
                  have he : n = 995 := by omega
                  subst n
                  exact generated_descent_995
                ·
                  have he : n = 999 := by omega
                  subst n
                  exact generated_descent_999

end CollatzLab

#print axioms CollatzLab.bounded_descent_to_1000
