import Lean
import CollatzCertificate

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CollatzLab

theorem generated_descent_3 :
    ∃ t : Nat, iterate t 3 < 3 := by
  exact ⟨6, certificate_sound 6 3 64 0 (by decide)⟩

theorem generated_descent_7 :
    ∃ t : Nat, iterate t 7 < 7 := by
  exact ⟨11, certificate_sound 11 7 2048 0 (by decide)⟩

theorem generated_descent_11 :
    ∃ t : Nat, iterate t 11 < 11 := by
  exact ⟨8, certificate_sound 8 11 256 0 (by decide)⟩

theorem generated_descent_15 :
    ∃ t : Nat, iterate t 15 < 15 := by
  exact ⟨11, certificate_sound 11 15 2048 0 (by decide)⟩

theorem generated_descent_19 :
    ∃ t : Nat, iterate t 19 < 19 := by
  exact ⟨6, certificate_sound 6 19 64 0 (by decide)⟩

theorem generated_descent_23 :
    ∃ t : Nat, iterate t 23 < 23 := by
  exact ⟨8, certificate_sound 8 23 256 0 (by decide)⟩

theorem generated_descent_27 :
    ∃ t : Nat, iterate t 27 < 27 := by
  exact ⟨96, certificate_sound 96 27 79228162514264337593543950336 0 (by decide)⟩

theorem generated_descent_31 :
    ∃ t : Nat, iterate t 31 < 31 := by
  exact ⟨91, certificate_sound 91 31 2475880078570760549798248448 0 (by decide)⟩

theorem generated_descent_35 :
    ∃ t : Nat, iterate t 35 < 35 := by
  exact ⟨6, certificate_sound 6 35 64 0 (by decide)⟩

theorem generated_descent_39 :
    ∃ t : Nat, iterate t 39 < 39 := by
  exact ⟨13, certificate_sound 13 39 8192 0 (by decide)⟩

theorem generated_descent_43 :
    ∃ t : Nat, iterate t 43 < 43 := by
  exact ⟨8, certificate_sound 8 43 256 0 (by decide)⟩

theorem generated_descent_47 :
    ∃ t : Nat, iterate t 47 < 47 := by
  exact ⟨88, certificate_sound 88 47 309485009821345068724781056 0 (by decide)⟩

theorem generated_descent_51 :
    ∃ t : Nat, iterate t 51 < 51 := by
  exact ⟨6, certificate_sound 6 51 64 0 (by decide)⟩

theorem generated_descent_55 :
    ∃ t : Nat, iterate t 55 < 55 := by
  exact ⟨8, certificate_sound 8 55 256 0 (by decide)⟩

theorem generated_descent_59 :
    ∃ t : Nat, iterate t 59 < 59 := by
  exact ⟨11, certificate_sound 11 59 2048 0 (by decide)⟩

theorem generated_descent_63 :
    ∃ t : Nat, iterate t 63 < 63 := by
  exact ⟨88, certificate_sound 88 63 309485009821345068724781056 0 (by decide)⟩

theorem generated_descent_67 :
    ∃ t : Nat, iterate t 67 < 67 := by
  exact ⟨6, certificate_sound 6 3 64 1 (by decide)⟩

theorem generated_descent_71 :
    ∃ t : Nat, iterate t 71 < 71 := by
  exact ⟨83, certificate_sound 83 71 9671406556917033397649408 0 (by decide)⟩

theorem generated_descent_75 :
    ∃ t : Nat, iterate t 75 < 75 := by
  exact ⟨8, certificate_sound 8 75 256 0 (by decide)⟩

theorem generated_descent_79 :
    ∃ t : Nat, iterate t 79 < 79 := by
  exact ⟨13, certificate_sound 13 79 8192 0 (by decide)⟩

theorem generated_descent_83 :
    ∃ t : Nat, iterate t 83 < 83 := by
  exact ⟨6, certificate_sound 6 19 64 1 (by decide)⟩

theorem generated_descent_87 :
    ∃ t : Nat, iterate t 87 < 87 := by
  exact ⟨8, certificate_sound 8 87 256 0 (by decide)⟩

theorem generated_descent_91 :
    ∃ t : Nat, iterate t 91 < 91 := by
  exact ⟨73, certificate_sound 73 91 9444732965739290427392 0 (by decide)⟩

theorem generated_descent_95 :
    ∃ t : Nat, iterate t 95 < 95 := by
  exact ⟨13, certificate_sound 13 95 8192 0 (by decide)⟩

theorem generated_descent_99 :
    ∃ t : Nat, iterate t 99 < 99 := by
  exact ⟨6, certificate_sound 6 35 64 1 (by decide)⟩

theorem generated_descent_103 :
    ∃ t : Nat, iterate t 103 < 103 := by
  exact ⟨68, certificate_sound 68 103 295147905179352825856 0 (by decide)⟩

theorem generated_descent_107 :
    ∃ t : Nat, iterate t 107 < 107 := by
  exact ⟨8, certificate_sound 8 107 256 0 (by decide)⟩

theorem generated_descent_111 :
    ∃ t : Nat, iterate t 111 < 111 := by
  exact ⟨50, certificate_sound 50 111 1125899906842624 0 (by decide)⟩

theorem generated_descent_115 :
    ∃ t : Nat, iterate t 115 < 115 := by
  exact ⟨6, certificate_sound 6 51 64 1 (by decide)⟩

theorem generated_descent_119 :
    ∃ t : Nat, iterate t 119 < 119 := by
  exact ⟨8, certificate_sound 8 119 256 0 (by decide)⟩

theorem generated_descent_123 :
    ∃ t : Nat, iterate t 123 < 123 := by
  exact ⟨13, certificate_sound 13 123 8192 0 (by decide)⟩

theorem generated_descent_127 :
    ∃ t : Nat, iterate t 127 < 127 := by
  exact ⟨24, certificate_sound 24 127 16777216 0 (by decide)⟩

theorem generated_descent_131 :
    ∃ t : Nat, iterate t 131 < 131 := by
  exact ⟨6, certificate_sound 6 3 64 2 (by decide)⟩

theorem generated_descent_135 :
    ∃ t : Nat, iterate t 135 < 135 := by
  exact ⟨11, certificate_sound 11 135 2048 0 (by decide)⟩

theorem generated_descent_139 :
    ∃ t : Nat, iterate t 139 < 139 := by
  exact ⟨8, certificate_sound 8 139 256 0 (by decide)⟩

theorem generated_descent_143 :
    ∃ t : Nat, iterate t 143 < 143 := by
  exact ⟨11, certificate_sound 11 143 2048 0 (by decide)⟩

theorem generated_descent_147 :
    ∃ t : Nat, iterate t 147 < 147 := by
  exact ⟨6, certificate_sound 6 19 64 2 (by decide)⟩

theorem generated_descent_151 :
    ∃ t : Nat, iterate t 151 < 151 := by
  exact ⟨8, certificate_sound 8 151 256 0 (by decide)⟩

theorem generated_descent_155 :
    ∃ t : Nat, iterate t 155 < 155 := by
  exact ⟨65, certificate_sound 65 155 36893488147419103232 0 (by decide)⟩

theorem generated_descent_159 :
    ∃ t : Nat, iterate t 159 < 159 := by
  exact ⟨34, certificate_sound 34 159 17179869184 0 (by decide)⟩

theorem generated_descent_163 :
    ∃ t : Nat, iterate t 163 < 163 := by
  exact ⟨6, certificate_sound 6 35 64 2 (by decide)⟩

theorem generated_descent_167 :
    ∃ t : Nat, iterate t 167 < 167 := by
  exact ⟨47, certificate_sound 47 167 140737488355328 0 (by decide)⟩

theorem generated_descent_171 :
    ∃ t : Nat, iterate t 171 < 171 := by
  exact ⟨8, certificate_sound 8 171 256 0 (by decide)⟩

theorem generated_descent_175 :
    ∃ t : Nat, iterate t 175 < 175 := by
  exact ⟨13, certificate_sound 13 175 8192 0 (by decide)⟩

theorem generated_descent_179 :
    ∃ t : Nat, iterate t 179 < 179 := by
  exact ⟨6, certificate_sound 6 51 64 2 (by decide)⟩

theorem generated_descent_183 :
    ∃ t : Nat, iterate t 183 < 183 := by
  exact ⟨8, certificate_sound 8 183 256 0 (by decide)⟩

theorem generated_descent_187 :
    ∃ t : Nat, iterate t 187 < 187 := by
  exact ⟨11, certificate_sound 11 187 2048 0 (by decide)⟩

theorem generated_descent_191 :
    ∃ t : Nat, iterate t 191 < 191 := by
  exact ⟨21, certificate_sound 21 191 2097152 0 (by decide)⟩

theorem generated_descent_195 :
    ∃ t : Nat, iterate t 195 < 195 := by
  exact ⟨6, certificate_sound 6 3 64 3 (by decide)⟩

theorem generated_descent_199 :
    ∃ t : Nat, iterate t 199 < 199 := by
  exact ⟨13, certificate_sound 13 199 8192 0 (by decide)⟩

theorem generated_descent_203 :
    ∃ t : Nat, iterate t 203 < 203 := by
  exact ⟨8, certificate_sound 8 203 256 0 (by decide)⟩

theorem generated_descent_207 :
    ∃ t : Nat, iterate t 207 < 207 := by
  exact ⟨21, certificate_sound 21 207 2097152 0 (by decide)⟩

theorem generated_descent_211 :
    ∃ t : Nat, iterate t 211 < 211 := by
  exact ⟨6, certificate_sound 6 19 64 3 (by decide)⟩

theorem generated_descent_215 :
    ∃ t : Nat, iterate t 215 < 215 := by
  exact ⟨8, certificate_sound 8 215 256 0 (by decide)⟩

theorem generated_descent_219 :
    ∃ t : Nat, iterate t 219 < 219 := by
  exact ⟨13, certificate_sound 13 219 8192 0 (by decide)⟩

theorem generated_descent_223 :
    ∃ t : Nat, iterate t 223 < 223 := by
  exact ⟨50, certificate_sound 50 223 1125899906842624 0 (by decide)⟩

theorem generated_descent_227 :
    ∃ t : Nat, iterate t 227 < 227 := by
  exact ⟨6, certificate_sound 6 35 64 3 (by decide)⟩

theorem generated_descent_231 :
    ∃ t : Nat, iterate t 231 < 231 := by
  exact ⟨19, certificate_sound 19 231 524288 0 (by decide)⟩

theorem generated_descent_235 :
    ∃ t : Nat, iterate t 235 < 235 := by
  exact ⟨8, certificate_sound 8 235 256 0 (by decide)⟩

theorem generated_descent_239 :
    ∃ t : Nat, iterate t 239 < 239 := by
  exact ⟨32, certificate_sound 32 239 4294967296 0 (by decide)⟩

theorem generated_descent_243 :
    ∃ t : Nat, iterate t 243 < 243 := by
  exact ⟨6, certificate_sound 6 51 64 3 (by decide)⟩

theorem generated_descent_247 :
    ∃ t : Nat, iterate t 247 < 247 := by
  exact ⟨8, certificate_sound 8 247 256 0 (by decide)⟩

theorem generated_descent_251 :
    ∃ t : Nat, iterate t 251 < 251 := by
  exact ⟨44, certificate_sound 44 251 17592186044416 0 (by decide)⟩

theorem generated_descent_255 :
    ∃ t : Nat, iterate t 255 < 255 := by
  exact ⟨21, certificate_sound 21 255 2097152 0 (by decide)⟩

theorem generated_descent_259 :
    ∃ t : Nat, iterate t 259 < 259 := by
  exact ⟨6, certificate_sound 6 3 64 4 (by decide)⟩

theorem generated_descent_263 :
    ∃ t : Nat, iterate t 263 < 263 := by
  exact ⟨11, certificate_sound 11 263 2048 0 (by decide)⟩

theorem generated_descent_267 :
    ∃ t : Nat, iterate t 267 < 267 := by
  exact ⟨8, certificate_sound 8 11 256 1 (by decide)⟩

theorem generated_descent_271 :
    ∃ t : Nat, iterate t 271 < 271 := by
  exact ⟨11, certificate_sound 11 271 2048 0 (by decide)⟩

theorem generated_descent_275 :
    ∃ t : Nat, iterate t 275 < 275 := by
  exact ⟨6, certificate_sound 6 19 64 4 (by decide)⟩

theorem generated_descent_279 :
    ∃ t : Nat, iterate t 279 < 279 := by
  exact ⟨8, certificate_sound 8 23 256 1 (by decide)⟩

theorem generated_descent_283 :
    ∃ t : Nat, iterate t 283 < 283 := by
  exact ⟨39, certificate_sound 39 283 549755813888 0 (by decide)⟩

theorem generated_descent_287 :
    ∃ t : Nat, iterate t 287 < 287 := by
  exact ⟨16, certificate_sound 16 287 65536 0 (by decide)⟩

theorem generated_descent_291 :
    ∃ t : Nat, iterate t 291 < 291 := by
  exact ⟨6, certificate_sound 6 35 64 4 (by decide)⟩

theorem generated_descent_295 :
    ∃ t : Nat, iterate t 295 < 295 := by
  exact ⟨13, certificate_sound 13 295 8192 0 (by decide)⟩

theorem generated_descent_299 :
    ∃ t : Nat, iterate t 299 < 299 := by
  exact ⟨8, certificate_sound 8 43 256 1 (by decide)⟩

theorem generated_descent_303 :
    ∃ t : Nat, iterate t 303 < 303 := by
  exact ⟨21, certificate_sound 21 303 2097152 0 (by decide)⟩

theorem generated_descent_307 :
    ∃ t : Nat, iterate t 307 < 307 := by
  exact ⟨6, certificate_sound 6 51 64 4 (by decide)⟩

theorem generated_descent_311 :
    ∃ t : Nat, iterate t 311 < 311 := by
  exact ⟨8, certificate_sound 8 55 256 1 (by decide)⟩

theorem generated_descent_315 :
    ∃ t : Nat, iterate t 315 < 315 := by
  exact ⟨11, certificate_sound 11 315 2048 0 (by decide)⟩

theorem generated_descent_319 :
    ∃ t : Nat, iterate t 319 < 319 := by
  exact ⟨34, certificate_sound 34 319 17179869184 0 (by decide)⟩

theorem generated_descent_323 :
    ∃ t : Nat, iterate t 323 < 323 := by
  exact ⟨6, certificate_sound 6 3 64 5 (by decide)⟩

theorem generated_descent_327 :
    ∃ t : Nat, iterate t 327 < 327 := by
  exact ⟨34, certificate_sound 34 327 17179869184 0 (by decide)⟩

theorem generated_descent_331 :
    ∃ t : Nat, iterate t 331 < 331 := by
  exact ⟨8, certificate_sound 8 75 256 1 (by decide)⟩

theorem generated_descent_335 :
    ∃ t : Nat, iterate t 335 < 335 := by
  exact ⟨13, certificate_sound 13 335 8192 0 (by decide)⟩

theorem generated_descent_339 :
    ∃ t : Nat, iterate t 339 < 339 := by
  exact ⟨6, certificate_sound 6 19 64 5 (by decide)⟩

theorem generated_descent_343 :
    ∃ t : Nat, iterate t 343 < 343 := by
  exact ⟨8, certificate_sound 8 87 256 1 (by decide)⟩

theorem generated_descent_347 :
    ∃ t : Nat, iterate t 347 < 347 := by
  exact ⟨16, certificate_sound 16 347 65536 0 (by decide)⟩

theorem generated_descent_351 :
    ∃ t : Nat, iterate t 351 < 351 := by
  exact ⟨13, certificate_sound 13 351 8192 0 (by decide)⟩

theorem generated_descent_355 :
    ∃ t : Nat, iterate t 355 < 355 := by
  exact ⟨6, certificate_sound 6 35 64 5 (by decide)⟩

theorem generated_descent_359 :
    ∃ t : Nat, iterate t 359 < 359 := by
  exact ⟨26, certificate_sound 26 359 67108864 0 (by decide)⟩

theorem generated_descent_363 :
    ∃ t : Nat, iterate t 363 < 363 := by
  exact ⟨8, certificate_sound 8 107 256 1 (by decide)⟩

theorem generated_descent_367 :
    ∃ t : Nat, iterate t 367 < 367 := by
  exact ⟨16, certificate_sound 16 367 65536 0 (by decide)⟩

theorem generated_descent_371 :
    ∃ t : Nat, iterate t 371 < 371 := by
  exact ⟨6, certificate_sound 6 51 64 5 (by decide)⟩

theorem generated_descent_375 :
    ∃ t : Nat, iterate t 375 < 375 := by
  exact ⟨8, certificate_sound 8 119 256 1 (by decide)⟩

theorem generated_descent_379 :
    ∃ t : Nat, iterate t 379 < 379 := by
  exact ⟨13, certificate_sound 13 379 8192 0 (by decide)⟩

theorem generated_descent_383 :
    ∃ t : Nat, iterate t 383 < 383 := by
  exact ⟨19, certificate_sound 19 383 524288 0 (by decide)⟩

theorem generated_descent_387 :
    ∃ t : Nat, iterate t 387 < 387 := by
  exact ⟨6, certificate_sound 6 3 64 6 (by decide)⟩

theorem generated_descent_391 :
    ∃ t : Nat, iterate t 391 < 391 := by
  exact ⟨11, certificate_sound 11 391 2048 0 (by decide)⟩

theorem generated_descent_395 :
    ∃ t : Nat, iterate t 395 < 395 := by
  exact ⟨8, certificate_sound 8 139 256 1 (by decide)⟩

theorem generated_descent_399 :
    ∃ t : Nat, iterate t 399 < 399 := by
  exact ⟨11, certificate_sound 11 399 2048 0 (by decide)⟩

theorem generated_descent_403 :
    ∃ t : Nat, iterate t 403 < 403 := by
  exact ⟨6, certificate_sound 6 19 64 6 (by decide)⟩

theorem generated_descent_407 :
    ∃ t : Nat, iterate t 407 < 407 := by
  exact ⟨8, certificate_sound 8 151 256 1 (by decide)⟩

theorem generated_descent_411 :
    ∃ t : Nat, iterate t 411 < 411 := by
  exact ⟨24, certificate_sound 24 411 16777216 0 (by decide)⟩

theorem generated_descent_415 :
    ∃ t : Nat, iterate t 415 < 415 := by
  exact ⟨24, certificate_sound 24 415 16777216 0 (by decide)⟩

theorem generated_descent_419 :
    ∃ t : Nat, iterate t 419 < 419 := by
  exact ⟨6, certificate_sound 6 35 64 6 (by decide)⟩

theorem generated_descent_423 :
    ∃ t : Nat, iterate t 423 < 423 := by
  exact ⟨16, certificate_sound 16 423 65536 0 (by decide)⟩

theorem generated_descent_427 :
    ∃ t : Nat, iterate t 427 < 427 := by
  exact ⟨8, certificate_sound 8 171 256 1 (by decide)⟩

theorem generated_descent_431 :
    ∃ t : Nat, iterate t 431 < 431 := by
  exact ⟨13, certificate_sound 13 431 8192 0 (by decide)⟩

theorem generated_descent_435 :
    ∃ t : Nat, iterate t 435 < 435 := by
  exact ⟨6, certificate_sound 6 51 64 6 (by decide)⟩

theorem generated_descent_439 :
    ∃ t : Nat, iterate t 439 < 439 := by
  exact ⟨8, certificate_sound 8 183 256 1 (by decide)⟩

theorem generated_descent_443 :
    ∃ t : Nat, iterate t 443 < 443 := by
  exact ⟨11, certificate_sound 11 443 2048 0 (by decide)⟩

theorem generated_descent_447 :
    ∃ t : Nat, iterate t 447 < 447 := by
  exact ⟨65, certificate_sound 65 447 36893488147419103232 0 (by decide)⟩

theorem generated_descent_451 :
    ∃ t : Nat, iterate t 451 < 451 := by
  exact ⟨6, certificate_sound 6 3 64 7 (by decide)⟩

theorem generated_descent_455 :
    ∃ t : Nat, iterate t 455 < 455 := by
  exact ⟨13, certificate_sound 13 455 8192 0 (by decide)⟩

theorem generated_descent_459 :
    ∃ t : Nat, iterate t 459 < 459 := by
  exact ⟨8, certificate_sound 8 203 256 1 (by decide)⟩

theorem generated_descent_463 :
    ∃ t : Nat, iterate t 463 < 463 := by
  exact ⟨19, certificate_sound 19 463 524288 0 (by decide)⟩

theorem generated_descent_467 :
    ∃ t : Nat, iterate t 467 < 467 := by
  exact ⟨6, certificate_sound 6 19 64 7 (by decide)⟩

theorem generated_descent_471 :
    ∃ t : Nat, iterate t 471 < 471 := by
  exact ⟨8, certificate_sound 8 215 256 1 (by decide)⟩

theorem generated_descent_475 :
    ∃ t : Nat, iterate t 475 < 475 := by
  exact ⟨13, certificate_sound 13 475 8192 0 (by decide)⟩

theorem generated_descent_479 :
    ∃ t : Nat, iterate t 479 < 479 := by
  exact ⟨26, certificate_sound 26 479 67108864 0 (by decide)⟩

theorem generated_descent_483 :
    ∃ t : Nat, iterate t 483 < 483 := by
  exact ⟨6, certificate_sound 6 35 64 7 (by decide)⟩

theorem generated_descent_487 :
    ∃ t : Nat, iterate t 487 < 487 := by
  exact ⟨32, certificate_sound 32 487 4294967296 0 (by decide)⟩

theorem generated_descent_491 :
    ∃ t : Nat, iterate t 491 < 491 := by
  exact ⟨8, certificate_sound 8 235 256 1 (by decide)⟩

theorem generated_descent_495 :
    ∃ t : Nat, iterate t 495 < 495 := by
  exact ⟨44, certificate_sound 44 495 17592186044416 0 (by decide)⟩

theorem generated_descent_499 :
    ∃ t : Nat, iterate t 499 < 499 := by
  exact ⟨6, certificate_sound 6 51 64 7 (by decide)⟩

theorem generated_descent_503 :
    ∃ t : Nat, iterate t 503 < 503 := by
  exact ⟨8, certificate_sound 8 247 256 1 (by decide)⟩

theorem generated_descent_507 :
    ∃ t : Nat, iterate t 507 < 507 := by
  exact ⟨16, certificate_sound 16 507 65536 0 (by decide)⟩

theorem generated_descent_511 :
    ∃ t : Nat, iterate t 511 < 511 := by
  exact ⟨29, certificate_sound 29 511 536870912 0 (by decide)⟩

theorem generated_descent_515 :
    ∃ t : Nat, iterate t 515 < 515 := by
  exact ⟨6, certificate_sound 6 3 64 8 (by decide)⟩

theorem generated_descent_519 :
    ∃ t : Nat, iterate t 519 < 519 := by
  exact ⟨11, certificate_sound 11 519 2048 0 (by decide)⟩

theorem generated_descent_523 :
    ∃ t : Nat, iterate t 523 < 523 := by
  exact ⟨8, certificate_sound 8 11 256 2 (by decide)⟩

theorem generated_descent_527 :
    ∃ t : Nat, iterate t 527 < 527 := by
  exact ⟨11, certificate_sound 11 527 2048 0 (by decide)⟩

theorem generated_descent_531 :
    ∃ t : Nat, iterate t 531 < 531 := by
  exact ⟨6, certificate_sound 6 19 64 8 (by decide)⟩

theorem generated_descent_535 :
    ∃ t : Nat, iterate t 535 < 535 := by
  exact ⟨8, certificate_sound 8 23 256 2 (by decide)⟩

theorem generated_descent_539 :
    ∃ t : Nat, iterate t 539 < 539 := by
  exact ⟨21, certificate_sound 21 539 2097152 0 (by decide)⟩

theorem generated_descent_543 :
    ∃ t : Nat, iterate t 543 < 543 := by
  exact ⟨21, certificate_sound 21 543 2097152 0 (by decide)⟩

theorem generated_descent_547 :
    ∃ t : Nat, iterate t 547 < 547 := by
  exact ⟨6, certificate_sound 6 35 64 8 (by decide)⟩

theorem generated_descent_551 :
    ∃ t : Nat, iterate t 551 < 551 := by
  exact ⟨13, certificate_sound 13 551 8192 0 (by decide)⟩

theorem generated_descent_555 :
    ∃ t : Nat, iterate t 555 < 555 := by
  exact ⟨8, certificate_sound 8 43 256 2 (by decide)⟩

theorem generated_descent_559 :
    ∃ t : Nat, iterate t 559 < 559 := by
  exact ⟨26, certificate_sound 26 559 67108864 0 (by decide)⟩

theorem generated_descent_563 :
    ∃ t : Nat, iterate t 563 < 563 := by
  exact ⟨6, certificate_sound 6 51 64 8 (by decide)⟩

theorem generated_descent_567 :
    ∃ t : Nat, iterate t 567 < 567 := by
  exact ⟨8, certificate_sound 8 55 256 2 (by decide)⟩

theorem generated_descent_571 :
    ∃ t : Nat, iterate t 571 < 571 := by
  exact ⟨11, certificate_sound 11 571 2048 0 (by decide)⟩

theorem generated_descent_575 :
    ∃ t : Nat, iterate t 575 < 575 := by
  exact ⟨16, certificate_sound 16 575 65536 0 (by decide)⟩

theorem generated_descent_579 :
    ∃ t : Nat, iterate t 579 < 579 := by
  exact ⟨6, certificate_sound 6 3 64 9 (by decide)⟩

theorem generated_descent_583 :
    ∃ t : Nat, iterate t 583 < 583 := by
  exact ⟨16, certificate_sound 16 583 65536 0 (by decide)⟩

theorem generated_descent_587 :
    ∃ t : Nat, iterate t 587 < 587 := by
  exact ⟨8, certificate_sound 8 75 256 2 (by decide)⟩

theorem generated_descent_591 :
    ∃ t : Nat, iterate t 591 < 591 := by
  exact ⟨13, certificate_sound 13 591 8192 0 (by decide)⟩

theorem generated_descent_595 :
    ∃ t : Nat, iterate t 595 < 595 := by
  exact ⟨6, certificate_sound 6 19 64 9 (by decide)⟩

theorem generated_descent_599 :
    ∃ t : Nat, iterate t 599 < 599 := by
  exact ⟨8, certificate_sound 8 87 256 2 (by decide)⟩

theorem generated_descent_603 :
    ∃ t : Nat, iterate t 603 < 603 := by
  exact ⟨26, certificate_sound 26 603 67108864 0 (by decide)⟩

theorem generated_descent_607 :
    ∃ t : Nat, iterate t 607 < 607 := by
  exact ⟨13, certificate_sound 13 607 8192 0 (by decide)⟩

theorem generated_descent_611 :
    ∃ t : Nat, iterate t 611 < 611 := by
  exact ⟨6, certificate_sound 6 35 64 9 (by decide)⟩

theorem generated_descent_615 :
    ∃ t : Nat, iterate t 615 < 615 := by
  exact ⟨19, certificate_sound 19 615 524288 0 (by decide)⟩

theorem generated_descent_619 :
    ∃ t : Nat, iterate t 619 < 619 := by
  exact ⟨8, certificate_sound 8 107 256 2 (by decide)⟩

theorem generated_descent_623 :
    ∃ t : Nat, iterate t 623 < 623 := by
  exact ⟨21, certificate_sound 21 623 2097152 0 (by decide)⟩

theorem generated_descent_627 :
    ∃ t : Nat, iterate t 627 < 627 := by
  exact ⟨6, certificate_sound 6 51 64 9 (by decide)⟩

theorem generated_descent_631 :
    ∃ t : Nat, iterate t 631 < 631 := by
  exact ⟨8, certificate_sound 8 119 256 2 (by decide)⟩

theorem generated_descent_635 :
    ∃ t : Nat, iterate t 635 < 635 := by
  exact ⟨13, certificate_sound 13 635 8192 0 (by decide)⟩

theorem generated_descent_639 :
    ∃ t : Nat, iterate t 639 < 639 := by
  exact ⟨37, certificate_sound 37 639 137438953472 0 (by decide)⟩

theorem generated_descent_643 :
    ∃ t : Nat, iterate t 643 < 643 := by
  exact ⟨6, certificate_sound 6 3 64 10 (by decide)⟩

theorem generated_descent_647 :
    ∃ t : Nat, iterate t 647 < 647 := by
  exact ⟨11, certificate_sound 11 647 2048 0 (by decide)⟩

theorem generated_descent_651 :
    ∃ t : Nat, iterate t 651 < 651 := by
  exact ⟨8, certificate_sound 8 139 256 2 (by decide)⟩

theorem generated_descent_655 :
    ∃ t : Nat, iterate t 655 < 655 := by
  exact ⟨11, certificate_sound 11 655 2048 0 (by decide)⟩

theorem generated_descent_659 :
    ∃ t : Nat, iterate t 659 < 659 := by
  exact ⟨6, certificate_sound 6 19 64 10 (by decide)⟩

theorem generated_descent_663 :
    ∃ t : Nat, iterate t 663 < 663 := by
  exact ⟨8, certificate_sound 8 151 256 2 (by decide)⟩

theorem generated_descent_667 :
    ∃ t : Nat, iterate t 667 < 667 := by
  exact ⟨39, certificate_sound 39 667 549755813888 0 (by decide)⟩

theorem generated_descent_671 :
    ∃ t : Nat, iterate t 671 < 671 := by
  exact ⟨63, certificate_sound 63 671 9223372036854775808 0 (by decide)⟩

theorem generated_descent_675 :
    ∃ t : Nat, iterate t 675 < 675 := by
  exact ⟨6, certificate_sound 6 35 64 10 (by decide)⟩

theorem generated_descent_679 :
    ∃ t : Nat, iterate t 679 < 679 := by
  exact ⟨21, certificate_sound 21 679 2097152 0 (by decide)⟩

theorem generated_descent_683 :
    ∃ t : Nat, iterate t 683 < 683 := by
  exact ⟨8, certificate_sound 8 171 256 2 (by decide)⟩

theorem generated_descent_687 :
    ∃ t : Nat, iterate t 687 < 687 := by
  exact ⟨13, certificate_sound 13 687 8192 0 (by decide)⟩

theorem generated_descent_691 :
    ∃ t : Nat, iterate t 691 < 691 := by
  exact ⟨6, certificate_sound 6 51 64 10 (by decide)⟩

theorem generated_descent_695 :
    ∃ t : Nat, iterate t 695 < 695 := by
  exact ⟨8, certificate_sound 8 183 256 2 (by decide)⟩

theorem generated_descent_699 :
    ∃ t : Nat, iterate t 699 < 699 := by
  exact ⟨11, certificate_sound 11 699 2048 0 (by decide)⟩

theorem generated_descent_703 :
    ∃ t : Nat, iterate t 703 < 703 := by
  exact ⟨132, certificate_sound 132 703 5444517870735015415413993718908291383296 0 (by decide)⟩

theorem generated_descent_707 :
    ∃ t : Nat, iterate t 707 < 707 := by
  exact ⟨6, certificate_sound 6 3 64 11 (by decide)⟩

theorem generated_descent_711 :
    ∃ t : Nat, iterate t 711 < 711 := by
  exact ⟨13, certificate_sound 13 711 8192 0 (by decide)⟩

theorem generated_descent_715 :
    ∃ t : Nat, iterate t 715 < 715 := by
  exact ⟨8, certificate_sound 8 203 256 2 (by decide)⟩

theorem generated_descent_719 :
    ∃ t : Nat, iterate t 719 < 719 := by
  exact ⟨21, certificate_sound 21 719 2097152 0 (by decide)⟩

theorem generated_descent_723 :
    ∃ t : Nat, iterate t 723 < 723 := by
  exact ⟨6, certificate_sound 6 19 64 11 (by decide)⟩

theorem generated_descent_727 :
    ∃ t : Nat, iterate t 727 < 727 := by
  exact ⟨8, certificate_sound 8 215 256 2 (by decide)⟩

theorem generated_descent_731 :
    ∃ t : Nat, iterate t 731 < 731 := by
  exact ⟨13, certificate_sound 13 731 8192 0 (by decide)⟩

theorem generated_descent_735 :
    ∃ t : Nat, iterate t 735 < 735 := by
  exact ⟨16, certificate_sound 16 735 65536 0 (by decide)⟩

theorem generated_descent_739 :
    ∃ t : Nat, iterate t 739 < 739 := by
  exact ⟨6, certificate_sound 6 35 64 11 (by decide)⟩

theorem generated_descent_743 :
    ∃ t : Nat, iterate t 743 < 743 := by
  exact ⟨39, certificate_sound 39 743 549755813888 0 (by decide)⟩

theorem generated_descent_747 :
    ∃ t : Nat, iterate t 747 < 747 := by
  exact ⟨8, certificate_sound 8 235 256 2 (by decide)⟩

theorem generated_descent_751 :
    ∃ t : Nat, iterate t 751 < 751 := by
  exact ⟨34, certificate_sound 34 751 17179869184 0 (by decide)⟩

theorem generated_descent_755 :
    ∃ t : Nat, iterate t 755 < 755 := by
  exact ⟨6, certificate_sound 6 51 64 11 (by decide)⟩

theorem generated_descent_759 :
    ∃ t : Nat, iterate t 759 < 759 := by
  exact ⟨8, certificate_sound 8 247 256 2 (by decide)⟩

theorem generated_descent_763 :
    ∃ t : Nat, iterate t 763 < 763 := by
  exact ⟨32, certificate_sound 32 763 4294967296 0 (by decide)⟩

theorem generated_descent_767 :
    ∃ t : Nat, iterate t 767 < 767 := by
  exact ⟨26, certificate_sound 26 767 67108864 0 (by decide)⟩

theorem generated_descent_771 :
    ∃ t : Nat, iterate t 771 < 771 := by
  exact ⟨6, certificate_sound 6 3 64 12 (by decide)⟩

theorem generated_descent_775 :
    ∃ t : Nat, iterate t 775 < 775 := by
  exact ⟨11, certificate_sound 11 775 2048 0 (by decide)⟩

theorem generated_descent_779 :
    ∃ t : Nat, iterate t 779 < 779 := by
  exact ⟨8, certificate_sound 8 11 256 3 (by decide)⟩

theorem generated_descent_783 :
    ∃ t : Nat, iterate t 783 < 783 := by
  exact ⟨11, certificate_sound 11 783 2048 0 (by decide)⟩

theorem generated_descent_787 :
    ∃ t : Nat, iterate t 787 < 787 := by
  exact ⟨6, certificate_sound 6 19 64 12 (by decide)⟩

theorem generated_descent_791 :
    ∃ t : Nat, iterate t 791 < 791 := by
  exact ⟨8, certificate_sound 8 23 256 3 (by decide)⟩

theorem generated_descent_795 :
    ∃ t : Nat, iterate t 795 < 795 := by
  exact ⟨44, certificate_sound 44 795 17592186044416 0 (by decide)⟩

theorem generated_descent_799 :
    ∃ t : Nat, iterate t 799 < 799 := by
  exact ⟨21, certificate_sound 21 799 2097152 0 (by decide)⟩

theorem generated_descent_803 :
    ∃ t : Nat, iterate t 803 < 803 := by
  exact ⟨6, certificate_sound 6 35 64 12 (by decide)⟩

theorem generated_descent_807 :
    ∃ t : Nat, iterate t 807 < 807 := by
  exact ⟨13, certificate_sound 13 807 8192 0 (by decide)⟩

theorem generated_descent_811 :
    ∃ t : Nat, iterate t 811 < 811 := by
  exact ⟨8, certificate_sound 8 43 256 3 (by decide)⟩

theorem generated_descent_815 :
    ∃ t : Nat, iterate t 815 < 815 := by
  exact ⟨16, certificate_sound 16 815 65536 0 (by decide)⟩

theorem generated_descent_819 :
    ∃ t : Nat, iterate t 819 < 819 := by
  exact ⟨6, certificate_sound 6 51 64 12 (by decide)⟩

theorem generated_descent_823 :
    ∃ t : Nat, iterate t 823 < 823 := by
  exact ⟨8, certificate_sound 8 55 256 3 (by decide)⟩

theorem generated_descent_827 :
    ∃ t : Nat, iterate t 827 < 827 := by
  exact ⟨11, certificate_sound 11 827 2048 0 (by decide)⟩

theorem generated_descent_831 :
    ∃ t : Nat, iterate t 831 < 831 := by
  exact ⟨24, certificate_sound 24 831 16777216 0 (by decide)⟩

theorem generated_descent_835 :
    ∃ t : Nat, iterate t 835 < 835 := by
  exact ⟨6, certificate_sound 6 3 64 13 (by decide)⟩

theorem generated_descent_839 :
    ∃ t : Nat, iterate t 839 < 839 := by
  exact ⟨24, certificate_sound 24 839 16777216 0 (by decide)⟩

theorem generated_descent_843 :
    ∃ t : Nat, iterate t 843 < 843 := by
  exact ⟨8, certificate_sound 8 75 256 3 (by decide)⟩

theorem generated_descent_847 :
    ∃ t : Nat, iterate t 847 < 847 := by
  exact ⟨13, certificate_sound 13 847 8192 0 (by decide)⟩

theorem generated_descent_851 :
    ∃ t : Nat, iterate t 851 < 851 := by
  exact ⟨6, certificate_sound 6 19 64 13 (by decide)⟩

theorem generated_descent_855 :
    ∃ t : Nat, iterate t 855 < 855 := by
  exact ⟨8, certificate_sound 8 87 256 3 (by decide)⟩

theorem generated_descent_859 :
    ∃ t : Nat, iterate t 859 < 859 := by
  exact ⟨26, certificate_sound 26 859 67108864 0 (by decide)⟩

theorem generated_descent_863 :
    ∃ t : Nat, iterate t 863 < 863 := by
  exact ⟨13, certificate_sound 13 863 8192 0 (by decide)⟩

theorem generated_descent_867 :
    ∃ t : Nat, iterate t 867 < 867 := by
  exact ⟨6, certificate_sound 6 35 64 13 (by decide)⟩

theorem generated_descent_871 :
    ∃ t : Nat, iterate t 871 < 871 := by
  exact ⟨57, certificate_sound 57 871 144115188075855872 0 (by decide)⟩

theorem generated_descent_875 :
    ∃ t : Nat, iterate t 875 < 875 := by
  exact ⟨8, certificate_sound 8 107 256 3 (by decide)⟩

theorem generated_descent_879 :
    ∃ t : Nat, iterate t 879 < 879 := by
  exact ⟨19, certificate_sound 19 879 524288 0 (by decide)⟩

theorem generated_descent_883 :
    ∃ t : Nat, iterate t 883 < 883 := by
  exact ⟨6, certificate_sound 6 51 64 13 (by decide)⟩

theorem generated_descent_887 :
    ∃ t : Nat, iterate t 887 < 887 := by
  exact ⟨8, certificate_sound 8 119 256 3 (by decide)⟩

theorem generated_descent_891 :
    ∃ t : Nat, iterate t 891 < 891 := by
  exact ⟨13, certificate_sound 13 891 8192 0 (by decide)⟩

theorem generated_descent_895 :
    ∃ t : Nat, iterate t 895 < 895 := by
  exact ⟨39, certificate_sound 39 895 549755813888 0 (by decide)⟩

theorem generated_descent_899 :
    ∃ t : Nat, iterate t 899 < 899 := by
  exact ⟨6, certificate_sound 6 3 64 14 (by decide)⟩

theorem generated_descent_903 :
    ∃ t : Nat, iterate t 903 < 903 := by
  exact ⟨11, certificate_sound 11 903 2048 0 (by decide)⟩

theorem generated_descent_907 :
    ∃ t : Nat, iterate t 907 < 907 := by
  exact ⟨8, certificate_sound 8 139 256 3 (by decide)⟩

theorem generated_descent_911 :
    ∃ t : Nat, iterate t 911 < 911 := by
  exact ⟨11, certificate_sound 11 911 2048 0 (by decide)⟩

theorem generated_descent_915 :
    ∃ t : Nat, iterate t 915 < 915 := by
  exact ⟨6, certificate_sound 6 19 64 14 (by decide)⟩

theorem generated_descent_919 :
    ∃ t : Nat, iterate t 919 < 919 := by
  exact ⟨8, certificate_sound 8 151 256 3 (by decide)⟩

theorem generated_descent_923 :
    ∃ t : Nat, iterate t 923 < 923 := by
  exact ⟨16, certificate_sound 16 923 65536 0 (by decide)⟩

theorem generated_descent_927 :
    ∃ t : Nat, iterate t 927 < 927 := by
  exact ⟨60, certificate_sound 60 927 1152921504606846976 0 (by decide)⟩

theorem generated_descent_931 :
    ∃ t : Nat, iterate t 931 < 931 := by
  exact ⟨6, certificate_sound 6 35 64 14 (by decide)⟩

theorem generated_descent_935 :
    ∃ t : Nat, iterate t 935 < 935 := by
  exact ⟨19, certificate_sound 19 935 524288 0 (by decide)⟩

theorem generated_descent_939 :
    ∃ t : Nat, iterate t 939 < 939 := by
  exact ⟨8, certificate_sound 8 171 256 3 (by decide)⟩

theorem generated_descent_943 :
    ∃ t : Nat, iterate t 943 < 943 := by
  exact ⟨13, certificate_sound 13 943 8192 0 (by decide)⟩

theorem generated_descent_947 :
    ∃ t : Nat, iterate t 947 < 947 := by
  exact ⟨6, certificate_sound 6 51 64 14 (by decide)⟩

theorem generated_descent_951 :
    ∃ t : Nat, iterate t 951 < 951 := by
  exact ⟨8, certificate_sound 8 183 256 3 (by decide)⟩

theorem generated_descent_955 :
    ∃ t : Nat, iterate t 955 < 955 := by
  exact ⟨11, certificate_sound 11 955 2048 0 (by decide)⟩

theorem generated_descent_959 :
    ∃ t : Nat, iterate t 959 < 959 := by
  exact ⟨34, certificate_sound 34 959 17179869184 0 (by decide)⟩

theorem generated_descent_963 :
    ∃ t : Nat, iterate t 963 < 963 := by
  exact ⟨6, certificate_sound 6 3 64 15 (by decide)⟩

theorem generated_descent_967 :
    ∃ t : Nat, iterate t 967 < 967 := by
  exact ⟨13, certificate_sound 13 967 8192 0 (by decide)⟩

theorem generated_descent_971 :
    ∃ t : Nat, iterate t 971 < 971 := by
  exact ⟨8, certificate_sound 8 203 256 3 (by decide)⟩

theorem generated_descent_975 :
    ∃ t : Nat, iterate t 975 < 975 := by
  exact ⟨16, certificate_sound 16 975 65536 0 (by decide)⟩

theorem generated_descent_979 :
    ∃ t : Nat, iterate t 979 < 979 := by
  exact ⟨6, certificate_sound 6 19 64 15 (by decide)⟩

theorem generated_descent_983 :
    ∃ t : Nat, iterate t 983 < 983 := by
  exact ⟨8, certificate_sound 8 215 256 3 (by decide)⟩

theorem generated_descent_987 :
    ∃ t : Nat, iterate t 987 < 987 := by
  exact ⟨13, certificate_sound 13 987 8192 0 (by decide)⟩

theorem generated_descent_991 :
    ∃ t : Nat, iterate t 991 < 991 := by
  exact ⟨42, certificate_sound 42 991 4398046511104 0 (by decide)⟩

theorem generated_descent_995 :
    ∃ t : Nat, iterate t 995 < 995 := by
  exact ⟨6, certificate_sound 6 35 64 15 (by decide)⟩

theorem generated_descent_999 :
    ∃ t : Nat, iterate t 999 < 999 := by
  exact ⟨16, certificate_sound 16 999 65536 0 (by decide)⟩

end CollatzLab

#print axioms CollatzLab.generated_descent_703
