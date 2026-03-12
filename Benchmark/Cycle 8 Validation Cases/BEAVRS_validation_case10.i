BEAVRS PWR - Loading Sequence case10_add_J13: Add J13 assembly
c Units: cm
c =============================================================================
c CELL CARDS
c =============================================================================
c ============================================================
c ============================================================
c  SECTION 1: PIN CELL UNIVERSES
c  Base radial pincells used to fill assembly lattices
c ============================================================
c
c  1A: FUEL PIN CELLS
c  u=311 (3.1%), u=324 (2.4%), u=316 (1.6%) - no grid
c  u=331/334/336 - Inconel grid, u=341/344/346 - Zircaloy grid
c ============================================================
c --- Fuel pin 3.1% no grid (u=311) ---
c ============================================================
c --- Fuel pin 3.1% normal (u=311) ---
3111  1  -10.30  -501           u=311 imp:n=1
3112  8  -0.0016  501 -502      u=311 imp:n=1  $ He gap
3113  7  -6.55    502 -503      u=311 imp:n=1  $ Zirc clad
3114  4  -0.740   503           u=311 imp:n=1  $ moderator
c --- Fuel pin 2.4% normal (u=324) ---
3241  2  -10.30  -501           u=324 imp:n=1
3242  8  -0.0016  501 -502      u=324 imp:n=1
3243  7  -6.55    502 -503      u=324 imp:n=1
3244  4  -0.740   503           u=324 imp:n=1
c --- Fuel pin 1.6% normal (u=316) ---
3161  3  -10.31  -501           u=316 imp:n=1
3162  8  -0.0016  501 -502      u=316 imp:n=1
3163  7  -6.55    502 -503      u=316 imp:n=1
3164  4  -0.740   503           u=316 imp:n=1
c ============================================================
c --- INCONEL grid egg-crate fuel pin universes (top/bottom grids) ---
c ============================================================
c --- 3.1% pin in Inconel grid (u=331) ---
c   Square egg-crate box: inner half-width 0.61015cm, outer = pin cell 0.62992cm
3311  1  -10.30   -501                    u=331 imp:n=1  $ fuel
3312  8  -0.0016   501 -502               u=331 imp:n=1  $ He gap
3313  7  -6.55     502 -503               u=331 imp:n=1  $ Zirc clad
3314  4  -0.740    503 -508 518 -528 538  u=331 imp:n=1  $ water inside Inconel box
3315 10  -8.19     528 -213 212 -211      u=331 imp:n=1  $ Inconel N strip
3317 10  -8.19     214 -538 212 -211      u=331 imp:n=1  $ Inconel S strip
3318 10  -8.19     508 -211 538 -528      u=331 imp:n=1  $ Inconel E strip
3319 10  -8.19     212 -518 538 -528      u=331 imp:n=1  $ Inconel W strip
3316  4  -0.740    503 211:-212:213:-214  u=331 imp:n=1  $ water outside pin cell
c --- 2.4% pin in Inconel grid (u=334) ---
3341  2  -10.30   -501                    u=334 imp:n=1
3342  8  -0.0016   501 -502               u=334 imp:n=1
3343  7  -6.55     502 -503               u=334 imp:n=1
3344  4  -0.740    503 -508 518 -528 538  u=334 imp:n=1  $ water inside Inconel box
3345 10  -8.19     528 -213 212 -211      u=334 imp:n=1  $ Inconel N strip
3347 10  -8.19     214 -538 212 -211      u=334 imp:n=1  $ Inconel S strip
3348 10  -8.19     508 -211 538 -528      u=334 imp:n=1  $ Inconel E strip
3349 10  -8.19     212 -518 538 -528      u=334 imp:n=1  $ Inconel W strip
3346  4  -0.740    503 211:-212:213:-214  u=334 imp:n=1  $ water outside pin cell
c --- 1.6% pin in Inconel grid (u=336) ---
3361  3  -10.31   -501                    u=336 imp:n=1
3362  8  -0.0016   501 -502               u=336 imp:n=1
3363  7  -6.55     502 -503               u=336 imp:n=1
3364  4  -0.740    503 -508 518 -528 538  u=336 imp:n=1  $ water inside Inconel box
3365 10  -8.19     528 -213 212 -211      u=336 imp:n=1  $ Inconel N strip
3367 10  -8.19     214 -538 212 -211      u=336 imp:n=1  $ Inconel S strip
3368 10  -8.19     508 -211 538 -528      u=336 imp:n=1  $ Inconel E strip
3369 10  -8.19     212 -518 538 -528      u=336 imp:n=1  $ Inconel W strip
3366  4  -0.740    503 211:-212:213:-214  u=336 imp:n=1  $ water outside pin cell
c ============================================================
c --- ZIRCALOY grid egg-crate fuel pin universes (intermediate grids) ---
c ============================================================
c --- 3.1% pin in Zircaloy grid (u=341) ---
3411  1  -10.30   -501                    u=341 imp:n=1
3412  8  -0.0016   501 -502               u=341 imp:n=1
3413  7  -6.55     502 -503               u=341 imp:n=1
3414  4  -0.740    503 -510 520 -530 540  u=341 imp:n=1  $ water inside Zirc box
3415  7  -6.55     530 -213 212 -211      u=341 imp:n=1  $ Zircaloy N strip
3417  7  -6.55     214 -540 212 -211      u=341 imp:n=1  $ Zircaloy S strip
3418  7  -6.55     510 -211 540 -530      u=341 imp:n=1  $ Zircaloy E strip
3419  7  -6.55     212 -520 540 -530      u=341 imp:n=1  $ Zircaloy W strip
3416  4  -0.740    503 211:-212:213:-214  u=341 imp:n=1  $ water outside pin cell
c --- 2.4% pin in Zircaloy grid (u=344) ---
3441  2  -10.30   -501                    u=344 imp:n=1
3442  8  -0.0016   501 -502               u=344 imp:n=1
3443  7  -6.55     502 -503               u=344 imp:n=1
3444  4  -0.740    503 -510 520 -530 540  u=344 imp:n=1  $ water inside Zirc box
3445  7  -6.55     530 -213 212 -211      u=344 imp:n=1  $ Zircaloy N strip
3447  7  -6.55     214 -540 212 -211      u=344 imp:n=1  $ Zircaloy S strip
3448  7  -6.55     510 -211 540 -530      u=344 imp:n=1  $ Zircaloy E strip
3449  7  -6.55     212 -520 540 -530      u=344 imp:n=1  $ Zircaloy W strip
3446  4  -0.740    503 211:-212:213:-214  u=344 imp:n=1  $ water outside pin cell
c --- 1.6% pin in Zircaloy grid (u=346) ---
3461  3  -10.31   -501                    u=346 imp:n=1
3462  8  -0.0016   501 -502               u=346 imp:n=1
3463  7  -6.55     502 -503               u=346 imp:n=1
3464  4  -0.740    503 -510 520 -530 540  u=346 imp:n=1  $ water inside Zirc box
3465  7  -6.55     530 -213 212 -211      u=346 imp:n=1  $ Zircaloy N strip
3467  7  -6.55     214 -540 212 -211      u=346 imp:n=1  $ Zircaloy S strip
3468  7  -6.55     510 -211 540 -530      u=346 imp:n=1  $ Zircaloy E strip
3469  7  -6.55     212 -520 540 -530      u=346 imp:n=1  $ Zircaloy W strip
3466  4  -0.740    503 211:-212:213:-214  u=346 imp:n=1  $ water outside pin cell
c ============================================================
c ============================================================
c  1B: GUIDE TUBE & INSTRUMENT TUBE PIN CELLS
c  u=320 (GT normal), u=328 (GT Inconel), u=329 (GT Zircaloy)
c  u=327 (GT dashpot), u=321 (IT normal), u=322/323 (IT grids)
c ============================================================
c ============================================================
c --- Guide tube normal (u=320) ---
3201  4  -0.740  -504           u=320 imp:n=1
3202  7  -6.55    504 -505      u=320 imp:n=1
3203  4  -0.740   505           u=320 imp:n=1
c --- Guide tube in Inconel grid (u=328) ---
3281  4  -0.740   -504                    u=328 imp:n=1
3282  7  -6.55     504 -505               u=328 imp:n=1
3283  4  -0.740    505 -508 518 -528 538  u=328 imp:n=1  $ water inside Inconel box
3284 10  -8.19     528 -213 212 -211      u=328 imp:n=1  $ Inconel N strip
3286 10  -8.19     214 -538 212 -211      u=328 imp:n=1  $ Inconel S strip
3287 10  -8.19     508 -211 538 -528      u=328 imp:n=1  $ Inconel E strip
3288 10  -8.19     212 -518 538 -528      u=328 imp:n=1  $ Inconel W strip
3285  4  -0.740    505 211:-212:213:-214  u=328 imp:n=1  $ water outside pin cell
c --- Guide tube in Zircaloy grid (u=329) ---
3291  4  -0.740   -504                    u=329 imp:n=1
3292  7  -6.55     504 -505               u=329 imp:n=1
3293  4  -0.740    505 -510 520 -530 540  u=329 imp:n=1  $ water inside Zirc box
3294  7  -6.55     530 -213 212 -211      u=329 imp:n=1  $ Zircaloy N strip
3296  7  -6.55     214 -540 212 -211      u=329 imp:n=1  $ Zircaloy S strip
3297  7  -6.55     510 -211 540 -530      u=329 imp:n=1  $ Zircaloy E strip
3298  7  -6.55     212 -520 540 -530      u=329 imp:n=1  $ Zircaloy W strip
3295  4  -0.740    505 211:-212:213:-214  u=329 imp:n=1  $ water outside pin cell
c --- Guide tube dashpot (u=327) ---
c   Thicker-wall GT below the dashpot plane (z < 36.748)
3271  4  -0.740  -570           u=327 imp:n=1  $ Borated water inside dashpot
3272  7  -6.55    570 -571      u=327 imp:n=1  $ Zircaloy-4 dashpot tube wall
3273  4  -0.740   571           u=327 imp:n=1  $ Borated water outside
c --- Instrument tube normal (u=321) ---
3211  9  -0.000616 -506         u=321 imp:n=1
3212  7  -6.55     506 -507     u=321 imp:n=1
3213  4  -0.740    507 -504     u=321 imp:n=1
3214  7  -6.55     504 -505     u=321 imp:n=1
3215  4  -0.740    505          u=321 imp:n=1
c --- Instrument tube in Inconel grid (u=322) ---
3221  9  -0.000616  -506                    u=322 imp:n=1
3222  7  -6.55       506 -507               u=322 imp:n=1
3223  4  -0.740      507 -504               u=322 imp:n=1
3224  7  -6.55       504 -505               u=322 imp:n=1
3225  4  -0.740      505 -508 518 -528 538  u=322 imp:n=1  $ water inside Inconel box
3226 10  -8.19       528 -213 212 -211      u=322 imp:n=1  $ Inconel N strip
3228 10  -8.19       214 -538 212 -211      u=322 imp:n=1  $ Inconel S strip
3229 10  -8.19       508 -211 538 -528      u=322 imp:n=1  $ Inconel E strip
3230 10  -8.19       212 -518 538 -528      u=322 imp:n=1  $ Inconel W strip
3227  4  -0.740      505 211:-212:213:-214  u=322 imp:n=1  $ water outside pin cell
c --- Instrument tube in Zircaloy grid (u=323) ---
3231  9  -0.000616  -506                    u=323 imp:n=1
3232  7  -6.55       506 -507               u=323 imp:n=1
3233  4  -0.740      507 -504               u=323 imp:n=1
3234  7  -6.55       504 -505               u=323 imp:n=1
3235  4  -0.740      505 -510 520 -530 540  u=323 imp:n=1  $ water inside Zirc box
3236  7  -6.55       530 -213 212 -211      u=323 imp:n=1  $ Zircaloy N strip
3238  7  -6.55       214 -540 212 -211      u=323 imp:n=1  $ Zircaloy S strip
3239  7  -6.55       510 -211 540 -530      u=323 imp:n=1  $ Zircaloy E strip
3240  7  -6.55       212 -520 540 -530      u=323 imp:n=1  $ Zircaloy W strip
3237  4  -0.740      505 211:-212:213:-214  u=323 imp:n=1  $ water outside pin cell
c ============================================================
c  1C: UPPER/LOWER AXIAL PIN CELLS
c  u=350/351 (plenum), u=360 (Zirc endcap), u=370 (water)
c  u=380 (nozzle/SPN Inconel 718)
c ============================================================
c --- Plenum pin, no grid (u=350) ---
c   Inconel 718 plenum spring (plenumSpringOR=0.06459) + He fill + Zirc clad
3500 10  -8.19   -564           u=350 imp:n=1  $ Inconel 718 plenum spring
3501  8  -0.0016  564 -502      u=350 imp:n=1  $ He fill (plenum spring space)
3502  7  -6.55    502 -503      u=350 imp:n=1  $ Zircaloy clad
3503  4  -0.740   503           u=350 imp:n=1  $ moderator 
c --- Plenum pin in Inconel grid (u=351) ---
c   Inconel 718 plenum spring + He fill + Zirc clad inside Inconel grid
3510 10  -8.19   -564                    u=351 imp:n=1  $ Inconel 718 plenum spring
3511  8  -0.0016  564 -502               u=351 imp:n=1  $ He fill (plenum spring space)
3512  7  -6.55    502 -503               u=351 imp:n=1  $ Zirc clad
3513  4  -0.740   503 -508 518 -528 538   u=351 imp:n=1  $ water inside Inconel box
3514 10  -8.19    528 -213 212 -211       u=351 imp:n=1  $ Inconel N strip
3515 10  -8.19    214 -538 212 -211       u=351 imp:n=1  $ Inconel S strip
3516 10  -8.19    508 -211 538 -528       u=351 imp:n=1  $ Inconel E strip
3517 10  -8.19    212 -518 538 -528       u=351 imp:n=1  $ Inconel W strip
3518  4  -0.740   503 211:-212:213:-214   u=351 imp:n=1  $ water outside pin cell
c --- Solid Zircaloy pin (u=360) ---
3601  7  -6.55   -503            u=360 imp:n=1  $ solid Zircaloy 
3602  4  -0.740   503            u=360 imp:n=1  $ moderator outside
c --- All-water pin cell (u=370) ---
3701  4  -0.740  -211 212 -213 214  u=370 imp:n=1  $ water fills entire pin cell
3702  0           211:-212:213:-214  u=370 imp:n=0  $ outside pin cell boundary
c --- Inconel 718 nozzle/support plate pin (u=380) ---
3801 5  -8.03   -503            u=380 imp:n=1  $ Inconel 718 pin (lower+upper nozzle/support plates)
3802  4  -0.740   503            u=380 imp:n=1  $ surrounding moderator
c ============================================================
c ============================================================
c  1D: GRID SLEEVE UNIVERSES
c  Edge/corner pieces for assembly grid strap
c  u=94-102 (W,E,N,S,NW,NE,SW,SE corners)
c ============================================================
c ============================================================
c West (u94) 
9001 5 -8.03 212 -242 214 -213 100 -105 u=94 imp:n=1
9002 4 -0.740 242 -211 214 -213 100 -105 u=94 imp:n=1
c East (u95)
9003 5 -8.03 241 -211 214 -213 100 -105 u=95 imp:n=1
9004 4 -0.740 212 -241 214 -213 100 -105 u=95 imp:n=1
c North (u96)
9005 5 -8.03 212 -211 214 -244 100 -105 u=96 imp:n=1
9006 4 -0.740 212 -211 244 -213 100 -105 u=96 imp:n=1
c South (u97)
9007 5 -8.03 212 -211 243 -213 100 -105 u=97 imp:n=1
9008 4 -0.740 212 -211 214 -243 100 -105 u=97 imp:n=1
c NW Corner (u98) 
9009 5 -8.03 212 -242 214 -244 100 -105 u=98 imp:n=1
9010 4 -0.740 212 -211 244 -213 100 -105 u=98 imp:n=1
90100 4 -0.740 242 -211 214 -244 100 -105 u=98 imp:n=1
c NE corner (u100) 
9011 5 -8.03 241 -211 214 -244 100 -105 u=100 imp:n=1
9012 4 -0.740 212 -211 244 -213 100 -105 u=100 imp:n=1
9013 4 -0.740 212 -241 214 -244 100 -105 u=100 imp:n=1
c SW Corner (u101)
9014 5 -8.03 241 -211 243 -213 100 -105 u=101 imp:n=1
9015 4 -0.740 212 -211 214 -243 100 -105 u=101 imp:n=1
90150 4 -0.740 212 -241 243 -213 100 -105 u=101 imp:n=1
c SE Corner (u102) 
9016 5 -8.03 212 -242 243 -213 100 -105 u=102 imp:n=1
9017 4 -0.740 212 -211 214 -243 100 -105 u=102 imp:n=1
90170 4 -0.740 242 -211 243 -213 100 -105 u=102 imp:n=1
9018  0  211:-212:213:-214:-100:105  u=94 imp:n=0
9019  0  211:-212:213:-214:-100:105  u=95 imp:n=0
9020  0  211:-212:213:-214:-100:105  u=96 imp:n=0
9021  0  211:-212:213:-214:-100:105  u=97 imp:n=0
9022  0  211:-212:213:-214:-100:105  u=98 imp:n=0
9023  0  211:-212:213:-214:-100:105  u=100 imp:n=0
9024  0  211:-212:213:-214:-100:105  u=101 imp:n=0
9025  0  211:-212:213:-214:-100:105  u=102 imp:n=0
c ============================================================
c  SECTION 2: BPRA (BURNABLE POISON ROD ASSEMBLY) PIN CELLS
c  Radial geometry (inside guide tube):
c    r<0.21400: Air | 0.21400-0.23051: SS304
c    0.23051-0.24130: He | 0.24130-0.42672: BSG
c    0.42672-0.43688: He | 0.43688-0.48387: SS304
c    0.48387-0.56134: Water | 0.56134-0.60198: Zirc-4 GT
c  u=325/337/347 (active), u=362/363 (plenum), u=326/338 (cap)
c ============================================================
c --- u=325: BPRA active poison, no grid ---
4001  9  -0.000616 -551              u=325  imp:n=1  $ Air void
4002  5  -8.03    551 -552           u=325  imp:n=1  $ SS304 inner clad
4003  8  -0.0016  552 -553           u=325  imp:n=1  $ He gap
4004 11  -2.26    553 -554           u=325  imp:n=1  $ Borosilicate glass
4005  8  -0.0016  554 -555           u=325  imp:n=1  $ He gap
4006  5  -8.03    555 -556           u=325  imp:n=1  $ SS304 outer clad
4007  4  -0.740   556 -504           u=325  imp:n=1  $ Water annulus
4008  7  -6.55    504 -505           u=325  imp:n=1  $ Zirc-4 GT wall
4009  4  -0.740   505                u=325  imp:n=1  $ Borated water
c --- u=337: BPRA pin, INCONEL (top/bottom) grid ---
4101  9  -0.000616 -551                  u=337  imp:n=1  $ Air void
4102  5  -8.03    551 -552               u=337  imp:n=1  $ SS304 inner clad
4103  8  -0.0016  552 -553               u=337  imp:n=1  $ He gap
4104 11  -2.26    553 -554               u=337  imp:n=1  $ Borosilicate glass
4105  8  -0.0016  554 -555               u=337  imp:n=1  $ He gap
4106  5  -8.03    555 -556               u=337  imp:n=1  $ SS304 outer clad
4107  4  -0.740   556 -504               u=337  imp:n=1  $ Water annulus
4108  7  -6.55    504 -505               u=337  imp:n=1  $ Zirc-4 GT wall
4109  4  -0.740   505 -508 518 -528 538  u=337  imp:n=1  $ water inside Inconel box
4110 10  -8.19    528 -213 212 -211      u=337  imp:n=1  $ Inconel N strip
4112 10  -8.19    214 -538 212 -211      u=337  imp:n=1  $ Inconel S strip
4113 10  -8.19    508 -211 538 -528      u=337  imp:n=1  $ Inconel E strip
4114 10  -8.19    212 -518 538 -528      u=337  imp:n=1  $ Inconel W strip
4111  4  -0.740   505 211:-212:213:-214  u=337  imp:n=1  $ water outside pin cell
c --- u=347: BPRA pin, ZIRCALOY (intermediate) grid ---
4201  9  -0.000616 -551                  u=347  imp:n=1  $ Air void
4202  5  -8.03    551 -552               u=347  imp:n=1  $ SS304 inner clad
4203  8  -0.0016  552 -553               u=347  imp:n=1  $ He gap
4204 11  -2.26    553 -554               u=347  imp:n=1  $ Borosilicate glass
4205  8  -0.0016  554 -555               u=347  imp:n=1  $ He gap
4206  5  -8.03    555 -556               u=347  imp:n=1  $ SS304 outer clad
4207  4  -0.740   556 -504               u=347  imp:n=1  $ Water annulus
4208  7  -6.55    504 -505               u=347  imp:n=1  $ Zirc-4 GT wall
4209  4  -0.740   505 -510 520 -530 540  u=347  imp:n=1  $ water inside Zirc box
4210  7  -6.55    530 -213 212 -211      u=347  imp:n=1  $ Zircaloy N strip
4212  7  -6.55    214 -540 212 -211      u=347  imp:n=1  $ Zircaloy S strip
4213  7  -6.55    510 -211 540 -530      u=347  imp:n=1  $ Zircaloy E strip
4214  7  -6.55    212 -520 540 -530      u=347  imp:n=1  $ Zircaloy W strip
4211  4  -0.740   505 211:-212:213:-214  u=347  imp:n=1  $ water outside pin cell
c =============================================================================
c  BPRA END-CAP PIN CELL UNIVERSES
c  (SS304 solid plug inside guide tube - used for BPRA lower fitting and upper cap)
c  Outer radius matches BPRA outer SS304 clad OR = 0.48387 cm (surface 507)
c =============================================================================
c --- BPRA SS304 end-cap, no grid (u=326) ---
8101   5  -8.03   -507           u=326 imp:n=1  $ SS304 BPRA end-cap plug
8102   4  -0.740   507 -504      u=326 imp:n=1  $ Water annulus to GT IR
8103   7  -6.55    504 -505      u=326 imp:n=1  $ Zirc-4 GT wall
8104   4  -0.740   505           u=326 imp:n=1  $ Borated water outside GT
c --- BPRA SS304 end-cap, Inconel grid (u=338) ---
8105   5  -8.03   -507                  u=338 imp:n=1  $ SS304 BPRA end-cap plug
8106   4  -0.740   507 -504             u=338 imp:n=1  $ Water annulus to GT IR
8107   7  -6.55    504 -505             u=338 imp:n=1  $ Zirc-4 GT wall
8108   4  -0.740   505 -508 518 -528 538  u=338 imp:n=1  $ water inside Inconel box
8109  10  -8.19    528 -213 212 -211    u=338 imp:n=1  $ Inconel N strip
8110  10  -8.19    214 -538 212 -211    u=338 imp:n=1  $ Inconel S strip
8111  10  -8.19    508 -211 538 -528    u=338 imp:n=1  $ Inconel E strip
8112  10  -8.19    212 -518 538 -528    u=338 imp:n=1  $ Inconel W strip
8113   4  -0.740   505 211:-212:213:-214  u=338 imp:n=1  $ water outside pin cell
c --- BPRA plenum pincell, no grid (u=362) ---
c   Air void + SS304 inner clad + He (plenum) + SS304 outer clad inside GT
8200   9  -0.000616  -551              u=362 imp:n=1  $ Air void
8201   5  -8.03       551 -552         u=362 imp:n=1  $ SS304 inner clad
8202   8  -0.0016     552 -555         u=362 imp:n=1  $ He plenum annulus
8203   5  -8.03       555 -556         u=362 imp:n=1  $ SS304 outer clad
8204   4  -0.740      556 -504         u=362 imp:n=1  $ Water annulus to GT IR
8205   7  -6.55       504 -505         u=362 imp:n=1  $ Zirc-4 GT wall
8206   4  -0.740      505              u=362 imp:n=1  $ Borated water outside GT
c --- BPRA plenum pincell, Inconel grid (u=363) ---
c   Air void + SS304 inner clad + He (plenum) + SS304 outer clad + Inconel grid
8207   9  -0.000616  -551              u=363 imp:n=1  $ Air void
8208   5  -8.03       551 -552         u=363 imp:n=1  $ SS304 inner clad
8209   8  -0.0016     552 -555         u=363 imp:n=1  $ He plenum annulus
8210   5  -8.03       555 -556         u=363 imp:n=1  $ SS304 outer clad
8211   4  -0.740      556 -504         u=363 imp:n=1  $ Water annulus to GT IR
8212   7  -6.55       504 -505         u=363 imp:n=1  $ Zirc-4 GT wall
8213   4  -0.740      505 -508 518 -528 538  u=363 imp:n=1  $ water inside Inconel box
8214  10  -8.19       528 -213 212 -211      u=363 imp:n=1  $ Inconel N strip
8215  10  -8.19       214 -538 212 -211      u=363 imp:n=1  $ Inconel S strip
8216  10  -8.19       508 -211 538 -528      u=363 imp:n=1  $ Inconel E strip
8217  10  -8.19       212 -518 538 -528      u=363 imp:n=1  $ Inconel W strip
8218   4  -0.740      505 211:-212:213:-214  u=363 imp:n=1  $ water outside pin cell
c ============================================================
c  SECTION 3: RCCA (ROD CLUSTER CONTROL ASSEMBLY) PIN CELLS
c  u=500/502 (AIC), u=510/512 (B4C), u=520 (spacer)
c  u=530/531 (plenum spring), u=540/541 (fitting), u=550 (SS rod)
c ============================================================
c --- RCCA AIC absorber, no grid (u=500) ---
6000  12  -10.16   -561           u=500 imp:n=1  $ AIC absorber
6001   8  -0.0016  561 -506      u=500 imp:n=1  $ He gap
6002   5  -8.03    506 -507             u=500 imp:n=1  $ SS304 clad
6003   4  -0.740   507 -504             u=500 imp:n=1  $ Water to GT IR
6004   7  -6.55    504 -505             u=500 imp:n=1  $ Zirc-4 GT wall
6005   4  -0.740   505                u=500 imp:n=1  $ Water outside GT
c --- RCCA AIC absorber, Zircaloy grid (u=502) ---
6017  12  -10.16   -561           u=502 imp:n=1  $ AIC absorber
6018   8  -0.0016  561 -506      u=502 imp:n=1  $ He gap
6019   5  -8.03    506 -507             u=502 imp:n=1  $ SS304 clad
6020   4  -0.740   507 -504             u=502 imp:n=1  $ Water to GT IR
6021   7  -6.55    504 -505             u=502 imp:n=1  $ Zirc-4 GT wall
6022   4  -0.740   505 -510 520 -530 540  u=502 imp:n=1  $ water inside Zirc box
6023   7  -6.55    530 -213 212 -211      u=502 imp:n=1  $ Zircaloy N strip
6024   7  -6.55    214 -540 212 -211      u=502 imp:n=1  $ Zircaloy S strip
6025   7  -6.55    510 -211 540 -530      u=502 imp:n=1  $ Zircaloy E strip
6026   7  -6.55    212 -520 540 -530      u=502 imp:n=1  $ Zircaloy W strip
6027   4  -0.740   505 211:-212:213:-214  u=502 imp:n=1  $ water outside pin cell
c --- RCCA B4C absorber, no grid (u=510) ---
6028  13  -1.76   -562           u=510 imp:n=1  $ B4C absorber
6029   8  -0.0016  562 -506      u=510 imp:n=1  $ He gap
6030   5  -8.03    506 -507             u=510 imp:n=1  $ SS304 clad
6031   4  -0.740   507 -504             u=510 imp:n=1  $ Water to GT IR
6032   7  -6.55    504 -505             u=510 imp:n=1  $ Zirc-4 GT wall
6033   4  -0.740   505                u=510 imp:n=1  $ Water outside GT
c --- RCCA B4C absorber, Zircaloy grid (u=512) ---
6045  13  -1.76   -562           u=512 imp:n=1  $ B4C absorber
6046   8  -0.0016  562 -506      u=512 imp:n=1  $ He gap
6047   5  -8.03    506 -507             u=512 imp:n=1  $ SS304 clad
6048   4  -0.740   507 -504             u=512 imp:n=1  $ Water to GT IR
6049   7  -6.55    504 -505             u=512 imp:n=1  $ Zirc-4 GT wall
6050   4  -0.740   505 -510 520 -530 540  u=512 imp:n=1  $ water inside Zirc box
6051   7  -6.55    530 -213 212 -211      u=512 imp:n=1  $ Zircaloy N strip
6052   7  -6.55    214 -540 212 -211      u=512 imp:n=1  $ Zircaloy S strip
6053   7  -6.55    510 -211 540 -530      u=512 imp:n=1  $ Zircaloy E strip
6054   7  -6.55    212 -520 540 -530      u=512 imp:n=1  $ Zircaloy W strip
6055   4  -0.740   505 211:-212:213:-214  u=512 imp:n=1  $ water outside pin cell
c --- RCCA SS304 spacer, no grid (u=520) ---
6056  5  -8.03   -563           u=520 imp:n=1  $ SS304 spacer
6057   8  -0.0016  563 -506      u=520 imp:n=1  $ He gap
6058   5  -8.03    506 -507             u=520 imp:n=1  $ SS304 clad
6059   4  -0.740   507 -504             u=520 imp:n=1  $ Water to GT IR
6060   7  -6.55    504 -505             u=520 imp:n=1  $ Zirc-4 GT wall
6061   4  -0.740   505                u=520 imp:n=1  $ Water outside GT
c --- RCCA Inconel 718 spring, no grid (u=530) ---
6084  10  -8.19   -564           u=530 imp:n=1  $ Inconel 718 spring
6085   9  -0.000616  564 -506      u=530 imp:n=1  $ Air gap (was He, per BEAVRS - no He in RCCA rods)
6086   5  -8.03    506 -507             u=530 imp:n=1  $ SS304 clad
6087   4  -0.740   507 -504             u=530 imp:n=1  $ Water to GT IR
6088   7  -6.55    504 -505             u=530 imp:n=1  $ Zirc-4 GT wall
6089   4  -0.740   505                u=530 imp:n=1  $ Water outside GT
c --- RCCA Inconel 718 spring, Inconel grid (u=531) ---
6090  10  -8.19   -564           u=531 imp:n=1  $ Inconel 718 spring
6091   9  -0.000616  564 -506      u=531 imp:n=1  $ Air gap (was He, per BEAVRS - no He in RCCA rods)
6092   5  -8.03    506 -507             u=531 imp:n=1  $ SS304 clad
6093   4  -0.740   507 -504             u=531 imp:n=1  $ Water to GT IR
6094   7  -6.55    504 -505             u=531 imp:n=1  $ Zirc-4 GT wall
6095   4  -0.740   505 -508 518 -528 538  u=531 imp:n=1  $ water inside Inconel box
6096  10  -8.19    528 -213 212 -211      u=531 imp:n=1  $ Inconel N strip
6097  10  -8.19    214 -538 212 -211      u=531 imp:n=1  $ Inconel S strip
6098  10  -8.19    508 -211 538 -528      u=531 imp:n=1  $ Inconel E strip
6099  10  -8.19    212 -518 538 -528      u=531 imp:n=1  $ Inconel W strip
6100   4  -0.740   505 211:-212:213:-214  u=531 imp:n=1  $ water outside pin cell
c --- RCCA SS304 lower fitting, no grid (u=540) ---
6112  5  -8.03   -507           u=540 imp:n=1  $ SS304 lower fitting
6113   4  -0.740    507 -504           u=540 imp:n=1  $ Water to GT IR
6114   7  -6.55     504 -505           u=540 imp:n=1  $ Zirc-4 GT wall
6115   4  -0.740    505              u=540 imp:n=1  $ Water outside GT
c --- RCCA SS304 lower fitting, Inconel grid (u=541) ---
6116  5  -8.03   -507           u=541 imp:n=1  $ SS304 lower fitting
6117   4  -0.740    507 -504           u=541 imp:n=1  $ Water to GT IR
6118   7  -6.55     504 -505           u=541 imp:n=1  $ Zirc-4 GT wall
6119   4  -0.740    505 -508 518 -528 538  u=541 imp:n=1  $ water inside Inconel box
6120  10  -8.19     528 -213 212 -211      u=541 imp:n=1  $ Inconel N strip
6121  10  -8.19     214 -538 212 -211      u=541 imp:n=1  $ Inconel S strip
6122  10  -8.19     508 -211 538 -528      u=541 imp:n=1  $ Inconel E strip
6123  10  -8.19     212 -518 538 -528      u=541 imp:n=1  $ Inconel W strip
6124   4  -0.740    505 211:-212:213:-214  u=541 imp:n=1  $ water outside pin cell
c --- RCCA SS304 upper rod (solid SS304), no grid (u=550) ---
c   Above RCCA plenum top: hollow SS304 tube with air inside, per BEAVRS
6134   5  -8.03      -507          u=550 imp:n=1  $ SS304 solid upper rod
6135   4  -0.740     507 -504      u=550 imp:n=1  $ Water to GT IR
6136   7  -6.55      504 -505      u=550 imp:n=1  $ Zirc-4 GT wall
6137   4  -0.740     505           u=550 imp:n=1  $ Water outside GT
c =============================================================================
c ============================================================
c  SECTION 4: RCCA ASSEMBLY LATTICES (17x17 pin arrays)
c  Each RCCA bank fills all 24 GT positions with the RCCA pincell
c  for the appropriate axial region (AIC, B4C, spacer, etc.)
c  Variants: enrichment x grid type x IT/noIT
c ============================================================
c =============================================================================
c ---- u=600: 1.6% RCCA-aic noIT none ----
6156  0  -211 212 -213 214 100 -105 lat=1 u=600 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 500 316 1R 500 316 1R 500 316 4R 99
     99 316 2R 500 316 8R 500 316 2R 99
     99 316 16R 99
     99 316 1R 500 316 1R 500 316 1R 500 316 1R 500 316 1R 500 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 500 316 1R 500 316 1R 320 316 1R 500 316 1R 500 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 500 316 1R 500 316 1R 500 316 1R 500 316 1R 500 316 1R 99
     99 316 16R 99
     99 316 2R 500 316 8R 500 316 2R 99
     99 316 4R 500 316 1R 500 316 1R 500 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=601: 1.6% RCCA-aic w/IT none ----
6157  0  -211 212 -213 214 100 -105 lat=1 u=601 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 500 316 1R 500 316 1R 500 316 4R 99
     99 316 2R 500 316 8R 500 316 2R 99
     99 316 16R 99
     99 316 1R 500 316 1R 500 316 1R 500 316 1R 500 316 1R 500 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 500 316 1R 500 316 1R 321 316 1R 500 316 1R 500 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 500 316 1R 500 316 1R 500 316 1R 500 316 1R 500 316 1R 99
     99 316 16R 99
     99 316 2R 500 316 8R 500 316 2R 99
     99 316 4R 500 316 1R 500 316 1R 500 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=604: 1.6% RCCA-aic noIT zircaloy ----
6160  0  -211 212 -213 214 100 -105 lat=1 u=604 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 502 346 1R 502 346 1R 502 346 4R 94
     95 346 2R 502 346 8R 502 346 2R 94
     95 346 16R 94
     95 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 502 346 1R 502 346 1R 329 346 1R 502 346 1R 502 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 94
     95 346 16R 94
     95 346 2R 502 346 8R 502 346 2R 94
     95 346 4R 502 346 1R 502 346 1R 502 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c ---- u=605: 1.6% RCCA-aic w/IT zircaloy ----
6161  0  -211 212 -213 214 100 -105 lat=1 u=605 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 502 346 1R 502 346 1R 502 346 4R 94
     95 346 2R 502 346 8R 502 346 2R 94
     95 346 16R 94
     95 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 502 346 1R 502 346 1R 323 346 1R 502 346 1R 502 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 94
     95 346 16R 94
     95 346 2R 502 346 8R 502 346 2R 94
     95 346 4R 502 346 1R 502 346 1R 502 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c ---- u=606: 1.6% RCCA-b4c noIT none ----
6162  0  -211 212 -213 214 100 -105 lat=1 u=606 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 510 316 1R 510 316 1R 510 316 4R 99
     99 316 2R 510 316 8R 510 316 2R 99
     99 316 16R 99
     99 316 1R 510 316 1R 510 316 1R 510 316 1R 510 316 1R 510 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 510 316 1R 510 316 1R 320 316 1R 510 316 1R 510 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 510 316 1R 510 316 1R 510 316 1R 510 316 1R 510 316 1R 99
     99 316 16R 99
     99 316 2R 510 316 8R 510 316 2R 99
     99 316 4R 510 316 1R 510 316 1R 510 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=607: 1.6% RCCA-b4c w/IT none ----
6163  0  -211 212 -213 214 100 -105 lat=1 u=607 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 510 316 1R 510 316 1R 510 316 4R 99
     99 316 2R 510 316 8R 510 316 2R 99
     99 316 16R 99
     99 316 1R 510 316 1R 510 316 1R 510 316 1R 510 316 1R 510 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 510 316 1R 510 316 1R 321 316 1R 510 316 1R 510 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 510 316 1R 510 316 1R 510 316 1R 510 316 1R 510 316 1R 99
     99 316 16R 99
     99 316 2R 510 316 8R 510 316 2R 99
     99 316 4R 510 316 1R 510 316 1R 510 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=610: 1.6% RCCA-b4c noIT zircaloy ----
6166  0  -211 212 -213 214 100 -105 lat=1 u=610 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 512 346 1R 512 346 1R 512 346 4R 94
     95 346 2R 512 346 8R 512 346 2R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 329 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 2R 512 346 8R 512 346 2R 94
     95 346 4R 512 346 1R 512 346 1R 512 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c ---- u=611: 1.6% RCCA-b4c w/IT zircaloy ----
6167  0  -211 212 -213 214 100 -105 lat=1 u=611 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 512 346 1R 512 346 1R 512 346 4R 94
     95 346 2R 512 346 8R 512 346 2R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 323 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 2R 512 346 8R 512 346 2R 94
     95 346 4R 512 346 1R 512 346 1R 512 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c ---- u=624: 1.6% RCCA-fitting noIT none ----
6180  0  -211 212 -213 214 100 -105 lat=1 u=624 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 540 316 1R 540 316 1R 540 316 4R 99
     99 316 2R 540 316 8R 540 316 2R 99
     99 316 16R 99
     99 316 1R 540 316 1R 540 316 1R 540 316 1R 540 316 1R 540 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 540 316 1R 540 316 1R 320 316 1R 540 316 1R 540 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 540 316 1R 540 316 1R 540 316 1R 540 316 1R 540 316 1R 99
     99 316 16R 99
     99 316 2R 540 316 8R 540 316 2R 99
     99 316 4R 540 316 1R 540 316 1R 540 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=625: 1.6% RCCA-fitting w/IT none ----
6181  0  -211 212 -213 214 100 -105 lat=1 u=625 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 540 316 1R 540 316 1R 540 316 4R 99
     99 316 2R 540 316 8R 540 316 2R 99
     99 316 16R 99
     99 316 1R 540 316 1R 540 316 1R 540 316 1R 540 316 1R 540 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 540 316 1R 540 316 1R 321 316 1R 540 316 1R 540 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 540 316 1R 540 316 1R 540 316 1R 540 316 1R 540 316 1R 99
     99 316 16R 99
     99 316 2R 540 316 8R 540 316 2R 99
     99 316 4R 540 316 1R 540 316 1R 540 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=626: 1.6% RCCA-fitting noIT inconel ----
6182  0  -211 212 -213 214 100 -105 lat=1 u=626 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 541 336 1R 541 336 1R 541 336 4R 94
     95 336 2R 541 336 8R 541 336 2R 94
     95 336 16R 94
     95 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 541 336 1R 541 336 1R 328 336 1R 541 336 1R 541 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 94
     95 336 16R 94
     95 336 2R 541 336 8R 541 336 2R 94
     95 336 4R 541 336 1R 541 336 1R 541 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ---- u=627: 1.6% RCCA-fitting w/IT inconel ----
6183  0  -211 212 -213 214 100 -105 lat=1 u=627 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 541 336 1R 541 336 1R 541 336 4R 94
     95 336 2R 541 336 8R 541 336 2R 94
     95 336 16R 94
     95 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 541 336 1R 541 336 1R 322 336 1R 541 336 1R 541 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 94
     95 336 16R 94
     95 336 2R 541 336 8R 541 336 2R 94
     95 336 4R 541 336 1R 541 336 1R 541 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ---- u=636: 2.4% RCCA-aic noIT none ----
6192  0  -211 212 -213 214 100 -105 lat=1 u=636 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 500 324 1R 500 324 1R 500 324 4R 99
     99 324 2R 500 324 8R 500 324 2R 99
     99 324 16R 99
     99 324 1R 500 324 1R 500 324 1R 500 324 1R 500 324 1R 500 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 500 324 1R 500 324 1R 320 324 1R 500 324 1R 500 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 500 324 1R 500 324 1R 500 324 1R 500 324 1R 500 324 1R 99
     99 324 16R 99
     99 324 2R 500 324 8R 500 324 2R 99
     99 324 4R 500 324 1R 500 324 1R 500 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=637: 2.4% RCCA-aic w/IT none ----
6193  0  -211 212 -213 214 100 -105 lat=1 u=637 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 500 324 1R 500 324 1R 500 324 4R 99
     99 324 2R 500 324 8R 500 324 2R 99
     99 324 16R 99
     99 324 1R 500 324 1R 500 324 1R 500 324 1R 500 324 1R 500 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 500 324 1R 500 324 1R 321 324 1R 500 324 1R 500 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 500 324 1R 500 324 1R 500 324 1R 500 324 1R 500 324 1R 99
     99 324 16R 99
     99 324 2R 500 324 8R 500 324 2R 99
     99 324 4R 500 324 1R 500 324 1R 500 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=640: 2.4% RCCA-aic noIT zircaloy ----
6196  0  -211 212 -213 214 100 -105 lat=1 u=640 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 502 344 1R 502 344 1R 502 344 4R 94
     95 344 2R 502 344 8R 502 344 2R 94
     95 344 16R 94
     95 344 1R 502 344 1R 502 344 1R 502 344 1R 502 344 1R 502 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 502 344 1R 502 344 1R 329 344 1R 502 344 1R 502 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 502 344 1R 502 344 1R 502 344 1R 502 344 1R 502 344 1R 94
     95 344 16R 94
     95 344 2R 502 344 8R 502 344 2R 94
     95 344 4R 502 344 1R 502 344 1R 502 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=641: 2.4% RCCA-aic w/IT zircaloy ----
6197  0  -211 212 -213 214 100 -105 lat=1 u=641 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 502 344 1R 502 344 1R 502 344 4R 94
     95 344 2R 502 344 8R 502 344 2R 94
     95 344 16R 94
     95 344 1R 502 344 1R 502 344 1R 502 344 1R 502 344 1R 502 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 502 344 1R 502 344 1R 323 344 1R 502 344 1R 502 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 502 344 1R 502 344 1R 502 344 1R 502 344 1R 502 344 1R 94
     95 344 16R 94
     95 344 2R 502 344 8R 502 344 2R 94
     95 344 4R 502 344 1R 502 344 1R 502 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=642: 2.4% RCCA-b4c noIT none ----
6198  0  -211 212 -213 214 100 -105 lat=1 u=642 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 510 324 1R 510 324 1R 510 324 4R 99
     99 324 2R 510 324 8R 510 324 2R 99
     99 324 16R 99
     99 324 1R 510 324 1R 510 324 1R 510 324 1R 510 324 1R 510 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 510 324 1R 510 324 1R 320 324 1R 510 324 1R 510 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 510 324 1R 510 324 1R 510 324 1R 510 324 1R 510 324 1R 99
     99 324 16R 99
     99 324 2R 510 324 8R 510 324 2R 99
     99 324 4R 510 324 1R 510 324 1R 510 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=643: 2.4% RCCA-b4c w/IT none ----
6199  0  -211 212 -213 214 100 -105 lat=1 u=643 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 510 324 1R 510 324 1R 510 324 4R 99
     99 324 2R 510 324 8R 510 324 2R 99
     99 324 16R 99
     99 324 1R 510 324 1R 510 324 1R 510 324 1R 510 324 1R 510 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 510 324 1R 510 324 1R 321 324 1R 510 324 1R 510 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 510 324 1R 510 324 1R 510 324 1R 510 324 1R 510 324 1R 99
     99 324 16R 99
     99 324 2R 510 324 8R 510 324 2R 99
     99 324 4R 510 324 1R 510 324 1R 510 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=646: 2.4% RCCA-b4c noIT zircaloy ----
6202  0  -211 212 -213 214 100 -105 lat=1 u=646 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 512 344 1R 512 344 1R 512 344 4R 94
     95 344 2R 512 344 8R 512 344 2R 94
     95 344 16R 94
     95 344 1R 512 344 1R 512 344 1R 512 344 1R 512 344 1R 512 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 512 344 1R 512 344 1R 329 344 1R 512 344 1R 512 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 512 344 1R 512 344 1R 512 344 1R 512 344 1R 512 344 1R 94
     95 344 16R 94
     95 344 2R 512 344 8R 512 344 2R 94
     95 344 4R 512 344 1R 512 344 1R 512 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=647: 2.4% RCCA-b4c w/IT zircaloy ----
6203  0  -211 212 -213 214 100 -105 lat=1 u=647 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 512 344 1R 512 344 1R 512 344 4R 94
     95 344 2R 512 344 8R 512 344 2R 94
     95 344 16R 94
     95 344 1R 512 344 1R 512 344 1R 512 344 1R 512 344 1R 512 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 512 344 1R 512 344 1R 323 344 1R 512 344 1R 512 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 512 344 1R 512 344 1R 512 344 1R 512 344 1R 512 344 1R 94
     95 344 16R 94
     95 344 2R 512 344 8R 512 344 2R 94
     95 344 4R 512 344 1R 512 344 1R 512 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=660: 2.4% RCCA-fitting noIT none ----
6216  0  -211 212 -213 214 100 -105 lat=1 u=660 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 540 324 1R 540 324 1R 540 324 4R 99
     99 324 2R 540 324 8R 540 324 2R 99
     99 324 16R 99
     99 324 1R 540 324 1R 540 324 1R 540 324 1R 540 324 1R 540 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 540 324 1R 540 324 1R 320 324 1R 540 324 1R 540 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 540 324 1R 540 324 1R 540 324 1R 540 324 1R 540 324 1R 99
     99 324 16R 99
     99 324 2R 540 324 8R 540 324 2R 99
     99 324 4R 540 324 1R 540 324 1R 540 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=661: 2.4% RCCA-fitting w/IT none ----
6217  0  -211 212 -213 214 100 -105 lat=1 u=661 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 540 324 1R 540 324 1R 540 324 4R 99
     99 324 2R 540 324 8R 540 324 2R 99
     99 324 16R 99
     99 324 1R 540 324 1R 540 324 1R 540 324 1R 540 324 1R 540 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 540 324 1R 540 324 1R 321 324 1R 540 324 1R 540 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 540 324 1R 540 324 1R 540 324 1R 540 324 1R 540 324 1R 99
     99 324 16R 99
     99 324 2R 540 324 8R 540 324 2R 99
     99 324 4R 540 324 1R 540 324 1R 540 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=662: 2.4% RCCA-fitting noIT inconel ----
6218  0  -211 212 -213 214 100 -105 lat=1 u=662 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 541 334 1R 541 334 1R 541 334 4R 94
     95 334 2R 541 334 8R 541 334 2R 94
     95 334 16R 94
     95 334 1R 541 334 1R 541 334 1R 541 334 1R 541 334 1R 541 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 541 334 1R 541 334 1R 328 334 1R 541 334 1R 541 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 541 334 1R 541 334 1R 541 334 1R 541 334 1R 541 334 1R 94
     95 334 16R 94
     95 334 2R 541 334 8R 541 334 2R 94
     95 334 4R 541 334 1R 541 334 1R 541 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=663: 2.4% RCCA-fitting w/IT inconel ----
6219  0  -211 212 -213 214 100 -105 lat=1 u=663 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 541 334 1R 541 334 1R 541 334 4R 94
     95 334 2R 541 334 8R 541 334 2R 94
     95 334 16R 94
     95 334 1R 541 334 1R 541 334 1R 541 334 1R 541 334 1R 541 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 541 334 1R 541 334 1R 322 334 1R 541 334 1R 541 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 541 334 1R 541 334 1R 541 334 1R 541 334 1R 541 334 1R 94
     95 334 16R 94
     95 334 2R 541 334 8R 541 334 2R 94
     95 334 4R 541 334 1R 541 334 1R 541 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c =============================================================================
c ============================================================
c  SECTION 5: RCCA UPPER AXIAL ASSEMBLY LATTICES
c  Above active fuel: spacer, plenum, SS rod regions
c  Fuel pins change: plenum(350)->Zirc(360)->water(370)->nozzle(380)
c  u=672/673 (spacer), u=676-679 (plenum), u=680/681 (SS rod)
c  u=684/685 (Zirc+SS), u=686/687 (water+SS), u=688-691 (nozzle/water+SS)
c ============================================================
c =============================================================================
c ---- u=672: Plenum RCCA-spacer noIT none ----
6228  0  -211 212 -213 214 100 -105 lat=1 u=672 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 520 350 1R 520 350 1R 520 350 4R 99
     99 350 2R 520 350 8R 520 350 2R 99
     99 350 16R 99
     99 350 1R 520 350 1R 520 350 1R 520 350 1R 520 350 1R 520 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 520 350 1R 520 350 1R 320 350 1R 520 350 1R 520 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 520 350 1R 520 350 1R 520 350 1R 520 350 1R 520 350 1R 99
     99 350 16R 99
     99 350 2R 520 350 8R 520 350 2R 99
     99 350 4R 520 350 1R 520 350 1R 520 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=673: Plenum RCCA-spacer w/IT none ----
6229  0  -211 212 -213 214 100 -105 lat=1 u=673 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 520 350 1R 520 350 1R 520 350 4R 99
     99 350 2R 520 350 8R 520 350 2R 99
     99 350 16R 99
     99 350 1R 520 350 1R 520 350 1R 520 350 1R 520 350 1R 520 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 520 350 1R 520 350 1R 321 350 1R 520 350 1R 520 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 520 350 1R 520 350 1R 520 350 1R 520 350 1R 520 350 1R 99
     99 350 16R 99
     99 350 2R 520 350 8R 520 350 2R 99
     99 350 4R 520 350 1R 520 350 1R 520 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=676: Plenum RCCA-plenum noIT none ----
6232  0  -211 212 -213 214 100 -105 lat=1 u=676 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 530 350 1R 530 350 1R 530 350 4R 99
     99 350 2R 530 350 8R 530 350 2R 99
     99 350 16R 99
     99 350 1R 530 350 1R 530 350 1R 530 350 1R 530 350 1R 530 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 530 350 1R 530 350 1R 320 350 1R 530 350 1R 530 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 530 350 1R 530 350 1R 530 350 1R 530 350 1R 530 350 1R 99
     99 350 16R 99
     99 350 2R 530 350 8R 530 350 2R 99
     99 350 4R 530 350 1R 530 350 1R 530 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=677: Plenum RCCA-plenum w/IT none ----
6233  0  -211 212 -213 214 100 -105 lat=1 u=677 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 530 350 1R 530 350 1R 530 350 4R 99
     99 350 2R 530 350 8R 530 350 2R 99
     99 350 16R 99
     99 350 1R 530 350 1R 530 350 1R 530 350 1R 530 350 1R 530 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 530 350 1R 530 350 1R 321 350 1R 530 350 1R 530 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 530 350 1R 530 350 1R 530 350 1R 530 350 1R 530 350 1R 99
     99 350 16R 99
     99 350 2R 530 350 8R 530 350 2R 99
     99 350 4R 530 350 1R 530 350 1R 530 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=678: Plenum RCCA-plenum noIT inconel ----
6234  0  -211 212 -213 214 100 -105 lat=1 u=678 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 531 351 1R 531 351 1R 531 351 4R 94
     95 351 2R 531 351 8R 531 351 2R 94
     95 351 16R 94
     95 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 531 351 1R 531 351 1R 328 351 1R 531 351 1R 531 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 94
     95 351 16R 94
     95 351 2R 531 351 8R 531 351 2R 94
     95 351 4R 531 351 1R 531 351 1R 531 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=679: Plenum RCCA-plenum w/IT inconel ----
6235  0  -211 212 -213 214 100 -105 lat=1 u=679 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 531 351 1R 531 351 1R 531 351 4R 94
     95 351 2R 531 351 8R 531 351 2R 94
     95 351 16R 94
     95 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 531 351 1R 531 351 1R 322 351 1R 531 351 1R 531 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 94
     95 351 16R 94
     95 351 2R 531 351 8R 531 351 2R 94
     95 351 4R 531 351 1R 531 351 1R 531 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=680: Plenum RCCA-ssrod noIT none ----
6236  0  -211 212 -213 214 100 -105 lat=1 u=680 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 550 350 1R 550 350 1R 550 350 4R 99
     99 350 2R 550 350 8R 550 350 2R 99
     99 350 16R 99
     99 350 1R 550 350 1R 550 350 1R 550 350 1R 550 350 1R 550 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 550 350 1R 550 350 1R 320 350 1R 550 350 1R 550 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 550 350 1R 550 350 1R 550 350 1R 550 350 1R 550 350 1R 99
     99 350 16R 99
     99 350 2R 550 350 8R 550 350 2R 99
     99 350 4R 550 350 1R 550 350 1R 550 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=681: Plenum RCCA-ssrod w/IT none ----
6237  0  -211 212 -213 214 100 -105 lat=1 u=681 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 550 350 1R 550 350 1R 550 350 4R 99
     99 350 2R 550 350 8R 550 350 2R 99
     99 350 16R 99
     99 350 1R 550 350 1R 550 350 1R 550 350 1R 550 350 1R 550 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 550 350 1R 550 350 1R 321 350 1R 550 350 1R 550 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 550 350 1R 550 350 1R 550 350 1R 550 350 1R 550 350 1R 99
     99 350 16R 99
     99 350 2R 550 350 8R 550 350 2R 99
     99 350 4R 550 350 1R 550 350 1R 550 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=684: Zirc pin + RCCA SS rod noIT ----
6240  0  -211 212 -213 214 100 -105 lat=1 u=684 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 550 360 1R 550 360 1R 550 360 4R 99
     99 360 2R 550 360 8R 550 360 2R 99
     99 360 16R 99
     99 360 1R 550 360 1R 550 360 1R 550 360 1R 550 360 1R 550 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 550 360 1R 550 360 1R 320 360 1R 550 360 1R 550 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 550 360 1R 550 360 1R 550 360 1R 550 360 1R 550 360 1R 99
     99 360 16R 99
     99 360 2R 550 360 8R 550 360 2R 99
     99 360 4R 550 360 1R 550 360 1R 550 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=685: Zirc pin + RCCA SS rod w/IT ----
6241  0  -211 212 -213 214 100 -105 lat=1 u=685 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 550 360 1R 550 360 1R 550 360 4R 99
     99 360 2R 550 360 8R 550 360 2R 99
     99 360 16R 99
     99 360 1R 550 360 1R 550 360 1R 550 360 1R 550 360 1R 550 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 550 360 1R 550 360 1R 321 360 1R 550 360 1R 550 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 550 360 1R 550 360 1R 550 360 1R 550 360 1R 550 360 1R 99
     99 360 16R 99
     99 360 2R 550 360 8R 550 360 2R 99
     99 360 4R 550 360 1R 550 360 1R 550 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=686: Water+tubes + RCCA SS rod noIT ----
6242  0  -211 212 -213 214 100 -105 lat=1 u=686 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 550 370 1R 550 370 1R 550 370 4R 99
     99 370 2R 550 370 8R 550 370 2R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 1R 320 370 1R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 2R 550 370 8R 550 370 2R 99
     99 370 4R 550 370 1R 550 370 1R 550 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=687: Water+tubes + RCCA SS rod w/IT ----
6243  0  -211 212 -213 214 100 -105 lat=1 u=687 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 550 370 1R 550 370 1R 550 370 4R 99
     99 370 2R 550 370 8R 550 370 2R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 1R 321 370 1R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 2R 550 370 8R 550 370 2R 99
     99 370 4R 550 370 1R 550 370 1R 550 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=688: Nozzle + RCCA SS rod noIT ----
6244  0  -211 212 -213 214 100 -105 lat=1 u=688 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 550 380 1R 550 380 1R 550 380 4R 99
     99 380 2R 550 380 8R 550 380 2R 99
     99 380 16R 99
     99 380 1R 550 380 1R 550 380 1R 550 380 1R 550 380 1R 550 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 550 380 1R 550 380 1R 370 380 1R 550 380 1R 550 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 550 380 1R 550 380 1R 550 380 1R 550 380 1R 550 380 1R 99
     99 380 16R 99
     99 380 2R 550 380 8R 550 380 2R 99
     99 380 4R 550 380 1R 550 380 1R 550 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=689: Nozzle + RCCA SS rod w/IT ----
6245  0  -211 212 -213 214 100 -105 lat=1 u=689 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 550 380 1R 550 380 1R 550 380 4R 99
     99 380 2R 550 380 8R 550 380 2R 99
     99 380 16R 99
     99 380 1R 550 380 1R 550 380 1R 550 380 1R 550 380 1R 550 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 550 380 1R 550 380 1R 370 380 1R 550 380 1R 550 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 550 380 1R 550 380 1R 550 380 1R 550 380 1R 550 380 1R 99
     99 380 16R 99
     99 380 2R 550 380 8R 550 380 2R 99
     99 380 4R 550 380 1R 550 380 1R 550 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=690: Water + RCCA SS rod noIT ----
6246  0  -211 212 -213 214 100 -105 lat=1 u=690 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 550 370 1R 550 370 1R 550 370 4R 99
     99 370 2R 550 370 8R 550 370 2R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 4R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 2R 550 370 8R 550 370 2R 99
     99 370 4R 550 370 1R 550 370 1R 550 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=691: Water + RCCA SS rod w/IT ----
6247  0  -211 212 -213 214 100 -105 lat=1 u=691 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 550 370 1R 550 370 1R 550 370 4R 99
     99 370 2R 550 370 8R 550 370 2R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 4R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 550 370 1R 99
     99 370 16R 99
     99 370 2R 550 370 8R 550 370 2R 99
     99 370 4R 550 370 1R 550 370 1R 550 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ============================================================
c ============================================================
c  SECTION 6: PLAIN ASSEMBLY LATTICES (no BA, no RCCA)
c  17x17 arrays with fuel pins + empty GTs + IT
c  Variants: enrichment x grid type x IT/noIT
c  Active fuel: u=31/24/16 (IT), u=32/25/17 (noIT)
c  Inconel grid: u=131/124/116 (IT), u=132/125/117 (noIT)
c  Zircaloy grid: u=231/216 (IT), u=232/217 (noIT)
c  Upper axial: u=50/51 (plenum), u=60/61 (Zirc), u=70-72 (water)
c  u=79/80 (nozzle), u=62/63 (endplug+dashpot)
c ============================================================
c ============================================================
c --- Assembly 3.1% normal (u=31) ---
31  0  -211 212 -213 214 100 -105 lat=1 u=31 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 321 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c --- Assembly 2.4% normal (u=24) ---
24  0  -211 212 -213 214 100 -105 lat=1 u=24 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 320 324 1R 320 324 1R 320 324 4R 99
     99 324 2R 320 324 8R 320 324 2R 99
     99 324 16R 99
     99 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 320 324 1R 320 324 1R 321 324 1R 320 324 1R 320 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 99
     99 324 16R 99
     99 324 2R 320 324 8R 320 324 2R 99
     99 324 4R 320 324 1R 320 324 1R 320 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c --- Assembly 1.6% normal (u=16) ---
16  0  -211 212 -213 214 100 -105 lat=1 u=16 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 320 316 1R 320 316 1R 320 316 4R 99
     99 316 2R 320 316 8R 320 316 2R 99
     99 316 16R 99
     99 316 1R 320 316 1R 320 316 1R 320 316 1R 320 316 1R 320 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 320 316 1R 320 316 1R 321 316 1R 320 316 1R 320 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 320 316 1R 320 316 1R 320 316 1R 320 316 1R 320 316 1R 99
     99 316 16R 99
     99 316 2R 320 316 8R 320 316 2R 99
     99 316 4R 320 316 1R 320 316 1R 320 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ============================================================
c --- INCONEL grid assembly universes (top/bottom grids) ---
c ============================================================
c --- Assembly 3.1% in Inconel grid (u=131) ---
131  0  -211 212 -213 214 100 -105 lat=1 u=131 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 322 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c --- Assembly 2.4% in Inconel grid (u=124) ---
124  0  -211 212 -213 214 100 -105 lat=1 u=124 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 328 334 1R 328 334 1R 328 334 4R 94
     95 334 2R 328 334 8R 328 334 2R 94
     95 334 16R 94
     95 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 328 334 1R 328 334 1R 322 334 1R 328 334 1R 328 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 94
     95 334 16R 94
     95 334 2R 328 334 8R 328 334 2R 94
     95 334 4R 328 334 1R 328 334 1R 328 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c --- Assembly 1.6% in Inconel grid (u=116) ---
116  0  -211 212 -213 214 100 -105 lat=1 u=116 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 328 336 1R 328 336 1R 328 336 4R 94
     95 336 2R 328 336 8R 328 336 2R 94
     95 336 16R 94
     95 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 328 336 1R 328 336 1R 322 336 1R 328 336 1R 328 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 94
     95 336 16R 94
     95 336 2R 328 336 8R 328 336 2R 94
     95 336 4R 328 336 1R 328 336 1R 328 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ============================================================
c --- ZIRCALOY grid assembly universes (intermediate grids) ---
c ============================================================
c --- Assembly 3.1% in Zircaloy grid (u=231) ---
231  0  -211 212 -213 214 100 -105 lat=1 u=231 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 323 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c --- Assembly 1.6% in Zircaloy grid (u=216) ---
216  0  -211 212 -213 214 100 -105 lat=1 u=216 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 329 346 1R 329 346 1R 329 346 4R 94
     95 346 2R 329 346 8R 329 346 2R 94
     95 346 16R 94
     95 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 329 346 1R 329 346 1R 323 346 1R 329 346 1R 329 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 94
     95 346 16R 94
     95 346 2R 329 346 8R 329 346 2R 94
     95 346 4R 329 346 1R 329 346 1R 329 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c --- Plenum assembly, no grid (u=50) ---
50  0  -211 212 -213 214 100 -105 lat=1 u=50 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 321 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c --- Plenum assembly, Inconel grid (u=151) ---
151  0  -211 212 -213 214 100 -105 lat=1 u=151 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 322 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c --- Zircaloy pin assembly, no grid (u=60) ---
60  0  -211 212 -213 214 100 -105 lat=1 u=60 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 321 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c --- All-water assembly, no grid (u=70) ---
c  Used in core lattice u=270: covers 619->620 (water) and 621->105 (water).
70  0  -211 212 -213 214 100 -105 lat=1 u=70 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c --- Water-with-tubes assembly (u=71) ---
71  0  -211 212 -213 214 100 -105 lat=1 u=71 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c --- Nozzle/support plate assembly, no grid (u=80) ---
c  Used in core lattice u=280: covers 620->621 (upper nozzle).
80  0  -211 212 -213 214 100 -105 lat=1 u=80 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c --------------------------------------------------------------------
c ============================================================
c  SECTION 7: BA (BURNABLE ABSORBER) ASSEMBLY LATTICES
c  17x17 arrays with BPRA pins at specific GT positions
c  BA layouts: 4,6N/S/E/W,8,12,15NW/NE/SW/SE,16,20
c  Active fuel region: u=400-453 (by enrichment x BA x grid x IT)
c ============================================================
c --------------------------------------------------------------------
c ---- u=400: 2.4% 12BA noIT Inconel ----
5000  0  -211 212 -213 214 100 -105 lat=1 u=400 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 337 334 1R 328 334 1R 337 334 4R 94
     95 334 2R 337 334 8R 337 334 2R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 2R 337 334 8R 337 334 2R 94
     95 334 4R 337 334 1R 328 334 1R 337 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=401: 2.4% 12BA noIT no grid ----
5001  0  -211 212 -213 214 100 -105 lat=1 u=401 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 325 324 1R 320 324 1R 325 324 4R 99
     99 324 2R 325 324 8R 325 324 2R 99
     99 324 16R 99
     99 324 1R 325 324 1R 320 324 1R 320 324 1R 320 324 1R 325 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 325 324 1R 320 324 1R 320 324 1R 320 324 1R 325 324 1R 99
     99 324 16R 99
     99 324 2R 325 324 8R 325 324 2R 99
     99 324 4R 325 324 1R 320 324 1R 325 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=402: 2.4% 12BA noIT Zircaloy ----
5002  0  -211 212 -213 214 100 -105 lat=1 u=402 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 347 344 1R 329 344 1R 347 344 4R 94
     95 344 2R 347 344 8R 347 344 2R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 329 344 1R 329 344 1R 329 344 1R 329 344 1R 329 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 2R 347 344 8R 347 344 2R 94
     95 344 4R 347 344 1R 329 344 1R 347 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=403: 2.4% 12BA w/IT Inconel ----
5003  0  -211 212 -213 214 100 -105 lat=1 u=403 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 337 334 1R 328 334 1R 337 334 4R 94
     95 334 2R 337 334 8R 337 334 2R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 328 334 1R 328 334 1R 322 334 1R 328 334 1R 328 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 2R 337 334 8R 337 334 2R 94
     95 334 4R 337 334 1R 328 334 1R 337 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=404: 2.4% 12BA w/IT no grid ----
5004  0  -211 212 -213 214 100 -105 lat=1 u=404 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 325 324 1R 320 324 1R 325 324 4R 99
     99 324 2R 325 324 8R 325 324 2R 99
     99 324 16R 99
     99 324 1R 325 324 1R 320 324 1R 320 324 1R 320 324 1R 325 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 320 324 1R 320 324 1R 321 324 1R 320 324 1R 320 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 325 324 1R 320 324 1R 320 324 1R 320 324 1R 325 324 1R 99
     99 324 16R 99
     99 324 2R 325 324 8R 325 324 2R 99
     99 324 4R 325 324 1R 320 324 1R 325 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=405: 2.4% 12BA w/IT Zircaloy ----
5005  0  -211 212 -213 214 100 -105 lat=1 u=405 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 347 344 1R 329 344 1R 347 344 4R 94
     95 344 2R 347 344 8R 347 344 2R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 329 344 1R 329 344 1R 323 344 1R 329 344 1R 329 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 2R 347 344 8R 347 344 2R 94
     95 344 4R 347 344 1R 329 344 1R 347 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=406: 2.4% 16BA noIT Inconel ----
5006  0  -211 212 -213 214 100 -105 lat=1 u=406 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 337 334 1R 337 334 1R 337 334 4R 94
     95 334 2R 337 334 8R 337 334 2R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 2R 337 334 8R 337 334 2R 94
     95 334 4R 337 334 1R 337 334 1R 337 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=407: 2.4% 16BA noIT no grid ----
5007  0  -211 212 -213 214 100 -105 lat=1 u=407 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 325 324 1R 325 324 1R 325 324 4R 99
     99 324 2R 325 324 8R 325 324 2R 99
     99 324 16R 99
     99 324 1R 325 324 1R 320 324 1R 320 324 1R 320 324 1R 325 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 325 324 1R 320 324 1R 320 324 1R 320 324 1R 325 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 325 324 1R 320 324 1R 320 324 1R 320 324 1R 325 324 1R 99
     99 324 16R 99
     99 324 2R 325 324 8R 325 324 2R 99
     99 324 4R 325 324 1R 325 324 1R 325 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=408: 2.4% 16BA noIT Zircaloy ----
5008  0  -211 212 -213 214 100 -105 lat=1 u=408 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 347 344 1R 347 344 1R 347 344 4R 94
     95 344 2R 347 344 8R 347 344 2R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 2R 347 344 8R 347 344 2R 94
     95 344 4R 347 344 1R 347 344 1R 347 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=409: 2.4% 16BA w/IT Inconel ----
5009  0  -211 212 -213 214 100 -105 lat=1 u=409 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 337 334 1R 337 334 1R 337 334 4R 94
     95 334 2R 337 334 8R 337 334 2R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 322 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 2R 337 334 8R 337 334 2R 94
     95 334 4R 337 334 1R 337 334 1R 337 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=410: 2.4% 16BA w/IT no grid ----
5010  0  -211 212 -213 214 100 -105 lat=1 u=410 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 325 324 1R 325 324 1R 325 324 4R 99
     99 324 2R 325 324 8R 325 324 2R 99
     99 324 16R 99
     99 324 1R 325 324 1R 320 324 1R 320 324 1R 320 324 1R 325 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 325 324 1R 320 324 1R 321 324 1R 320 324 1R 325 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 325 324 1R 320 324 1R 320 324 1R 320 324 1R 325 324 1R 99
     99 324 16R 99
     99 324 2R 325 324 8R 325 324 2R 99
     99 324 4R 325 324 1R 325 324 1R 325 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=411: 2.4% 16BA w/IT Zircaloy ----
5011  0  -211 212 -213 214 100 -105 lat=1 u=411 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 347 344 1R 347 344 1R 347 344 4R 94
     95 344 2R 347 344 8R 347 344 2R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 323 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 2R 347 344 8R 347 344 2R 94
     95 344 4R 347 344 1R 347 344 1R 347 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=412: 3.1% 15NEBA w/IT Inconel ----
5012  0  -211 212 -213 214 100 -105 lat=1 u=412 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 337 331 1R 337 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 337 331 1R 322 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 337 331 1R 337 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 337 331 2R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=413: 3.1% 15NEBA w/IT no grid ----
5013  0  -211 212 -213 214 100 -105 lat=1 u=413 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 325 311 1R 325 311 1R 325 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 325 311 1R 321 311 1R 325 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 325 311 1R 325 311 1R 325 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 325 311 2R 99
     99 311 4R 325 311 1R 325 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=414: 3.1% 15NEBA w/IT Zircaloy ----
5014  0  -211 212 -213 214 100 -105 lat=1 u=414 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 347 341 1R 347 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 347 341 1R 323 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 347 341 1R 347 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 329 341 8R 347 341 2R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=415: 3.1% 15NWBA noIT Inconel ----
5015  0  -211 212 -213 214 100 -105 lat=1 u=415 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 337 331 1R 337 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 328 331 1R 337 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 337 331 1R 337 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 328 331 2R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=416: 3.1% 15NWBA noIT no grid ----
5016  0  -211 212 -213 214 100 -105 lat=1 u=416 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 325 311 1R 325 311 1R 325 311 1R 325 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 325 311 1R 320 311 1R 325 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 325 311 1R 325 311 1R 325 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 325 311 8R 320 311 2R 99
     99 311 4R 325 311 1R 325 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=417: 3.1% 15NWBA noIT Zircaloy ----
5017  0  -211 212 -213 214 100 -105 lat=1 u=417 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 347 341 1R 347 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 329 341 1R 347 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 347 341 1R 347 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 329 341 2R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=418: 3.1% 15SEBA noIT Inconel ----
5018  0  -211 212 -213 214 100 -105 lat=1 u=418 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 2R 328 331 8R 337 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 337 331 1R 337 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 337 331 1R 328 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 337 331 1R 337 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=419: 3.1% 15SEBA noIT no grid ----
5019  0  -211 212 -213 214 100 -105 lat=1 u=419 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 325 311 1R 325 311 1R 325 311 4R 99
     99 311 2R 320 311 8R 325 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 325 311 1R 325 311 1R 325 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 325 311 1R 320 311 1R 325 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 325 311 1R 325 311 1R 325 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=420: 3.1% 15SEBA noIT Zircaloy ----
5020  0  -211 212 -213 214 100 -105 lat=1 u=420 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 2R 329 341 8R 347 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 347 341 1R 347 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 347 341 1R 329 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 347 341 1R 347 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=421: 3.1% 15SWBA noIT Inconel ----
5021  0  -211 212 -213 214 100 -105 lat=1 u=421 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 2R 337 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 337 331 1R 337 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 328 331 1R 337 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 337 331 1R 337 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=422: 3.1% 15SWBA noIT no grid ----
5022  0  -211 212 -213 214 100 -105 lat=1 u=422 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 325 311 1R 325 311 1R 325 311 4R 99
     99 311 2R 325 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 325 311 1R 325 311 1R 325 311 1R 325 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 325 311 1R 320 311 1R 325 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 325 311 1R 325 311 1R 325 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=423: 3.1% 15SWBA noIT Zircaloy ----
5023  0  -211 212 -213 214 100 -105 lat=1 u=423 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 2R 347 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 347 341 1R 347 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 329 341 1R 347 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 347 341 1R 347 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=424: 3.1% 16BA noIT Inconel ----
5024  0  -211 212 -213 214 100 -105 lat=1 u=424 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=425: 3.1% 16BA noIT no grid ----
5025  0  -211 212 -213 214 100 -105 lat=1 u=425 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 325 311 1R 325 311 1R 325 311 4R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 4R 325 311 1R 325 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=426: 3.1% 16BA noIT Zircaloy ----
5026  0  -211 212 -213 214 100 -105 lat=1 u=426 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=427: 3.1% 20BA noIT Inconel ----
5027  0  -211 212 -213 214 100 -105 lat=1 u=427 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 328 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 328 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=428: 3.1% 20BA noIT no grid ----
5028  0  -211 212 -213 214 100 -105 lat=1 u=428 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 325 311 1R 325 311 1R 325 311 4R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 16R 99
     99 311 1R 325 311 1R 325 311 1R 320 311 1R 325 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 325 311 1R 320 311 1R 325 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 4R 325 311 1R 325 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=429: 3.1% 20BA noIT Zircaloy ----
5029  0  -211 212 -213 214 100 -105 lat=1 u=429 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 329 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 329 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=430: 3.1% 20BA w/IT Inconel ----
5030  0  -211 212 -213 214 100 -105 lat=1 u=430 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 328 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 322 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 328 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=431: 3.1% 20BA w/IT no grid ----
5031  0  -211 212 -213 214 100 -105 lat=1 u=431 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 325 311 1R 325 311 1R 325 311 4R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 16R 99
     99 311 1R 325 311 1R 325 311 1R 320 311 1R 325 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 321 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 325 311 1R 320 311 1R 325 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 4R 325 311 1R 325 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=432: 3.1% 20BA w/IT Zircaloy ----
5032  0  -211 212 -213 214 100 -105 lat=1 u=432 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 329 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 323 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 329 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=433: 3.1% 6EBA noIT Inconel ----
5033  0  -211 212 -213 214 100 -105 lat=1 u=433 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 337 331 4R 94
     95 331 2R 328 331 8R 337 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 337 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=434: 3.1% 6EBA noIT no grid ----
5034  0  -211 212 -213 214 100 -105 lat=1 u=434 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 325 311 4R 99
     99 311 2R 320 311 8R 325 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 325 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=435: 3.1% 6EBA noIT Zircaloy ----
5035  0  -211 212 -213 214 100 -105 lat=1 u=435 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 347 341 4R 94
     95 341 2R 329 341 8R 347 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 329 341 8R 347 341 2R 94
     95 341 4R 329 341 1R 329 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=436: 3.1% 6EBA w/IT Inconel ----
5036  0  -211 212 -213 214 100 -105 lat=1 u=436 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 337 331 4R 94
     95 331 2R 328 331 8R 337 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 322 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 337 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=437: 3.1% 6EBA w/IT no grid ----
5037  0  -211 212 -213 214 100 -105 lat=1 u=437 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 325 311 4R 99
     99 311 2R 320 311 8R 325 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 321 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 325 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=438: 3.1% 6EBA w/IT Zircaloy ----
5038  0  -211 212 -213 214 100 -105 lat=1 u=438 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 347 341 4R 94
     95 341 2R 329 341 8R 347 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 323 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 329 341 8R 347 341 2R 94
     95 341 4R 329 341 1R 329 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=439: 3.1% 6NBA noIT Inconel ----
5039  0  -211 212 -213 214 100 -105 lat=1 u=439 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 4R 337 331 1R 328 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=440: 3.1% 6NBA noIT no grid ----
5040  0  -211 212 -213 214 100 -105 lat=1 u=440 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 4R 325 311 1R 320 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=441: 3.1% 6NBA noIT Zircaloy ----
5041  0  -211 212 -213 214 100 -105 lat=1 u=441 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 4R 347 341 1R 329 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=442: 3.1% 6NBA w/IT Inconel ----
5042  0  -211 212 -213 214 100 -105 lat=1 u=442 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 322 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 4R 337 331 1R 328 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=443: 3.1% 6NBA w/IT no grid ----
5043  0  -211 212 -213 214 100 -105 lat=1 u=443 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 321 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 4R 325 311 1R 320 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=444: 3.1% 6NBA w/IT Zircaloy ----
5044  0  -211 212 -213 214 100 -105 lat=1 u=444 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 323 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 4R 347 341 1R 329 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=445: 3.1% 6SBA noIT Inconel ----
5045  0  -211 212 -213 214 100 -105 lat=1 u=445 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 337 331 1R 328 331 1R 337 331 4R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=446: 3.1% 6SBA noIT no grid ----
5046  0  -211 212 -213 214 100 -105 lat=1 u=446 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 325 311 1R 320 311 1R 325 311 4R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=447: 3.1% 6SBA noIT Zircaloy ----
5047  0  -211 212 -213 214 100 -105 lat=1 u=447 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 347 341 1R 329 341 1R 347 341 4R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=448: 3.1% 6SBA w/IT Inconel ----
5048  0  -211 212 -213 214 100 -105 lat=1 u=448 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 337 331 1R 328 331 1R 337 331 4R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 322 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=449: 3.1% 6SBA w/IT no grid ----
5049  0  -211 212 -213 214 100 -105 lat=1 u=449 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 325 311 1R 320 311 1R 325 311 4R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 321 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=450: 3.1% 6SBA w/IT Zircaloy ----
5050  0  -211 212 -213 214 100 -105 lat=1 u=450 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 347 341 1R 329 341 1R 347 341 4R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 323 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c ---- u=451: 3.1% 6WBA noIT Inconel ----
5051  0  -211 212 -213 214 100 -105 lat=1 u=451 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 337 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 337 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 328 331 2R 94
     95 331 4R 337 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=452: 3.1% 6WBA noIT no grid ----
5052  0  -211 212 -213 214 100 -105 lat=1 u=452 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 325 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 325 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 325 311 8R 320 311 2R 99
     99 311 4R 325 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=453: 3.1% 6WBA noIT Zircaloy ----
5053  0  -211 212 -213 214 100 -105 lat=1 u=453 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 347 341 1R 329 341 1R 329 341 4R 94
     95 341 2R 347 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 329 341 2R 94
     95 341 4R 347 341 1R 329 341 1R 329 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c =============================================================================
c ============================================================
c  SECTION 8: BPRA LOWER CAP ASSEMBLY LATTICES
c  Below BPRA active region: SS304 end-cap (u=326/338) at BA positions
c  u=5401-5437 (no grid and Inconel grid variants)
c ============================================================
c  Used in lower axial layers where BPRA active region has not started yet
c  No-grid (fill=200): u=325 -> u=326 (plain GT-with-cap)
c  Inconel (fill=201/700): u=337 -> u=338 (Inconel GT-with-cap)
c =============================================================================
c ---- u=5401: [BPRA-cap] 2.4% 12BA noIT no grid ----
10001  0  -211 212 -213 214 100 -105 lat=1 u=5401 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 326 324 1R 320 324 1R 326 324 4R 99
     99 324 2R 326 324 8R 326 324 2R 99
     99 324 16R 99
     99 324 1R 326 324 1R 320 324 1R 320 324 1R 320 324 1R 326 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 326 324 1R 320 324 1R 320 324 1R 320 324 1R 326 324 1R 99
     99 324 16R 99
     99 324 2R 326 324 8R 326 324 2R 99
     99 324 4R 326 324 1R 320 324 1R 326 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=5402: [BPRA-cap] 2.4% 12BA w/IT no grid ----
10004  0  -211 212 -213 214 100 -105 lat=1 u=5402 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 326 324 1R 320 324 1R 326 324 4R 99
     99 324 2R 326 324 8R 326 324 2R 99
     99 324 16R 99
     99 324 1R 326 324 1R 320 324 1R 320 324 1R 320 324 1R 326 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 320 324 1R 320 324 1R 321 324 1R 320 324 1R 320 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 326 324 1R 320 324 1R 320 324 1R 320 324 1R 326 324 1R 99
     99 324 16R 99
     99 324 2R 326 324 8R 326 324 2R 99
     99 324 4R 326 324 1R 320 324 1R 326 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=5403: [BPRA-cap] 2.4% 16BA noIT no grid ----
10007  0  -211 212 -213 214 100 -105 lat=1 u=5403 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 326 324 1R 326 324 1R 326 324 4R 99
     99 324 2R 326 324 8R 326 324 2R 99
     99 324 16R 99
     99 324 1R 326 324 1R 320 324 1R 320 324 1R 320 324 1R 326 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 326 324 1R 320 324 1R 320 324 1R 320 324 1R 326 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 326 324 1R 320 324 1R 320 324 1R 320 324 1R 326 324 1R 99
     99 324 16R 99
     99 324 2R 326 324 8R 326 324 2R 99
     99 324 4R 326 324 1R 326 324 1R 326 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=5404: [BPRA-cap] 2.4% 16BA w/IT no grid ----
10010  0  -211 212 -213 214 100 -105 lat=1 u=5404 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 326 324 1R 326 324 1R 326 324 4R 99
     99 324 2R 326 324 8R 326 324 2R 99
     99 324 16R 99
     99 324 1R 326 324 1R 320 324 1R 320 324 1R 320 324 1R 326 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 326 324 1R 320 324 1R 321 324 1R 320 324 1R 326 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 326 324 1R 320 324 1R 320 324 1R 320 324 1R 326 324 1R 99
     99 324 16R 99
     99 324 2R 326 324 8R 326 324 2R 99
     99 324 4R 326 324 1R 326 324 1R 326 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=5405: [BPRA-cap] 3.1% 15NEBA w/IT no grid ----
10013  0  -211 212 -213 214 100 -105 lat=1 u=5405 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 326 311 1R 326 311 1R 326 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 326 311 1R 321 311 1R 326 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 326 311 1R 326 311 1R 326 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 326 311 2R 99
     99 311 4R 326 311 1R 326 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5406: [BPRA-cap] 3.1% 15NWBA noIT no grid ----
10016  0  -211 212 -213 214 100 -105 lat=1 u=5406 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 326 311 1R 326 311 1R 326 311 1R 326 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 326 311 1R 320 311 1R 326 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 326 311 1R 326 311 1R 326 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 326 311 8R 320 311 2R 99
     99 311 4R 326 311 1R 326 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5407: [BPRA-cap] 3.1% 15SEBA noIT no grid ----
10019  0  -211 212 -213 214 100 -105 lat=1 u=5407 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 326 311 1R 326 311 1R 326 311 4R 99
     99 311 2R 320 311 8R 326 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 326 311 1R 326 311 1R 326 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 326 311 1R 320 311 1R 326 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 326 311 1R 326 311 1R 326 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5408: [BPRA-cap] 3.1% 15SWBA noIT no grid ----
10022  0  -211 212 -213 214 100 -105 lat=1 u=5408 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 326 311 1R 326 311 1R 326 311 4R 99
     99 311 2R 326 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 326 311 1R 326 311 1R 326 311 1R 326 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 326 311 1R 320 311 1R 326 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 326 311 1R 326 311 1R 326 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5409: [BPRA-cap] 3.1% 16BA noIT no grid ----
10025  0  -211 212 -213 214 100 -105 lat=1 u=5409 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 326 311 1R 326 311 1R 326 311 4R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 4R 326 311 1R 326 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5410: [BPRA-cap] 3.1% 20BA noIT no grid ----
10028  0  -211 212 -213 214 100 -105 lat=1 u=5410 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 326 311 1R 326 311 1R 326 311 4R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 16R 99
     99 311 1R 326 311 1R 326 311 1R 320 311 1R 326 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 326 311 1R 320 311 1R 326 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 4R 326 311 1R 326 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5411: [BPRA-cap] 3.1% 20BA w/IT no grid ----
10031  0  -211 212 -213 214 100 -105 lat=1 u=5411 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 326 311 1R 326 311 1R 326 311 4R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 16R 99
     99 311 1R 326 311 1R 326 311 1R 320 311 1R 326 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 321 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 326 311 1R 320 311 1R 326 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 4R 326 311 1R 326 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5412: [BPRA-cap] 3.1% 6EBA noIT no grid ----
10034  0  -211 212 -213 214 100 -105 lat=1 u=5412 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 326 311 4R 99
     99 311 2R 320 311 8R 326 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 326 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5413: [BPRA-cap] 3.1% 6EBA w/IT no grid ----
10037  0  -211 212 -213 214 100 -105 lat=1 u=5413 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 326 311 4R 99
     99 311 2R 320 311 8R 326 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 321 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 326 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5414: [BPRA-cap] 3.1% 6NBA noIT no grid ----
10040  0  -211 212 -213 214 100 -105 lat=1 u=5414 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 4R 326 311 1R 320 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5415: [BPRA-cap] 3.1% 6NBA w/IT no grid ----
10043  0  -211 212 -213 214 100 -105 lat=1 u=5415 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 321 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 4R 326 311 1R 320 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5416: [BPRA-cap] 3.1% 6SBA noIT no grid ----
10046  0  -211 212 -213 214 100 -105 lat=1 u=5416 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 326 311 1R 320 311 1R 326 311 4R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5417: [BPRA-cap] 3.1% 6SBA w/IT no grid ----
10049  0  -211 212 -213 214 100 -105 lat=1 u=5417 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 326 311 1R 320 311 1R 326 311 4R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 321 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5418: [BPRA-cap] 3.1% 6WBA noIT no grid ----
10052  0  -211 212 -213 214 100 -105 lat=1 u=5418 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 326 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 326 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 326 311 8R 320 311 2R 99
     99 311 4R 326 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=5420: [BPRA-cap] 2.4% 12BA noIT Inconel ----
10000  0  -211 212 -213 214 100 -105 lat=1 u=5420 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 338 334 1R 328 334 1R 338 334 4R 94
     95 334 2R 338 334 8R 338 334 2R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 2R 338 334 8R 338 334 2R 94
     95 334 4R 338 334 1R 328 334 1R 338 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=5421: [BPRA-cap] 2.4% 12BA w/IT Inconel ----
10003  0  -211 212 -213 214 100 -105 lat=1 u=5421 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 338 334 1R 328 334 1R 338 334 4R 94
     95 334 2R 338 334 8R 338 334 2R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 328 334 1R 328 334 1R 322 334 1R 328 334 1R 328 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 2R 338 334 8R 338 334 2R 94
     95 334 4R 338 334 1R 328 334 1R 338 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=5422: [BPRA-cap] 2.4% 16BA noIT Inconel ----
10006  0  -211 212 -213 214 100 -105 lat=1 u=5422 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 338 334 1R 338 334 1R 338 334 4R 94
     95 334 2R 338 334 8R 338 334 2R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 2R 338 334 8R 338 334 2R 94
     95 334 4R 338 334 1R 338 334 1R 338 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=5423: [BPRA-cap] 2.4% 16BA w/IT Inconel ----
10009  0  -211 212 -213 214 100 -105 lat=1 u=5423 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 338 334 1R 338 334 1R 338 334 4R 94
     95 334 2R 338 334 8R 338 334 2R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 322 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 2R 338 334 8R 338 334 2R 94
     95 334 4R 338 334 1R 338 334 1R 338 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=5424: [BPRA-cap] 3.1% 15NEBA w/IT Inconel ----
10012  0  -211 212 -213 214 100 -105 lat=1 u=5424 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 338 331 1R 338 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 338 331 1R 322 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 338 331 1R 338 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 338 331 2R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5425: [BPRA-cap] 3.1% 15NWBA noIT Inconel ----
10015  0  -211 212 -213 214 100 -105 lat=1 u=5425 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 338 331 1R 338 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 328 331 1R 338 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 338 331 1R 338 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 328 331 2R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5426: [BPRA-cap] 3.1% 15SEBA noIT Inconel ----
10018  0  -211 212 -213 214 100 -105 lat=1 u=5426 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 2R 328 331 8R 338 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 338 331 1R 338 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 338 331 1R 328 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 338 331 1R 338 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5427: [BPRA-cap] 3.1% 15SWBA noIT Inconel ----
10021  0  -211 212 -213 214 100 -105 lat=1 u=5427 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 2R 338 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 338 331 1R 338 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 328 331 1R 338 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 338 331 1R 338 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5428: [BPRA-cap] 3.1% 16BA noIT Inconel ----
10024  0  -211 212 -213 214 100 -105 lat=1 u=5428 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5429: [BPRA-cap] 3.1% 20BA noIT Inconel ----
10027  0  -211 212 -213 214 100 -105 lat=1 u=5429 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 328 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 328 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5430: [BPRA-cap] 3.1% 20BA w/IT Inconel ----
10030  0  -211 212 -213 214 100 -105 lat=1 u=5430 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 328 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 322 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 328 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5431: [BPRA-cap] 3.1% 6EBA noIT Inconel ----
10033  0  -211 212 -213 214 100 -105 lat=1 u=5431 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 338 331 4R 94
     95 331 2R 328 331 8R 338 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 338 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5432: [BPRA-cap] 3.1% 6EBA w/IT Inconel ----
10036  0  -211 212 -213 214 100 -105 lat=1 u=5432 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 338 331 4R 94
     95 331 2R 328 331 8R 338 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 322 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 338 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5433: [BPRA-cap] 3.1% 6NBA noIT Inconel ----
10039  0  -211 212 -213 214 100 -105 lat=1 u=5433 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 4R 338 331 1R 328 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5434: [BPRA-cap] 3.1% 6NBA w/IT Inconel ----
10042  0  -211 212 -213 214 100 -105 lat=1 u=5434 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 322 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 4R 338 331 1R 328 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5435: [BPRA-cap] 3.1% 6SBA noIT Inconel ----
10045  0  -211 212 -213 214 100 -105 lat=1 u=5435 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 338 331 1R 328 331 1R 338 331 4R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5436: [BPRA-cap] 3.1% 6SBA w/IT Inconel ----
10048  0  -211 212 -213 214 100 -105 lat=1 u=5436 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 338 331 1R 328 331 1R 338 331 4R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 322 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c ---- u=5437: [BPRA-cap] 3.1% 6WBA noIT Inconel ----
10051  0  -211 212 -213 214 100 -105 lat=1 u=5437 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 338 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 338 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 328 331 2R 94
     95 331 4R 338 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c =============================================================================
c ============================================================
c  SECTION 9: noIT ASSEMBLY LATTICES
c  Same as Section 6 but center position = GT (u=320) not IT (u=321)
c  For assemblies without instrument tubes
c ============================================================
c =============================================================================
c --- Assembly 3.1% noIT no grid (u=32) ---
7500  0  -211 212 -213 214 100 -105 lat=1 u=32 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c --- Assembly 3.1% noIT Inconel (u=132) ---
7501  0  -211 212 -213 214 100 -105 lat=1 u=132 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     100 96 16R 98
c --- Assembly 3.1% noIT Zircaloy (u=232) ---
7502  0  -211 212 -213 214 100 -105 lat=1 u=232 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 16R 94
     95 341 16R 94
     100 96 16R 98
c --- Assembly 2.4% noIT no grid (u=25) ---
7503  0  -211 212 -213 214 100 -105 lat=1 u=25 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 320 324 1R 320 324 1R 320 324 4R 99
     99 324 2R 320 324 8R 320 324 2R 99
     99 324 16R 99
     99 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 320 324 1R 99
     99 324 16R 99
     99 324 2R 320 324 8R 320 324 2R 99
     99 324 4R 320 324 1R 320 324 1R 320 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c --- Assembly 2.4% noIT Inconel (u=125) ---
7504  0  -211 212 -213 214 100 -105 lat=1 u=125 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 328 334 1R 328 334 1R 328 334 4R 94
     95 334 2R 328 334 8R 328 334 2R 94
     95 334 16R 94
     95 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 328 334 1R 94
     95 334 16R 94
     95 334 2R 328 334 8R 328 334 2R 94
     95 334 4R 328 334 1R 328 334 1R 328 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c --- Assembly 1.6% noIT no grid (u=17) ---
7506  0  -211 212 -213 214 100 -105 lat=1 u=17 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 320 316 1R 320 316 1R 320 316 4R 99
     99 316 2R 320 316 8R 320 316 2R 99
     99 316 16R 99
     99 316 1R 320 316 1R 320 316 1R 320 316 1R 320 316 1R 320 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 320 316 1R 320 316 1R 320 316 1R 320 316 1R 320 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 320 316 1R 320 316 1R 320 316 1R 320 316 1R 320 316 1R 99
     99 316 16R 99
     99 316 2R 320 316 8R 320 316 2R 99
     99 316 4R 320 316 1R 320 316 1R 320 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c --- Assembly 1.6% noIT Inconel (u=117) ---
7507  0  -211 212 -213 214 100 -105 lat=1 u=117 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 328 336 1R 328 336 1R 328 336 4R 94
     95 336 2R 328 336 8R 328 336 2R 94
     95 336 16R 94
     95 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 94
     95 336 16R 94
     95 336 2R 328 336 8R 328 336 2R 94
     95 336 4R 328 336 1R 328 336 1R 328 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c --- Assembly 1.6% noIT Zircaloy (u=217) ---
7508  0  -211 212 -213 214 100 -105 lat=1 u=217 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 329 346 1R 329 346 1R 329 346 4R 94
     95 346 2R 329 346 8R 329 346 2R 94
     95 346 16R 94
     95 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 94
     95 346 16R 94
     95 346 2R 329 346 8R 329 346 2R 94
     95 346 4R 329 346 1R 329 346 1R 329 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c --- Plenum assembly noIT no grid (u=51) ---
7509  0  -211 212 -213 214 100 -105 lat=1 u=51 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c --- Plenum assembly noIT Inconel (u=152) ---
7510  0  -211 212 -213 214 100 -105 lat=1 u=152 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c --- Zircaloy pin assembly noIT (u=61) ---
7511  0  -211 212 -213 214 100 -105 lat=1 u=61 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c --- Water-with-tubes assembly noIT (u=72) ---
7512  0  -211 212 -213 214 100 -105 lat=1 u=72 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c --- Nozzle/support plate assembly noIT (u=79) ---
7513  0  -211 212 -213 214 100 -105 lat=1 u=79 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c --- Lower end plug + GT dashpot assembly, IT (u=62) ---
62  0  -211 212 -213 214 100 -105 lat=1 u=62 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 327 360 1R 327 360 1R 327 360 4R 99
     99 360 2R 327 360 8R 327 360 2R 99
     99 360 16R 99
     99 360 1R 327 360 1R 327 360 1R 327 360 1R 327 360 1R 327 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 327 360 1R 327 360 1R 321 360 1R 327 360 1R 327 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 327 360 1R 327 360 1R 327 360 1R 327 360 1R 327 360 1R 99
     99 360 16R 99
     99 360 2R 327 360 8R 327 360 2R 99
     99 360 4R 327 360 1R 327 360 1R 327 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c --- Lower end plug + GT dashpot assembly, noIT (u=63) ---
63  0  -211 212 -213 214 100 -105 lat=1 u=63 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 327 360 1R 327 360 1R 327 360 4R 99
     99 360 2R 327 360 8R 327 360 2R 99
     99 360 16R 99
     99 360 1R 327 360 1R 327 360 1R 327 360 1R 327 360 1R 327 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 327 360 1R 327 360 1R 327 360 1R 327 360 1R 327 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 327 360 1R 327 360 1R 327 360 1R 327 360 1R 327 360 1R 99
     99 360 16R 99
     99 360 2R 327 360 8R 327 360 2R 99
     99 360 4R 327 360 1R 327 360 1R 327 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ============================================================
c --- Water reflector universe (u=99) ---
c ============================================================
995  4  -0.740  112 -111 114 -113 100 -105 u=99 imp:n=1
990  0            111:-112:113:-114:-100:105  u=99 imp:n=0
c ============================================================
c ============================================================
c  SECTION 10: BAFFLE & REFLECTOR UNIVERSES
c  u=81-93 (N/S/E/W baffles + corners), u=99 (water reflector)
c ============================================================
c ============================================================
c --- North baffle (Universe 81) ---
801  4  -0.740  -111 112 114 -125 100 -105 u=81 imp:n=1
802  5  -8.03   -111 112 125 -131 100 -105 u=81 imp:n=1
803  4  -0.740  -111 112 131 -113 100 -105 u=81 imp:n=1
831  0           111:-112:113:-114:-100:105  u=81 imp:n=0
c --- South baffle (Universe 82) ---
811  4  -0.740  -111 112 126 -113 114 100 -105 u=82 imp:n=1
812  5  -8.03   -111 112 132 -126 100 -105 u=82 imp:n=1
813  4  -0.740  -111 112 114 -132 100 -105 u=82 imp:n=1
832  0  111:-112:113:-114:-100:105 u=82 imp:n=0
c --- East baffle (Universe 83) ---
821  4  -0.740  112 -141 114 -113  100 -105 u=83 imp:n=1
822  5  -8.03   141 -142 114 -113 100 -105 u=83 imp:n=1
823  4  -0.740  142 -111 114 -113 100 -105 u=83 imp:n=1
833  0  111:-112:113:-114:-100:105 u=83 imp:n=0
c --- West baffle (Universe 84) ---
841  4  -0.740  143 -111 114 -113  141 100 -105 u=84 imp:n=1
842  5  -8.03    144 -143 114 -113 100 -105 u=84 imp:n=1
843  4  -0.740   112 -144 114 -113 100 -105 u=84 imp:n=1
834  0  111:-112:113:-114:-100:105 u=84 imp:n=0
c --- NW corner baffle (Universe 85) ---
851  4  -0.740   143 -111 114 -113 100 -105 u=85 imp:n=1
852  5  -8.03   144 -143 125 -113 100 -105 u=85 imp:n=1
853  5  -8.03   112 -144 125 -131 100 -105 u=85 imp:n=1
854  4  -0.740  112 -143 114 -125 100 -105 u=85 imp:n=1
855  4  -0.740  112 -144 131 -113 100 -105 u=85 imp:n=1
835  0  111:-112:113:-114:-100:105 u=85 imp:n=0
c --- NE corner baffle (Universe 86) ---
861  4  -0.740   143 -111 114 -113 100 -105 u=86 imp:n=1
862  5  -8.03    144 -143 114 -126 100 -105 u=86 imp:n=1
863  5  -8.03    112 -144 132 -126 100 -105 u=86 imp:n=1
864  4  -0.740   112 -143 126 -113 100 -105 u=86 imp:n=1
865  4  -0.740   112 -144 114 -132 100 -105 u=86 imp:n=1
836  0           111:-112:113:-114:-100:105 u=86 imp:n=0
c --- SW corner baffle (Universe 87) ---
871  4  -0.740   112 -141 114 -113 100 -105 u=87 imp:n=1
872  5  -8.03    141 -142 125 -113 100 -105 u=87 imp:n=1
873  5  -8.03    142 -111 125 -131 100 -105 u=87 imp:n=1
874  4  -0.740   141 -111 114 -125 100 -105 u=87 imp:n=1
875  4  -0.740   142 -111 131 -113 100 -105 u=87 imp:n=1
837  0           111:-112:113:-114:-100:105 u=87 imp:n=0
c --- SE corner baffle (Universe 88) ---
881  4  -0.740   112 -141 114 -113 100 -105 u=88 imp:n=1
882  5  -8.03    141 -142 114 -126 100 -105 u=88 imp:n=1
883  5  -8.03    142 -111 132 -126 100 -105 u=88 imp:n=1
884  4  -0.740   141 -111 126 -113 100 -105 u=88 imp:n=1
885  4  -0.740   142 -111 114 -132 100 -105 u=88 imp:n=1
838  0           111:-112:113:-114:-100:105 u=88 imp:n=0
c --- NW Corner Piece (U 89) ---
887 5 -8.03 144 -143 125 -131 100 -105 u=89 imp:n=1
888 4 -0.740 112 -144 114 -131 100 -105 u=89 imp:n=1
889 4 -0.740 112 -111 131 -113 100 -105 u=89 imp:n=1
900 4 -0.740 143 -111 114 -125 100 -105 u=89 imp:n=1
901 5 -8.03 144 -143 114 -125 100 -105 u=89 imp:n=1
902 5 -8.03 143 -111 125 -131 100 -105 u=89 imp:n=1
903  0          111:-112:113:-114:-100:105 u=89 imp:n=0
c --- NE Corner Piece (U 91) ---
917  5  -8.03    144 -143 132 -126 100 -105 u=91 imp:n=1
918  4  -0.740   112 -144 132 -113 100 -105 u=91 imp:n=1
919  4  -0.740   112 -111 114 -132 100 -105 u=91 imp:n=1
920  4  -0.740   143 -111 126 -113 100 -105 u=91 imp:n=1
921  5  -8.03   144 -143 126 -113 100 -105 u=91 imp:n=1
922  5  -8.03   143 -111 132 -126 100 -105 u=91 imp:n=1
923  0           111:-112:113:-114:-100:105 u=91 imp:n=0
c --- SW Corner Piece (U 92) ---
927  5  -8.03    141 -142 125 -131 100 -105 u=92 imp:n=1
928  4  -0.740   142 -111 114 -131 100 -105 u=92 imp:n=1
929  4  -0.740   112 -111 131 -113 100 -105 u=92 imp:n=1
930  4  -0.740   112 -141 114 -125 100 -105 u=92 imp:n=1
931  5  -8.03   141 -142 114 -125 100 -105 u=92 imp:n=1
932  5  -8.03   112 -141 125 -131 100 -105 u=92 imp:n=1
949  0           111:-112:113:-114:-100:105 u=92 imp:n=0
c --- SE Corner Piece (U 93) ---
937  5  -8.03    141 -142 132 -126 100 -105 u=93 imp:n=1
938  4  -0.740   142 -111 132 -113 100 -105 u=93 imp:n=1
939  4  -0.740   112 -111 114 -132 100 -105 u=93 imp:n=1
940  4  -0.740   112 -141 126 -113 100 -105 u=93 imp:n=1
941  5  -8.03   141 -142 126 -113 100 -105 u=93 imp:n=1
942  5  -8.03   112 -141 132 -126 100 -105 u=93 imp:n=1
909  0           111:-112:113:-114:-100:105 u=93 imp:n=0
c =============================================================================
c ============================================================
c  SECTION 11: BPRA UPPER AXIAL ASSEMBLY LATTICES
c  BA assemblies in the plenum/upper regions above active fuel
c  BPRA-plenum (u=6001-6018 no grid, u=6019-6036 Inconel)
c  BPRA-nozzle-cap (u=6037-6054 - 380 fuel, 370 GT, 326 BA)
c  BPRA-zirc (u=8001-8018 - 360 fuel at Zirc endcap level)
c  BPRA-water (u=8019-8036 - 370 fuel at water+GT level)
c  BPRA-cap-water (u=8037-8054 - 370 fuel, 326 BA cap)
c ============================================================
c =============================================================================
c ---- u=6001: [BPRA-plenum no grid] 2.4% 12BA noIT no grid ---- ----
20000  0  -211 212 -213 214 100 -105 lat=1 u=6001 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 320 350 1R 362 350 4R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 320 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6019: [BPRA-plenum Inconel] 2.4% 12BA noIT no grid ---- ----
20001  0  -211 212 -213 214 100 -105 lat=1 u=6019 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 328 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 328 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6037: [BPRA-upper-cap no grid] 2.4% 12BA noIT no grid ---- ----
20002  0  -211 212 -213 214 100 -105 lat=1 u=6037 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 370 380 1R 326 380 4R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 370 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6002: [BPRA-plenum no grid] 2.4% 12BA w/IT no grid ---- ----
20003  0  -211 212 -213 214 100 -105 lat=1 u=6002 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 320 350 1R 362 350 4R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 321 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 320 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6020: [BPRA-plenum Inconel] 2.4% 12BA w/IT no grid ---- ----
20004  0  -211 212 -213 214 100 -105 lat=1 u=6020 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 328 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 322 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 328 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6038: [BPRA-upper-cap no grid] 2.4% 12BA w/IT no grid ---- ----
20005  0  -211 212 -213 214 100 -105 lat=1 u=6038 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 370 380 1R 326 380 4R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 370 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6003: [BPRA-plenum no grid] 2.4% 16BA noIT no grid ---- ----
20006  0  -211 212 -213 214 100 -105 lat=1 u=6003 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6021: [BPRA-plenum Inconel] 2.4% 16BA noIT no grid ---- ----
20007  0  -211 212 -213 214 100 -105 lat=1 u=6021 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6039: [BPRA-upper-cap no grid] 2.4% 16BA noIT no grid ---- ----
20008  0  -211 212 -213 214 100 -105 lat=1 u=6039 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6004: [BPRA-plenum no grid] 2.4% 16BA w/IT no grid ---- ----
20009  0  -211 212 -213 214 100 -105 lat=1 u=6004 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 321 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6022: [BPRA-plenum Inconel] 2.4% 16BA w/IT no grid ---- ----
20010  0  -211 212 -213 214 100 -105 lat=1 u=6022 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 322 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6040: [BPRA-upper-cap no grid] 2.4% 16BA w/IT no grid ---- ----
20011  0  -211 212 -213 214 100 -105 lat=1 u=6040 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6005: [BPRA-plenum no grid] 3.1% 15NEBA w/IT no grid ---- ----
20012  0  -211 212 -213 214 100 -105 lat=1 u=6005 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 16R 99
     99 350 1R 320 350 1R 362 350 1R 362 350 1R 362 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 362 350 1R 321 350 1R 362 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 362 350 1R 362 350 1R 362 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 320 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6023: [BPRA-plenum Inconel] 3.1% 15NEBA w/IT no grid ---- ----
20013  0  -211 212 -213 214 100 -105 lat=1 u=6023 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 363 351 1R 363 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 363 351 1R 322 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 363 351 1R 363 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 328 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6041: [BPRA-upper-cap no grid] 3.1% 15NEBA w/IT no grid ---- ----
20014  0  -211 212 -213 214 100 -105 lat=1 u=6041 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 16R 99
     99 380 1R 370 380 1R 326 380 1R 326 380 1R 326 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 326 380 1R 370 380 1R 326 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 326 380 1R 326 380 1R 326 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 370 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6006: [BPRA-plenum no grid] 3.1% 15NWBA noIT no grid ---- ----
20015  0  -211 212 -213 214 100 -105 lat=1 u=6006 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 362 350 1R 362 350 1R 362 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 362 350 1R 320 350 1R 362 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 362 350 1R 362 350 1R 362 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 320 350 2R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6024: [BPRA-plenum Inconel] 3.1% 15NWBA noIT no grid ---- ----
20016  0  -211 212 -213 214 100 -105 lat=1 u=6024 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 363 351 1R 363 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 328 351 1R 363 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 363 351 1R 363 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 328 351 2R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6042: [BPRA-upper-cap no grid] 3.1% 15NWBA noIT no grid ---- ----
20017  0  -211 212 -213 214 100 -105 lat=1 u=6042 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 326 380 1R 326 380 1R 326 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 326 380 1R 370 380 1R 326 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 326 380 1R 326 380 1R 326 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 370 380 2R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6007: [BPRA-plenum no grid] 3.1% 15SEBA noIT no grid ---- ----
20018  0  -211 212 -213 214 100 -105 lat=1 u=6007 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 2R 320 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 320 350 1R 362 350 1R 362 350 1R 362 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 362 350 1R 320 350 1R 362 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 362 350 1R 362 350 1R 362 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6025: [BPRA-plenum Inconel] 3.1% 15SEBA noIT no grid ---- ----
20019  0  -211 212 -213 214 100 -105 lat=1 u=6025 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 2R 328 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 363 351 1R 363 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 363 351 1R 328 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 363 351 1R 363 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6043: [BPRA-upper-cap no grid] 3.1% 15SEBA noIT no grid ---- ----
20020  0  -211 212 -213 214 100 -105 lat=1 u=6043 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 2R 370 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 370 380 1R 326 380 1R 326 380 1R 326 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 326 380 1R 370 380 1R 326 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 326 380 1R 326 380 1R 326 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6008: [BPRA-plenum no grid] 3.1% 15SWBA noIT no grid ---- ----
20021  0  -211 212 -213 214 100 -105 lat=1 u=6008 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 2R 362 350 8R 320 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 362 350 1R 362 350 1R 362 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 362 350 1R 320 350 1R 362 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 362 350 1R 362 350 1R 362 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6026: [BPRA-plenum Inconel] 3.1% 15SWBA noIT no grid ---- ----
20022  0  -211 212 -213 214 100 -105 lat=1 u=6026 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 363 351 1R 363 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 328 351 1R 363 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 363 351 1R 363 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6044: [BPRA-upper-cap no grid] 3.1% 15SWBA noIT no grid ---- ----
20023  0  -211 212 -213 214 100 -105 lat=1 u=6044 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 2R 326 380 8R 370 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 326 380 1R 326 380 1R 326 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 326 380 1R 370 380 1R 326 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 326 380 1R 326 380 1R 326 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6009: [BPRA-plenum no grid] 3.1% 16BA noIT no grid ---- ----
20024  0  -211 212 -213 214 100 -105 lat=1 u=6009 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6027: [BPRA-plenum Inconel] 3.1% 16BA noIT no grid ---- ----
20025  0  -211 212 -213 214 100 -105 lat=1 u=6027 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6045: [BPRA-upper-cap no grid] 3.1% 16BA noIT no grid ---- ----
20026  0  -211 212 -213 214 100 -105 lat=1 u=6045 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6010: [BPRA-plenum no grid] 3.1% 20BA noIT no grid ---- ----
20027  0  -211 212 -213 214 100 -105 lat=1 u=6010 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 362 350 1R 320 350 1R 362 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 362 350 1R 320 350 1R 362 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6028: [BPRA-plenum Inconel] 3.1% 20BA noIT no grid ---- ----
20028  0  -211 212 -213 214 100 -105 lat=1 u=6028 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 328 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 328 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6046: [BPRA-upper-cap no grid] 3.1% 20BA noIT no grid ---- ----
20029  0  -211 212 -213 214 100 -105 lat=1 u=6046 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 326 380 1R 370 380 1R 326 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 326 380 1R 370 380 1R 326 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6011: [BPRA-plenum no grid] 3.1% 20BA w/IT no grid ---- ----
20030  0  -211 212 -213 214 100 -105 lat=1 u=6011 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 362 350 1R 320 350 1R 362 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 321 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 362 350 1R 320 350 1R 362 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 362 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6029: [BPRA-plenum Inconel] 3.1% 20BA w/IT no grid ---- ----
20031  0  -211 212 -213 214 100 -105 lat=1 u=6029 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 328 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 322 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 328 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6047: [BPRA-upper-cap no grid] 3.1% 20BA w/IT no grid ---- ----
20032  0  -211 212 -213 214 100 -105 lat=1 u=6047 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 326 380 1R 370 380 1R 326 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 326 380 1R 370 380 1R 326 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 326 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6012: [BPRA-plenum no grid] 3.1% 6EBA noIT no grid ---- ----
20033  0  -211 212 -213 214 100 -105 lat=1 u=6012 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 320 350 1R 320 350 1R 362 350 4R 99
     99 350 2R 320 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 320 350 8R 362 350 2R 99
     99 350 4R 320 350 1R 320 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6030: [BPRA-plenum Inconel] 3.1% 6EBA noIT no grid ---- ----
20034  0  -211 212 -213 214 100 -105 lat=1 u=6030 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 363 351 4R 94
     95 351 2R 328 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 328 351 8R 363 351 2R 94
     95 351 4R 328 351 1R 328 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6048: [BPRA-upper-cap no grid] 3.1% 6EBA noIT no grid ---- ----
20035  0  -211 212 -213 214 100 -105 lat=1 u=6048 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 370 380 1R 370 380 1R 326 380 4R 99
     99 380 2R 370 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 370 380 8R 326 380 2R 99
     99 380 4R 370 380 1R 370 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6013: [BPRA-plenum no grid] 3.1% 6EBA w/IT no grid ---- ----
20036  0  -211 212 -213 214 100 -105 lat=1 u=6013 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 320 350 1R 320 350 1R 362 350 4R 99
     99 350 2R 320 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 321 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 320 350 8R 362 350 2R 99
     99 350 4R 320 350 1R 320 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6031: [BPRA-plenum Inconel] 3.1% 6EBA w/IT no grid ---- ----
20037  0  -211 212 -213 214 100 -105 lat=1 u=6031 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 363 351 4R 94
     95 351 2R 328 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 322 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 328 351 8R 363 351 2R 94
     95 351 4R 328 351 1R 328 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6049: [BPRA-upper-cap no grid] 3.1% 6EBA w/IT no grid ---- ----
20038  0  -211 212 -213 214 100 -105 lat=1 u=6049 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 370 380 1R 370 380 1R 326 380 4R 99
     99 380 2R 370 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 370 380 8R 326 380 2R 99
     99 380 4R 370 380 1R 370 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6014: [BPRA-plenum no grid] 3.1% 6NBA noIT no grid ---- ----
20039  0  -211 212 -213 214 100 -105 lat=1 u=6014 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 320 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6032: [BPRA-plenum Inconel] 3.1% 6NBA noIT no grid ---- ----
20040  0  -211 212 -213 214 100 -105 lat=1 u=6032 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 328 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6050: [BPRA-upper-cap no grid] 3.1% 6NBA noIT no grid ---- ----
20041  0  -211 212 -213 214 100 -105 lat=1 u=6050 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 370 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6015: [BPRA-plenum no grid] 3.1% 6NBA w/IT no grid ---- ----
20042  0  -211 212 -213 214 100 -105 lat=1 u=6015 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 321 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 320 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6033: [BPRA-plenum Inconel] 3.1% 6NBA w/IT no grid ---- ----
20043  0  -211 212 -213 214 100 -105 lat=1 u=6033 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 322 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 328 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6051: [BPRA-upper-cap no grid] 3.1% 6NBA w/IT no grid ---- ----
20044  0  -211 212 -213 214 100 -105 lat=1 u=6051 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 370 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6016: [BPRA-plenum no grid] 3.1% 6SBA noIT no grid ---- ----
20045  0  -211 212 -213 214 100 -105 lat=1 u=6016 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 320 350 1R 362 350 4R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6034: [BPRA-plenum Inconel] 3.1% 6SBA noIT no grid ---- ----
20046  0  -211 212 -213 214 100 -105 lat=1 u=6034 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 328 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6052: [BPRA-upper-cap no grid] 3.1% 6SBA noIT no grid ---- ----
20047  0  -211 212 -213 214 100 -105 lat=1 u=6052 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 370 380 1R 326 380 4R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6017: [BPRA-plenum no grid] 3.1% 6SBA w/IT no grid ---- ----
20048  0  -211 212 -213 214 100 -105 lat=1 u=6017 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 320 350 1R 362 350 4R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 321 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6035: [BPRA-plenum Inconel] 3.1% 6SBA w/IT no grid ---- ----
20049  0  -211 212 -213 214 100 -105 lat=1 u=6035 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 328 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 322 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6053: [BPRA-upper-cap no grid] 3.1% 6SBA w/IT no grid ---- ----
20050  0  -211 212 -213 214 100 -105 lat=1 u=6053 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 370 380 1R 326 380 4R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=6018: [BPRA-plenum no grid] 3.1% 6WBA noIT no grid ---- ----
20051  0  -211 212 -213 214 100 -105 lat=1 u=6018 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 362 350 1R 320 350 1R 320 350 4R 99
     99 350 2R 362 350 8R 320 350 2R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 320 350 2R 99
     99 350 4R 362 350 1R 320 350 1R 320 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=6036: [BPRA-plenum Inconel] 3.1% 6WBA noIT no grid ---- ----
20052  0  -211 212 -213 214 100 -105 lat=1 u=6036 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 328 351 1R 328 351 4R 94
     95 351 2R 363 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 328 351 2R 94
     95 351 4R 363 351 1R 328 351 1R 328 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=6054: [BPRA-upper-cap no grid] 3.1% 6WBA noIT no grid ---- ----
20053  0  -211 212 -213 214 100 -105 lat=1 u=6054 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 326 380 1R 370 380 1R 370 380 4R 99
     99 380 2R 326 380 8R 370 380 2R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 370 380 2R 99
     99 380 4R 326 380 1R 370 380 1R 370 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c --- Core lattice: RCCA fitting + no grid (u=701) ---
6249  0  -111 112 -113 114 100 -105 lat=1 u=701 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 32 8071 32 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 431 624 428 70 3R 88 93 99 1R
     99 1R 84 70 4R 17 410 17 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: RCCA AIC + no grid (u=702) ---
6250  0  -111 112 -113 114 100 -105 lat=1 u=702 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 32 8071 32 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 431 600 428 70 3R 88 93 99 1R
     99 1R 84 70 4R 17 410 17 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: RCCA AIC + Zircaloy grid (u=703) ---
6251  0  -111 112 -113 114 100 -105 lat=1 u=703 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 8060 8072 8060 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 8066 8073 8064 70 3R 88 93 99 1R
     99 1R 84 70 4R 8059 8062 8059 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: RCCA B4C + no grid (u=704) ---
6252  0  -111 112 -113 114 100 -105 lat=1 u=704 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 32 8071 32 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 431 606 428 70 3R 88 93 99 1R
     99 1R 84 70 4R 17 410 17 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: RCCA B4C + Zircaloy grid (u=705) ---
6253  0  -111 112 -113 114 100 -105 lat=1 u=705 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 8060 8072 8060 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 8066 8074 8064 70 3R 88 93 99 1R
     99 1R 84 70 4R 8059 8062 8059 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: SS rod in water region (u=713) ---
6261  0  -111 112 -113 114 100 -105 lat=1 u=713 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 6R 88 82 93 99 2R
     99 1R 91 86 70 4R 690 70 4R 88 93 99 1R
     99 1R 84 70 4R 690 70 690 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c ============================================================
c ============================================================
c  SECTION 12: CORE LATTICES (19x19 assembly arrays)
c  Each core lattice is one axial slice of the full core
c  Maps assembly positions to the correct assembly lattice
c  u=200/201 (normal/Inconel active), u=270 (water)
c  u=280 (nozzle/SPN), u=282 (endplug+dashpot)
c  u=283-285 (BPRA lower cap regions)
c  u=287-294 (upper axial: spacer through water+GT)
c  u=701-705 (RCCA regions), u=713 (water+RCCA above nozzle)
c ============================================================
c ============================================================
c --- Core lattice NORMAL (u=200) ---
200  0  -111 112 -113 114 100 -105 lat=1 u=200 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 32 8071 32 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 431 17 428 70 3R 88 93 99 1R
     99 1R 84 70 4R 17 410 17 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice INCONEL grid (u=201) ---
201  0  -111 112 -113 114 100 -105 lat=1 u=201 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 8057 8070 8057 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 8065 8056 8063 70 3R 88 93 99 1R
     99 1R 84 70 4R 8056 8061 8056 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: All-water (u=270) ---
270  0  -111 112 -113 114 100 -105 lat=1 u=270 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 6R 88 82 93 99 2R
     99 1R 91 86 70 10R 88 93 99 1R
     99 1R 84 70 12R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: Nozzle/support plate (u=280) ---
280  0  -111 112 -113 114 100 -105 lat=1 u=280 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 79 1R 80 79 1R 80 79 88 82 93 99 2R
     99 1R 91 86 80 79 1R 80 79 80 79 4R 88 93 99 1R
     99 1R 84 79 5R 80 79 80 79 80 79 80 83 99 1R
     99 91 86 80 1R 79 3R 80 79 5R 88 93 99
     99 84 79 3R 80 79 2R 80 79 80 79 80 79 1R 83 99
     99 84 80 79 80 79 1R 80 79 80 79 4R 80 79 83 99
     99 84 79 2R 80 79 1R 80 79 1R 80 79 1R 80 79 1R 83 99
     99 84 80 79 80 79 80 79 80 79 1R 80 79 80 2R 79 83 99
     99 84 79 80 79 5R 80 79 80 79 2R 80 83 99
     99 84 79 3R 80 79 80 79 3R 80 79 2R 83 99
     99 84 80 79 2R 80 79 1R 80 79 1R 80 79 2R 80 83 99
     99 89 85 79 3R 80 79 1R 80 79 1R 80 79 1R 87 92 99
     99 1R 84 79 80 79 80 79 1R 80 79 4R 80 83 99 1R
     99 1R 89 85 80 79 2R 80 79 1R 80 79 80 79 87 92 99 1R
     99 2R 89 81 85 80 79 1R 80 79 2R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: Lower end plug + dashpot (u=282) ---
282  0  -111 112 -113 114 100 -105 lat=1 u=282 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 63 1R 62 63 1R 62 63 88 82 93 99 2R
     99 1R 91 86 62 63 1R 62 63 62 63 4R 88 93 99 1R
     99 1R 84 63 5R 62 63 62 63 62 63 62 83 99 1R
     99 91 86 62 1R 63 3R 62 63 5R 88 93 99
     99 84 63 3R 62 63 2R 62 63 62 63 62 63 1R 83 99
     99 84 62 63 62 63 1R 62 63 62 63 4R 62 63 83 99
     99 84 63 2R 62 63 1R 62 63 1R 62 63 1R 62 63 1R 83 99
     99 84 62 63 62 63 62 63 62 63 1R 62 63 62 2R 63 83 99
     99 84 63 62 63 5R 62 63 62 63 2R 62 83 99
     99 84 63 3R 62 63 62 63 3R 62 63 2R 83 99
     99 84 62 63 2R 62 63 1R 62 63 1R 62 63 2R 62 83 99
     99 89 85 63 3R 62 63 1R 62 63 1R 62 63 1R 87 92 99
     99 1R 84 63 62 63 62 63 1R 62 63 4R 62 83 99 1R
     99 1R 89 85 62 63 2R 62 63 1R 62 63 62 63 87 92 99 1R
     99 2R 89 81 85 62 63 1R 62 63 2R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c =============================================================================
c ============================================================
c  SECTION 13: BPRA UPPER AXIAL CORE LATTICES
c  Core lattices that reference BPRA assembly lattices
c  for regions above active fuel
c ============================================================
c  BA assemblies replaced with BPRA-cap versions (SS304 at BPRA positions)
c --- Core lattice: BPRA plenum no-grid [RCCA-spacer] (u=287) ---
20054  0  -111 112 -113 114 100 -105 lat=1 u=287 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 51 8085 51 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 6011 672 6010 70 3R 88 93 99 1R
     99 1R 84 70 4R 672 6004 672 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: BPRA plenum no-grid [RCCA-plenum] (u=290) ---
20055  0  -111 112 -113 114 100 -105 lat=1 u=290 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 51 8085 51 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 6011 676 6010 70 3R 88 93 99 1R
     99 1R 84 70 4R 676 6004 676 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: BPRA plenum Inconel [RCCA-plenum+grid8] (u=288) ---
20056  0  -111 112 -113 114 100 -105 lat=1 u=288 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 8058 8090 8058 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 8088 8076 8087 70 3R 88 93 99 1R
     99 1R 84 70 4R 8076 8086 8076 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: BPRA plenum no-grid [RCCA-ssrod/fuel-plenum] (u=291) ---
20057  0  -111 112 -113 114 100 -105 lat=1 u=291 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 51 8085 51 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 6011 680 6010 70 3R 88 93 99 1R
     99 1R 84 70 4R 680 6004 680 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: BPRA plenum no-grid [fuel-plenum/zirc] (u=292) ---
20058  0  -111 112 -113 114 100 -105 lat=1 u=292 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 8055 8094 8055 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 8011 684 8010 70 3R 88 93 99 1R
     99 1R 84 70 4R 684 8004 684 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: BPRA plenum no-grid [upper region] (u=293) ---
20059  0  -111 112 -113 114 100 -105 lat=1 u=293 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 72 8096 72 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 8029 686 8028 70 3R 88 93 99 1R
     99 1R 84 70 4R 686 8022 686 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: BPRA upper-cap no-grid [upper nozzle] (u=289) ---
20060  0  -111 112 -113 114 100 -105 lat=1 u=289 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 79 8092 79 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 6047 688 6046 70 3R 88 93 99 1R
     99 1R 84 70 4R 688 6040 688 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: BPRA lower cap, no-grid (u=283) (u=283) ---
6905  0  -111 112 -113 114 100 -105 lat=1 u=283 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 32 8078 32 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 5411 17 5410 70 3R 88 93 99 1R
     99 1R 84 70 4R 17 5404 17 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: BPRA lower cap, Inconel grid (u=284) (u=284) ---
6906  0  -111 112 -113 114 100 -105 lat=1 u=284 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 8057 8083 8057 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 8081 8056 8080 70 3R 88 93 99 1R
     99 1R 84 70 4R 8056 8079 8056 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c --- Core lattice: BPRA lower cap, Inconel+RCCA (u=285) (u=285) ---
6907  0  -111 112 -113 114 100 -105 lat=1 u=285 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 8057 8083 8057 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 8081 8075 8080 70 3R 88 93 99 1R
     99 1R 84 70 4R 8056 8079 8056 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c ============================================================
c  SECTION 14: ROOT UNIVERSE (AXIAL STACK)
c  Cells stacked axially to build the full 3D core
c  Each cell spans an axial region and fills with a core lattice
c  Bottom (z=0) to Top (z=460 cm)
c ============================================================
c ============================================================
c --- Bottom of core: water below support plate ---
6900  0  -121 122 -123 124 -305 100 -590    fill=270 imp:n=1
c --- Support plate region (SPN material, no GT tubes yet) ---
6901  0  -121 122 -123 124 -305 590 -591    fill=280 imp:n=1
c --- Lower nozzle region (SPN pins + GT dashpot tubes) ---
6902  0  -121 122 -123 124 -305 591 -592    fill=280 imp:n=1  $ GT/IT now start at top of lower nozzle
c --- Fuel rod lower end plug (Zirc pins + GT dashpot tubes) ---
6903  0  -121 122 -123 124 -305 592 -600    fill=282 imp:n=1
c --- Active fuel below Grid 1, no grid spacer ---
6904  0  -121 122 -123 124 -305 600 -601    fill=283 imp:n=1  $ BPRA lower cap (below grid 1 bot)
c  Below Grid 1 - no RCCA
7001  0  -121 122 -123 124 -305 601 -701    fill=284 imp:n=1  $ BPRA lower cap (Inconel grid 1)
c  Grid 1 Inconel below RCCA rod bottom
7002  0  -121 122 -123 124 -305 701 -602    fill=285 imp:n=1  $ BPRA lower cap (Inconel+RCCA fitting)
c  Grid 1 Inconel + RCCA lower fitting
7003  0  -121 122 -123 124 -305 602 -702    fill=701 imp:n=1
c  Between Grid 1 top and fitting top - RCCA fitting
7004  0  -121 122 -123 124 -305 702 -603    fill=702 imp:n=1
c  AIC region to Grid 2 bottom - no grid
7005  0  -121 122 -123 124 -305 603 -604    fill=703 imp:n=1
c  Grid 2 Zircaloy + RCCA AIC
7006  0  -121 122 -123 124 -305 604 -703    fill=702 imp:n=1
c  AIC region after Grid 2 - no grid
7007  0  -121 122 -123 124 -305 703 -605    fill=704 imp:n=1
c  B4C region to Grid 3 bottom - no grid
7008  0  -121 122 -123 124 -305 605 -606    fill=705 imp:n=1
c  Grid 3 Zircaloy + RCCA B4C
7009  0  -121 122 -123 124 -305 606 -607    fill=704 imp:n=1
c  Between Grid 3-4 + RCCA B4C
7010  0  -121 122 -123 124 -305 607 -608    fill=705 imp:n=1
c  Grid 4 Zircaloy + RCCA B4C
7011  0  -121 122 -123 124 -305 608 -609    fill=704 imp:n=1
c  Between Grid 4-5 + RCCA B4C
7012  0  -121 122 -123 124 -305 609 -610    fill=705 imp:n=1
c  Grid 5 Zircaloy + RCCA B4C
7013  0  -121 122 -123 124 -305 610 -611    fill=704 imp:n=1
c  Between Grid 5-6 + RCCA B4C
7014  0  -121 122 -123 124 -305 611 -612    fill=705 imp:n=1
c  Grid 6 Zircaloy + RCCA B4C
7015  0  -121 122 -123 124 -305 612 -613    fill=704 imp:n=1
c  Between Grid 6-7 + RCCA B4C
7016  0  -121 122 -123 124 -305 613 -614    fill=705 imp:n=1
c  Grid 7 Zircaloy + RCCA B4C
7017  0  -121 122 -123 124 -305 614 -706    fill=704 imp:n=1  $ BPRA still active above grid 7
c  BPRA upper cap region (bpra_Active_top to fuel top)
7027  0  -121 122 -123 124 -305 706 -615    fill=287 imp:n=1
c  Between Grid 7 and fuel top + RCCA B4C
7018  0  -121 122 -123 124 -305 615 -704    fill=287 imp:n=1
c  RCCA spacer region (fuel top to spacer top)
7019  0  -121 122 -123 124 -305 704 -616    fill=290 imp:n=1
c  RCCA plenum (spacer top to Grid 8 bottom)
7020  0  -121 122 -123 124 -305 616 -617    fill=288 imp:n=1
c  Grid 8 Inconel + RCCA plenum
7021  0  -121 122 -123 124 -305 617 -705    fill=290 imp:n=1
c  RCCA plenum (Grid 8 top to plenum top)
7022  0  -121 122 -123 124 -305 705 -618    fill=291 imp:n=1
c  RCCA SS rod in fuel plenum region
7023  0  -121 122 -123 124 -305 618 -619    fill=292 imp:n=1
c  RCCA SS rod in Zirc pin region
7024  0  -121 122 -123 124 -305 619 -707    fill=293 imp:n=1  $ BPRA plenum (419.704-421.532)
7028  0  -121 122 -123 124 -305 707 -620    fill=294 imp:n=1  $ BPRA upper cap (421.532-423.049)
c  RCCA SS rod in water+tubes region
7025  0  -121 122 -123 124 -305 620 -621    fill=289 imp:n=1
c  RCCA SS rod in nozzle region
7026  0  -121 122 -123 124 -305 621 -105    fill=713 imp:n=1
c Core barrel (SS304)
305  5  -8.03   -306 305 100 -105 imp:n=2
c Inner downcomer
306  4  -0.740  -307 306 100 -105 imp:n=4
c Neutron Shield Panels
3071 5  -8.03  -308 307 100 -105 +401 -402 imp:n=8
3072 5  -8.03  -308 307 100 -105 -401 +402 imp:n=8
3073 5  -8.03  -308 307 100 -105 +403 -404 imp:n=8
3074 5  -8.03  -308 307 100 -105 -403 +404 imp:n=8
3075 4  -0.740 -308 307 100 -105 #3071 #3072 #3073 #3074 imp:n=8
c Outer downcomer
308  4  -0.740  -309 308 100 -105 imp:n=16
c RPV liner (SS304)
309  5  -8.03   -310 309 100 -105 imp:n=32
c Reactor Pressure Vessel 
310  6  -7.80   -3100 310 100 -105 imp:n=128  $ RPV inner half
3100 6  -7.80   -311 3100 100 -105 imp:n=512   $ RPV outer half
c Air gap outside RPV
311  0          -312 311 100 -105 #9901  #9902 imp:n=1024
c Source Range Detectors (void tally cells - WL-6376A fission chambers)
c   Sensitivity: 0.7 cps/nv (thermal).  Multiply F4 thermal flux by 0.7 for cps.
9901  0  -901  903 -904  imp:n=2048  $ SRD North (faces H3) - void for tally
9902  0  -902  903 -904  imp:n=2048  $ SRD South (faces H13) - void for tally
c Concrete biological shield (ordinary concrete, ~100 cm thick)
312  21  -2.30    -313 312 100 -105 imp:n=512  $ bioshield concrete
c Outer air gap
313  0           -314 313 100 -105 imp:n=0   $ air outside bioshield
c Outside world
999  0          314:-100:105 imp:n=0
c =============================================================================
c ============================================================
c ============================================================
c  BPRA UPPER AXIAL ASSEMBLY LATTICE VARIANTS
c  Created to correctly model fuel pin transitions above active fuel
c  BPRA-zirc (u=8001-8018): 360 fuel for Zirc endcap region
c  BPRA-water (u=8019-8036): 370 fuel for water+GT region
c  BPRA-cap-water (u=8037-8054): 370 fuel + 326 BA cap
c ============================================================
c ============================================================
c ---- u=8001: [BPRA-zirc no grid]  ----
30000  0  -211 212 -213 214 100 -105 lat=1 u=8001 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 320 360 1R 362 360 4R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 320 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8019: [BPRA-water no grid]  ----
30001  0  -211 212 -213 214 100 -105 lat=1 u=8019 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 320 370 1R 362 370 4R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 320 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8002: [BPRA-zirc no grid]  ----
30002  0  -211 212 -213 214 100 -105 lat=1 u=8002 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 320 360 1R 362 360 4R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 321 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 320 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8020: [BPRA-water no grid]  ----
30003  0  -211 212 -213 214 100 -105 lat=1 u=8020 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 320 370 1R 362 370 4R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 320 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8003: [BPRA-zirc no grid]  ----
30004  0  -211 212 -213 214 100 -105 lat=1 u=8003 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8021: [BPRA-water no grid]  ----
30005  0  -211 212 -213 214 100 -105 lat=1 u=8021 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8004: [BPRA-zirc no grid]  ----
30006  0  -211 212 -213 214 100 -105 lat=1 u=8004 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 321 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8022: [BPRA-water no grid]  ----
30007  0  -211 212 -213 214 100 -105 lat=1 u=8022 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 321 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8005: [BPRA-zirc no grid]  ----
30008  0  -211 212 -213 214 100 -105 lat=1 u=8005 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 16R 99
     99 360 1R 320 360 1R 362 360 1R 362 360 1R 362 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 362 360 1R 321 360 1R 362 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 362 360 1R 362 360 1R 362 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 320 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8023: [BPRA-water no grid]  ----
30009  0  -211 212 -213 214 100 -105 lat=1 u=8023 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 362 370 1R 362 370 1R 362 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 362 370 1R 321 370 1R 362 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 362 370 1R 362 370 1R 362 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8006: [BPRA-zirc no grid]  ----
30010  0  -211 212 -213 214 100 -105 lat=1 u=8006 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 362 360 1R 362 360 1R 362 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 362 360 1R 320 360 1R 362 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 362 360 1R 362 360 1R 362 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 320 360 2R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8024: [BPRA-water no grid]  ----
30011  0  -211 212 -213 214 100 -105 lat=1 u=8024 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 362 370 1R 362 370 1R 362 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 362 370 1R 320 370 1R 362 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 362 370 1R 362 370 1R 362 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 320 370 2R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8007: [BPRA-zirc no grid]  ----
30012  0  -211 212 -213 214 100 -105 lat=1 u=8007 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 2R 320 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 320 360 1R 362 360 1R 362 360 1R 362 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 362 360 1R 320 360 1R 362 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 362 360 1R 362 360 1R 362 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8025: [BPRA-water no grid]  ----
30013  0  -211 212 -213 214 100 -105 lat=1 u=8025 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 2R 320 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 362 370 1R 362 370 1R 362 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 362 370 1R 320 370 1R 362 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 362 370 1R 362 370 1R 362 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8008: [BPRA-zirc no grid]  ----
30014  0  -211 212 -213 214 100 -105 lat=1 u=8008 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 2R 362 360 8R 320 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 362 360 1R 362 360 1R 362 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 362 360 1R 320 360 1R 362 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 362 360 1R 362 360 1R 362 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8026: [BPRA-water no grid]  ----
30015  0  -211 212 -213 214 100 -105 lat=1 u=8026 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 2R 362 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 362 370 1R 362 370 1R 362 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 362 370 1R 320 370 1R 362 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 362 370 1R 362 370 1R 362 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8009: [BPRA-zirc no grid]  ----
30016  0  -211 212 -213 214 100 -105 lat=1 u=8009 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8027: [BPRA-water no grid]  ----
30017  0  -211 212 -213 214 100 -105 lat=1 u=8027 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8010: [BPRA-zirc no grid]  ----
30018  0  -211 212 -213 214 100 -105 lat=1 u=8010 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 362 360 1R 320 360 1R 362 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 362 360 1R 320 360 1R 362 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8028: [BPRA-water no grid]  ----
30019  0  -211 212 -213 214 100 -105 lat=1 u=8028 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 362 370 1R 320 370 1R 362 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 362 370 1R 320 370 1R 362 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8011: [BPRA-zirc no grid]  ----
30020  0  -211 212 -213 214 100 -105 lat=1 u=8011 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 362 360 1R 320 360 1R 362 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 321 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 362 360 1R 320 360 1R 362 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 362 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8029: [BPRA-water no grid]  ----
30021  0  -211 212 -213 214 100 -105 lat=1 u=8029 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 362 370 1R 320 370 1R 362 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 321 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 362 370 1R 320 370 1R 362 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 362 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8012: [BPRA-zirc no grid]  ----
30022  0  -211 212 -213 214 100 -105 lat=1 u=8012 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 320 360 1R 320 360 1R 362 360 4R 99
     99 360 2R 320 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 320 360 8R 362 360 2R 99
     99 360 4R 320 360 1R 320 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8030: [BPRA-water no grid]  ----
30023  0  -211 212 -213 214 100 -105 lat=1 u=8030 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 362 370 4R 99
     99 370 2R 320 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 362 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8013: [BPRA-zirc no grid]  ----
30024  0  -211 212 -213 214 100 -105 lat=1 u=8013 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 320 360 1R 320 360 1R 362 360 4R 99
     99 360 2R 320 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 321 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 320 360 8R 362 360 2R 99
     99 360 4R 320 360 1R 320 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8031: [BPRA-water no grid]  ----
30025  0  -211 212 -213 214 100 -105 lat=1 u=8031 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 362 370 4R 99
     99 370 2R 320 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 362 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8014: [BPRA-zirc no grid]  ----
30026  0  -211 212 -213 214 100 -105 lat=1 u=8014 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 320 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8032: [BPRA-water no grid]  ----
30027  0  -211 212 -213 214 100 -105 lat=1 u=8032 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 320 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8015: [BPRA-zirc no grid]  ----
30028  0  -211 212 -213 214 100 -105 lat=1 u=8015 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 321 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 320 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8033: [BPRA-water no grid]  ----
30029  0  -211 212 -213 214 100 -105 lat=1 u=8033 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 320 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8016: [BPRA-zirc no grid]  ----
30030  0  -211 212 -213 214 100 -105 lat=1 u=8016 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 320 360 1R 362 360 4R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8034: [BPRA-water no grid]  ----
30031  0  -211 212 -213 214 100 -105 lat=1 u=8034 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 320 370 1R 362 370 4R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8017: [BPRA-zirc no grid]  ----
30032  0  -211 212 -213 214 100 -105 lat=1 u=8017 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 320 360 1R 362 360 4R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 321 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8035: [BPRA-water no grid]  ----
30033  0  -211 212 -213 214 100 -105 lat=1 u=8035 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 320 370 1R 362 370 4R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8018: [BPRA-zirc no grid]  ----
30034  0  -211 212 -213 214 100 -105 lat=1 u=8018 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 362 360 1R 320 360 1R 320 360 4R 99
     99 360 2R 362 360 8R 320 360 2R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 320 360 2R 99
     99 360 4R 362 360 1R 320 360 1R 320 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8036: [BPRA-water no grid]  ----
30035  0  -211 212 -213 214 100 -105 lat=1 u=8036 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 362 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 362 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 320 370 2R 99
     99 370 4R 362 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8037: [BPRA-cap-water no grid] (421.532-423.049) ----
30036  0  -211 212 -213 214 100 -105 lat=1 u=8037 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 320 370 1R 326 370 4R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 320 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8038: [BPRA-cap-water no grid] (421.532-423.049) ----
30037  0  -211 212 -213 214 100 -105 lat=1 u=8038 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 320 370 1R 326 370 4R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 320 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8039: [BPRA-cap-water no grid] (421.532-423.049) ----
30038  0  -211 212 -213 214 100 -105 lat=1 u=8039 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8040: [BPRA-cap-water no grid] (421.532-423.049) ----
30039  0  -211 212 -213 214 100 -105 lat=1 u=8040 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 321 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8041: [BPRA-cap-water no grid] (421.532-423.049) ----
30040  0  -211 212 -213 214 100 -105 lat=1 u=8041 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 326 370 1R 326 370 1R 326 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 326 370 1R 321 370 1R 326 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 326 370 1R 326 370 1R 326 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8042: [BPRA-cap-water no grid] (421.532-423.049) ----
30041  0  -211 212 -213 214 100 -105 lat=1 u=8042 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 326 370 1R 326 370 1R 326 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 326 370 1R 320 370 1R 326 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 326 370 1R 326 370 1R 326 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 320 370 2R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8043: [BPRA-cap-water no grid] (421.532-423.049) ----
30042  0  -211 212 -213 214 100 -105 lat=1 u=8043 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 2R 320 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 326 370 1R 326 370 1R 326 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 326 370 1R 320 370 1R 326 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 326 370 1R 326 370 1R 326 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8044: [BPRA-cap-water no grid] (421.532-423.049) ----
30043  0  -211 212 -213 214 100 -105 lat=1 u=8044 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 2R 326 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 326 370 1R 326 370 1R 326 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 326 370 1R 320 370 1R 326 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 326 370 1R 326 370 1R 326 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8045: [BPRA-cap-water no grid] (421.532-423.049) ----
30044  0  -211 212 -213 214 100 -105 lat=1 u=8045 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8046: [BPRA-cap-water no grid] (421.532-423.049) ----
30045  0  -211 212 -213 214 100 -105 lat=1 u=8046 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 326 370 1R 320 370 1R 326 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 326 370 1R 320 370 1R 326 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8047: [BPRA-cap-water no grid] (421.532-423.049) ----
30046  0  -211 212 -213 214 100 -105 lat=1 u=8047 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 326 370 1R 320 370 1R 326 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 321 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 326 370 1R 320 370 1R 326 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 326 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8048: [BPRA-cap-water no grid] (421.532-423.049) ----
30047  0  -211 212 -213 214 100 -105 lat=1 u=8048 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 326 370 4R 99
     99 370 2R 320 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 326 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8049: [BPRA-cap-water no grid] (421.532-423.049) ----
30048  0  -211 212 -213 214 100 -105 lat=1 u=8049 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 326 370 4R 99
     99 370 2R 320 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 326 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8050: [BPRA-cap-water no grid] (421.532-423.049) ----
30049  0  -211 212 -213 214 100 -105 lat=1 u=8050 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 320 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8051: [BPRA-cap-water no grid] (421.532-423.049) ----
30050  0  -211 212 -213 214 100 -105 lat=1 u=8051 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 320 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8052: [BPRA-cap-water no grid] (421.532-423.049) ----
30051  0  -211 212 -213 214 100 -105 lat=1 u=8052 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 320 370 1R 326 370 4R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8053: [BPRA-cap-water no grid] (421.532-423.049) ----
30052  0  -211 212 -213 214 100 -105 lat=1 u=8053 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 320 370 1R 326 370 4R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8054: [BPRA-cap-water no grid] (421.532-423.049) ----
30053  0  -211 212 -213 214 100 -105 lat=1 u=8054 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 326 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 326 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 320 370 2R 99
     99 370 4R 326 370 1R 320 370 1R 320 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c --- Core lattice: BPRA upper-cap water+GT region (u=294) ---
30500  0  -111 112 -113 114 100 -105 lat=1 u=294 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 4R 91 82 6R 93 99 4R
     99 2R 91 82 86 70 1R 72 8098 72 70 1R 88 82 93 99 2R
     99 1R 91 86 70 3R 8047 686 8046 70 3R 88 93 99 1R
     99 1R 84 70 4R 686 8040 686 70 4R 83 99 1R
     99 91 86 70 12R 88 93 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 84 70 14R 83 99
     99 89 85 70 12R 87 92 99
     99 1R 84 70 12R 83 99 1R
     99 1R 89 85 70 10R 87 92 99 1R
     99 2R 89 81 85 70 6R 87 81 92 99 2R
     99 4R 89 81 6R 92 99 4R
     99 18R
c =============================================================================
c  Y-FLIPPED ASSEMBLY LATTICES (for south-side placement)
c =============================================================================
c ---- u=8055: Y-FLIPPED copy of u=61 (south-side placement) ----
90171  0  -211 212 -213 214 100 -105 lat=1 u=8055 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 346 16R 94
     95 346 16R 94
     95 346 4R 512 346 1R 512 346 1R 512 346 4R 94
     95 346 2R 512 346 8R 512 346 2R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 329 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 2R 512 346 8R 512 346 2R 94
     95 346 4R 512 346 1R 512 346 1R 512 346 4R 94
     95 346 16R 94
     95 346 16R 94
     101 97 16R 102
c ---- u=8056: Y-FLIPPED copy of u=117 (south-side placement) ----
90172  0  -211 212 -213 214 100 -105 lat=1 u=8056 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 336 16R 94
     95 336 16R 94
     95 336 4R 328 336 1R 328 336 1R 328 336 4R 94
     95 336 2R 328 336 8R 328 336 2R 94
     95 336 16R 94
     95 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 328 336 1R 94
     95 336 16R 94
     95 336 2R 328 336 8R 328 336 2R 94
     95 336 4R 328 336 1R 328 336 1R 328 336 4R 94
     95 336 16R 94
     95 336 16R 94
     101 97 16R 102
c ---- u=8057: Y-FLIPPED copy of u=132 (south-side placement) ----
90173  0  -211 212 -213 214 100 -105 lat=1 u=8057 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 16R 94
     95 331 16R 94
     101 97 16R 102
c ---- u=8058: Y-FLIPPED copy of u=152 (south-side placement) ----
90174  0  -211 212 -213 214 100 -105 lat=1 u=8058 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 16R 94
     95 351 16R 94
     101 97 16R 102
c ---- u=8059: Y-FLIPPED copy of u=217 (south-side placement) ----
90175  0  -211 212 -213 214 100 -105 lat=1 u=8059 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 346 16R 94
     95 346 16R 94
     95 346 4R 329 346 1R 329 346 1R 329 346 4R 94
     95 346 2R 329 346 8R 329 346 2R 94
     95 346 16R 94
     95 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 329 346 1R 94
     95 346 16R 94
     95 346 2R 329 346 8R 329 346 2R 94
     95 346 4R 329 346 1R 329 346 1R 329 346 4R 94
     95 346 16R 94
     95 346 16R 94
     101 97 16R 102
c ---- u=8060: Y-FLIPPED copy of u=232 (south-side placement) ----
90176  0  -211 212 -213 214 100 -105 lat=1 u=8060 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 16R 94
     95 341 16R 94
     101 97 16R 102
c ---- u=8061: Y-FLIPPED copy of u=409 (south-side placement) ----
90177  0  -211 212 -213 214 100 -105 lat=1 u=8061 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 334 16R 94
     95 334 16R 94
     95 334 4R 337 334 1R 337 334 1R 337 334 4R 94
     95 334 2R 337 334 8R 337 334 2R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 322 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 337 334 1R 328 334 1R 328 334 1R 328 334 1R 337 334 1R 94
     95 334 16R 94
     95 334 2R 337 334 8R 337 334 2R 94
     95 334 4R 337 334 1R 337 334 1R 337 334 4R 94
     95 334 16R 94
     95 334 16R 94
     101 97 16R 102
c ---- u=8062: Y-FLIPPED copy of u=411 (south-side placement) ----
90178  0  -211 212 -213 214 100 -105 lat=1 u=8062 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 344 16R 94
     95 344 16R 94
     95 344 4R 347 344 1R 347 344 1R 347 344 4R 94
     95 344 2R 347 344 8R 347 344 2R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 323 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 347 344 1R 329 344 1R 329 344 1R 329 344 1R 347 344 1R 94
     95 344 16R 94
     95 344 2R 347 344 8R 347 344 2R 94
     95 344 4R 347 344 1R 347 344 1R 347 344 4R 94
     95 344 16R 94
     95 344 16R 94
     101 97 16R 102
c ---- u=8063: Y-FLIPPED copy of u=427 (south-side placement) ----
90179  0  -211 212 -213 214 100 -105 lat=1 u=8063 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 331 16R 94
     95 331 16R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 328 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 328 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     101 97 16R 102
c ---- u=8064: Y-FLIPPED copy of u=429 (south-side placement) ----
90180  0  -211 212 -213 214 100 -105 lat=1 u=8064 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 341 16R 94
     95 341 16R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 329 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 329 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     101 97 16R 102
c ---- u=8065: Y-FLIPPED copy of u=430 (south-side placement) ----
90181  0  -211 212 -213 214 100 -105 lat=1 u=8065 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 331 16R 94
     95 331 16R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 328 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 322 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 337 331 1R 328 331 1R 337 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 4R 337 331 1R 337 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     101 97 16R 102
c ---- u=8066: Y-FLIPPED copy of u=432 (south-side placement) ----
90182  0  -211 212 -213 214 100 -105 lat=1 u=8066 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 341 16R 94
     95 341 16R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 329 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 323 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 347 341 1R 329 341 1R 347 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 4R 347 341 1R 347 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     101 97 16R 102
c ---- u=8067: Y-FLIPPED copy of u=445 (south-side placement) ----
90183  0  -211 212 -213 214 100 -105 lat=1 u=8067 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 4R 337 331 1R 328 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     101 97 16R 102
c ---- u=8068: Y-FLIPPED copy of u=446 (south-side placement) ----
90184  0  -211 212 -213 214 100 -105 lat=1 u=8068 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 4R 325 311 1R 320 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=8069: Y-FLIPPED copy of u=447 (south-side placement) ----
90185  0  -211 212 -213 214 100 -105 lat=1 u=8069 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 4R 347 341 1R 329 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     101 97 16R 102
c ---- u=8070: Y-FLIPPED copy of u=448 (south-side placement) ----
90186  0  -211 212 -213 214 100 -105 lat=1 u=8070 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 322 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 337 331 1R 328 331 1R 328 331 1R 328 331 1R 337 331 1R 94
     95 331 16R 94
     95 331 2R 337 331 8R 337 331 2R 94
     95 331 4R 337 331 1R 328 331 1R 337 331 4R 94
     95 331 16R 94
     95 331 16R 94
     101 97 16R 102
c ---- u=8071: Y-FLIPPED copy of u=449 (south-side placement) ----
90187  0  -211 212 -213 214 100 -105 lat=1 u=8071 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 321 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 325 311 1R 320 311 1R 320 311 1R 320 311 1R 325 311 1R 99
     99 311 16R 99
     99 311 2R 325 311 8R 325 311 2R 99
     99 311 4R 325 311 1R 320 311 1R 325 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=8072: Y-FLIPPED copy of u=450 (south-side placement) ----
90188  0  -211 212 -213 214 100 -105 lat=1 u=8072 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 341 16R 94
     95 341 16R 94
     95 341 4R 329 341 1R 329 341 1R 329 341 4R 94
     95 341 2R 329 341 8R 329 341 2R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 329 341 1R 329 341 1R 323 341 1R 329 341 1R 329 341 1R 94
     95 341 16R 94
     95 341 16R 94
     95 341 1R 347 341 1R 329 341 1R 329 341 1R 329 341 1R 347 341 1R 94
     95 341 16R 94
     95 341 2R 347 341 8R 347 341 2R 94
     95 341 4R 347 341 1R 329 341 1R 347 341 4R 94
     95 341 16R 94
     95 341 16R 94
     101 97 16R 102
c ---- u=8073: Y-FLIPPED copy of u=604 (south-side placement) ----
90189  0  -211 212 -213 214 100 -105 lat=1 u=8073 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 346 16R 94
     95 346 16R 94
     95 346 4R 502 346 1R 502 346 1R 502 346 4R 94
     95 346 2R 502 346 8R 502 346 2R 94
     95 346 16R 94
     95 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 502 346 1R 502 346 1R 329 346 1R 502 346 1R 502 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 502 346 1R 94
     95 346 16R 94
     95 346 2R 502 346 8R 502 346 2R 94
     95 346 4R 502 346 1R 502 346 1R 502 346 4R 94
     95 346 16R 94
     95 346 16R 94
     101 97 16R 102
c ---- u=8074: Y-FLIPPED copy of u=610 (south-side placement) ----
90190  0  -211 212 -213 214 100 -105 lat=1 u=8074 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 346 16R 94
     95 346 16R 94
     95 346 4R 512 346 1R 512 346 1R 512 346 4R 94
     95 346 2R 512 346 8R 512 346 2R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 329 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 512 346 1R 94
     95 346 16R 94
     95 346 2R 512 346 8R 512 346 2R 94
     95 346 4R 512 346 1R 512 346 1R 512 346 4R 94
     95 346 16R 94
     95 346 16R 94
     101 97 16R 102
c ---- u=8075: Y-FLIPPED copy of u=626 (south-side placement) ----
90191  0  -211 212 -213 214 100 -105 lat=1 u=8075 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 336 16R 94
     95 336 16R 94
     95 336 4R 541 336 1R 541 336 1R 541 336 4R 94
     95 336 2R 541 336 8R 541 336 2R 94
     95 336 16R 94
     95 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 541 336 1R 541 336 1R 328 336 1R 541 336 1R 541 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 541 336 1R 94
     95 336 16R 94
     95 336 2R 541 336 8R 541 336 2R 94
     95 336 4R 541 336 1R 541 336 1R 541 336 4R 94
     95 336 16R 94
     95 336 16R 94
     101 97 16R 102
c ---- u=8076: Y-FLIPPED copy of u=678 (south-side placement) ----
90192  0  -211 212 -213 214 100 -105 lat=1 u=8076 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 351 16R 94
     95 351 16R 94
     95 351 4R 531 351 1R 531 351 1R 531 351 4R 94
     95 351 2R 531 351 8R 531 351 2R 94
     95 351 16R 94
     95 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 531 351 1R 531 351 1R 328 351 1R 531 351 1R 531 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 531 351 1R 94
     95 351 16R 94
     95 351 2R 531 351 8R 531 351 2R 94
     95 351 4R 531 351 1R 531 351 1R 531 351 4R 94
     95 351 16R 94
     95 351 16R 94
     101 97 16R 102
c ---- u=8077: Y-FLIPPED copy of u=5416 (south-side placement) ----
90193  0  -211 212 -213 214 100 -105 lat=1 u=8077 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 4R 326 311 1R 320 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=8078: Y-FLIPPED copy of u=5417 (south-side placement) ----
90194  0  -211 212 -213 214 100 -105 lat=1 u=8078 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 4R 320 311 1R 320 311 1R 320 311 4R 99
     99 311 2R 320 311 8R 320 311 2R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 320 311 1R 320 311 1R 321 311 1R 320 311 1R 320 311 1R 99
     99 311 16R 99
     99 311 16R 99
     99 311 1R 326 311 1R 320 311 1R 320 311 1R 320 311 1R 326 311 1R 99
     99 311 16R 99
     99 311 2R 326 311 8R 326 311 2R 99
     99 311 4R 326 311 1R 320 311 1R 326 311 4R 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c ---- u=8079: Y-FLIPPED copy of u=5423 (south-side placement) ----
90195  0  -211 212 -213 214 100 -105 lat=1 u=8079 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 334 16R 94
     95 334 16R 94
     95 334 4R 338 334 1R 338 334 1R 338 334 4R 94
     95 334 2R 338 334 8R 338 334 2R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 322 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 338 334 1R 328 334 1R 328 334 1R 328 334 1R 338 334 1R 94
     95 334 16R 94
     95 334 2R 338 334 8R 338 334 2R 94
     95 334 4R 338 334 1R 338 334 1R 338 334 4R 94
     95 334 16R 94
     95 334 16R 94
     101 97 16R 102
c ---- u=8080: Y-FLIPPED copy of u=5429 (south-side placement) ----
90196  0  -211 212 -213 214 100 -105 lat=1 u=8080 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 331 16R 94
     95 331 16R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 328 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 328 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     101 97 16R 102
c ---- u=8081: Y-FLIPPED copy of u=5430 (south-side placement) ----
90197  0  -211 212 -213 214 100 -105 lat=1 u=8081 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 331 16R 94
     95 331 16R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 328 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 322 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 338 331 1R 328 331 1R 338 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 4R 338 331 1R 338 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     101 97 16R 102
c ---- u=8082: Y-FLIPPED copy of u=5435 (south-side placement) ----
90198  0  -211 212 -213 214 100 -105 lat=1 u=8082 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 4R 338 331 1R 328 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     101 97 16R 102
c ---- u=8083: Y-FLIPPED copy of u=5436 (south-side placement) ----
90199  0  -211 212 -213 214 100 -105 lat=1 u=8083 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 331 16R 94
     95 331 16R 94
     95 331 4R 328 331 1R 328 331 1R 328 331 4R 94
     95 331 2R 328 331 8R 328 331 2R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 328 331 1R 328 331 1R 322 331 1R 328 331 1R 328 331 1R 94
     95 331 16R 94
     95 331 16R 94
     95 331 1R 338 331 1R 328 331 1R 328 331 1R 328 331 1R 338 331 1R 94
     95 331 16R 94
     95 331 2R 338 331 8R 338 331 2R 94
     95 331 4R 338 331 1R 328 331 1R 338 331 4R 94
     95 331 16R 94
     95 331 16R 94
     101 97 16R 102
c ---- u=8084: Y-FLIPPED copy of u=6016 (south-side placement) ----
90200  0  -211 212 -213 214 100 -105 lat=1 u=8084 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 320 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=8085: Y-FLIPPED copy of u=6017 (south-side placement) ----
90201  0  -211 212 -213 214 100 -105 lat=1 u=8085 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 16R 99
     99 350 16R 99
     99 350 4R 320 350 1R 320 350 1R 320 350 4R 99
     99 350 2R 320 350 8R 320 350 2R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 320 350 1R 320 350 1R 321 350 1R 320 350 1R 320 350 1R 99
     99 350 16R 99
     99 350 16R 99
     99 350 1R 362 350 1R 320 350 1R 320 350 1R 320 350 1R 362 350 1R 99
     99 350 16R 99
     99 350 2R 362 350 8R 362 350 2R 99
     99 350 4R 362 350 1R 320 350 1R 362 350 4R 99
     99 350 16R 99
     99 350 16R 99
     99 18R
c ---- u=8086: Y-FLIPPED copy of u=6022 (south-side placement) ----
90202  0  -211 212 -213 214 100 -105 lat=1 u=8086 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 322 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     101 97 16R 102
c ---- u=8087: Y-FLIPPED copy of u=6028 (south-side placement) ----
90203  0  -211 212 -213 214 100 -105 lat=1 u=8087 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 328 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 328 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     101 97 16R 102
c ---- u=8088: Y-FLIPPED copy of u=6029 (south-side placement) ----
90204  0  -211 212 -213 214 100 -105 lat=1 u=8088 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 351 16R 94
     95 351 16R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 328 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 322 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 363 351 1R 328 351 1R 363 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 363 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     101 97 16R 102
c ---- u=8089: Y-FLIPPED copy of u=6034 (south-side placement) ----
90205  0  -211 212 -213 214 100 -105 lat=1 u=8089 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 328 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     101 97 16R 102
c ---- u=8090: Y-FLIPPED copy of u=6035 (south-side placement) ----
90206  0  -211 212 -213 214 100 -105 lat=1 u=8090 imp:n=1
     fill=-9:9 -9:9 0:0
     100 96 16R 98
     95 351 16R 94
     95 351 16R 94
     95 351 4R 328 351 1R 328 351 1R 328 351 4R 94
     95 351 2R 328 351 8R 328 351 2R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 328 351 1R 328 351 1R 322 351 1R 328 351 1R 328 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 363 351 1R 328 351 1R 328 351 1R 328 351 1R 363 351 1R 94
     95 351 16R 94
     95 351 2R 363 351 8R 363 351 2R 94
     95 351 4R 363 351 1R 328 351 1R 363 351 4R 94
     95 351 16R 94
     95 351 16R 94
     101 97 16R 102
c ---- u=8091: Y-FLIPPED copy of u=6052 (south-side placement) ----
90207  0  -211 212 -213 214 100 -105 lat=1 u=8091 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 370 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=8092: Y-FLIPPED copy of u=6053 (south-side placement) ----
90208  0  -211 212 -213 214 100 -105 lat=1 u=8092 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 16R 99
     99 380 16R 99
     99 380 4R 370 380 1R 370 380 1R 370 380 4R 99
     99 380 2R 370 380 8R 370 380 2R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 370 380 1R 99
     99 380 16R 99
     99 380 16R 99
     99 380 1R 326 380 1R 370 380 1R 370 380 1R 370 380 1R 326 380 1R 99
     99 380 16R 99
     99 380 2R 326 380 8R 326 380 2R 99
     99 380 4R 326 380 1R 370 380 1R 326 380 4R 99
     99 380 16R 99
     99 380 16R 99
     99 18R
c ---- u=8093: Y-FLIPPED copy of u=8016 (south-side placement) ----
90209  0  -211 212 -213 214 100 -105 lat=1 u=8093 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 320 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8094: Y-FLIPPED copy of u=8017 (south-side placement) ----
90210  0  -211 212 -213 214 100 -105 lat=1 u=8094 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 16R 99
     99 360 16R 99
     99 360 4R 320 360 1R 320 360 1R 320 360 4R 99
     99 360 2R 320 360 8R 320 360 2R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 320 360 1R 320 360 1R 321 360 1R 320 360 1R 320 360 1R 99
     99 360 16R 99
     99 360 16R 99
     99 360 1R 362 360 1R 320 360 1R 320 360 1R 320 360 1R 362 360 1R 99
     99 360 16R 99
     99 360 2R 362 360 8R 362 360 2R 99
     99 360 4R 362 360 1R 320 360 1R 362 360 4R 99
     99 360 16R 99
     99 360 16R 99
     99 18R
c ---- u=8095: Y-FLIPPED copy of u=8034 (south-side placement) ----
90211  0  -211 212 -213 214 100 -105 lat=1 u=8095 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 320 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8096: Y-FLIPPED copy of u=8035 (south-side placement) ----
90212  0  -211 212 -213 214 100 -105 lat=1 u=8096 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 362 370 1R 320 370 1R 320 370 1R 320 370 1R 362 370 1R 99
     99 370 16R 99
     99 370 2R 362 370 8R 362 370 2R 99
     99 370 4R 362 370 1R 320 370 1R 362 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8097: Y-FLIPPED copy of u=8052 (south-side placement) ----
90213  0  -211 212 -213 214 100 -105 lat=1 u=8097 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 320 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R
c ---- u=8098: Y-FLIPPED copy of u=8053 (south-side placement) ----
90214  0  -211 212 -213 214 100 -105 lat=1 u=8098 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 16R 99
     99 370 16R 99
     99 370 4R 320 370 1R 320 370 1R 320 370 4R 99
     99 370 2R 320 370 8R 320 370 2R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 320 370 1R 320 370 1R 321 370 1R 320 370 1R 320 370 1R 99
     99 370 16R 99
     99 370 16R 99
     99 370 1R 326 370 1R 320 370 1R 320 370 1R 320 370 1R 326 370 1R 99
     99 370 16R 99
     99 370 2R 326 370 8R 326 370 2R 99
     99 370 4R 326 370 1R 320 370 1R 326 370 4R 99
     99 370 16R 99
     99 370 16R 99
     99 18R

c SURFACE CARDS
c =============================================================================
c Core axial bounds
100  pz 0.0 $ Bottom of core 
105  pz 460.0 $ Top of core
c Assembly half-pitch
111  px  10.75182
112  px -10.75182
113  py  10.75182
114  py -10.75182
c Lattice extent boundaries
121 px  204.28458
122 px -204.28458
123 py  204.28458
124 py -204.28458
c Baffle planes (y-direction)
125 py -10.58912
126 py  10.58912
131 py  -8.36662
132 py   8.36662
c Baffle planes (x-direction)
141  px  -10.58912
142  px  -8.36662
143  px  10.58912
144  px   8.36662
c Core barrel
305  cz 187.960
306  cz 193.675
c Neutron shield panel
307  cz 194.840
308  cz 201.630
c RPV liner and RPV
309  cz 219.150
310  cz 219.710
3100 cz 230.500    $ RPV midpoint for importance splitting
311  cz 241.300
312  cz 250.000
313  cz 350.000    $ bioshield outer wall (~100 cm concrete)
314  cz 355.000    $ world boundary
c Neutron shield panel angular planes
401  p  -0.484810  0.874620  0.0  0.0
402  p  -0.874620  0.484810  0.0  0.0
403  p  -0.874620 -0.484810  0.0  0.0
404  p  -0.484810 -0.874620  0.0  0.0
c Pin/tube radial surfaces
501  cz 0.39218   $ fuel pellet OR
502  cz 0.40005   $ clad IR (He gap)
503  cz 0.45720   $ clad OR
504  cz 0.56134   $ guide tube IR
505  cz 0.60198   $ guide tube OR
506  cz 0.38608   $ instr tube thimble IR (air)
507  cz 0.48387   $ instr tube thimble OR
c Guide tube dashpot surfaces (thicker-wall tube below dashpot plane)
570  cz  0.50419  $ GT dashpot IR
571  cz  0.54610  $ GT dashpot OR
c Grid egg-crate radial box surfaces
508  px  0.61015   $ Inconel inner x+
518  px -0.61015   $ Inconel inner x-
528  py  0.61015   $ Inconel inner y+
538  py -0.61015   $ Inconel inner y-
510  px  0.61049   $ Zircaloy inner x+
520  px -0.61049   $ Zircaloy inner x-
530  py  0.61049   $ Zircaloy inner y+
540  py -0.61049   $ Zircaloy inner y-
c BPRA rod (inside guide tube) surfaces
551  cz  0.21400   $ BPRA inner void OR
552  cz  0.23051   $ BPRA inner SS304 clad OR
553  cz  0.24130   $ BPRA BSG poison IR (He gap)
554  cz  0.42672   $ BPRA BSG poison OR
555  cz  0.43688   $ BPRA outer He gap / SS304 IR
556  cz  0.48387   $ BPRA outer SS304 clad OR
c Grid sleeve surfaces 
241  px  0.59058  $ Grid sleeve x+ OR
242  px -0.59058  $ Grid sleeve x-
243  py  0.59058  $ Grid sleeve y+
244  py -0.59058  $ Grid sleeve y-
c Pin-lattice cell boundary 
211  px  0.62992
212  px -0.62992
213  py  0.62992
214  py -0.62992
c ============================================================
c Grid spacer axial planes 
c ============================================================
c Lower structural axial planes
590  pz  20.0000  $ Bottom of support plate
591  pz  25.0800  $ Top of support plate / Bottom of lower nozzle / GT rod bottom
592  pz  35.7276  $ Top of lower nozzle / Bottom of fuel rod (lower end plug)
600 pz 36.7480 $ Bottom of Active fuel 
601  pz   37.1621   $ Bottom Inconel grid - bottom
602  pz  40.5200   $ Bottom Inconel grid - top   
603  pz  98.0250   $ Grid 2 (Zirc) - bottom
604  pz  103.740   $ Grid 2 (Zirc) - top         
605  pz 150.222   $ Grid 3 (Zirc) - bottom
606  pz 155.937   $ Grid 3 (Zirc) - top
607  pz 202.419   $ Grid 4 (Zirc) - bottom
608  pz 208.134   $ Grid 4 (Zirc) - top
609  pz 254.616   $ Grid 5 (Zirc) - bottom
610  pz 260.331   $ Grid 5 (Zirc) - top
611  pz 306.813   $ Grid 6 (Zirc) - bottom
612  pz 312.528   $ Grid 6 (Zirc) - top
613  pz 359.010   $ Grid 7 (Zirc) - bottom
614  pz 364.725   $ Grid 7 (Zirc) - top
615 pz 402.508 $ top of active fuel
616  pz 411.806   $ Top Inconel grid - bottom
617  pz 415.164   $ Top Inconel grid - top  
618 pz 417.164 $ top of fuel rod plenum
619 pz 419.704 $ top of fuel rod 
620 pz 423.049 $ bottom of upper nozzle
621 pz 431.876 $ top of upper nozzle
c --- RCCA radial surfaces ---
561  cz  0.38227   $ RCCA AIC absorber OR
562  cz  0.37338   $ RCCA B4C absorber OR
563  cz  0.37845   $ RCCA spacer OR
564  cz  0.06459   $ RCCA plenum spring OR
c --- RCCA axial surfaces (0 steps withdrawn = fully inserted) ---
701  pz  39.9580    $ RCCA rod bottom
702  pz  41.8280    $ RCCA lower fitting top / AIC bottom
703  pz  143.4280   $ RCCA AIC top / B4C bottom
c   Note: B4C top = 402.508 = surface 615 (fuel active top)
704  pz  403.7780   $ RCCA spacer top / plenum bottom
705  pz  415.5580   $ RCCA plenum top / SS304 rod bottom
706  pz  401.2380   $ BPRA active top / plenum bottom (bpra_Active_top per OpenMC constants)
707  pz  421.532    $ BPRA plenum top (bpra_Plenum_top per OpenMC constants)
c Source Range Detectors (WL-6376A: 2" dia, 6" sensitive length)
901  c/z   0.0   245.65   3.825   $ North SRD cylinder (d=76.5 mm)
902  c/z   0.0  -245.65   3.825   $ South SRD cylinder (d=76.5 mm)
903  pz   173.908   $ SRD bottom (centered on fuel midpoint z=219.628)
904  pz   265.348   $ SRD top

c =============================================================================
c DATA CARDS
c =============================================================================
c Material 1: 3.1% UO2 (10.30 g/cc)
m1   92235.80c  0.01025
     92238.80c  0.31614
      8016.80c  0.67361
c Material 2: 2.4% UO2 (10.30 g/cc)
m2   92235.80c  0.00793
     92238.80c  0.31846
      8016.80c  0.67361
c Material 3: 1.6% UO2 (10.31 g/cc)
m3   92235.80c  0.00529
     92238.80c  0.32111
      8016.80c  0.67361
c Material 4: Borated water (975 ppm, 0.740 g/cc)
m4    1001.80c  0.66622
      8016.80c  0.33311
      5010.80c  0.00014
      5011.80c  0.00053
c Material 5: SS304 (8.03 g/cc)
m5   26054.80c  0.03937
     26056.80c  0.61812
     26057.80c  0.01431
     26058.80c  0.00189
     24050.80c  0.00810
     24052.80c  0.15606
     24053.80c  0.01775
     24054.80c  0.00444
     28058.80c  0.07564
     28060.80c  0.02917
     28061.80c  0.00122
     28062.80c  0.00399
     28064.80c  0.00100
     25055.80c  0.02218
     14028.80c  0.00621
     14029.80c  0.00033
     14030.80c  0.00022
c Material 6: Carbon steel (7.80 g/cc)
m6   26054.80c  0.05760
     26056.80c  0.90437
     26057.80c  0.02089
     26058.80c  0.00274
      6000.80c  0.00274
     25055.80c  0.00761
     14028.80c  0.00375
     14029.80c  0.00020
     14030.80c  0.00010
c Material 7: Zircaloy-4 (6.55 g/cc)
m7   8016.80c  -0.00124999
     24050.80c -0.00004173
     24052.80c -0.00083700
     24053.80c -0.00009673
     24054.80c -0.00002453
     26054.80c -0.00011855
     26056.80c -0.00192994
     26057.80c -0.00004537
     26058.80c -0.00000614
     40090.80c -0.49751365
     40091.80c -0.10970120
     40092.80c -0.16902317
     40094.80c -0.17553137
     40096.80c -0.02888061
     50112.80c -0.00013259
     50114.80c -0.00009183
     50115.80c -0.00004772
     50116.80c -0.00205848
     50117.80c -0.00109666
     50118.80c -0.00348802
     50119.80c -0.00124757
     50120.80c -0.00477151
     50122.80c -0.00068939
     50124.80c -0.00087624
c Material 8: Helium (0.0016 g/cc)
m8   2004.80c   1.000000
c Material 9: Air (0.000616 g/cc)
m9   8016.80c  0.209000
     7014.80c  0.780900
     18040.80c 0.009330
     6000.80c  0.000270
c Material 10: Inconel 718 (8.19 g/cc)
m10  28058.80c  0.29820   $ Ni-58
     28060.80c  0.11498   $ Ni-60
     28061.80c  0.00500   $ Ni-61
     28062.80c  0.01590   $ Ni-62
     28064.80c  0.00406   $ Ni-64
     24050.80c  0.00759   $ Cr-50
     24052.80c  0.14643   $ Cr-52
     24053.80c  0.01660   $ Cr-53
     24054.80c  0.00413   $ Cr-54
     26054.80c  0.01197   $ Fe-54
     26056.80c  0.18791   $ Fe-56
     26057.80c  0.00434   $ Fe-57
     26058.80c  0.00058   $ Fe-58
     41093.80c  0.02692   $ Nb-93
     42092.80c  0.00389   $ Mo-92
     42094.80c  0.00244   $ Mo-94
     42095.80c  0.00421   $ Mo-90
     42096.80c  0.00442   $ Mo-96
     42097.80c  0.00254   $ Mo-97
     42098.80c  0.00644   $ Mo-98
     42100.80c  0.00258   $ Mo-100
     13027.80c  0.01678   $ Al-27
     22046.80c  0.00130   $ Ti-46
     22047.80c  0.00117   $ Ti-47
     22048.80c  0.01161   $ Ti-48
     22049.80c  0.00085   $ Ti-49
     22050.80c  0.00082   $ Ti-50
     27059.80c  0.00900   $ Co-59
     29063.80c  0.00207   $ Cu-63
     29065.80c  0.00092   $ Cu-65
     14028.80c  0.00244   $ Si-28
     14029.80c  0.00012   $ Si-29
     14030.80c  0.00008   $ Si-30
     25055.80c  0.00186   $ Mn-55
c Material 11: Borosilicate Glass
m11  8016.80c   6.51090e-01  $ O
     14028.80c   2.22899e-01  $ Si-28
     14029.80c   1.13215e-02  $ Si-29
     14030.80c   7.47260e-03  $ Si-30
     13027.80c   2.42400e-02  $ Al-27
     5010.80c   1.34800e-02  $ B-10
     5011.80c   5.47400e-02  $ B-11
c Material 12: Ag-In-Cd (10.16 g/cc)
m12  47107.80c  4.19350e-01  $ Ag-107 (51.839%)
     47109.80c  3.89727e-01  $ Ag-109 (48.161%)
     49113.80c  6.17890e-03  $ In-113 (4.29%)
     49115.80c  1.36291e-01  $ In-115 (95.71%)
     48106.80c  6.06250e-04  $ Cd-106 (1.25%)
     48108.80c  4.31250e-04  $ Cd-108 (0.89%)
     48110.80c  6.05350e-03  $ Cd-110 (12.49%)
     48111.80c  6.19750e-03  $ Cd-111 (12.80%)
     48112.80c  1.16825e-02  $ Cd-112 (24.13%)
     48113.80c  5.91550e-03  $ Cd-113 (12.22%)
     48114.80c  1.39128e-02  $ Cd-114 (28.73%)
     48116.80c  3.62650e-03  $ Cd-116 (7.49%)
c Material 13: B4C (1.76 g/cc)
m13  5010.80c   1.59180e-01  $ B-10 (19.9% of B)
     5011.80c   6.40720e-01  $ B-11 (80.1% of B)
     6000.80c   2.00100e-01  $ C
c Material 14: (BF3 detector gas no longer used - detectors modeled as void)
c m14  5010.80c  0.04975
c      5011.80c  0.20025
c      9019.80c  0.75000
c Material 20: U-235 for SRD fission response function (tally only, not in any cell)
m20  92235.80c  1.0
c Material 21: Ordinary (Portland) concrete, rho=2.30 g/cm3
c   PNNL-15870 Rev.2 composition (isotopic ZAIDs)
m21  1001.80c  -0.010000   $ H
     6000.80c  -0.001000   $ C
     8016.80c  -0.529107   $ O
     11023.80c -0.016000   $ Na
     12024.80c -0.001578   $ Mg-24
     12025.80c -0.000200   $ Mg-25
     12026.80c -0.000222   $ Mg-26
     13027.80c -0.033872   $ Al
     14028.80c -0.310740   $ Si-28
     14029.80c -0.015819   $ Si-29
     14030.80c -0.010462   $ Si-30
     19039.80c -0.012119   $ K-39
     19041.80c -0.000881   $ K-41
     20040.80c -0.042574   $ Ca-40
     20042.80c -0.000290   $ Ca-42
     20043.80c -0.000061   $ Ca-43
     20044.80c -0.000918   $ Ca-44
     20048.80c -0.000082   $ Ca-48
     26054.80c -0.000817   $ Fe-54
     26056.80c -0.012882   $ Fe-56
     26057.80c -0.000298   $ Fe-57
     26058.80c -0.000040   $ Fe-58
c =============================================================================
c RUN CONTROL - Subcritical fixed-source for SRD response
c =============================================================================
mode n
TOTNU
c
c --- Source definition: Cf-252 spontaneous fission spectrum ---
sdef erg=d1 pos=d2
sp1  -3  1.025  2.926   $ Watt fission spectrum (Cf-252)
si2  L   -21.504  -132.804  219.628    $ Cf-252 in GT pin(11,8) of SSA at J14
sp2      1.0
c  (removed - point source) si3      175.0  265.0   $ axial extent over active fuel region near SRDs
c  (removed - point source) sp3      0  1           $ uniform axial sampling
c  (removed - point source) si4      0.0  0.5       $ small radial spread within source pin
c  (removed - point source) sp4     -21  1          $ r*dr uniform disk sampling
c
c --- SRD Tallies ---
c   F4 = track-length flux estimate in detector void cells
c   Multiply thermal bin result by 0.7 to get counts/sec/nv (WL-6376A)
c
c   Tally 4: Scalar flux (n/cm2) with thermal/fast energy bins
F4:n  9902
E4    6.25e-7  20.0    $ bin 1: thermal (< 0.625 eV), bin 2: fast
c
c   Tally 14: U-235 fission reaction rate (alternative response)
F14:n  9902
FM14   1.0  20  -6     $ multiply flux by U-235 microscopic sigma_f
E14    6.25e-7  20.0   $ thermal / fast split
c
c   Tally 24: Fine energy spectrum in detectors (diagnostic)
F24:n  9902
E24    1.0e-11 1.0e-9  1.0e-8  2.53e-8  5.0e-8  1.0e-7
       5.0e-7  6.25e-7  1.0e-6  1.0e-5  1.0e-4  1.0e-3
       1.0e-2  1.0e-1  1.0  5.0  10.0  20.0
c
c --- Weight window generation for variance reduction ---
c   Target tally 4 (flux in SRDs), optimize toward detectors
WWG  4  0  0.5  0
Mesh GEOM=XYZ  ORIGIN= -360 -360 0 &
   IMESH= -50  0  50  360 &
   IINTS=   2  3   2    2 &
   JMESH= -355 -260 -230 -190 -150 0  360 &
   JINTS=    1    5    5    5   3  2    1 &
   KMESH= 130  175  220  265  330  460 &
   KINTS=   1    3    3    3    3    1 &
   REF= 0.0  -245.65  219.628
c
c --- Thermal scattering treatment ---
mt4  lwtr.20t
mt21 lwtr.20t    $ thermal scattering for H in concrete
c
c --- Run control ---
NPS  1e8                
CTME 20          
c
c --- Output ---
c print
print 120
dbcn 17j 1