BEAVRS PWR Core - H3 and H13 Assemblies with BF3 Detectors
c Units: cm
c =============================================================================
c CELL CARDS
c =============================================================================
c ============================================================
c --- NORMAL (no grid) fuel pin universes ---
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
c --- Guide tube universes ---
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
c --- Plenum pin, no grid (u=350) ---
3501  8  -0.0016  -502           u=350 imp:n=1  $ He fills 
3502  7  -6.55    502 -503       u=350 imp:n=1  $ Zircaloy clad 
3503  4  -0.740   503            u=350 imp:n=1  $ moderator 
c --- Plenum pin in Inconel grid (u=351) ---
c   Mirrors the 3.1/2.4/1.6% Inconel pin structure (u=331/334/336) but
c   with He replacing the fuel pellet inside cz 502.
3511  8  -0.0016  -502                    u=351 imp:n=1  $ He
3512  7  -6.55    502 -503                u=351 imp:n=1  $ Zirc clad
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
c --- SS304 nozzle/support plate pin (u=380) ---
3801  5  -8.03   -503            u=380 imp:n=1  $ SS304 pin 
3802  4  -0.740   503            u=380 imp:n=1  $ surrounding moderator
c ============================================================
c --- Grid sleeve ---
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
c --- u=325: BPRA pin, NO grid spacer ---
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
c  NEW RCCA PIN CELL UNIVERSES
c =============================================================================
c --- RCCA AIC absorber, no grid (u=500) ---
6000  12  -10.16   -561           u=500 imp:n=1  $ AIC absorber
6001   8  -0.0016  561 -506      u=500 imp:n=1  $ He gap
6002   5  -8.03    506 -507             u=500 imp:n=1  $ SS304 clad
6003   4  -0.740   507 -504             u=500 imp:n=1  $ Water to GT IR
6004   7  -6.55    504 -505             u=500 imp:n=1  $ Zirc-4 GT wall
6005   4  -0.740   505                u=500 imp:n=1  $ Water outside GT
c --- RCCA AIC absorber, Inconel grid (u=501) ---
6006  12  -10.16   -561           u=501 imp:n=1  $ AIC absorber
6007   8  -0.0016  561 -506      u=501 imp:n=1  $ He gap
6008   5  -8.03    506 -507             u=501 imp:n=1  $ SS304 clad
6009   4  -0.740   507 -504             u=501 imp:n=1  $ Water to GT IR
6010   7  -6.55    504 -505             u=501 imp:n=1  $ Zirc-4 GT wall
6011   4  -0.740   505 -508 518 -528 538  u=501 imp:n=1  $ water inside Inconel box
6012  10  -8.19    528 -213 212 -211      u=501 imp:n=1  $ Inconel N strip
6013  10  -8.19    214 -538 212 -211      u=501 imp:n=1  $ Inconel S strip
6014  10  -8.19    508 -211 538 -528      u=501 imp:n=1  $ Inconel E strip
6015  10  -8.19    212 -518 538 -528      u=501 imp:n=1  $ Inconel W strip
6016   4  -0.740   505 211:-212:213:-214  u=501 imp:n=1  $ water outside pin cell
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
c --- RCCA B4C absorber, Inconel grid (u=511) ---
6034  13  -1.76   -562           u=511 imp:n=1  $ B4C absorber
6035   8  -0.0016  562 -506      u=511 imp:n=1  $ He gap
6036   5  -8.03    506 -507             u=511 imp:n=1  $ SS304 clad
6037   4  -0.740   507 -504             u=511 imp:n=1  $ Water to GT IR
6038   7  -6.55    504 -505             u=511 imp:n=1  $ Zirc-4 GT wall
6039   4  -0.740   505 -508 518 -528 538  u=511 imp:n=1  $ water inside Inconel box
6040  10  -8.19    528 -213 212 -211      u=511 imp:n=1  $ Inconel N strip
6041  10  -8.19    214 -538 212 -211      u=511 imp:n=1  $ Inconel S strip
6042  10  -8.19    508 -211 538 -528      u=511 imp:n=1  $ Inconel E strip
6043  10  -8.19    212 -518 538 -528      u=511 imp:n=1  $ Inconel W strip
6044   4  -0.740   505 211:-212:213:-214  u=511 imp:n=1  $ water outside pin cell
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
c --- RCCA SS304 spacer, Inconel grid (u=521) ---
6062  5  -8.03   -563           u=521 imp:n=1  $ SS304 spacer
6063   8  -0.0016  563 -506      u=521 imp:n=1  $ He gap
6064   5  -8.03    506 -507             u=521 imp:n=1  $ SS304 clad
6065   4  -0.740   507 -504             u=521 imp:n=1  $ Water to GT IR
6066   7  -6.55    504 -505             u=521 imp:n=1  $ Zirc-4 GT wall
6067   4  -0.740   505 -508 518 -528 538  u=521 imp:n=1  $ water inside Inconel box
6068  10  -8.19    528 -213 212 -211      u=521 imp:n=1  $ Inconel N strip
6069  10  -8.19    214 -538 212 -211      u=521 imp:n=1  $ Inconel S strip
6070  10  -8.19    508 -211 538 -528      u=521 imp:n=1  $ Inconel E strip
6071  10  -8.19    212 -518 538 -528      u=521 imp:n=1  $ Inconel W strip
6072   4  -0.740   505 211:-212:213:-214  u=521 imp:n=1  $ water outside pin cell
c --- RCCA SS304 spacer, Zircaloy grid (u=522) ---
6073  5  -8.03   -563           u=522 imp:n=1  $ SS304 spacer
6074   8  -0.0016  563 -506      u=522 imp:n=1  $ He gap
6075   5  -8.03    506 -507             u=522 imp:n=1  $ SS304 clad
6076   4  -0.740   507 -504             u=522 imp:n=1  $ Water to GT IR
6077   7  -6.55    504 -505             u=522 imp:n=1  $ Zirc-4 GT wall
6078   4  -0.740   505 -510 520 -530 540  u=522 imp:n=1  $ water inside Zirc box
6079   7  -6.55    530 -213 212 -211      u=522 imp:n=1  $ Zircaloy N strip
6080   7  -6.55    214 -540 212 -211      u=522 imp:n=1  $ Zircaloy S strip
6081   7  -6.55    510 -211 540 -530      u=522 imp:n=1  $ Zircaloy E strip
6082   7  -6.55    212 -520 540 -530      u=522 imp:n=1  $ Zircaloy W strip
6083   4  -0.740   505 211:-212:213:-214  u=522 imp:n=1  $ water outside pin cell
c --- RCCA Inconel 718 spring, no grid (u=530) ---
6084  10  -8.19   -564           u=530 imp:n=1  $ Inconel 718 spring
6085   8  -0.0016  564 -506      u=530 imp:n=1  $ He gap
6086   5  -8.03    506 -507             u=530 imp:n=1  $ SS304 clad
6087   4  -0.740   507 -504             u=530 imp:n=1  $ Water to GT IR
6088   7  -6.55    504 -505             u=530 imp:n=1  $ Zirc-4 GT wall
6089   4  -0.740   505                u=530 imp:n=1  $ Water outside GT
c --- RCCA Inconel 718 spring, Inconel grid (u=531) ---
6090  10  -8.19   -564           u=531 imp:n=1  $ Inconel 718 spring
6091   8  -0.0016  564 -506      u=531 imp:n=1  $ He gap
6092   5  -8.03    506 -507             u=531 imp:n=1  $ SS304 clad
6093   4  -0.740   507 -504             u=531 imp:n=1  $ Water to GT IR
6094   7  -6.55    504 -505             u=531 imp:n=1  $ Zirc-4 GT wall
6095   4  -0.740   505 -508 518 -528 538  u=531 imp:n=1  $ water inside Inconel box
6096  10  -8.19    528 -213 212 -211      u=531 imp:n=1  $ Inconel N strip
6097  10  -8.19    214 -538 212 -211      u=531 imp:n=1  $ Inconel S strip
6098  10  -8.19    508 -211 538 -528      u=531 imp:n=1  $ Inconel E strip
6099  10  -8.19    212 -518 538 -528      u=531 imp:n=1  $ Inconel W strip
6100   4  -0.740   505 211:-212:213:-214  u=531 imp:n=1  $ water outside pin cell
c --- RCCA Inconel 718 spring, Zircaloy grid (u=532) ---
6101  10  -8.19   -564           u=532 imp:n=1  $ Inconel 718 spring
6102   8  -0.0016  564 -506      u=532 imp:n=1  $ He gap
6103   5  -8.03    506 -507             u=532 imp:n=1  $ SS304 clad
6104   4  -0.740   507 -504             u=532 imp:n=1  $ Water to GT IR
6105   7  -6.55    504 -505             u=532 imp:n=1  $ Zirc-4 GT wall
6106   4  -0.740   505 -510 520 -530 540  u=532 imp:n=1  $ water inside Zirc box
6107   7  -6.55    530 -213 212 -211      u=532 imp:n=1  $ Zircaloy N strip
6108   7  -6.55    214 -540 212 -211      u=532 imp:n=1  $ Zircaloy S strip
6109   7  -6.55    510 -211 540 -530      u=532 imp:n=1  $ Zircaloy E strip
6110   7  -6.55    212 -520 540 -530      u=532 imp:n=1  $ Zircaloy W strip
6111   4  -0.740   505 211:-212:213:-214  u=532 imp:n=1  $ water outside pin cell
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
c --- RCCA SS304 lower fitting, Zircaloy grid (u=542) ---
6125  5  -8.03   -507           u=542 imp:n=1  $ SS304 lower fitting
6126   4  -0.740    507 -504           u=542 imp:n=1  $ Water to GT IR
6127   7  -6.55     504 -505           u=542 imp:n=1  $ Zirc-4 GT wall
6128   4  -0.740    505 -510 520 -530 540  u=542 imp:n=1  $ water inside Zirc box
6129   7  -6.55     530 -213 212 -211      u=542 imp:n=1  $ Zircaloy N strip
6130   7  -6.55     214 -540 212 -211      u=542 imp:n=1  $ Zircaloy S strip
6131   7  -6.55     510 -211 540 -530      u=542 imp:n=1  $ Zircaloy E strip
6132   7  -6.55     212 -520 540 -530      u=542 imp:n=1  $ Zircaloy W strip
6133   4  -0.740    505 211:-212:213:-214  u=542 imp:n=1  $ water outside pin cell
c --- RCCA SS304 upper rod, no grid (u=550) ---
6134  5  -8.03   -507           u=550 imp:n=1  $ SS304 upper rod
6135   4  -0.740    507 -504           u=550 imp:n=1  $ Water to GT IR
6136   7  -6.55     504 -505           u=550 imp:n=1  $ Zirc-4 GT wall
6137   4  -0.740    505              u=550 imp:n=1  $ Water outside GT
c --- RCCA SS304 upper rod, Inconel grid (u=551) ---
6138  5  -8.03   -507           u=551 imp:n=1  $ SS304 upper rod
6139   4  -0.740    507 -504           u=551 imp:n=1  $ Water to GT IR
6140   7  -6.55     504 -505           u=551 imp:n=1  $ Zirc-4 GT wall
6141   4  -0.740    505 -508 518 -528 538  u=551 imp:n=1  $ water inside Inconel box
6142  10  -8.19     528 -213 212 -211      u=551 imp:n=1  $ Inconel N strip
6143  10  -8.19     214 -538 212 -211      u=551 imp:n=1  $ Inconel S strip
6144  10  -8.19     508 -211 538 -528      u=551 imp:n=1  $ Inconel E strip
6145  10  -8.19     212 -518 538 -528      u=551 imp:n=1  $ Inconel W strip
6146   4  -0.740    505 211:-212:213:-214  u=551 imp:n=1  $ water outside pin cell
c --- RCCA SS304 upper rod, Zircaloy grid (u=552) ---
6147  5  -8.03   -507           u=552 imp:n=1  $ SS304 upper rod
6148   4  -0.740    507 -504           u=552 imp:n=1  $ Water to GT IR
6149   7  -6.55     504 -505           u=552 imp:n=1  $ Zirc-4 GT wall
6150   4  -0.740    505 -510 520 -530 540  u=552 imp:n=1  $ water inside Zirc box
6151   7  -6.55     530 -213 212 -211      u=552 imp:n=1  $ Zircaloy N strip
6152   7  -6.55     214 -540 212 -211      u=552 imp:n=1  $ Zircaloy S strip
6153   7  -6.55     510 -211 540 -530      u=552 imp:n=1  $ Zircaloy E strip
6154   7  -6.55     212 -520 540 -530      u=552 imp:n=1  $ Zircaloy W strip
6155   4  -0.740    505 211:-212:213:-214  u=552 imp:n=1  $ water outside pin cell
c =============================================================================
c  RCCA ASSEMBLY LATTICE UNIVERSES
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
c ---- u=602: 1.6% RCCA-aic noIT inconel ----
6158  0  -211 212 -213 214 100 -105 lat=1 u=602 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 501 336 1R 501 336 1R 501 336 4R 94
     95 336 2R 501 336 8R 501 336 2R 94
     95 336 16R 94
     95 336 1R 501 336 1R 501 336 1R 501 336 1R 501 336 1R 501 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 501 336 1R 501 336 1R 328 336 1R 501 336 1R 501 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 501 336 1R 501 336 1R 501 336 1R 501 336 1R 501 336 1R 94
     95 336 16R 94
     95 336 2R 501 336 8R 501 336 2R 94
     95 336 4R 501 336 1R 501 336 1R 501 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ---- u=603: 1.6% RCCA-aic w/IT inconel ----
6159  0  -211 212 -213 214 100 -105 lat=1 u=603 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 501 336 1R 501 336 1R 501 336 4R 94
     95 336 2R 501 336 8R 501 336 2R 94
     95 336 16R 94
     95 336 1R 501 336 1R 501 336 1R 501 336 1R 501 336 1R 501 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 501 336 1R 501 336 1R 322 336 1R 501 336 1R 501 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 501 336 1R 501 336 1R 501 336 1R 501 336 1R 501 336 1R 94
     95 336 16R 94
     95 336 2R 501 336 8R 501 336 2R 94
     95 336 4R 501 336 1R 501 336 1R 501 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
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
c ---- u=608: 1.6% RCCA-b4c noIT inconel ----
6164  0  -211 212 -213 214 100 -105 lat=1 u=608 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 511 336 1R 511 336 1R 511 336 4R 94
     95 336 2R 511 336 8R 511 336 2R 94
     95 336 16R 94
     95 336 1R 511 336 1R 511 336 1R 511 336 1R 511 336 1R 511 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 511 336 1R 511 336 1R 328 336 1R 511 336 1R 511 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 511 336 1R 511 336 1R 511 336 1R 511 336 1R 511 336 1R 94
     95 336 16R 94
     95 336 2R 511 336 8R 511 336 2R 94
     95 336 4R 511 336 1R 511 336 1R 511 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ---- u=609: 1.6% RCCA-b4c w/IT inconel ----
6165  0  -211 212 -213 214 100 -105 lat=1 u=609 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 511 336 1R 511 336 1R 511 336 4R 94
     95 336 2R 511 336 8R 511 336 2R 94
     95 336 16R 94
     95 336 1R 511 336 1R 511 336 1R 511 336 1R 511 336 1R 511 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 511 336 1R 511 336 1R 322 336 1R 511 336 1R 511 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 511 336 1R 511 336 1R 511 336 1R 511 336 1R 511 336 1R 94
     95 336 16R 94
     95 336 2R 511 336 8R 511 336 2R 94
     95 336 4R 511 336 1R 511 336 1R 511 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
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
c ---- u=612: 1.6% RCCA-spacer noIT none ----
6168  0  -211 212 -213 214 100 -105 lat=1 u=612 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 520 316 1R 520 316 1R 520 316 4R 99
     99 316 2R 520 316 8R 520 316 2R 99
     99 316 16R 99
     99 316 1R 520 316 1R 520 316 1R 520 316 1R 520 316 1R 520 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 520 316 1R 520 316 1R 320 316 1R 520 316 1R 520 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 520 316 1R 520 316 1R 520 316 1R 520 316 1R 520 316 1R 99
     99 316 16R 99
     99 316 2R 520 316 8R 520 316 2R 99
     99 316 4R 520 316 1R 520 316 1R 520 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=613: 1.6% RCCA-spacer w/IT none ----
6169  0  -211 212 -213 214 100 -105 lat=1 u=613 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 520 316 1R 520 316 1R 520 316 4R 99
     99 316 2R 520 316 8R 520 316 2R 99
     99 316 16R 99
     99 316 1R 520 316 1R 520 316 1R 520 316 1R 520 316 1R 520 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 520 316 1R 520 316 1R 321 316 1R 520 316 1R 520 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 520 316 1R 520 316 1R 520 316 1R 520 316 1R 520 316 1R 99
     99 316 16R 99
     99 316 2R 520 316 8R 520 316 2R 99
     99 316 4R 520 316 1R 520 316 1R 520 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=614: 1.6% RCCA-spacer noIT inconel ----
6170  0  -211 212 -213 214 100 -105 lat=1 u=614 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 521 336 1R 521 336 1R 521 336 4R 94
     95 336 2R 521 336 8R 521 336 2R 94
     95 336 16R 94
     95 336 1R 521 336 1R 521 336 1R 521 336 1R 521 336 1R 521 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 521 336 1R 521 336 1R 328 336 1R 521 336 1R 521 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 521 336 1R 521 336 1R 521 336 1R 521 336 1R 521 336 1R 94
     95 336 16R 94
     95 336 2R 521 336 8R 521 336 2R 94
     95 336 4R 521 336 1R 521 336 1R 521 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ---- u=615: 1.6% RCCA-spacer w/IT inconel ----
6171  0  -211 212 -213 214 100 -105 lat=1 u=615 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 521 336 1R 521 336 1R 521 336 4R 94
     95 336 2R 521 336 8R 521 336 2R 94
     95 336 16R 94
     95 336 1R 521 336 1R 521 336 1R 521 336 1R 521 336 1R 521 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 521 336 1R 521 336 1R 322 336 1R 521 336 1R 521 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 521 336 1R 521 336 1R 521 336 1R 521 336 1R 521 336 1R 94
     95 336 16R 94
     95 336 2R 521 336 8R 521 336 2R 94
     95 336 4R 521 336 1R 521 336 1R 521 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ---- u=616: 1.6% RCCA-spacer noIT zircaloy ----
6172  0  -211 212 -213 214 100 -105 lat=1 u=616 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 522 346 1R 522 346 1R 522 346 4R 94
     95 346 2R 522 346 8R 522 346 2R 94
     95 346 16R 94
     95 346 1R 522 346 1R 522 346 1R 522 346 1R 522 346 1R 522 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 522 346 1R 522 346 1R 329 346 1R 522 346 1R 522 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 522 346 1R 522 346 1R 522 346 1R 522 346 1R 522 346 1R 94
     95 346 16R 94
     95 346 2R 522 346 8R 522 346 2R 94
     95 346 4R 522 346 1R 522 346 1R 522 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c ---- u=617: 1.6% RCCA-spacer w/IT zircaloy ----
6173  0  -211 212 -213 214 100 -105 lat=1 u=617 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 522 346 1R 522 346 1R 522 346 4R 94
     95 346 2R 522 346 8R 522 346 2R 94
     95 346 16R 94
     95 346 1R 522 346 1R 522 346 1R 522 346 1R 522 346 1R 522 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 522 346 1R 522 346 1R 323 346 1R 522 346 1R 522 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 522 346 1R 522 346 1R 522 346 1R 522 346 1R 522 346 1R 94
     95 346 16R 94
     95 346 2R 522 346 8R 522 346 2R 94
     95 346 4R 522 346 1R 522 346 1R 522 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c ---- u=618: 1.6% RCCA-plenum noIT none ----
6174  0  -211 212 -213 214 100 -105 lat=1 u=618 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 530 316 1R 530 316 1R 530 316 4R 99
     99 316 2R 530 316 8R 530 316 2R 99
     99 316 16R 99
     99 316 1R 530 316 1R 530 316 1R 530 316 1R 530 316 1R 530 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 530 316 1R 530 316 1R 320 316 1R 530 316 1R 530 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 530 316 1R 530 316 1R 530 316 1R 530 316 1R 530 316 1R 99
     99 316 16R 99
     99 316 2R 530 316 8R 530 316 2R 99
     99 316 4R 530 316 1R 530 316 1R 530 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=619: 1.6% RCCA-plenum w/IT none ----
6175  0  -211 212 -213 214 100 -105 lat=1 u=619 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 530 316 1R 530 316 1R 530 316 4R 99
     99 316 2R 530 316 8R 530 316 2R 99
     99 316 16R 99
     99 316 1R 530 316 1R 530 316 1R 530 316 1R 530 316 1R 530 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 530 316 1R 530 316 1R 321 316 1R 530 316 1R 530 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 530 316 1R 530 316 1R 530 316 1R 530 316 1R 530 316 1R 99
     99 316 16R 99
     99 316 2R 530 316 8R 530 316 2R 99
     99 316 4R 530 316 1R 530 316 1R 530 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=620: 1.6% RCCA-plenum noIT inconel ----
6176  0  -211 212 -213 214 100 -105 lat=1 u=620 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 531 336 1R 531 336 1R 531 336 4R 94
     95 336 2R 531 336 8R 531 336 2R 94
     95 336 16R 94
     95 336 1R 531 336 1R 531 336 1R 531 336 1R 531 336 1R 531 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 531 336 1R 531 336 1R 328 336 1R 531 336 1R 531 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 531 336 1R 531 336 1R 531 336 1R 531 336 1R 531 336 1R 94
     95 336 16R 94
     95 336 2R 531 336 8R 531 336 2R 94
     95 336 4R 531 336 1R 531 336 1R 531 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ---- u=621: 1.6% RCCA-plenum w/IT inconel ----
6177  0  -211 212 -213 214 100 -105 lat=1 u=621 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 531 336 1R 531 336 1R 531 336 4R 94
     95 336 2R 531 336 8R 531 336 2R 94
     95 336 16R 94
     95 336 1R 531 336 1R 531 336 1R 531 336 1R 531 336 1R 531 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 531 336 1R 531 336 1R 322 336 1R 531 336 1R 531 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 531 336 1R 531 336 1R 531 336 1R 531 336 1R 531 336 1R 94
     95 336 16R 94
     95 336 2R 531 336 8R 531 336 2R 94
     95 336 4R 531 336 1R 531 336 1R 531 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ---- u=622: 1.6% RCCA-plenum noIT zircaloy ----
6178  0  -211 212 -213 214 100 -105 lat=1 u=622 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 532 346 1R 532 346 1R 532 346 4R 94
     95 346 2R 532 346 8R 532 346 2R 94
     95 346 16R 94
     95 346 1R 532 346 1R 532 346 1R 532 346 1R 532 346 1R 532 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 532 346 1R 532 346 1R 329 346 1R 532 346 1R 532 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 532 346 1R 532 346 1R 532 346 1R 532 346 1R 532 346 1R 94
     95 346 16R 94
     95 346 2R 532 346 8R 532 346 2R 94
     95 346 4R 532 346 1R 532 346 1R 532 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c ---- u=623: 1.6% RCCA-plenum w/IT zircaloy ----
6179  0  -211 212 -213 214 100 -105 lat=1 u=623 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 532 346 1R 532 346 1R 532 346 4R 94
     95 346 2R 532 346 8R 532 346 2R 94
     95 346 16R 94
     95 346 1R 532 346 1R 532 346 1R 532 346 1R 532 346 1R 532 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 532 346 1R 532 346 1R 323 346 1R 532 346 1R 532 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 532 346 1R 532 346 1R 532 346 1R 532 346 1R 532 346 1R 94
     95 346 16R 94
     95 346 2R 532 346 8R 532 346 2R 94
     95 346 4R 532 346 1R 532 346 1R 532 346 4R 94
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
c ---- u=628: 1.6% RCCA-fitting noIT zircaloy ----
6184  0  -211 212 -213 214 100 -105 lat=1 u=628 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 542 346 1R 542 346 1R 542 346 4R 94
     95 346 2R 542 346 8R 542 346 2R 94
     95 346 16R 94
     95 346 1R 542 346 1R 542 346 1R 542 346 1R 542 346 1R 542 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 542 346 1R 542 346 1R 329 346 1R 542 346 1R 542 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 542 346 1R 542 346 1R 542 346 1R 542 346 1R 542 346 1R 94
     95 346 16R 94
     95 346 2R 542 346 8R 542 346 2R 94
     95 346 4R 542 346 1R 542 346 1R 542 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c ---- u=629: 1.6% RCCA-fitting w/IT zircaloy ----
6185  0  -211 212 -213 214 100 -105 lat=1 u=629 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 542 346 1R 542 346 1R 542 346 4R 94
     95 346 2R 542 346 8R 542 346 2R 94
     95 346 16R 94
     95 346 1R 542 346 1R 542 346 1R 542 346 1R 542 346 1R 542 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 542 346 1R 542 346 1R 323 346 1R 542 346 1R 542 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 542 346 1R 542 346 1R 542 346 1R 542 346 1R 542 346 1R 94
     95 346 16R 94
     95 346 2R 542 346 8R 542 346 2R 94
     95 346 4R 542 346 1R 542 346 1R 542 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c ---- u=630: 1.6% RCCA-ssrod noIT none ----
6186  0  -211 212 -213 214 100 -105 lat=1 u=630 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 550 316 1R 550 316 1R 550 316 4R 99
     99 316 2R 550 316 8R 550 316 2R 99
     99 316 16R 99
     99 316 1R 550 316 1R 550 316 1R 550 316 1R 550 316 1R 550 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 550 316 1R 550 316 1R 320 316 1R 550 316 1R 550 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 550 316 1R 550 316 1R 550 316 1R 550 316 1R 550 316 1R 99
     99 316 16R 99
     99 316 2R 550 316 8R 550 316 2R 99
     99 316 4R 550 316 1R 550 316 1R 550 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=631: 1.6% RCCA-ssrod w/IT none ----
6187  0  -211 212 -213 214 100 -105 lat=1 u=631 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 16R 99
     99 316 16R 99
     99 316 4R 550 316 1R 550 316 1R 550 316 4R 99
     99 316 2R 550 316 8R 550 316 2R 99
     99 316 16R 99
     99 316 1R 550 316 1R 550 316 1R 550 316 1R 550 316 1R 550 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 550 316 1R 550 316 1R 321 316 1R 550 316 1R 550 316 1R 99
     99 316 16R 99
     99 316 16R 99
     99 316 1R 550 316 1R 550 316 1R 550 316 1R 550 316 1R 550 316 1R 99
     99 316 16R 99
     99 316 2R 550 316 8R 550 316 2R 99
     99 316 4R 550 316 1R 550 316 1R 550 316 4R 99
     99 316 16R 99
     99 316 16R 99
     99 18R
c ---- u=632: 1.6% RCCA-ssrod noIT inconel ----
6188  0  -211 212 -213 214 100 -105 lat=1 u=632 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 551 336 1R 551 336 1R 551 336 4R 94
     95 336 2R 551 336 8R 551 336 2R 94
     95 336 16R 94
     95 336 1R 551 336 1R 551 336 1R 551 336 1R 551 336 1R 551 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 551 336 1R 551 336 1R 328 336 1R 551 336 1R 551 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 551 336 1R 551 336 1R 551 336 1R 551 336 1R 551 336 1R 94
     95 336 16R 94
     95 336 2R 551 336 8R 551 336 2R 94
     95 336 4R 551 336 1R 551 336 1R 551 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ---- u=633: 1.6% RCCA-ssrod w/IT inconel ----
6189  0  -211 212 -213 214 100 -105 lat=1 u=633 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 16R 94
     95 336 16R 94
     95 336 4R 551 336 1R 551 336 1R 551 336 4R 94
     95 336 2R 551 336 8R 551 336 2R 94
     95 336 16R 94
     95 336 1R 551 336 1R 551 336 1R 551 336 1R 551 336 1R 551 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 551 336 1R 551 336 1R 322 336 1R 551 336 1R 551 336 1R 94
     95 336 16R 94
     95 336 16R 94
     95 336 1R 551 336 1R 551 336 1R 551 336 1R 551 336 1R 551 336 1R 94
     95 336 16R 94
     95 336 2R 551 336 8R 551 336 2R 94
     95 336 4R 551 336 1R 551 336 1R 551 336 4R 94
     95 336 16R 94
     95 336 16R 94
     100 96 16R 98
c ---- u=634: 1.6% RCCA-ssrod noIT zircaloy ----
6190  0  -211 212 -213 214 100 -105 lat=1 u=634 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 552 346 1R 552 346 1R 552 346 4R 94
     95 346 2R 552 346 8R 552 346 2R 94
     95 346 16R 94
     95 346 1R 552 346 1R 552 346 1R 552 346 1R 552 346 1R 552 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 552 346 1R 552 346 1R 329 346 1R 552 346 1R 552 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 552 346 1R 552 346 1R 552 346 1R 552 346 1R 552 346 1R 94
     95 346 16R 94
     95 346 2R 552 346 8R 552 346 2R 94
     95 346 4R 552 346 1R 552 346 1R 552 346 4R 94
     95 346 16R 94
     95 346 16R 94
     100 96 16R 98
c ---- u=635: 1.6% RCCA-ssrod w/IT zircaloy ----
6191  0  -211 212 -213 214 100 -105 lat=1 u=635 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 16R 94
     95 346 16R 94
     95 346 4R 552 346 1R 552 346 1R 552 346 4R 94
     95 346 2R 552 346 8R 552 346 2R 94
     95 346 16R 94
     95 346 1R 552 346 1R 552 346 1R 552 346 1R 552 346 1R 552 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 552 346 1R 552 346 1R 323 346 1R 552 346 1R 552 346 1R 94
     95 346 16R 94
     95 346 16R 94
     95 346 1R 552 346 1R 552 346 1R 552 346 1R 552 346 1R 552 346 1R 94
     95 346 16R 94
     95 346 2R 552 346 8R 552 346 2R 94
     95 346 4R 552 346 1R 552 346 1R 552 346 4R 94
     95 346 16R 94
     95 346 16R 94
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
c ---- u=638: 2.4% RCCA-aic noIT inconel ----
6194  0  -211 212 -213 214 100 -105 lat=1 u=638 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 501 334 1R 501 334 1R 501 334 4R 94
     95 334 2R 501 334 8R 501 334 2R 94
     95 334 16R 94
     95 334 1R 501 334 1R 501 334 1R 501 334 1R 501 334 1R 501 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 501 334 1R 501 334 1R 328 334 1R 501 334 1R 501 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 501 334 1R 501 334 1R 501 334 1R 501 334 1R 501 334 1R 94
     95 334 16R 94
     95 334 2R 501 334 8R 501 334 2R 94
     95 334 4R 501 334 1R 501 334 1R 501 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=639: 2.4% RCCA-aic w/IT inconel ----
6195  0  -211 212 -213 214 100 -105 lat=1 u=639 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 501 334 1R 501 334 1R 501 334 4R 94
     95 334 2R 501 334 8R 501 334 2R 94
     95 334 16R 94
     95 334 1R 501 334 1R 501 334 1R 501 334 1R 501 334 1R 501 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 501 334 1R 501 334 1R 322 334 1R 501 334 1R 501 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 501 334 1R 501 334 1R 501 334 1R 501 334 1R 501 334 1R 94
     95 334 16R 94
     95 334 2R 501 334 8R 501 334 2R 94
     95 334 4R 501 334 1R 501 334 1R 501 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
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
c ---- u=644: 2.4% RCCA-b4c noIT inconel ----
6200  0  -211 212 -213 214 100 -105 lat=1 u=644 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 511 334 1R 511 334 1R 511 334 4R 94
     95 334 2R 511 334 8R 511 334 2R 94
     95 334 16R 94
     95 334 1R 511 334 1R 511 334 1R 511 334 1R 511 334 1R 511 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 511 334 1R 511 334 1R 328 334 1R 511 334 1R 511 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 511 334 1R 511 334 1R 511 334 1R 511 334 1R 511 334 1R 94
     95 334 16R 94
     95 334 2R 511 334 8R 511 334 2R 94
     95 334 4R 511 334 1R 511 334 1R 511 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=645: 2.4% RCCA-b4c w/IT inconel ----
6201  0  -211 212 -213 214 100 -105 lat=1 u=645 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 511 334 1R 511 334 1R 511 334 4R 94
     95 334 2R 511 334 8R 511 334 2R 94
     95 334 16R 94
     95 334 1R 511 334 1R 511 334 1R 511 334 1R 511 334 1R 511 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 511 334 1R 511 334 1R 322 334 1R 511 334 1R 511 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 511 334 1R 511 334 1R 511 334 1R 511 334 1R 511 334 1R 94
     95 334 16R 94
     95 334 2R 511 334 8R 511 334 2R 94
     95 334 4R 511 334 1R 511 334 1R 511 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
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
c ---- u=648: 2.4% RCCA-spacer noIT none ----
6204  0  -211 212 -213 214 100 -105 lat=1 u=648 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 520 324 1R 520 324 1R 520 324 4R 99
     99 324 2R 520 324 8R 520 324 2R 99
     99 324 16R 99
     99 324 1R 520 324 1R 520 324 1R 520 324 1R 520 324 1R 520 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 520 324 1R 520 324 1R 320 324 1R 520 324 1R 520 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 520 324 1R 520 324 1R 520 324 1R 520 324 1R 520 324 1R 99
     99 324 16R 99
     99 324 2R 520 324 8R 520 324 2R 99
     99 324 4R 520 324 1R 520 324 1R 520 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=649: 2.4% RCCA-spacer w/IT none ----
6205  0  -211 212 -213 214 100 -105 lat=1 u=649 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 520 324 1R 520 324 1R 520 324 4R 99
     99 324 2R 520 324 8R 520 324 2R 99
     99 324 16R 99
     99 324 1R 520 324 1R 520 324 1R 520 324 1R 520 324 1R 520 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 520 324 1R 520 324 1R 321 324 1R 520 324 1R 520 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 520 324 1R 520 324 1R 520 324 1R 520 324 1R 520 324 1R 99
     99 324 16R 99
     99 324 2R 520 324 8R 520 324 2R 99
     99 324 4R 520 324 1R 520 324 1R 520 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=650: 2.4% RCCA-spacer noIT inconel ----
6206  0  -211 212 -213 214 100 -105 lat=1 u=650 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 521 334 1R 521 334 1R 521 334 4R 94
     95 334 2R 521 334 8R 521 334 2R 94
     95 334 16R 94
     95 334 1R 521 334 1R 521 334 1R 521 334 1R 521 334 1R 521 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 521 334 1R 521 334 1R 328 334 1R 521 334 1R 521 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 521 334 1R 521 334 1R 521 334 1R 521 334 1R 521 334 1R 94
     95 334 16R 94
     95 334 2R 521 334 8R 521 334 2R 94
     95 334 4R 521 334 1R 521 334 1R 521 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=651: 2.4% RCCA-spacer w/IT inconel ----
6207  0  -211 212 -213 214 100 -105 lat=1 u=651 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 521 334 1R 521 334 1R 521 334 4R 94
     95 334 2R 521 334 8R 521 334 2R 94
     95 334 16R 94
     95 334 1R 521 334 1R 521 334 1R 521 334 1R 521 334 1R 521 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 521 334 1R 521 334 1R 322 334 1R 521 334 1R 521 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 521 334 1R 521 334 1R 521 334 1R 521 334 1R 521 334 1R 94
     95 334 16R 94
     95 334 2R 521 334 8R 521 334 2R 94
     95 334 4R 521 334 1R 521 334 1R 521 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=652: 2.4% RCCA-spacer noIT zircaloy ----
6208  0  -211 212 -213 214 100 -105 lat=1 u=652 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 522 344 1R 522 344 1R 522 344 4R 94
     95 344 2R 522 344 8R 522 344 2R 94
     95 344 16R 94
     95 344 1R 522 344 1R 522 344 1R 522 344 1R 522 344 1R 522 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 522 344 1R 522 344 1R 329 344 1R 522 344 1R 522 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 522 344 1R 522 344 1R 522 344 1R 522 344 1R 522 344 1R 94
     95 344 16R 94
     95 344 2R 522 344 8R 522 344 2R 94
     95 344 4R 522 344 1R 522 344 1R 522 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=653: 2.4% RCCA-spacer w/IT zircaloy ----
6209  0  -211 212 -213 214 100 -105 lat=1 u=653 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 522 344 1R 522 344 1R 522 344 4R 94
     95 344 2R 522 344 8R 522 344 2R 94
     95 344 16R 94
     95 344 1R 522 344 1R 522 344 1R 522 344 1R 522 344 1R 522 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 522 344 1R 522 344 1R 323 344 1R 522 344 1R 522 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 522 344 1R 522 344 1R 522 344 1R 522 344 1R 522 344 1R 94
     95 344 16R 94
     95 344 2R 522 344 8R 522 344 2R 94
     95 344 4R 522 344 1R 522 344 1R 522 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=654: 2.4% RCCA-plenum noIT none ----
6210  0  -211 212 -213 214 100 -105 lat=1 u=654 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 530 324 1R 530 324 1R 530 324 4R 99
     99 324 2R 530 324 8R 530 324 2R 99
     99 324 16R 99
     99 324 1R 530 324 1R 530 324 1R 530 324 1R 530 324 1R 530 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 530 324 1R 530 324 1R 320 324 1R 530 324 1R 530 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 530 324 1R 530 324 1R 530 324 1R 530 324 1R 530 324 1R 99
     99 324 16R 99
     99 324 2R 530 324 8R 530 324 2R 99
     99 324 4R 530 324 1R 530 324 1R 530 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=655: 2.4% RCCA-plenum w/IT none ----
6211  0  -211 212 -213 214 100 -105 lat=1 u=655 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 530 324 1R 530 324 1R 530 324 4R 99
     99 324 2R 530 324 8R 530 324 2R 99
     99 324 16R 99
     99 324 1R 530 324 1R 530 324 1R 530 324 1R 530 324 1R 530 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 530 324 1R 530 324 1R 321 324 1R 530 324 1R 530 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 530 324 1R 530 324 1R 530 324 1R 530 324 1R 530 324 1R 99
     99 324 16R 99
     99 324 2R 530 324 8R 530 324 2R 99
     99 324 4R 530 324 1R 530 324 1R 530 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=656: 2.4% RCCA-plenum noIT inconel ----
6212  0  -211 212 -213 214 100 -105 lat=1 u=656 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 531 334 1R 531 334 1R 531 334 4R 94
     95 334 2R 531 334 8R 531 334 2R 94
     95 334 16R 94
     95 334 1R 531 334 1R 531 334 1R 531 334 1R 531 334 1R 531 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 531 334 1R 531 334 1R 328 334 1R 531 334 1R 531 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 531 334 1R 531 334 1R 531 334 1R 531 334 1R 531 334 1R 94
     95 334 16R 94
     95 334 2R 531 334 8R 531 334 2R 94
     95 334 4R 531 334 1R 531 334 1R 531 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=657: 2.4% RCCA-plenum w/IT inconel ----
6213  0  -211 212 -213 214 100 -105 lat=1 u=657 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 531 334 1R 531 334 1R 531 334 4R 94
     95 334 2R 531 334 8R 531 334 2R 94
     95 334 16R 94
     95 334 1R 531 334 1R 531 334 1R 531 334 1R 531 334 1R 531 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 531 334 1R 531 334 1R 322 334 1R 531 334 1R 531 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 531 334 1R 531 334 1R 531 334 1R 531 334 1R 531 334 1R 94
     95 334 16R 94
     95 334 2R 531 334 8R 531 334 2R 94
     95 334 4R 531 334 1R 531 334 1R 531 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=658: 2.4% RCCA-plenum noIT zircaloy ----
6214  0  -211 212 -213 214 100 -105 lat=1 u=658 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 532 344 1R 532 344 1R 532 344 4R 94
     95 344 2R 532 344 8R 532 344 2R 94
     95 344 16R 94
     95 344 1R 532 344 1R 532 344 1R 532 344 1R 532 344 1R 532 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 532 344 1R 532 344 1R 329 344 1R 532 344 1R 532 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 532 344 1R 532 344 1R 532 344 1R 532 344 1R 532 344 1R 94
     95 344 16R 94
     95 344 2R 532 344 8R 532 344 2R 94
     95 344 4R 532 344 1R 532 344 1R 532 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=659: 2.4% RCCA-plenum w/IT zircaloy ----
6215  0  -211 212 -213 214 100 -105 lat=1 u=659 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 532 344 1R 532 344 1R 532 344 4R 94
     95 344 2R 532 344 8R 532 344 2R 94
     95 344 16R 94
     95 344 1R 532 344 1R 532 344 1R 532 344 1R 532 344 1R 532 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 532 344 1R 532 344 1R 323 344 1R 532 344 1R 532 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 532 344 1R 532 344 1R 532 344 1R 532 344 1R 532 344 1R 94
     95 344 16R 94
     95 344 2R 532 344 8R 532 344 2R 94
     95 344 4R 532 344 1R 532 344 1R 532 344 4R 94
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
c ---- u=664: 2.4% RCCA-fitting noIT zircaloy ----
6220  0  -211 212 -213 214 100 -105 lat=1 u=664 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 542 344 1R 542 344 1R 542 344 4R 94
     95 344 2R 542 344 8R 542 344 2R 94
     95 344 16R 94
     95 344 1R 542 344 1R 542 344 1R 542 344 1R 542 344 1R 542 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 542 344 1R 542 344 1R 329 344 1R 542 344 1R 542 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 542 344 1R 542 344 1R 542 344 1R 542 344 1R 542 344 1R 94
     95 344 16R 94
     95 344 2R 542 344 8R 542 344 2R 94
     95 344 4R 542 344 1R 542 344 1R 542 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=665: 2.4% RCCA-fitting w/IT zircaloy ----
6221  0  -211 212 -213 214 100 -105 lat=1 u=665 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 542 344 1R 542 344 1R 542 344 4R 94
     95 344 2R 542 344 8R 542 344 2R 94
     95 344 16R 94
     95 344 1R 542 344 1R 542 344 1R 542 344 1R 542 344 1R 542 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 542 344 1R 542 344 1R 323 344 1R 542 344 1R 542 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 542 344 1R 542 344 1R 542 344 1R 542 344 1R 542 344 1R 94
     95 344 16R 94
     95 344 2R 542 344 8R 542 344 2R 94
     95 344 4R 542 344 1R 542 344 1R 542 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=666: 2.4% RCCA-ssrod noIT none ----
6222  0  -211 212 -213 214 100 -105 lat=1 u=666 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 550 324 1R 550 324 1R 550 324 4R 99
     99 324 2R 550 324 8R 550 324 2R 99
     99 324 16R 99
     99 324 1R 550 324 1R 550 324 1R 550 324 1R 550 324 1R 550 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 550 324 1R 550 324 1R 320 324 1R 550 324 1R 550 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 550 324 1R 550 324 1R 550 324 1R 550 324 1R 550 324 1R 99
     99 324 16R 99
     99 324 2R 550 324 8R 550 324 2R 99
     99 324 4R 550 324 1R 550 324 1R 550 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=667: 2.4% RCCA-ssrod w/IT none ----
6223  0  -211 212 -213 214 100 -105 lat=1 u=667 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 16R 99
     99 324 16R 99
     99 324 4R 550 324 1R 550 324 1R 550 324 4R 99
     99 324 2R 550 324 8R 550 324 2R 99
     99 324 16R 99
     99 324 1R 550 324 1R 550 324 1R 550 324 1R 550 324 1R 550 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 550 324 1R 550 324 1R 321 324 1R 550 324 1R 550 324 1R 99
     99 324 16R 99
     99 324 16R 99
     99 324 1R 550 324 1R 550 324 1R 550 324 1R 550 324 1R 550 324 1R 99
     99 324 16R 99
     99 324 2R 550 324 8R 550 324 2R 99
     99 324 4R 550 324 1R 550 324 1R 550 324 4R 99
     99 324 16R 99
     99 324 16R 99
     99 18R
c ---- u=668: 2.4% RCCA-ssrod noIT inconel ----
6224  0  -211 212 -213 214 100 -105 lat=1 u=668 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 551 334 1R 551 334 1R 551 334 4R 94
     95 334 2R 551 334 8R 551 334 2R 94
     95 334 16R 94
     95 334 1R 551 334 1R 551 334 1R 551 334 1R 551 334 1R 551 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 551 334 1R 551 334 1R 328 334 1R 551 334 1R 551 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 551 334 1R 551 334 1R 551 334 1R 551 334 1R 551 334 1R 94
     95 334 16R 94
     95 334 2R 551 334 8R 551 334 2R 94
     95 334 4R 551 334 1R 551 334 1R 551 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=669: 2.4% RCCA-ssrod w/IT inconel ----
6225  0  -211 212 -213 214 100 -105 lat=1 u=669 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 16R 94
     95 334 16R 94
     95 334 4R 551 334 1R 551 334 1R 551 334 4R 94
     95 334 2R 551 334 8R 551 334 2R 94
     95 334 16R 94
     95 334 1R 551 334 1R 551 334 1R 551 334 1R 551 334 1R 551 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 551 334 1R 551 334 1R 322 334 1R 551 334 1R 551 334 1R 94
     95 334 16R 94
     95 334 16R 94
     95 334 1R 551 334 1R 551 334 1R 551 334 1R 551 334 1R 551 334 1R 94
     95 334 16R 94
     95 334 2R 551 334 8R 551 334 2R 94
     95 334 4R 551 334 1R 551 334 1R 551 334 4R 94
     95 334 16R 94
     95 334 16R 94
     100 96 16R 98
c ---- u=670: 2.4% RCCA-ssrod noIT zircaloy ----
6226  0  -211 212 -213 214 100 -105 lat=1 u=670 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 552 344 1R 552 344 1R 552 344 4R 94
     95 344 2R 552 344 8R 552 344 2R 94
     95 344 16R 94
     95 344 1R 552 344 1R 552 344 1R 552 344 1R 552 344 1R 552 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 552 344 1R 552 344 1R 329 344 1R 552 344 1R 552 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 552 344 1R 552 344 1R 552 344 1R 552 344 1R 552 344 1R 94
     95 344 16R 94
     95 344 2R 552 344 8R 552 344 2R 94
     95 344 4R 552 344 1R 552 344 1R 552 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c ---- u=671: 2.4% RCCA-ssrod w/IT zircaloy ----
6227  0  -211 212 -213 214 100 -105 lat=1 u=671 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 16R 94
     95 344 16R 94
     95 344 4R 552 344 1R 552 344 1R 552 344 4R 94
     95 344 2R 552 344 8R 552 344 2R 94
     95 344 16R 94
     95 344 1R 552 344 1R 552 344 1R 552 344 1R 552 344 1R 552 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 552 344 1R 552 344 1R 323 344 1R 552 344 1R 552 344 1R 94
     95 344 16R 94
     95 344 16R 94
     95 344 1R 552 344 1R 552 344 1R 552 344 1R 552 344 1R 552 344 1R 94
     95 344 16R 94
     95 344 2R 552 344 8R 552 344 2R 94
     95 344 4R 552 344 1R 552 344 1R 552 344 4R 94
     95 344 16R 94
     95 344 16R 94
     100 96 16R 98
c =============================================================================
c  RCCA PLENUM/UPPER REGION ASSEMBLIES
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
c ---- u=674: Plenum RCCA-spacer noIT inconel ----
6230  0  -211 212 -213 214 100 -105 lat=1 u=674 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 521 351 1R 521 351 1R 521 351 4R 94
     95 351 2R 521 351 8R 521 351 2R 94
     95 351 16R 94
     95 351 1R 521 351 1R 521 351 1R 521 351 1R 521 351 1R 521 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 521 351 1R 521 351 1R 328 351 1R 521 351 1R 521 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 521 351 1R 521 351 1R 521 351 1R 521 351 1R 521 351 1R 94
     95 351 16R 94
     95 351 2R 521 351 8R 521 351 2R 94
     95 351 4R 521 351 1R 521 351 1R 521 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=675: Plenum RCCA-spacer w/IT inconel ----
6231  0  -211 212 -213 214 100 -105 lat=1 u=675 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 521 351 1R 521 351 1R 521 351 4R 94
     95 351 2R 521 351 8R 521 351 2R 94
     95 351 16R 94
     95 351 1R 521 351 1R 521 351 1R 521 351 1R 521 351 1R 521 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 521 351 1R 521 351 1R 322 351 1R 521 351 1R 521 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 521 351 1R 521 351 1R 521 351 1R 521 351 1R 521 351 1R 94
     95 351 16R 94
     95 351 2R 521 351 8R 521 351 2R 94
     95 351 4R 521 351 1R 521 351 1R 521 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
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
c ---- u=682: Plenum RCCA-ssrod noIT inconel ----
6238  0  -211 212 -213 214 100 -105 lat=1 u=682 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 551 351 1R 551 351 1R 551 351 4R 94
     95 351 2R 551 351 8R 551 351 2R 94
     95 351 16R 94
     95 351 1R 551 351 1R 551 351 1R 551 351 1R 551 351 1R 551 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 551 351 1R 551 351 1R 328 351 1R 551 351 1R 551 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 551 351 1R 551 351 1R 551 351 1R 551 351 1R 551 351 1R 94
     95 351 16R 94
     95 351 2R 551 351 8R 551 351 2R 94
     95 351 4R 551 351 1R 551 351 1R 551 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
c ---- u=683: Plenum RCCA-ssrod w/IT inconel ----
6239  0  -211 212 -213 214 100 -105 lat=1 u=683 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 16R 94
     95 351 16R 94
     95 351 4R 551 351 1R 551 351 1R 551 351 4R 94
     95 351 2R 551 351 8R 551 351 2R 94
     95 351 16R 94
     95 351 1R 551 351 1R 551 351 1R 551 351 1R 551 351 1R 551 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 551 351 1R 551 351 1R 322 351 1R 551 351 1R 551 351 1R 94
     95 351 16R 94
     95 351 16R 94
     95 351 1R 551 351 1R 551 351 1R 551 351 1R 551 351 1R 551 351 1R 94
     95 351 16R 94
     95 351 2R 551 351 8R 551 351 2R 94
     95 351 4R 551 351 1R 551 351 1R 551 351 4R 94
     95 351 16R 94
     95 351 16R 94
     100 96 16R 98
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
c --- NORMAL Assembly universes (no grid axial region) ---
c ============================================================
c --- Assembly 3.1% normal (u=31) ---
31  0  -211 212 -213 214 100 -105 lat=1 u=31 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 16R 99
     99 311 16R 99
     99 311 311 311 311 311 320 311 311 320 311 311 320 311 311 311 311 311 99
     99 311 311 311 320 311 311 311 311 311 311 311 311 311 320 311 311 311 99
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 311 311 320 311 311 320 311 311 320 311 311 320 311 311 320 311 311 99
     99 311 16R 99
     99 311 16R 99
     99 311 311 320 311 311 320 311 311 321 311 311 320 311 311 320 311 311 99
     99 311 16R 99
     99 311 16R 99
     99 311 311 320 311 311 320 311 311 320 311 311 320 311 311 320 311 311 99
     99 311 16R 99
     99 311 311 311 320 311 311 311 311 311 311 311 311 311 320 311 311 311 99
     99 311 311 311 311 311 320 311 311 320 311 311 320 311 311 311 311 311 99
     99 311 16R 99
     99 311 16R 99
     99 18R
c --- Assembly 2.4% normal (u=24) ---
24  0  -211 212 -213 214 100 -105 lat=1 u=24 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 324 324 320 324 324 320 324 324 320 324 324 324 324 324 99
     99 324 324 324 320 324 324 324 324 324 324 324 324 324 320 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 320 324 324 320 324 324 320 324 324 320 324 324 320 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 320 324 324 320 324 324 321 324 324 320 324 324 320 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 320 324 324 320 324 324 320 324 324 320 324 324 320 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 320 324 324 324 324 324 324 324 324 324 320 324 324 324 99
     99 324 324 324 324 324 320 324 324 320 324 324 320 324 324 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 18R
c --- Assembly 1.6% normal (u=16) ---
16  0  -211 212 -213 214 100 -105 lat=1 u=16 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 316 316 320 316 316 320 316 316 320 316 316 316 316 316 99
     99 316 316 316 320 316 316 316 316 316 316 316 316 316 320 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 320 316 316 320 316 316 320 316 316 320 316 316 320 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 320 316 316 320 316 316 321 316 316 320 316 316 320 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 320 316 316 320 316 316 320 316 316 320 316 316 320 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 320 316 316 316 316 316 316 316 316 316 320 316 316 316 99
     99 316 316 316 316 316 320 316 316 320 316 316 320 316 316 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 18R
c ============================================================
c --- INCONEL grid assembly universes (top/bottom grids) ---
c ============================================================
c --- Assembly 3.1% in Inconel grid (u=131) ---
131  0  -211 212 -213 214 100 -105 lat=1 u=131 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 331 331 328 331 331 328 331 331 328 331 331 331 331 331 94
     95 331 331 331 328 331 331 331 331 331 331 331 331 331 328 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 328 331 331 328 331 331 328 331 331 328 331 331 328 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 328 331 331 328 331 331 322 331 331 328 331 331 328 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 328 331 331 328 331 331 328 331 331 328 331 331 328 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 328 331 331 331 331 331 331 331 331 331 328 331 331 331 94
     95 331 331 331 331 331 328 331 331 328 331 331 328 331 331 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     100 96 16R 98
c --- Assembly 2.4% in Inconel grid (u=124) ---
124  0  -211 212 -213 214 100 -105 lat=1 u=124 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 334 334 328 334 334 328 334 334 328 334 334 334 334 334 94
     95 334 334 334 328 334 334 334 334 334 334 334 334 334 328 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 328 334 334 328 334 334 328 334 334 328 334 334 328 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 328 334 334 328 334 334 322 334 334 328 334 334 328 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 328 334 334 328 334 334 328 334 334 328 334 334 328 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 328 334 334 334 334 334 334 334 334 334 328 334 334 334 94
     95 334 334 334 334 334 328 334 334 328 334 334 328 334 334 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     100 96 16R 98
c --- Assembly 1.6% in Inconel grid (u=116) ---
116  0  -211 212 -213 214 100 -105 lat=1 u=116 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 336 336 328 336 336 328 336 336 328 336 336 336 336 336 94
     95 336 336 336 328 336 336 336 336 336 336 336 336 336 328 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 328 336 336 328 336 336 328 336 336 328 336 336 328 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 328 336 336 328 336 336 322 336 336 328 336 336 328 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 328 336 336 328 336 336 328 336 336 328 336 336 328 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 328 336 336 336 336 336 336 336 336 336 328 336 336 336 94
     95 336 336 336 336 336 328 336 336 328 336 336 328 336 336 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     100 96 16R 98
c ============================================================
c --- ZIRCALOY grid assembly universes (intermediate grids) ---
c ============================================================
c --- Assembly 3.1% in Zircaloy grid (u=231) ---
231  0  -211 212 -213 214 100 -105 lat=1 u=231 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 341 341 329 341 341 329 341 341 329 341 341 341 341 341 94
     95 341 341 341 329 341 341 341 341 341 341 341 341 341 329 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 329 341 341 329 341 341 329 341 341 329 341 341 329 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 329 341 341 329 341 341 323 341 341 329 341 341 329 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 329 341 341 329 341 341 329 341 341 329 341 341 329 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 329 341 341 341 341 341 341 341 341 341 329 341 341 341 94
     95 341 341 341 341 341 329 341 341 329 341 341 329 341 341 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     100 96 16R 98
c --- Assembly 2.4% in Zircaloy grid (u=224) ---
224  0  -211 212 -213 214 100 -105 lat=1 u=224 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 344 344 329 344 344 329 344 344 329 344 344 344 344 344 94
     95 344 344 344 329 344 344 344 344 344 344 344 344 344 329 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 329 344 344 329 344 344 329 344 344 329 344 344 329 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 329 344 344 329 344 344 323 344 344 329 344 344 329 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 329 344 344 329 344 344 329 344 344 329 344 344 329 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 329 344 344 344 344 344 344 344 344 344 329 344 344 344 94
     95 344 344 344 344 344 329 344 344 329 344 344 329 344 344 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     100 96 16R 98
c --- Assembly 1.6% in Zircaloy grid (u=216) ---
216  0  -211 212 -213 214 100 -105 lat=1 u=216 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 346 346 329 346 346 329 346 346 329 346 346 346 346 346 94
     95 346 346 346 329 346 346 346 346 346 346 346 346 346 329 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 329 346 346 329 346 346 329 346 346 329 346 346 329 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 329 346 346 329 346 346 323 346 346 329 346 346 329 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 329 346 346 329 346 346 329 346 346 329 346 346 329 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 329 346 346 346 346 346 346 346 346 346 329 346 346 346 94
     95 346 346 346 346 346 329 346 346 329 346 346 329 346 346 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     100 96 16R 98
c --- Plenum assembly, no grid (u=50) ---
50  0  -211 212 -213 214 100 -105 lat=1 u=50 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 350 350 320 350 350 320 350 350 320 350 350 350 350 350 99
     99 350 350 350 320 350 350 350 350 350 350 350 350 350 320 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 320 350 350 320 350 350 320 350 350 320 350 350 320 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 320 350 350 320 350 350 321 350 350 320 350 350 320 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 320 350 350 320 350 350 320 350 350 320 350 350 320 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 320 350 350 350 350 350 350 350 350 350 320 350 350 350 99
     99 350 350 350 350 350 320 350 350 320 350 350 320 350 350 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 18R
c --- Plenum assembly, Inconel grid (u=151) ---
151  0  -211 212 -213 214 100 -105 lat=1 u=151 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 351 351 328 351 351 328 351 351 328 351 351 351 351 351 94
     95 351 351 351 328 351 351 351 351 351 351 351 351 351 328 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 328 351 351 328 351 351 328 351 351 328 351 351 328 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 328 351 351 328 351 351 322 351 351 328 351 351 328 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 328 351 351 328 351 351 328 351 351 328 351 351 328 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 328 351 351 351 351 351 351 351 351 351 328 351 351 351 94
     95 351 351 351 351 351 328 351 351 328 351 351 328 351 351 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     100 96 16R 98
c --- Zircaloy pin assembly, no grid (u=60) ---
60  0  -211 212 -213 214 100 -105 lat=1 u=60 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 320 360 360 320 360 360 320 360 360 360 360 360 99
     99 360 360 360 320 360 360 360 360 360 360 360 360 360 320 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 320 360 360 320 360 360 320 360 360 320 360 360 320 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 320 360 360 320 360 360 321 360 360 320 360 360 320 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 320 360 360 320 360 360 320 360 360 320 360 360 320 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 320 360 360 360 360 360 360 360 360 360 320 360 360 360 99
     99 360 360 360 360 360 320 360 360 320 360 360 320 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 18R
c --- All-water assembly, no grid (u=70) ---
c  Used in core lattice u=270: covers 619->620 (water) and 621->105 (water).
70  0  -211 212 -213 214 100 -105 lat=1 u=70 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 18R
c --- Water-with-tubes assembly (u=71) ---
71  0  -211 212 -213 214 100 -105 lat=1 u=71 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 320 370 370 320 370 370 320 370 370 370 370 370 99
     99 370 370 370 320 370 370 370 370 370 370 370 370 370 320 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 320 370 370 320 370 370 320 370 370 320 370 370 320 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 320 370 370 320 370 370 321 370 370 320 370 370 320 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 320 370 370 320 370 370 320 370 370 320 370 370 320 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 320 370 370 370 370 370 370 370 370 370 320 370 370 370 99
     99 370 370 370 370 370 320 370 370 320 370 370 320 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 18R
c --- Nozzle/support plate assembly, no grid (u=80) ---
c  Used in core lattice u=280: covers 620->621 (upper nozzle).
80  0  -211 212 -213 214 100 -105 lat=1 u=80 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 370 380 380 370 380 380 370 380 380 380 380 380 99
     99 380 380 380 370 380 380 380 380 380 380 380 380 380 370 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 370 380 380 370 380 380 370 380 380 370 380 380 370 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 370 380 380 370 380 380 370 380 380 370 380 380 370 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 370 380 380 370 380 380 370 380 380 370 380 380 370 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 370 380 380 380 380 380 380 380 380 380 370 380 380 380 99
     99 380 380 380 380 380 370 380 380 370 380 380 370 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 18R
c --------------------------------------------------------------------
c  SECTION 4: BA ASSEMBLY LATTICE UNIVERSES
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
c  noIT ASSEMBLY LATTICE UNIVERSES (no BAs, no RCCAs, no instrument tube)
c =============================================================================
c --- Assembly 3.1% noIT no grid (u=32) ---
7500  0  -211 212 -213 214 100 -105 lat=1 u=32 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 311 311 311 311 311 320 311 311 320 311 311 320 311 311 311 311 311 99
     99 311 311 311 320 311 311 311 311 311 311 311 311 311 320 311 311 311 99
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 311 311 320 311 311 320 311 311 320 311 311 320 311 311 320 311 311 99
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 311 311 320 311 311 320 311 311 320 311 311 320 311 311 320 311 311 99
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 311 311 320 311 311 320 311 311 320 311 311 320 311 311 320 311 311 99
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 311 311 311 320 311 311 311 311 311 311 311 311 311 320 311 311 311 99
     99 311 311 311 311 311 320 311 311 320 311 311 320 311 311 311 311 311 99
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 311 99
     99 18R
c --- Assembly 3.1% noIT Inconel (u=132) ---
7501  0  -211 212 -213 214 100 -105 lat=1 u=132 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 331 331 328 331 331 328 331 331 328 331 331 331 331 331 94
     95 331 331 331 328 331 331 331 331 331 331 331 331 331 328 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 328 331 331 328 331 331 328 331 331 328 331 331 328 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 328 331 331 328 331 331 328 331 331 328 331 331 328 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 328 331 331 328 331 331 328 331 331 328 331 331 328 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 328 331 331 331 331 331 331 331 331 331 328 331 331 331 94
     95 331 331 331 331 331 328 331 331 328 331 331 328 331 331 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     95 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 331 94
     100 96 16R 98
c --- Assembly 3.1% noIT Zircaloy (u=232) ---
7502  0  -211 212 -213 214 100 -105 lat=1 u=232 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 341 341 329 341 341 329 341 341 329 341 341 341 341 341 94
     95 341 341 341 329 341 341 341 341 341 341 341 341 341 329 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 329 341 341 329 341 341 329 341 341 329 341 341 329 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 329 341 341 329 341 341 329 341 341 329 341 341 329 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 329 341 341 329 341 341 329 341 341 329 341 341 329 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 329 341 341 341 341 341 341 341 341 341 329 341 341 341 94
     95 341 341 341 341 341 329 341 341 329 341 341 329 341 341 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     95 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 341 94
     100 96 16R 98
c --- Assembly 2.4% noIT no grid (u=25) ---
7503  0  -211 212 -213 214 100 -105 lat=1 u=25 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 324 324 320 324 324 320 324 324 320 324 324 324 324 324 99
     99 324 324 324 320 324 324 324 324 324 324 324 324 324 320 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 320 324 324 320 324 324 320 324 324 320 324 324 320 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 320 324 324 320 324 324 320 324 324 320 324 324 320 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 320 324 324 320 324 324 320 324 324 320 324 324 320 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 320 324 324 324 324 324 324 324 324 324 320 324 324 324 99
     99 324 324 324 324 324 320 324 324 320 324 324 320 324 324 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 324 99
     99 18R
c --- Assembly 2.4% noIT Inconel (u=125) ---
7504  0  -211 212 -213 214 100 -105 lat=1 u=125 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 334 334 328 334 334 328 334 334 328 334 334 334 334 334 94
     95 334 334 334 328 334 334 334 334 334 334 334 334 334 328 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 328 334 334 328 334 334 328 334 334 328 334 334 328 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 328 334 334 328 334 334 328 334 334 328 334 334 328 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 328 334 334 328 334 334 328 334 334 328 334 334 328 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 328 334 334 334 334 334 334 334 334 334 328 334 334 334 94
     95 334 334 334 334 334 328 334 334 328 334 334 328 334 334 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     95 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 334 94
     100 96 16R 98
c --- Assembly 2.4% noIT Zircaloy (u=225) ---
7505  0  -211 212 -213 214 100 -105 lat=1 u=225 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 344 344 329 344 344 329 344 344 329 344 344 344 344 344 94
     95 344 344 344 329 344 344 344 344 344 344 344 344 344 329 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 329 344 344 329 344 344 329 344 344 329 344 344 329 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 329 344 344 329 344 344 329 344 344 329 344 344 329 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 329 344 344 329 344 344 329 344 344 329 344 344 329 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 329 344 344 344 344 344 344 344 344 344 329 344 344 344 94
     95 344 344 344 344 344 329 344 344 329 344 344 329 344 344 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     95 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 344 94
     100 96 16R 98
c --- Assembly 1.6% noIT no grid (u=17) ---
7506  0  -211 212 -213 214 100 -105 lat=1 u=17 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 316 316 320 316 316 320 316 316 320 316 316 316 316 316 99
     99 316 316 316 320 316 316 316 316 316 316 316 316 316 320 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 320 316 316 320 316 316 320 316 316 320 316 316 320 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 320 316 316 320 316 316 320 316 316 320 316 316 320 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 320 316 316 320 316 316 320 316 316 320 316 316 320 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 320 316 316 316 316 316 316 316 316 316 320 316 316 316 99
     99 316 316 316 316 316 320 316 316 320 316 316 320 316 316 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 316 99
     99 18R
c --- Assembly 1.6% noIT Inconel (u=117) ---
7507  0  -211 212 -213 214 100 -105 lat=1 u=117 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 336 336 328 336 336 328 336 336 328 336 336 336 336 336 94
     95 336 336 336 328 336 336 336 336 336 336 336 336 336 328 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 328 336 336 328 336 336 328 336 336 328 336 336 328 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 328 336 336 328 336 336 328 336 336 328 336 336 328 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 328 336 336 328 336 336 328 336 336 328 336 336 328 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 328 336 336 336 336 336 336 336 336 336 328 336 336 336 94
     95 336 336 336 336 336 328 336 336 328 336 336 328 336 336 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     95 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 336 94
     100 96 16R 98
c --- Assembly 1.6% noIT Zircaloy (u=217) ---
7508  0  -211 212 -213 214 100 -105 lat=1 u=217 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 346 346 329 346 346 329 346 346 329 346 346 346 346 346 94
     95 346 346 346 329 346 346 346 346 346 346 346 346 346 329 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 329 346 346 329 346 346 329 346 346 329 346 346 329 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 329 346 346 329 346 346 329 346 346 329 346 346 329 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 329 346 346 329 346 346 329 346 346 329 346 346 329 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 329 346 346 346 346 346 346 346 346 346 329 346 346 346 94
     95 346 346 346 346 346 329 346 346 329 346 346 329 346 346 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     95 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 346 94
     100 96 16R 98
c --- Plenum assembly noIT no grid (u=51) ---
7509  0  -211 212 -213 214 100 -105 lat=1 u=51 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 350 350 320 350 350 320 350 350 320 350 350 350 350 350 99
     99 350 350 350 320 350 350 350 350 350 350 350 350 350 320 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 320 350 350 320 350 350 320 350 350 320 350 350 320 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 320 350 350 320 350 350 320 350 350 320 350 350 320 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 320 350 350 320 350 350 320 350 350 320 350 350 320 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 320 350 350 350 350 350 350 350 350 350 320 350 350 350 99
     99 350 350 350 350 350 320 350 350 320 350 350 320 350 350 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 350 99
     99 18R
c --- Plenum assembly noIT Inconel (u=152) ---
7510  0  -211 212 -213 214 100 -105 lat=1 u=152 imp:n=1
     fill=-9:9 -9:9 0:0
     101 97 16R 102
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 351 351 328 351 351 328 351 351 328 351 351 351 351 351 94
     95 351 351 351 328 351 351 351 351 351 351 351 351 351 328 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 328 351 351 328 351 351 328 351 351 328 351 351 328 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 328 351 351 328 351 351 328 351 351 328 351 351 328 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 328 351 351 328 351 351 328 351 351 328 351 351 328 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 328 351 351 351 351 351 351 351 351 351 328 351 351 351 94
     95 351 351 351 351 351 328 351 351 328 351 351 328 351 351 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     95 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 351 94
     100 96 16R 98
c --- Zircaloy pin assembly noIT (u=61) ---
7511  0  -211 212 -213 214 100 -105 lat=1 u=61 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 320 360 360 320 360 360 320 360 360 360 360 360 99
     99 360 360 360 320 360 360 360 360 360 360 360 360 360 320 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 320 360 360 320 360 360 320 360 360 320 360 360 320 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 320 360 360 320 360 360 320 360 360 320 360 360 320 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 320 360 360 320 360 360 320 360 360 320 360 360 320 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 320 360 360 360 360 360 360 360 360 360 320 360 360 360 99
     99 360 360 360 360 360 320 360 360 320 360 360 320 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 18R
c --- Water-with-tubes assembly noIT (u=72) ---
7512  0  -211 212 -213 214 100 -105 lat=1 u=72 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 320 370 370 320 370 370 320 370 370 370 370 370 99
     99 370 370 370 320 370 370 370 370 370 370 370 370 370 320 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 320 370 370 320 370 370 320 370 370 320 370 370 320 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 320 370 370 320 370 370 320 370 370 320 370 370 320 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 320 370 370 320 370 370 320 370 370 320 370 370 320 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 320 370 370 370 370 370 370 370 370 370 320 370 370 370 99
     99 370 370 370 370 370 320 370 370 320 370 370 320 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 370 99
     99 18R
c --- Nozzle/support plate assembly noIT (u=79) ---
7513  0  -211 212 -213 214 100 -105 lat=1 u=79 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 370 380 380 370 380 380 370 380 380 380 380 380 99
     99 380 380 380 370 380 380 380 380 380 380 380 380 380 370 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 370 380 380 370 380 380 370 380 380 370 380 380 370 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 370 380 380 370 380 380 370 380 380 370 380 380 370 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 370 380 380 370 380 380 370 380 380 370 380 380 370 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 370 380 380 380 380 380 380 380 380 380 370 380 380 380 99
     99 380 380 380 380 380 370 380 380 370 380 380 370 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 18R
c --- Lower nozzle + GT dashpot assembly, IT (u=81) ---
81  0  -211 212 -213 214 100 -105 lat=1 u=181 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 327 380 380 327 380 380 327 380 380 380 380 380 99
     99 380 380 380 327 380 380 380 380 380 380 380 380 380 327 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 327 380 380 327 380 380 327 380 380 327 380 380 327 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 327 380 380 327 380 380 321 380 380 327 380 380 327 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 327 380 380 327 380 380 327 380 380 327 380 380 327 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 327 380 380 380 380 380 380 380 380 380 327 380 380 380 99
     99 380 380 380 380 380 327 380 380 327 380 380 327 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 18R
c --- Lower nozzle + GT dashpot assembly, noIT (u=82) ---
82  0  -211 212 -213 214 100 -105 lat=1 u=182 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 327 380 380 327 380 380 327 380 380 380 380 380 99
     99 380 380 380 327 380 380 380 380 380 380 380 380 380 327 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 327 380 380 327 380 380 327 380 380 327 380 380 327 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 327 380 380 327 380 380 327 380 380 327 380 380 327 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 327 380 380 327 380 380 327 380 380 327 380 380 327 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 327 380 380 380 380 380 380 380 380 380 327 380 380 380 99
     99 380 380 380 380 380 327 380 380 327 380 380 327 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 380 99
     99 18R
c --- Lower end plug + GT dashpot assembly, IT (u=62) ---
62  0  -211 212 -213 214 100 -105 lat=1 u=62 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 327 360 360 327 360 360 327 360 360 360 360 360 99
     99 360 360 360 327 360 360 360 360 360 360 360 360 360 327 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 327 360 360 327 360 360 327 360 360 327 360 360 327 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 327 360 360 327 360 360 321 360 360 327 360 360 327 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 327 360 360 327 360 360 327 360 360 327 360 360 327 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 327 360 360 360 360 360 360 360 360 360 327 360 360 360 99
     99 360 360 360 360 360 327 360 360 327 360 360 327 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 18R
c --- Lower end plug + GT dashpot assembly, noIT (u=63) ---
63  0  -211 212 -213 214 100 -105 lat=1 u=63 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 327 360 360 327 360 360 327 360 360 360 360 360 99
     99 360 360 360 327 360 360 360 360 360 360 360 360 360 327 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 327 360 360 327 360 360 327 360 360 327 360 360 327 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 327 360 360 327 360 360 327 360 360 327 360 360 327 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 327 360 360 327 360 360 327 360 360 327 360 360 327 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 327 360 360 360 360 360 360 360 360 360 327 360 360 360 99
     99 360 360 360 360 360 327 360 360 327 360 360 327 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 360 99
     99 18R
c ============================================================
c --- Water reflector universe (u=99) ---
c ============================================================
995  4  -0.740  112 -111 114 -113 100 -105 u=99 imp:n=32
990  0            111:-112:113:-114:-100:105  u=99 imp:n=0
c ============================================================
c --- Baffle universes ---
c ============================================================
c --- North baffle (Universe 81) ---
801  4  -0.740  -111 112 114 -125 100 -105 u=81 imp:n=1
802  5  -8.03   -111 112 125 -131 100 -105 u=81 imp:n=4
803  4  -0.740  -111 112 131 -113 100 -105 u=81 imp:n=16
831  0           111:-112:113:-114:-100:105  u=81 imp:n=0
c --- South baffle (Universe 82) ---
811  4  -0.740  -111 112 126 -113 114 100 -105 u=82 imp:n=1
812  5  -8.03   -111 112 132 -126 100 -105 u=82 imp:n=4
813  4  -0.740  -111 112 114 -132 100 -105 u=82 imp:n=16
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
c  CORE LATTICE UNIVERSES WITH RCCA ASSEMBLIES
c =============================================================================
c --- Core lattice: RCCA fitting + Inconel grid (u=700) ---
6248  0  -111 112 -113 114 100 -105 lat=1 u=700 imp:n=1
     fill=-9:9 -9:9 0:0
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
       99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
       99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
       99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
       99   99   84   70   70   70   70   70   70  409   70   70   70   70   70   70   83   99   99
       99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
       99   99   84   70   70   70   70   70   70  409   70   70   70   70   70   70   83   99   99
       99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
       99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
       99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: RCCA fitting + no grid (u=701) ---
6249  0  -111 112 -113 114 100 -105 lat=1 u=701 imp:n=1
     fill=-9:9 -9:9 0:0
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
       99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
       99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
       99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
       99   99   84   70   70   70   70   70   70  410   70   70   70   70   70   70   83   99   99
       99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
       99   99   84   70   70   70   70   70   70  410   70   70   70   70   70   70   83   99   99
       99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
       99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
       99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: RCCA AIC + no grid (u=702) ---
6250  0  -111 112 -113 114 100 -105 lat=1 u=702 imp:n=1
     fill=-9:9 -9:9 0:0
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
       99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
       99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
       99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
       99   99   84   70   70   70   70   70   70  410   70   70   70   70   70   70   83   99   99
       99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
       99   99   84   70   70   70   70   70   70  410   70   70   70   70   70   70   83   99   99
       99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
       99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
       99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: RCCA AIC + Zircaloy grid (u=703) ---
6251  0  -111 112 -113 114 100 -105 lat=1 u=703 imp:n=1
     fill=-9:9 -9:9 0:0
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
       99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
       99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
       99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
       99   99   84   70   70   70   70   70   70  411   70   70   70   70   70   70   83   99   99
       99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
       99   99   84   70   70   70   70   70   70  411   70   70   70   70   70   70   83   99   99
       99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
       99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
       99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: RCCA B4C + no grid (u=704) ---
6252  0  -111 112 -113 114 100 -105 lat=1 u=704 imp:n=1
     fill=-9:9 -9:9 0:0
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
       99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
       99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
       99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
       99   99   84   70   70   70   70   70   70  410   70   70   70   70   70   70   83   99   99
       99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
       99   99   84   70   70   70   70   70   70  410   70   70   70   70   70   70   83   99   99
       99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
       99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
       99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: RCCA B4C + Zircaloy grid (u=705) ---
6253  0  -111 112 -113 114 100 -105 lat=1 u=705 imp:n=1
     fill=-9:9 -9:9 0:0
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
       99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
       99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
       99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
       99   99   84   70   70   70   70   70   70  411   70   70   70   70   70   70   83   99   99
       99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
       99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
       99   99   84   70   70   70   70   70   70  411   70   70   70   70   70   70   83   99   99
       99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
       99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
       99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
       99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: RCCA spacer + plenum no grid (u=706) ---
6254  0  -111 112 -113 114 100 -105 lat=1 u=706 imp:n=1
     fill=-9:9 -9:9 0:0
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
      99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
      99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
      99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
      99   99   84   70   70   70   70   70   70   50   70   70   70   70   70   70   83   99   99
      99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
      99   99   84   70   70   70   70   70   70   50   70   70   70   70   70   70   83   99   99
      99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
      99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
      99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: RCCA plenum + plenum no grid (u=707) ---
6255  0  -111 112 -113 114 100 -105 lat=1 u=707 imp:n=1
     fill=-9:9 -9:9 0:0
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
      99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
      99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
      99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
      99   99   84   70   70   70   70   70   70   50   70   70   70   70   70   70   83   99   99
      99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
      99   99   84   70   70   70   70   70   70   50   70   70   70   70   70   70   83   99   99
      99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
      99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
      99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: RCCA plenum + Inconel Grid 8 (u=708) ---
6256  0  -111 112 -113 114 100 -105 lat=1 u=708 imp:n=1
     fill=-9:9 -9:9 0:0
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
      99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
      99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
      99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
      99   99   84   70   70   70   70   70   70  151   70   70   70   70   70   70   83   99   99
      99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
      99   99   84   70   70   70   70   70   70  151   70   70   70   70   70   70   83   99   99
      99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
      99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
      99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: SS rod in fuel plenum region (u=709) ---
6257  0  -111 112 -113 114 100 -105 lat=1 u=709 imp:n=1
     fill=-9:9 -9:9 0:0
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
      99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
      99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
      99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
      99   99   84   70   70   70   70   70   70   50   70   70   70   70   70   70   83   99   99
      99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
      99   99   84   70   70   70   70   70   70   50   70   70   70   70   70   70   83   99   99
      99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
      99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
      99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: SS rod in Zirc pin region (u=710) ---
6258  0  -111 112 -113 114 100 -105 lat=1 u=710 imp:n=1
     fill=-9:9 -9:9 0:0
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
      99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
      99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
      99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
      99   99   84   70   70   70   70   70   70   60   70   70   70   70   70   70   83   99   99
      99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
      99   99   84   70   70   70   70   70   70   60   70   70   70   70   70   70   83   99   99
      99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
      99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
      99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: SS rod in water+tubes region (u=711) ---
6259  0  -111 112 -113 114 100 -105 lat=1 u=711 imp:n=1
     fill=-9:9 -9:9 0:0
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
      99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
      99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
      99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
      99   99   84   70   70   70   70   70   70   71   70   70   70   70   70   70   83   99   99
      99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
      99   99   84   70   70   70   70   70   70   71   70   70   70   70   70   70   83   99   99
      99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
      99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
      99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: SS rod in nozzle region (u=712) ---
6260  0  -111 112 -113 114 100 -105 lat=1 u=712 imp:n=1
     fill=-9:9 -9:9 0:0
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
      99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
      99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
      99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
      99   99   84   70   70   70   70   70   70   80   70   70   70   70   70   70   83   99   99
      99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
      99   99   84   70   70   70   70   70   70   80   70   70   70   70   70   70   83   99   99
      99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
      99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
      99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c --- Core lattice: SS rod in water region (u=713) ---
6261  0  -111 112 -113 114 100 -105 lat=1 u=713 imp:n=1
     fill=-9:9 -9:9 0:0
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
      99   99   99   99   99   91   82   82   82   82   82   82   82   93   99   99   99   99   99
      99   99   99   91   82   86   70   70   70   70   70   70   70   88   82   93   99   99   99
      99   99   91   86   70   70   70   70   70   70   70   70   70   70   70   88   93   99   99
      99   99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99   99
      99   91   86   70   70   70   70   70   70   70   70   70   70   70   70   70   88   93   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99
      99   89   85   70   70   70   70   70   70   70   70   70   70   70   70   70   87   92   99
      99   99   84   70   70   70   70   70   70   70   70   70   70   70   70   70   83   99   99
      99   99   89   85   70   70   70   70   70   70   70   70   70   70   70   87   92   99   99
      99   99   99   89   81   85   70   70   70   70   70   70   70   87   81   92   99   99   99
      99   99   99   99   99   89   81   81   81   81   81   81   81   92   99   99   99   99   99
      99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99   99
c ============================================================
c --- Core lattices with BA assemblies applied ---
c ============================================================
c --- Core lattice NORMAL (u=200) ---
200  0  -111 112 -113 114 100 -105 lat=1 u=200 imp:n=1
     fill=-9:9 -9:9 0:0
     99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99
     99  99  99  99  99  91  82  82  82  82  82  82  82  93  99  99  99  99  99
     99  99  99  91  82  86  70  70  70  70  70  70  70  88  82  93  99  99  99
     99  99  91  86  70  70  70  70  70  70  70  70  70  70  70  88  93  99  99
     99  99  84  70  70  70  70  70  70 410  70  70  70  70  70  70  83  99  99
     99  91  86  70  70  70  70  70  70  70  70  70  70  70  70  70  88  93  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  89  85  70  70  70  70  70  70  70  70  70  70  70  70  70  87  92  99
     99  99  84  70  70  70  70  70  70 410  70  70  70  70  70  70  83  99  99
     99  99  89  85  70  70  70  70  70  70  70  70  70  70  70  87  92  99  99
     99  99  99  89  81  85  70  70  70  70  70  70  70  87  81  92  99  99  99
     99  99  99  99  99  89  81  81  81  81  81  81  81  92  99  99  99  99  99
     99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99
c --- Core lattice INCONEL grid (u=201) ---
201  0  -111 112 -113 114 100 -105 lat=1 u=201 imp:n=1
     fill=-9:9 -9:9 0:0
     99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99
     99  99  99  99  99  91  82  82  82  82  82  82  82  93  99  99  99  99  99
     99  99  99  91  82  86  70  70  70  70  70  70  70  88  82  93  99  99  99
     99  99  91  86  70  70  70  70  70  70  70  70  70  70  70  88  93  99  99
     99  99  84  70  70  70  70  70  70 409  70  70  70  70  70  70  83  99  99
     99  91  86  70  70  70  70  70  70  70  70  70  70  70  70  70  88  93  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  89  85  70  70  70  70  70  70  70  70  70  70  70  70  70  87  92  99
     99  99  84  70  70  70  70  70  70 409  70  70  70  70  70  70  83  99  99
     99  99  89  85  70  70  70  70  70  70  70  70  70  70  70  87  92  99  99
     99  99  99  89  81  85  70  70  70  70  70  70  70  87  81  92  99  99  99
     99  99  99  99  99  89  81  81  81  81  81  81  81  92  99  99  99  99  99
     99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99
c --- Core lattice ZIRCALOY grid (u=202) ---
202  0  -111 112 -113 114 100 -105 lat=1 u=202 imp:n=1
     fill=-9:9 -9:9 0:0
     99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99
     99  99  99  99  99  91  82  82  82  82  82  82  82  93  99  99  99  99  99
     99  99  99  91  82  86  70  70  70  70  70  70  70  88  82  93  99  99  99
     99  99  91  86  70  70  70  70  70  70  70  70  70  70  70  88  93  99  99
     99  99  84  70  70  70  70  70  70 411  70  70  70  70  70  70  83  99  99
     99  91  86  70  70  70  70  70  70  70  70  70  70  70  70  70  88  93  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  84  70  70  70  70  70  70  70  70  70  70  70  70  70  70  70  83  99
     99  89  85  70  70  70  70  70  70  70  70  70  70  70  70  70  87  92  99
     99  99  84  70  70  70  70  70  70 411  70  70  70  70  70  70  83  99  99
     99  99  89  85  70  70  70  70  70  70  70  70  70  70  70  87  92  99  99
     99  99  99  89  81  85  70  70  70  70  70  70  70  87  81  92  99  99  99
     99  99  99  99  99  89  81  81  81  81  81  81  81  92  99  99  99  99  99
     99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99  99
c --- Core lattice: Plenum, no grid (u=250) ---
250  0  -111 112 -113 114 100 -105 lat=1 u=250 imp:n=1
     fill=-9:9 -9:9 0:0
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
     99 99 99 99 99 91 82 82 82 82 82 82 82 93 99 99 99 99 99
     99 99 99 91 82 86 51 51 50 51 51 50 51 88 82 93 99 99 99
     99 99 91 86 50 51 51 50 51 50 51 51 51 51 51 88 93 99 99
     99 99 84 51 51 51 51 51 51 50 51 50 51 50 51 50 83 99 99
     99 91 86 50 50 51 51 51 51 50 51 51 51 51 51 51 88 93 99
     99 84 51 51 51 51 50 51 51 51 50 51 50 51 50 51 51 83 99
     99 84 50 51 50 51 51 50 51 50 51 51 51 51 51 50 51 83 99
     99 84 51 51 51 50 51 51 50 51 51 50 51 51 50 51 51 83 99
     99 84 50 51 50 51 50 51 50 51 51 50 51 50 50 50 51 83 99
     99 84 51 50 51 51 51 51 51 51 50 51 50 51 51 51 50 83 99
     99 84 51 51 51 51 50 51 50 51 51 51 51 50 51 51 51 83 99
     99 84 50 51 51 51 50 51 51 50 51 51 50 51 51 51 50 83 99
     99 89 85 51 51 51 51 50 51 51 50 51 51 50 51 51 87 92 99
     99 99 84 51 50 51 50 51 51 50 51 51 51 51 51 50 83 99 99
     99 99 89 85 50 51 51 51 50 51 51 50 51 50 51 87 92 99 99
     99 99 99 89 81 85 50 51 51 50 51 51 51 87 81 92 99 99 99
     99 99 99 99 99 89 81 81 81 81 81 81 81 92 99 99 99 99 99
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
c --- Core lattice: Plenum + Inconel grid (u=251) ---
251  0  -111 112 -113 114 100 -105 lat=1 u=251 imp:n=1
     fill=-9:9 -9:9 0:0
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
     99 99 99 99 99 91 82 82 82 82 82 82 82 93 99 99 99 99 99
     99 99 99 91 82 86 152 152 151 152 152 151 152 88 82 93 99 99 99
     99 99 91 86 151 152 152 151 152 151 152 152 152 152 152 88 93 99 99
     99 99 84 152 152 152 152 152 152 151 152 151 152 151 152 151 83 99 99
     99 91 86 151 151 152 152 152 152 151 152 152 152 152 152 152 88 93 99
     99 84 152 152 152 152 151 152 152 152 151 152 151 152 151 152 152 83 99
     99 84 151 152 151 152 152 151 152 151 152 152 152 152 152 151 152 83 99
     99 84 152 152 152 151 152 152 151 152 152 151 152 152 151 152 152 83 99
     99 84 151 152 151 152 151 152 151 152 152 151 152 151 151 151 152 83 99
     99 84 152 151 152 152 152 152 152 152 151 152 151 152 152 152 151 83 99
     99 84 152 152 152 152 151 152 151 152 152 152 152 151 152 152 152 83 99
     99 84 151 152 152 152 151 152 152 151 152 152 151 152 152 152 151 83 99
     99 89 85 152 152 152 152 151 152 152 151 152 152 151 152 152 87 92 99
     99 99 84 152 151 152 151 152 152 151 152 152 152 152 152 151 83 99 99
     99 99 89 85 151 152 152 152 151 152 152 151 152 151 152 87 92 99 99
     99 99 99 89 81 85 151 152 152 151 152 152 152 87 81 92 99 99 99
     99 99 99 99 99 89 81 81 81 81 81 81 81 92 99 99 99 99 99
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
c --- Core lattice: Zircaloy pin (u=260) ---
260  0  -111 112 -113 114 100 -105 lat=1 u=260 imp:n=1
     fill=-9:9 -9:9 0:0
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
     99 99 99 99 99 91 82 82 82 82 82 82 82 93 99 99 99 99 99
     99 99 99 91 82 86 61 61 60 61 61 60 61 88 82 93 99 99 99
     99 99 91 86 60 61 61 60 61 60 61 61 61 61 61 88 93 99 99
     99 99 84 61 61 61 61 61 61 60 61 60 61 60 61 60 83 99 99
     99 91 86 60 60 61 61 61 61 60 61 61 61 61 61 61 88 93 99
     99 84 61 61 61 61 60 61 61 61 60 61 60 61 60 61 61 83 99
     99 84 60 61 60 61 61 60 61 60 61 61 61 61 61 60 61 83 99
     99 84 61 61 61 60 61 61 60 61 61 60 61 61 60 61 61 83 99
     99 84 60 61 60 61 60 61 60 61 61 60 61 60 60 60 61 83 99
     99 84 61 60 61 61 61 61 61 61 60 61 60 61 61 61 60 83 99
     99 84 61 61 61 61 60 61 60 61 61 61 61 60 61 61 61 83 99
     99 84 60 61 61 61 60 61 61 60 61 61 60 61 61 61 60 83 99
     99 89 85 61 61 61 61 60 61 61 60 61 61 60 61 61 87 92 99
     99 99 84 61 60 61 60 61 61 60 61 61 61 61 61 60 83 99 99
     99 99 89 85 60 61 61 61 60 61 61 60 61 60 61 87 92 99 99
     99 99 99 89 81 85 60 61 61 60 61 61 61 87 81 92 99 99 99
     99 99 99 99 99 89 81 81 81 81 81 81 81 92 99 99 99 99 99
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
c --- Core lattice: All-water (u=270) ---
270  0  -111 112 -113 114 100 -105 lat=1 u=270 imp:n=1
     fill=-9:9 -9:9 0:0
     99 18R
     99 99 99 99 99 91 82 82 82 82 82 82 82 93 99 99 99 99 99
     99 99 99 91 82 86 70 70 70 70 70 70 70 88 82 93 99 99 99
     99 99 91 86 70 70 70 70 70 70 70 70 70 70 70 88 93 99 99
     99 99 84 70 70 70 70 70 70 70 70 70 70 70 70 70 83 99 99
     99 91 86 70 70 70 70 70 70 70 70 70 70 70 70 70 88 93 99
     99 84 70 70 70 70 70 70 70 70 70 70 70 70 70 70 70 83 99
     99 84 70 70 70 70 70 70 70 70 70 70 70 70 70 70 70 83 99
     99 84 70 70 70 70 70 70 70 70 70 70 70 70 70 70 70 83 99
     99 84 70 70 70 70 70 70 70 70 70 70 70 70 70 70 70 83 99
     99 84 70 70 70 70 70 70 70 70 70 70 70 70 70 70 70 83 99
     99 84 70 70 70 70 70 70 70 70 70 70 70 70 70 70 70 83 99
     99 84 70 70 70 70 70 70 70 70 70 70 70 70 70 70 70 83 99
     99 89 85 70 70 70 70 70 70 70 70 70 70 70 70 70 87 92 99
     99 99 84 70 70 70 70 70 70 70 70 70 70 70 70 70 83 99 99
     99 99 89 85 70 70 70 70 70 70 70 70 70 70 70 87 92 99 99
     99 99 99 89 81 85 70 70 70 70 70 70 70 87 81 92 99 99 99
     99 99 99 99 99 89 81 81 81 81 81 81 81 92 99 99 99 99 99
     99 18R
c --- Core lattice: Water-with-tubes (u=271) ---
271  0  -111 112 -113 114 100 -105 lat=1 u=271 imp:n=1
     fill=-9:9 -9:9 0:0
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
     99 99 99 99 99 91 82 82 82 82 82 82 82 93 99 99 99 99 99
     99 99 99 91 82 86 72 72 71 72 72 71 72 88 82 93 99 99 99
     99 99 91 86 71 72 72 71 72 71 72 72 72 72 72 88 93 99 99
     99 99 84 72 72 72 72 72 72 71 72 71 72 71 72 71 83 99 99
     99 91 86 71 71 72 72 72 72 71 72 72 72 72 72 72 88 93 99
     99 84 72 72 72 72 71 72 72 72 71 72 71 72 71 72 72 83 99
     99 84 71 72 71 72 72 71 72 71 72 72 72 72 72 71 72 83 99
     99 84 72 72 72 71 72 72 71 72 72 71 72 72 71 72 72 83 99
     99 84 71 72 71 72 71 72 71 72 72 71 72 71 71 71 72 83 99
     99 84 72 71 72 72 72 72 72 72 71 72 71 72 72 72 71 83 99
     99 84 72 72 72 72 71 72 71 72 72 72 72 71 72 72 72 83 99
     99 84 71 72 72 72 71 72 72 71 72 72 71 72 72 72 71 83 99
     99 89 85 72 72 72 72 71 72 72 71 72 72 71 72 72 87 92 99
     99 99 84 72 71 72 71 72 72 71 72 72 72 72 72 71 83 99 99
     99 99 89 85 71 72 72 72 71 72 72 71 72 71 72 87 92 99 99
     99 99 99 89 81 85 71 72 72 71 72 72 72 87 81 92 99 99 99
     99 99 99 99 99 89 81 81 81 81 81 81 81 92 99 99 99 99 99
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
c --- Core lattice: Nozzle/support plate (u=280) ---
280  0  -111 112 -113 114 100 -105 lat=1 u=280 imp:n=1
     fill=-9:9 -9:9 0:0
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
     99 99 99 99 99 91 82 82 82 82 82 82 82 93 99 99 99 99 99
     99 99 99 91 82 86 79 79 80 79 79 80 79 88 82 93 99 99 99
     99 99 91 86 80 79 79 80 79 80 79 79 79 79 79 88 93 99 99
     99 99 84 79 79 79 79 79 79 80 79 80 79 80 79 80 83 99 99
     99 91 86 80 80 79 79 79 79 80 79 79 79 79 79 79 88 93 99
     99 84 79 79 79 79 80 79 79 79 80 79 80 79 80 79 79 83 99
     99 84 80 79 80 79 79 80 79 80 79 79 79 79 79 80 79 83 99
     99 84 79 79 79 80 79 79 80 79 79 80 79 79 80 79 79 83 99
     99 84 80 79 80 79 80 79 80 79 79 80 79 80 80 80 79 83 99
     99 84 79 80 79 79 79 79 79 79 80 79 80 79 79 79 80 83 99
     99 84 79 79 79 79 80 79 80 79 79 79 79 80 79 79 79 83 99
     99 84 80 79 79 79 80 79 79 80 79 79 80 79 79 79 80 83 99
     99 89 85 79 79 79 79 80 79 79 80 79 79 80 79 79 87 92 99
     99 99 84 79 80 79 80 79 79 80 79 79 79 79 79 80 83 99 99
     99 99 89 85 80 79 79 79 80 79 79 80 79 80 79 87 92 99 99
     99 99 99 89 81 85 80 79 79 80 79 79 79 87 81 92 99 99 99
     99 99 99 99 99 89 81 81 81 81 81 81 81 92 99 99 99 99 99
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
c --- Core lattice: Lower nozzle + dashpot (u=281) ---
281  0  -111 112 -113 114 100 -105 lat=1 u=281 imp:n=1
     fill=-9:9 -9:9 0:0
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
     99 99 99 99 99 91 82 82 82 82 82 82 82 93 99 99 99 99 99
     99 99 99 91 82 86 182 182 181 182 182 181 182 88 82 93 99 99 99
     99 99 91 86 181 182 182 181 182 181 182 182 182 182 182 88 93 99 99
     99 99 84 182 182 182 182 182 182 181 182 181 182 181 182 181 83 99 99
     99 91 86 181 181 182 182 182 182 181 182 182 182 182 182 182 88 93 99
     99 84 182 182 182 182 181 182 182 182 181 182 181 182 181 182 182 83 99
     99 84 181 182 181 182 182 181 182 181 182 182 182 182 182 181 182 83 99
     99 84 182 182 182 181 182 182 181 182 182 181 182 182 181 182 182 83 99
     99 84 181 182 181 182 181 182 181 182 182 181 182 181 181 181 182 83 99
     99 84 182 181 182 182 182 182 182 182 181 182 181 182 182 182 181 83 99
     99 84 182 182 182 182 181 182 181 182 182 182 182 181 182 182 182 83 99
     99 84 181 182 182 182 181 182 182 181 182 182 181 182 182 182 181 83 99
     99 89 85 182 182 182 182 181 182 182 181 182 182 181 182 182 87 92 99
     99 99 84 182 181 182 181 182 182 181 182 182 182 182 182 181 83 99 99
     99 99 89 85 181 182 182 182 181 182 182 181 182 181 182 87 92 99 99
     99 99 99 89 81 85 181 182 182 181 182 182 182 87 81 92 99 99 99
     99 99 99 99 99 89 81 81 81 81 81 81 81 92 99 99 99 99 99
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
c --- Core lattice: Lower end plug + dashpot (u=282) ---
282  0  -111 112 -113 114 100 -105 lat=1 u=282 imp:n=1
     fill=-9:9 -9:9 0:0
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
     99 99 99 99 99 91 82 82 82 82 82 82 82 93 99 99 99 99 99
     99 99 99 91 82 86 63 63 62 63 63 62 63 88 82 93 99 99 99
     99 99 91 86 62 63 63 62 63 62 63 63 63 63 63 88 93 99 99
     99 99 84 63 63 63 63 63 63 62 63 62 63 62 63 62 83 99 99
     99 91 86 62 62 63 63 63 63 62 63 63 63 63 63 63 88 93 99
     99 84 63 63 63 63 62 63 63 63 62 63 62 63 62 63 63 83 99
     99 84 62 63 62 63 63 62 63 62 63 63 63 63 63 62 63 83 99
     99 84 63 63 63 62 63 63 62 63 63 62 63 63 62 63 63 83 99
     99 84 62 63 62 63 62 63 62 63 63 62 63 62 62 62 63 83 99
     99 84 63 62 63 63 63 63 63 63 62 63 62 63 63 63 62 83 99
     99 84 63 63 63 63 62 63 62 63 63 63 63 62 63 63 63 83 99
     99 84 62 63 63 63 62 63 63 62 63 63 62 63 63 63 62 83 99
     99 89 85 63 63 63 63 62 63 63 62 63 63 62 63 63 87 92 99
     99 99 84 63 62 63 62 63 63 62 63 63 63 63 63 62 83 99 99
     99 99 89 85 62 63 63 63 62 63 63 62 63 62 63 87 92 99 99
     99 99 99 89 81 85 62 63 63 62 63 63 63 87 81 92 99 99 99
     99 99 99 99 99 89 81 81 81 81 81 81 81 92 99 99 99 99 99
     99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99 99
c ============================================================
c --- ROOT UNIVERSE cells (axially stacked grid regions) ---
c ============================================================
c --- Bottom of core: water below support plate ---
6900  0  -121 122 -123 124 -305 100 -590    fill=270 imp:n=1
c --- Support plate region (SPN material, no GT tubes yet) ---
6901  0  -121 122 -123 124 -305 590 -591    fill=280 imp:n=1
c --- Lower nozzle region (SPN pins + GT dashpot tubes) ---
6902  0  -121 122 -123 124 -305 591 -592    fill=281 imp:n=1
c --- Fuel rod lower end plug (Zirc pins + GT dashpot tubes) ---
6903  0  -121 122 -123 124 -305 592 -600    fill=282 imp:n=1
c --- Active fuel below Grid 1, no grid spacer ---
6904  0  -121 122 -123 124 -305 600 -601    fill=200 imp:n=1
c  Below Grid 1 - no RCCA
7001  0  -121 122 -123 124 -305 601 -701    fill=201 imp:n=1
c  Grid 1 Inconel below RCCA rod bottom
7002  0  -121 122 -123 124 -305 701 -602    fill=700 imp:n=1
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
7017  0  -121 122 -123 124 -305 614 -615    fill=704 imp:n=1
c  Between Grid 7 and fuel top + RCCA B4C
7018  0  -121 122 -123 124 -305 615 -704    fill=706 imp:n=1
c  RCCA spacer region (fuel top to spacer top)
7019  0  -121 122 -123 124 -305 704 -616    fill=707 imp:n=1
c  RCCA plenum (spacer top to Grid 8 bottom)
7020  0  -121 122 -123 124 -305 616 -617    fill=708 imp:n=1
c  Grid 8 Inconel + RCCA plenum
7021  0  -121 122 -123 124 -305 617 -705    fill=707 imp:n=1
c  RCCA plenum (Grid 8 top to plenum top)
7022  0  -121 122 -123 124 -305 705 -618    fill=709 imp:n=1
c  RCCA SS rod in fuel plenum region
7023  0  -121 122 -123 124 -305 618 -619    fill=710 imp:n=1
c  RCCA SS rod in Zirc pin region
7024  0  -121 122 -123 124 -305 619 -620    fill=711 imp:n=1
c  RCCA SS rod in water+tubes region
7025  0  -121 122 -123 124 -305 620 -621    fill=712 imp:n=1
c  RCCA SS rod in nozzle region
7026  0  -121 122 -123 124 -305 621 -105    fill=713 imp:n=1
c Core barrel (SS304)
305  5  -8.03   -306 305 100 -105 imp:n=64
c Inner downcomer
306  4  -0.740  -307 306 100 -105 imp:n=64
c Neutron Shield Panels
3071 5  -8.03  -308 307 100 -105 +401 -402 imp:n=1
3072 5  -8.03  -308 307 100 -105 -401 +402 imp:n=1
3073 5  -8.03  -308 307 100 -105 +403 -404 imp:n=1
3074 5  -8.03  -308 307 100 -105 -403 +404 imp:n=1
3075 4  -0.740 -308 307 100 -105 #3071 #3072 #3073 #3074 imp:n=64
c Outer downcomer
308  4  -0.740  -309 308 100 -105 imp:n=128
c RPV liner (SS304)
309  5  -8.03   -310 309 100 -105 imp:n=256
c Reactor Pressure Vessel 
310  6  -7.80   -311 310 100 -105 imp:n=512
c Air gap outside RPV
311  14 -0.001   -312 311 100 -105  #9901  #9902  imp:n=1028
c Dectectors 
9901  20  -2.760E-02  -901  903 -904  imp:n=1028  $ BF3 North detector (faces H3)
9902  20  -2.760E-02  -902  903 -904  imp:n=1028  $ BF3 South detector (faces H13)
c Outside world
999  0          312:-100:105 imp:n=0

c =============================================================================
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
311  cz 241.300
312  cz 250.000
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
c Dectectors
901  c/z   0.0   245.65   3.825   $ North BF3 detector cylinder (d=76.5 mm)
902  c/z   0.0  -245.65   3.825   $ South BF3 detector cylinder (d=76.5 mm)
903  pz   173.908   $ Detector bottom (3 ft centered on fuel midpoint z=219.628)
904  pz   265.348   $ Detector top

c =============================================================================
c DATA CARDS
c =============================================================================
c Material 1: 3.1% UO2 (10.30 g/cc)
m1   92235.10c  0.01025
     92238.10c  0.31614
      8016.10c  0.67361
c Material 2: 2.4% UO2 (10.30 g/cc)
m2   92235.10c  0.00793
     92238.10c  0.31846
      8016.10c  0.67361
c Material 3: 1.6% UO2 (10.31 g/cc)
m3   92235.10c  0.00529
     92238.10c  0.32111
      8016.10c  0.67361
c Material 4: Borated water (975 ppm, 0.740 g/cc)
m4    1001.10c  0.66622
      8016.10c  0.33311
      5010.10c  0.00014
      5011.10c  0.00053
c Material 5: SS304 (8.03 g/cc)
m5   26054.10c  0.03937
     26056.10c  0.61812
     26057.10c  0.01431
     26058.10c  0.00189
     24050.10c  0.00810
     24052.10c  0.15606
     24053.10c  0.01775
     24054.10c  0.00444
     28058.10c  0.07564
     28060.10c  0.02917
     28061.10c  0.00122
     28062.10c  0.00399
     28064.10c  0.00100
     25055.10c  0.02218
     14028.10c  0.00621
     14029.10c  0.00033
     14030.10c  0.00022
c Material 6: Carbon steel (7.80 g/cc)
m6   26054.10c  0.05760
     26056.10c  0.90437
     26057.10c  0.02089
     26058.10c  0.00274
      6012.10c  0.00274
     25055.10c  0.00761
     14028.10c  0.00375
     14029.10c  0.00020
     14030.10c  0.00010
c Material 7: Zircaloy-4 (6.55 g/cc)
m7   8016.10c  -0.00124999
     24050.10c -0.00004173
     24052.10c -0.00083700
     24053.10c -0.00009673
     24054.10c -0.00002453
     26054.10c -0.00011855
     26056.10c -0.00192994
     26057.10c -0.00004537
     26058.10c -0.00000614
     40090.10c -0.49751365
     40091.10c -0.10970120
     40092.10c -0.16902317
     40094.10c -0.17553137
     40096.10c -0.02888061
     50112.10c -0.00013259
     50114.10c -0.00009183
     50115.10c -0.00004772
     50116.10c -0.00205848
     50117.10c -0.00109666
     50118.10c -0.00348802
     50119.10c -0.00124757
     50120.10c -0.00477151
     50122.10c -0.00068939
     50124.10c -0.00087624
c Material 8: Helium (0.0016 g/cc)
m8   2004.10c   1.000000
c Material 9: Air (0.000616 g/cc)
m9   8016.10c  0.209000
     7014.10c  0.780900
     18040.10c 0.009330
     6012.10c  0.000270
c Material 10: Inconel 718 (8.19 g/cc)
m10  28058.10c  0.29820   $ Ni-58
     28060.10c  0.11498   $ Ni-60
     28061.10c  0.00500   $ Ni-61
     28062.10c  0.01590   $ Ni-62
     28064.10c  0.00406   $ Ni-64
     24050.10c  0.00759   $ Cr-50
     24052.10c  0.14643   $ Cr-52
     24053.10c  0.01660   $ Cr-53
     24054.10c  0.00413   $ Cr-54
     26054.10c  0.01197   $ Fe-54
     26056.10c  0.18791   $ Fe-56
     26057.10c  0.00434   $ Fe-57
     26058.10c  0.00058   $ Fe-58
     41093.10c  0.02692   $ Nb-93
     42092.10c  0.00389   $ Mo-92
     42094.10c  0.00244   $ Mo-94
     42095.10c  0.00421   $ Mo-90
     42096.10c  0.00442   $ Mo-96
     42097.10c  0.00254   $ Mo-97
     42098.10c  0.00644   $ Mo-98
     42100.10c  0.00258   $ Mo-100
     13027.10c  0.01678   $ Al-27
     22046.10c  0.00130   $ Ti-46
     22047.10c  0.00117   $ Ti-47
     22048.10c  0.01161   $ Ti-48
     22049.10c  0.00085   $ Ti-49
     22050.10c  0.00082   $ Ti-50
     27059.10c  0.00900   $ Co-59
     29063.10c  0.00207   $ Cu-63
     29065.10c  0.00092   $ Cu-65
     14028.10c  0.00244   $ Si-28
     14029.10c  0.00012   $ Si-29
     14030.10c  0.00008   $ Si-30
     25055.10c  0.00186   $ Mn-55
c Material 11: Borosilicate Glass
m11  8016.10c   6.51090e-01  $ O
     14028.10c   2.22899e-01  $ Si-28
     14029.10c   1.13215e-02  $ Si-29
     14030.10c   7.47260e-03  $ Si-30
     13027.10c   2.42400e-02  $ Al-27
     5010.10c   1.34800e-02  $ B-10
     5011.10c   5.47400e-02  $ B-11
c Material 12: Ag-In-Cd (10.16 g/cc)
m12  47107.10c  4.19350e-01  $ Ag-107 (51.839%)
     47109.10c  3.89727e-01  $ Ag-109 (48.161%)
     49113.10c  6.17890e-03  $ In-113 (4.29%)
     49115.10c  1.36291e-01  $ In-115 (95.71%)
     48106.10c  6.06250e-04  $ Cd-106 (1.25%)
     48108.10c  4.31250e-04  $ Cd-108 (0.89%)
     48110.10c  6.05350e-03  $ Cd-110 (12.49%)
     48111.10c  6.19750e-03  $ Cd-111 (12.80%)
     48112.10c  1.16825e-02  $ Cd-112 (24.13%)
     48113.10c  5.91550e-03  $ Cd-113 (12.22%)
     48114.10c  1.39128e-02  $ Cd-114 (28.73%)
     48116.10c  3.62650e-03  $ Cd-116 (7.49%)
c Material 13: B4C (1.76 g/cc)
m13  5010.10c   1.59180e-01  $ B-10 (19.9% of B)
     5011.10c   6.40720e-01  $ B-11 (80.1% of B)
     6012.10c   2.00100e-01  $ C
m14   6012 -1.24000E-04
      7014 -7.52324E-01
      7015 -2.94416E-03
      8016 -2.31687E-01
      8017 -9.36043E-05
     18036 -3.85273E-05
     18038 -7.66726E-06
     18040 -1.27808E-02
     NLIB=10c
c Material 20: BF3 detector gas (natural boron, 10 atm)
m20  5010.10c  0.04975
     5011.10c  0.20025
     9019.10c  0.75000
c =============================================================================
c RUN CONTROL
c =============================================================================
mode n
c kcode 10000 1.0 50 150
c F4:n  9901  9902
c FM4  -1  20  107
c ksrc   0.0   107.518  219.628
c        0.63  107.518  219.628
c       -0.63  107.518  219.628
c        0.0  -107.518  219.628
c        0.63 -107.518  219.628
c       -0.63 -107.518  219.628
c mt4 lwtr.20t
c dbcn 17j 1
f4:n 9901 9902       $tally the average neutron flux in the detector
sdef erg=d1 pos=d2
sp1 -3 1.025 2.926 $watt fission spectium for cf-252
si2 L 0 111.3 235    0 -111.3 235   $two source positions
sp2   1.0            1.0    $even probabilities
WWG 4 0 0.5 0
Mesh GEOM=RZT  ORIGIN= 0 0 0 &
   IMESH= 70 250 &
   IINTS= 4 28 &
   JMESH = 130 330 460&
   JINTS = 1 5 1&
   KMESH = 1 &
   KINTS = 26 &
   REF= 0 111 .25 
CTME 40        $terminate after ### minutes
c WWP:N 15 3 J J -1 J J J 0 0 0 
print 120
