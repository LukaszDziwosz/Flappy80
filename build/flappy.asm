; Compiled with 1.32.273
--------------------------------------------------------------------
startup: ; startup
1c01 : 0b __ __ INV
1c02 : 1c __ __ INV
1c03 : 0a __ __ ASL
1c04 : 00 __ __ BRK
1c05 : 9e __ __ INV
1c06 : 37 __ __ INV
1c07 : 31 38 __ AND ($38),y 
1c09 : 31 00 __ AND ($00),y 
1c0b : 00 __ __ BRK
1c0c : 00 __ __ BRK
1c0d : a9 0e __ LDA #$0e
1c0f : 8d 00 ff STA $ff00 
1c12 : ba __ __ TSX
1c13 : 8e 33 42 STX $4233 ; (spentry + 0)
1c16 : a2 44 __ LDX #$44
1c18 : a0 5e __ LDY #$5e
1c1a : a9 00 __ LDA #$00
1c1c : 85 19 __ STA IP + 0 
1c1e : 86 1a __ STX IP + 1 
1c20 : e0 83 __ CPX #$83
1c22 : f0 0b __ BEQ $1c2f ; (startup + 46)
1c24 : 91 19 __ STA (IP + 0),y 
1c26 : c8 __ __ INY
1c27 : d0 fb __ BNE $1c24 ; (startup + 35)
1c29 : e8 __ __ INX
1c2a : d0 f2 __ BNE $1c1e ; (startup + 29)
1c2c : 91 19 __ STA (IP + 0),y 
1c2e : c8 __ __ INY
1c2f : c0 4d __ CPY #$4d
1c31 : d0 f9 __ BNE $1c2c ; (startup + 43)
1c33 : a9 00 __ LDA #$00
1c35 : a2 f7 __ LDX #$f7
1c37 : d0 03 __ BNE $1c3c ; (startup + 59)
1c39 : 95 00 __ STA $00,x 
1c3b : e8 __ __ INX
1c3c : e0 f7 __ CPX #$f7
1c3e : d0 f9 __ BNE $1c39 ; (startup + 56)
1c40 : a9 c2 __ LDA #$c2
1c42 : 85 23 __ STA SP + 0 
1c44 : a9 bf __ LDA #$bf
1c46 : 85 24 __ STA SP + 1 
1c48 : 20 80 1c JSR $1c80 ; (main.s1 + 0)
1c4b : a9 4c __ LDA #$4c
1c4d : 85 54 __ STA $54 
1c4f : a9 00 __ LDA #$00
1c51 : 85 13 __ STA P6 
1c53 : 85 1a __ STA IP + 1 
1c55 : a9 1b __ LDA #$1b
1c57 : 85 18 __ STA P11 
1c59 : a9 19 __ LDA #$19
1c5b : 85 16 __ STA P9 
1c5d : 60 __ __ RTS
--------------------------------------------------------------------
main: ; main()->i16
; 926, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s1:
1c80 : a2 0b __ LDX #$0b
1c82 : b5 53 __ LDA T1 + 0,x 
1c84 : 9d c4 bf STA $bfc4,x ; (main@stack + 0)
1c87 : ca __ __ DEX
1c88 : 10 f8 __ BPL $1c82 ; (main.s1 + 2)
.s4:
1c8a : a9 01 __ LDA #$01
1c8c : 8d 34 42 STA $4234 ; (giocharmap + 0)
1c8f : 20 a2 20 JSR $20a2 ; (dispmode80col.s4 + 0)
1c92 : a9 01 __ LDA #$01
1c94 : 85 cc __ STA $cc 
1c96 : 20 aa 20 JSR $20aa ; (sound_init.s4 + 0)
1c99 : a9 93 __ LDA #$93
1c9b : 20 d2 ff JSR $ffd2 
1c9e : 78 __ __ SEI
1c9f : ad 11 d0 LDA $d011 
1ca2 : 29 7f __ AND #$7f
1ca4 : 85 55 __ STA T3 + 0 
1ca6 : 29 6f __ AND #$6f
1ca8 : 8d 11 d0 STA $d011 
1cab : ad 30 d0 LDA $d030 
1cae : 85 59 __ STA T8 + 0 
1cb0 : ad 00 dc LDA $dc00 
1cb3 : 85 5a __ STA T9 + 0 
1cb5 : ad 02 dc LDA $dc02 
1cb8 : 85 5b __ STA T10 + 0 
1cba : ad 03 dc LDA $dc03 
1cbd : 85 5c __ STA T11 + 0 
1cbf : a9 01 __ LDA #$01
1cc1 : 8d 30 d0 STA $d030 
1cc4 : a9 ff __ LDA #$ff
1cc6 : 8d 02 dc STA $dc02 
1cc9 : a9 00 __ LDA #$00
1ccb : 8d 03 dc STA $dc03 
1cce : ad 0e dd LDA $dd0e 
1cd1 : 85 5d __ STA T12 + 0 
1cd3 : a9 ff __ LDA #$ff
1cd5 : 8d 04 dd STA $dd04 
1cd8 : 8d 05 dd STA $dd05 
1cdb : 8d 5e 44 STA $445e ; (set_pose[0][0] + 0)
1cde : 8d 5f 44 STA $445f ; (set_pose[0][0] + 1)
1ce1 : 8d 60 44 STA $4460 ; (set_pose[0][0] + 2)
1ce4 : 8d 61 44 STA $4461 ; (set_pose[0][0] + 3)
1ce7 : 8d 62 44 STA $4462 ; (set_pose[0][0] + 4)
1cea : 8d 63 44 STA $4463 ; (set_pose[0][0] + 5)
1ced : 8d 64 44 STA $4464 ; (set_pose[0][0] + 6)
1cf0 : 8d 65 44 STA $4465 ; (set_pose[0][0] + 7)
1cf3 : a9 11 __ LDA #$11
1cf5 : 8d 0e dd STA $dd0e 
1cf8 : a2 00 __ LDX #$00
.l5:
1cfa : 8e 00 d6 STX $d600 
.l6:
1cfd : 2c 00 d6 BIT $d600 
1d00 : 10 fb __ BPL $1cfd ; (main.l6 + 0)
.s7:
1d02 : ad 01 d6 LDA $d601 
1d05 : 9d 66 44 STA $4466,x ; (saved_regs[0] + 0)
1d08 : e8 __ __ INX
1d09 : e0 25 __ CPX #$25
1d0b : 90 ed __ BCC $1cfa ; (main.l5 + 0)
.s8:
1d0d : a9 22 __ LDA #$22
1d0f : 8d 00 d6 STA $d600 
.l9:
1d12 : 2c 00 d6 BIT $d600 
1d15 : 10 fb __ BPL $1d12 ; (main.l9 + 0)
.s10:
1d17 : a9 80 __ LDA #$80
1d19 : 8d 01 d6 STA $d601 
1d1c : a9 00 __ LDA #$00
1d1e : a2 20 __ LDX #$20
1d20 : 20 f4 20 JSR $20f4 ; (vdc_mem_addr.s4 + 0)
1d23 : a9 8b __ LDA #$8b
1d25 : 85 53 __ STA T1 + 0 
1d27 : a0 00 __ LDY #$00
1d29 : a2 00 __ LDX #$00
.l11:
1d2b : 2c 00 d6 BIT $d600 
1d2e : 10 fb __ BPL $1d2b ; (main.l11 + 0)
.s12:
1d30 : 8a __ __ TXA
1d31 : 18 __ __ CLC
1d32 : 69 44 __ ADC #$44
1d34 : 85 54 __ STA T1 + 1 
1d36 : ad 01 d6 LDA $d601 
1d39 : 91 53 __ STA (T1 + 0),y 
1d3b : c8 __ __ INY
1d3c : d0 01 __ BNE $1d3f ; (main.s108 + 0)
.s107:
1d3e : e8 __ __ INX
.s108:
1d3f : e0 0f __ CPX #$0f
1d41 : d0 e8 __ BNE $1d2b ; (main.l11 + 0)
.s103:
1d43 : 98 __ __ TYA
1d44 : d0 e5 __ BNE $1d2b ; (main.l11 + 0)
.s13:
1d46 : a9 1c __ LDA #$1c
1d48 : 8d 00 d6 STA $d600 
1d4b : ad 82 44 LDA $4482 ; (saved_regs[0] + 28)
1d4e : 29 0f __ AND #$0f
1d50 : 09 30 __ ORA #$30
1d52 : 85 56 __ STA T4 + 0 
.l14:
1d54 : 2c 00 d6 BIT $d600 
1d57 : 10 fb __ BPL $1d54 ; (main.l14 + 0)
.s15:
1d59 : 8d 01 d6 STA $d601 
1d5c : 20 14 21 JSR $2114 ; (make_shapes.s4 + 0)
1d5f : 20 7d 22 JSR $227d ; (make_poses.s4 + 0)
1d62 : a9 00 __ LDA #$00
1d64 : a2 20 __ LDX #$20
1d66 : 86 58 __ STX T5 + 1 
1d68 : 20 f4 20 JSR $20f4 ; (vdc_mem_addr.s4 + 0)
1d6b : a9 00 __ LDA #$00
1d6d : 85 5e __ STA T13 + 0 
.l16:
1d6f : 20 f7 22 JSR $22f7 ; (pipe_shapes.s4 + 0)
1d72 : a9 00 __ LDA #$00
1d74 : a6 58 __ LDX T5 + 1 
1d76 : 20 f4 20 JSR $20f4 ; (vdc_mem_addr.s4 + 0)
1d79 : a9 00 __ LDA #$00
1d7b : 85 43 __ STA T0 + 0 
.l17:
1d7d : 0a __ __ ASL
1d7e : 85 53 __ STA T1 + 0 
1d80 : a9 00 __ LDA #$00
1d82 : 2a __ __ ROL
1d83 : 06 53 __ ASL T1 + 0 
1d85 : 2a __ __ ROL
1d86 : 06 53 __ ASL T1 + 0 
1d88 : 2a __ __ ROL
1d89 : aa __ __ TAX
1d8a : a9 8b __ LDA #$8b
1d8c : 65 53 __ ADC T1 + 0 
1d8e : 85 53 __ STA T1 + 0 
1d90 : 8a __ __ TXA
1d91 : 69 53 __ ADC #$53
1d93 : 85 54 __ STA T1 + 1 
1d95 : a0 00 __ LDY #$00
.l106:
1d97 : b1 53 __ LDA (T1 + 0),y 
.l18:
1d99 : 2c 00 d6 BIT $d600 
1d9c : 10 fb __ BPL $1d99 ; (main.l18 + 0)
.s19:
1d9e : 8d 01 d6 STA $d601 
1da1 : c8 __ __ INY
1da2 : c0 08 __ CPY #$08
1da4 : 90 f1 __ BCC $1d97 ; (main.l106 + 0)
.s20:
1da6 : a2 08 __ LDX #$08
.l21:
1da8 : 2c 00 d6 BIT $d600 
1dab : 10 fb __ BPL $1da8 ; (main.l21 + 0)
.s22:
1dad : a9 00 __ LDA #$00
1daf : 8d 01 d6 STA $d601 
1db2 : ca __ __ DEX
1db3 : d0 f3 __ BNE $1da8 ; (main.l21 + 0)
.s23:
1db5 : e6 43 __ INC T0 + 0 
1db7 : a5 43 __ LDA T0 + 0 
1db9 : c9 f0 __ CMP #$f0
1dbb : d0 c0 __ BNE $1d7d ; (main.l17 + 0)
.s24:
1dbd : a5 58 __ LDA T5 + 1 
1dbf : 69 1f __ ADC #$1f
1dc1 : 85 58 __ STA T5 + 1 
1dc3 : e6 5e __ INC T13 + 0 
1dc5 : a5 5e __ LDA T13 + 0 
1dc7 : c9 04 __ CMP #$04
1dc9 : 90 a4 __ BCC $1d6f ; (main.l16 + 0)
.s25:
1dcb : 8e 00 d6 STX $d600 
.l26:
1dce : 2c 00 d6 BIT $d600 
1dd1 : 10 fb __ BPL $1dce ; (main.l26 + 0)
.s27:
1dd3 : a9 7e __ LDA #$7e
1dd5 : 8d 01 d6 STA $d601 
1dd8 : a9 02 __ LDA #$02
1dda : 8d 00 d6 STA $d600 
.l28:
1ddd : 2c 00 d6 BIT $d600 
1de0 : 10 fb __ BPL $1ddd ; (main.l28 + 0)
.s29:
1de2 : a9 66 __ LDA #$66
1de4 : 8d 01 d6 STA $d601 
1de7 : a9 03 __ LDA #$03
1de9 : 8d 00 d6 STA $d600 
.l30:
1dec : 2c 00 d6 BIT $d600 
1def : 10 fb __ BPL $1dec ; (main.l30 + 0)
.s31:
1df1 : a9 49 __ LDA #$49
1df3 : 8d 01 d6 STA $d601 
1df6 : a9 04 __ LDA #$04
1df8 : 8d 00 d6 STA $d600 
.l32:
1dfb : 2c 00 d6 BIT $d600 
1dfe : 10 fb __ BPL $1dfb ; (main.l32 + 0)
.s33:
1e00 : a9 20 __ LDA #$20
1e02 : 8d 01 d6 STA $d601 
1e05 : a9 05 __ LDA #$05
1e07 : 8d 00 d6 STA $d600 
.l34:
1e0a : 2c 00 d6 BIT $d600 
1e0d : 10 fb __ BPL $1e0a ; (main.l34 + 0)
.s35:
1e0f : 8e 01 d6 STX $d601 
1e12 : a9 07 __ LDA #$07
1e14 : 8d 00 d6 STA $d600 
.l36:
1e17 : 2c 00 d6 BIT $d600 
1e1a : 10 fb __ BPL $1e17 ; (main.l36 + 0)
.s37:
1e1c : a9 1d __ LDA #$1d
1e1e : 8d 01 d6 STA $d601 
1e21 : a9 08 __ LDA #$08
1e23 : 8d 00 d6 STA $d600 
.l38:
1e26 : 2c 00 d6 BIT $d600 
1e29 : 10 fb __ BPL $1e26 ; (main.l38 + 0)
.s39:
1e2b : 8e 01 d6 STX $d601 
1e2e : a9 0c __ LDA #$0c
1e30 : 8d 00 d6 STA $d600 
.l40:
1e33 : 2c 00 d6 BIT $d600 
1e36 : 10 fb __ BPL $1e33 ; (main.l40 + 0)
.s41:
1e38 : 8e 01 d6 STX $d601 
1e3b : a9 0d __ LDA #$0d
1e3d : 8d 00 d6 STA $d600 
.l42:
1e40 : 2c 00 d6 BIT $d600 
1e43 : 10 fb __ BPL $1e40 ; (main.l42 + 0)
.s43:
1e45 : 8e 01 d6 STX $d601 
1e48 : a9 14 __ LDA #$14
1e4a : 8d 00 d6 STA $d600 
.l44:
1e4d : 2c 00 d6 BIT $d600 
1e50 : 10 fb __ BPL $1e4d ; (main.l44 + 0)
.s45:
1e52 : a9 08 __ LDA #$08
1e54 : 8d 01 d6 STA $d601 
1e57 : a9 15 __ LDA #$15
1e59 : 8d 00 d6 STA $d600 
.l46:
1e5c : 2c 00 d6 BIT $d600 
1e5f : 10 fb __ BPL $1e5c ; (main.l46 + 0)
.s47:
1e61 : 8e 01 d6 STX $d601 
1e64 : a9 1c __ LDA #$1c
1e66 : 8d 00 d6 STA $d600 
.l48:
1e69 : 2c 00 d6 BIT $d600 
1e6c : 10 fb __ BPL $1e69 ; (main.l48 + 0)
.s49:
1e6e : a5 56 __ LDA T4 + 0 
1e70 : 8d 01 d6 STA $d601 
1e73 : a9 01 __ LDA #$01
1e75 : 8d 00 d6 STA $d600 
.l50:
1e78 : 2c 00 d6 BIT $d600 
1e7b : 10 fb __ BPL $1e78 ; (main.l50 + 0)
.s51:
1e7d : a9 50 __ LDA #$50
1e7f : 8d 01 d6 STA $d601 
1e82 : a9 06 __ LDA #$06
1e84 : 8d 00 d6 STA $d600 
.l52:
1e87 : 2c 00 d6 BIT $d600 
1e8a : 10 fb __ BPL $1e87 ; (main.l52 + 0)
.s53:
1e8c : a9 19 __ LDA #$19
1e8e : 8d 01 d6 STA $d601 
1e91 : a9 09 __ LDA #$09
1e93 : 8d 00 d6 STA $d600 
.l54:
1e96 : 2c 00 d6 BIT $d600 
1e99 : 10 fb __ BPL $1e96 ; (main.l54 + 0)
.s55:
1e9b : a9 07 __ LDA #$07
1e9d : 8d 01 d6 STA $d601 
1ea0 : a9 17 __ LDA #$17
1ea2 : 8d 00 d6 STA $d600 
.l56:
1ea5 : 2c 00 d6 BIT $d600 
1ea8 : 10 fb __ BPL $1ea5 ; (main.l56 + 0)
.s57:
1eaa : a9 07 __ LDA #$07
1eac : 8d 01 d6 STA $d601 
1eaf : a9 16 __ LDA #$16
1eb1 : 8d 00 d6 STA $d600 
.l58:
1eb4 : 2c 00 d6 BIT $d600 
1eb7 : 10 fb __ BPL $1eb4 ; (main.l58 + 0)
.s59:
1eb9 : a9 78 __ LDA #$78
1ebb : 8d 01 d6 STA $d601 
1ebe : a9 0a __ LDA #$0a
1ec0 : 8d 00 d6 STA $d600 
.l60:
1ec3 : 2c 00 d6 BIT $d600 
1ec6 : 10 fb __ BPL $1ec3 ; (main.l60 + 0)
.s61:
1ec8 : a9 20 __ LDA #$20
1eca : 8d 01 d6 STA $d601 
1ecd : a9 18 __ LDA #$18
1ecf : 8d 00 d6 STA $d600 
.l62:
1ed2 : 2c 00 d6 BIT $d600 
1ed5 : 10 fb __ BPL $1ed2 ; (main.l62 + 0)
.s63:
1ed7 : a9 80 __ LDA #$80
1ed9 : 8d 01 d6 STA $d601 
1edc : a9 19 __ LDA #$19
1ede : 8d 00 d6 STA $d600 
.l64:
1ee1 : 2c 00 d6 BIT $d600 
1ee4 : 10 fb __ BPL $1ee1 ; (main.l64 + 0)
.s65:
1ee6 : a9 47 __ LDA #$47
1ee8 : 8d 01 d6 STA $d601 
1eeb : a9 1b __ LDA #$1b
1eed : 8d 00 d6 STA $d600 
.l66:
1ef0 : 2c 00 d6 BIT $d600 
1ef3 : 10 fb __ BPL $1ef0 ; (main.l66 + 0)
.s67:
1ef5 : 8e 01 d6 STX $d601 
1ef8 : a9 1a __ LDA #$1a
1efa : 8d 00 d6 STA $d600 
.l68:
1efd : 2c 00 d6 BIT $d600 
1f00 : 10 fb __ BPL $1efd ; (main.l68 + 0)
.s69:
1f02 : 86 54 __ STX T1 + 1 
1f04 : a9 06 __ LDA #$06
1f06 : 8d 01 d6 STA $d601 
1f09 : a0 00 __ LDY #$00
.l105:
1f0b : 98 __ __ TYA
1f0c : 9d 0b 5b STA $5b0b,x ; (row_addr[0] + 0)
1f0f : 18 __ __ CLC
1f10 : 69 50 __ ADC #$50
1f12 : a8 __ __ TAY
1f13 : a5 54 __ LDA T1 + 1 
1f15 : 9d 0c 5b STA $5b0c,x ; (row_addr[0] + 1)
1f18 : 69 00 __ ADC #$00
1f1a : 85 54 __ STA T1 + 1 
1f1c : e8 __ __ INX
1f1d : e8 __ __ INX
1f1e : e0 32 __ CPX #$32
1f20 : d0 e9 __ BNE $1f0b ; (main.l105 + 0)
.s70:
1f22 : a9 00 __ LDA #$00
1f24 : 85 56 __ STA T4 + 0 
1f26 : 8d 3d 5b STA $5b3d ; (state + 0)
1f29 : a9 01 __ LDA #$01
1f2b : 85 17 __ STA P10 
1f2d : 20 e0 23 JSR $23e0 ; (reset_game.s1 + 0)
1f30 : 20 1c 2b JSR $2b1c ; (banner.s4 + 0)
.l71:
1f33 : a5 56 __ LDA T4 + 0 
1f35 : 85 57 __ STA T5 + 0 
1f37 : f0 04 __ BEQ $1f3d ; (main.s102 + 0)
.s72:
1f39 : a2 10 __ LDX #$10
1f3b : d0 04 __ BNE $1f41 ; (main.s73 + 0)
.s102:
1f3d : a2 00 __ LDX #$00
1f3f : 86 56 __ STX T4 + 0 
.s73:
1f41 : a9 00 __ LDA #$00
1f43 : 85 43 __ STA T0 + 0 
1f45 : 20 f4 20 JSR $20f4 ; (vdc_mem_addr.s4 + 0)
1f48 : a9 5b __ LDA #$5b
1f4a : 85 44 __ STA T0 + 1 
1f4c : a0 f9 __ LDY #$f9
.l74:
1f4e : b1 43 __ LDA (T0 + 0),y 
.l75:
1f50 : 2c 00 d6 BIT $d600 
1f53 : 10 fb __ BPL $1f50 ; (main.l75 + 0)
.s76:
1f55 : 8d 01 d6 STA $d601 
1f58 : c8 __ __ INY
1f59 : d0 02 __ BNE $1f5d ; (main.s110 + 0)
.s109:
1f5b : e6 44 __ INC T0 + 1 
.s110:
1f5d : c0 c9 __ CPY #$c9
1f5f : d0 ed __ BNE $1f4e ; (main.l74 + 0)
.s101:
1f61 : a5 44 __ LDA T0 + 1 
1f63 : c9 63 __ CMP #$63
1f65 : d0 e7 __ BNE $1f4e ; (main.l74 + 0)
.s77:
1f67 : a5 57 __ LDA T5 + 0 
1f69 : f0 04 __ BEQ $1f6f ; (main.s111 + 0)
.s112:
1f6b : a2 18 __ LDX #$18
1f6d : d0 02 __ BNE $1f71 ; (main.s113 + 0)
.s111:
1f6f : a2 08 __ LDX #$08
.s113:
1f71 : a9 00 __ LDA #$00
1f73 : 20 f4 20 JSR $20f4 ; (vdc_mem_addr.s4 + 0)
1f76 : a9 63 __ LDA #$63
1f78 : 85 44 __ STA T0 + 1 
1f7a : a0 c9 __ LDY #$c9
.l78:
1f7c : b1 43 __ LDA (T0 + 0),y 
.l79:
1f7e : 2c 00 d6 BIT $d600 
1f81 : 10 fb __ BPL $1f7e ; (main.l79 + 0)
.s80:
1f83 : 8d 01 d6 STA $d601 
1f86 : c8 __ __ INY
1f87 : d0 02 __ BNE $1f8b ; (main.s115 + 0)
.s114:
1f89 : e6 44 __ INC T0 + 1 
.s115:
1f8b : c0 99 __ CPY #$99
1f8d : d0 ed __ BNE $1f7c ; (main.l78 + 0)
.s100:
1f8f : a5 44 __ LDA T0 + 1 
1f91 : c9 6b __ CMP #$6b
1f93 : d0 e7 __ BNE $1f7c ; (main.l78 + 0)
.s81:
1f95 : e6 56 __ INC T4 + 0 
1f97 : a5 56 __ LDA T4 + 0 
1f99 : c9 02 __ CMP #$02
1f9b : 90 96 __ BCC $1f33 ; (main.l71 + 0)
.s82:
1f9d : a9 00 __ LDA #$00
1f9f : 85 0f __ STA P2 
1fa1 : 85 10 __ STA P3 
1fa3 : a9 d0 __ LDA #$d0
1fa5 : 85 11 __ STA P4 
1fa7 : a9 6b __ LDA #$6b
1fa9 : 85 0e __ STA P1 
1fab : a9 07 __ LDA #$07
1fad : 85 12 __ STA P5 
1faf : a9 99 __ LDA #$99
1fb1 : 85 0d __ STA P0 
1fb3 : 20 d4 27 JSR $27d4 ; (memset.s4 + 0)
1fb6 : a9 00 __ LDA #$00
1fb8 : 8d 0a 83 STA $830a ; (dirty_count + 0)
1fbb : 8d 0b 83 STA $830b ; (dirty_count + 1)
1fbe : 8d 57 5b STA $5b57 ; (redrawn + 0)
1fc1 : 20 58 2d JSR $2d58 ; (wait_frame.s4 + 0)
1fc4 : 20 9f 2d JSR $2d9f ; (show_frame.s1 + 0)
1fc7 : a9 22 __ LDA #$22
1fc9 : 8d 00 d6 STA $d600 
1fcc : ad 88 44 LDA $4488 ; (saved_regs[0] + 34)
.l83:
1fcf : 2c 00 d6 BIT $d600 
1fd2 : 10 fb __ BPL $1fcf ; (main.l83 + 0)
.s84:
1fd4 : 8d 01 d6 STA $d601 
1fd7 : 4c ee 1f JMP $1fee ; (main.l85 + 0)
.s99:
1fda : 20 37 38 JSR $3837 ; (prepare_frame.s1 + 0)
1fdd : ad 2e 83 LDA $832e ; (frame_ticks + 0)
1fe0 : 85 0e __ STA P1 
1fe2 : 20 b0 3e JSR $3eb0 ; (sound_tick.s4 + 0)
1fe5 : 20 6f 3f JSR $3f6f ; (stage_frame.s1 + 0)
1fe8 : 20 58 2d JSR $2d58 ; (wait_frame.s4 + 0)
1feb : 20 9f 2d JSR $2d9f ; (show_frame.s1 + 0)
.l85:
1fee : 20 fb 37 JSR $37fb ; (keys.s4 + 0)
1ff1 : 85 18 __ STA P11 
1ff3 : 29 10 __ AND #$10
1ff5 : f0 e3 __ BEQ $1fda ; (main.s99 + 0)
.s86:
1ff7 : a9 22 __ LDA #$22
1ff9 : 8d 00 d6 STA $d600 
.l87:
1ffc : 2c 00 d6 BIT $d600 
1fff : 10 fb __ BPL $1ffc ; (main.l87 + 0)
.s88:
2001 : a9 80 __ LDA #$80
2003 : 8d 01 d6 STA $d601 
2006 : a9 1c __ LDA #$1c
2008 : 8d 00 d6 STA $d600 
200b : ad 82 44 LDA $4482 ; (saved_regs[0] + 28)
.l89:
200e : 2c 00 d6 BIT $d600 
2011 : 10 fb __ BPL $200e ; (main.l89 + 0)
.s90:
2013 : 8d 01 d6 STA $d601 
2016 : a9 00 __ LDA #$00
2018 : 85 43 __ STA T0 + 0 
201a : a2 20 __ LDX #$20
201c : 20 f4 20 JSR $20f4 ; (vdc_mem_addr.s4 + 0)
201f : a9 44 __ LDA #$44
2021 : 85 44 __ STA T0 + 1 
2023 : a0 8b __ LDY #$8b
.l91:
2025 : b1 43 __ LDA (T0 + 0),y 
.l92:
2027 : 2c 00 d6 BIT $d600 
202a : 10 fb __ BPL $2027 ; (main.l92 + 0)
.s93:
202c : 8d 01 d6 STA $d601 
202f : c8 __ __ INY
2030 : d0 02 __ BNE $2034 ; (main.s117 + 0)
.s116:
2032 : e6 44 __ INC T0 + 1 
.s117:
2034 : c0 8b __ CPY #$8b
2036 : d0 ed __ BNE $2025 ; (main.l91 + 0)
.s98:
2038 : a5 44 __ LDA T0 + 1 
203a : c9 53 __ CMP #$53
203c : d0 e7 __ BNE $2025 ; (main.l91 + 0)
.s94:
203e : 20 b1 40 JSR $40b1 ; (restore_vdc.s4 + 0)
2041 : a9 22 __ LDA #$22
2043 : 8d 00 d6 STA $d600 
2046 : ad 88 44 LDA $4488 ; (saved_regs[0] + 34)
.l95:
2049 : 2c 00 d6 BIT $d600 
204c : 10 fb __ BPL $2049 ; (main.l95 + 0)
.s96:
204e : 8d 01 d6 STA $d601 
2051 : 20 d0 40 JSR $40d0 ; (sound_off.s4 + 0)
2054 : a5 5a __ LDA T9 + 0 
2056 : 8d 00 dc STA $dc00 
2059 : a5 5b __ LDA T10 + 0 
205b : 8d 02 dc STA $dc02 
205e : a5 5c __ LDA T11 + 0 
2060 : 8d 03 dc STA $dc03 
2063 : a5 59 __ LDA T8 + 0 
2065 : 8d 30 d0 STA $d030 
2068 : a5 55 __ LDA T3 + 0 
206a : 8d 11 d0 STA $d011 
206d : a5 5d __ LDA T12 + 0 
206f : 8d 0e dd STA $dd0e 
2072 : 58 __ __ CLI
2073 : a9 93 __ LDA #$93
2075 : 20 d2 ff JSR $ffd2 
2078 : a0 23 __ LDY #$23
207a : a2 0a __ LDX #$0a
207c : 18 __ __ CLC
207d : 20 f0 ff JSR $fff0 
2080 : a2 00 __ LDX #$00
.l104:
2082 : 86 53 __ STX T1 + 0 
2084 : bd 2b 41 LDA $412b,x 
2087 : 20 df 40 JSR $40df ; (putch.s4 + 0)
208a : a6 53 __ LDX T1 + 0 
208c : e8 __ __ INX
208d : e0 09 __ CPX #$09
208f : 90 f1 __ BCC $2082 ; (main.l104 + 0)
.s97:
2091 : a9 00 __ LDA #$00
2093 : 85 1b __ STA ACCU + 0 
2095 : 85 1c __ STA ACCU + 1 
.s3:
2097 : a2 0b __ LDX #$0b
2099 : bd c4 bf LDA $bfc4,x ; (main@stack + 0)
209c : 95 53 __ STA T1 + 0,x 
209e : ca __ __ DEX
209f : 10 f8 __ BPL $2099 ; (main.s3 + 2)
20a1 : 60 __ __ RTS
--------------------------------------------------------------------
dispmode80col: ; dispmode80col()->void
;  23, "/Users/lukaszdziwosz/Desktop/80Terminal/80Terminal_C128/.tools/oscar64/include/conio.h"
.s4:
20a2 : 24 d7 __ BIT $d7 
20a4 : 10 01 __ BPL $20a7 ; (dispmode80col.s5 + 0)
.s3:
20a6 : 60 __ __ RTS
.s5:
20a7 : 4c 5f ff JMP $ff5f 
--------------------------------------------------------------------
sound_init: ; sound_init()->void
;  11, "/Users/lukaszdziwosz/Desktop/Flappy80/src/sound.h"
.s4:
20aa : a9 00 __ LDA #$00
20ac : 8d fd 43 STA $43fd ; (timer[0] + 0)
20af : 8d fe 43 STA $43fe ; (timer[0] + 1)
20b2 : 8d ff 43 STA $43ff ; (timer[0] + 2)
20b5 : a2 0f __ LDX #$0f
20b7 : 8e 18 d4 STX $d418 
20ba : 8d 04 d4 STA $d404 
20bd : 8d 02 d4 STA $d402 
20c0 : a2 08 __ LDX #$08
20c2 : 8e 03 d4 STX $d403 
20c5 : 8d 0b d4 STA $d40b 
20c8 : 8d 09 d4 STA $d409 
20cb : 8e 0a d4 STX $d40a 
20ce : 8d 12 d4 STA $d412 
20d1 : 8d 10 d4 STA $d410 
20d4 : 8e 11 d4 STX $d411 
20d7 : a9 35 __ LDA #$35
20d9 : 8d 05 d4 STA $d405 
20dc : a9 02 __ LDA #$02
20de : 8d 06 d4 STA $d406 
20e1 : a9 09 __ LDA #$09
20e3 : 8d 0c d4 STA $d40c 
20e6 : a9 0a __ LDA #$0a
20e8 : 8d 0d d4 STA $d40d 
20eb : 8e 13 d4 STX $d413 
20ee : a9 89 __ LDA #$89
20f0 : 8d 14 d4 STA $d414 
.s3:
20f3 : 60 __ __ RTS
--------------------------------------------------------------------
vdc_mem_addr: ; vdc_mem_addr(u16)->void
;  76, "/Users/lukaszdziwosz/Desktop/80Terminal/80Terminal_C128/.tools/oscar64/include/c128/vdc.h"
.s4:
20f4 : a0 12 __ LDY #$12
20f6 : 8c 00 d6 STY $d600 
.l5:
20f9 : 2c 00 d6 BIT $d600 
20fc : 10 fb __ BPL $20f9 ; (vdc_mem_addr.l5 + 0)
.s6:
20fe : 8e 01 d6 STX $d601 
2101 : a2 13 __ LDX #$13
2103 : 8e 00 d6 STX $d600 
.l7:
2106 : 2c 00 d6 BIT $d600 
2109 : 10 fb __ BPL $2106 ; (vdc_mem_addr.l7 + 0)
.s8:
210b : 8d 01 d6 STA $d601 
210e : a9 1f __ LDA #$1f
2110 : 8d 00 d6 STA $d600 
.s3:
2113 : 60 __ __ RTS
--------------------------------------------------------------------
make_shapes: ; make_shapes()->void
; 238, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
2114 : a9 00 __ LDA #$00
2116 : 85 43 __ STA T2 + 0 
.l5:
2118 : a9 ff __ LDA #$ff
211a : a4 43 __ LDY T2 + 0 
211c : 99 8b 53 STA $538b,y ; (shapes[0][0] + 0)
211f : a9 7f __ LDA #$7f
2121 : 99 93 53 STA $5393,y ; (shapes[0][0] + 8)
2124 : a9 fe __ LDA #$fe
2126 : 99 c3 53 STA $53c3,y ; (shapes[0][0] + 56)
2129 : c0 01 __ CPY #$01
212b : d0 04 __ BNE $2131 ; (make_shapes.s30 + 0)
.s6:
212d : a9 00 __ LDA #$00
212f : f0 02 __ BEQ $2133 ; (make_shapes.s34 + 0)
.s30:
2131 : a9 ff __ LDA #$ff
.s34:
2133 : 99 9b 53 STA $539b,y ; (shapes[0][0] + 16)
2136 : a9 00 __ LDA #$00
2138 : c5 43 __ CMP T2 + 0 
213a : 6a __ __ ROR
213b : aa __ __ TAX
213c : d0 04 __ BNE $2142 ; (make_shapes.s7 + 0)
.s28:
213e : c0 07 __ CPY #$07
2140 : d0 04 __ BNE $2146 ; (make_shapes.s29 + 0)
.s7:
2142 : a9 7f __ LDA #$7f
2144 : d0 02 __ BNE $2148 ; (make_shapes.s35 + 0)
.s29:
2146 : a9 60 __ LDA #$60
.s35:
2148 : 99 a3 53 STA $53a3,y ; (shapes[0][0] + 24)
214b : 8a __ __ TXA
214c : 30 04 __ BMI $2152 ; (make_shapes.s8 + 0)
.s26:
214e : c0 07 __ CPY #$07
2150 : d0 04 __ BNE $2156 ; (make_shapes.s27 + 0)
.s8:
2152 : a9 fe __ LDA #$fe
2154 : d0 02 __ BNE $2158 ; (make_shapes.s36 + 0)
.s27:
2156 : a9 06 __ LDA #$06
.s36:
2158 : 99 ab 53 STA $53ab,y ; (shapes[0][0] + 32)
215b : e6 43 __ INC T2 + 0 
215d : a5 43 __ LDA T2 + 0 
215f : c9 08 __ CMP #$08
2161 : 90 b5 __ BCC $2118 ; (make_shapes.l5 + 0)
.s9:
2163 : a9 00 __ LDA #$00
2165 : 85 1c __ STA ACCU + 1 
2167 : 85 1b __ STA ACCU + 0 
2169 : a9 30 __ LDA #$30
216b : 85 43 __ STA T2 + 0 
216d : a2 37 __ LDX #$37
.l12:
216f : 0a __ __ ASL
2170 : 85 45 __ STA T3 + 0 
2172 : 18 __ __ CLC
2173 : a9 00 __ LDA #$00
2175 : 65 1b __ ADC ACCU + 0 
2177 : 85 47 __ STA T4 + 0 
2179 : a9 43 __ LDA #$43
217b : 69 00 __ ADC #$00
217d : 85 48 __ STA T4 + 1 
217f : a9 00 __ LDA #$00
2181 : 06 45 __ ASL T3 + 0 
2183 : 2a __ __ ROL
2184 : 06 45 __ ASL T3 + 0 
2186 : 2a __ __ ROL
2187 : a8 __ __ TAY
2188 : a9 8b __ LDA #$8b
218a : 65 45 __ ADC T3 + 0 
218c : 85 45 __ STA T3 + 0 
218e : 98 __ __ TYA
218f : 69 53 __ ADC #$53
2191 : 85 46 __ STA T3 + 1 
2193 : a0 00 __ LDY #$00
.l31:
2195 : b1 47 __ LDA (T4 + 0),y 
2197 : 0a __ __ ASL
2198 : 91 45 __ STA (T3 + 0),y 
219a : c8 __ __ INY
219b : c0 07 __ CPY #$07
219d : d0 f6 __ BNE $2195 ; (make_shapes.l31 + 0)
.s32:
219f : a5 1b __ LDA ACCU + 0 
21a1 : 69 06 __ ADC #$06
21a3 : 85 1b __ STA ACCU + 0 
21a5 : e6 1c __ INC ACCU + 1 
21a7 : a5 1c __ LDA ACCU + 1 
21a9 : c9 24 __ CMP #$24
21ab : b0 03 __ BCS $21b0 ; (make_shapes.s13 + 0)
21ad : 4c 6d 22 JMP $226d ; (make_shapes.s10 + 0)
.s13:
21b0 : a2 00 __ LDX #$00
21b2 : 86 1b __ STX ACCU + 0 
21b4 : a9 f8 __ LDA #$f8
21b6 : 85 1c __ STA ACCU + 1 
.l14:
21b8 : a9 13 __ LDA #$13
21ba : 85 43 __ STA T2 + 0 
21bc : a9 54 __ LDA #$54
21be : 85 44 __ STA T2 + 1 
.l15:
21c0 : a4 1c __ LDY ACCU + 1 
21c2 : b1 43 __ LDA (T2 + 0),y 
21c4 : 49 ff __ EOR #$ff
21c6 : a4 1b __ LDY ACCU + 0 
21c8 : 91 43 __ STA (T2 + 0),y 
21ca : 18 __ __ CLC
21cb : a5 43 __ LDA T2 + 0 
21cd : 69 08 __ ADC #$08
21cf : 85 43 __ STA T2 + 0 
21d1 : 90 02 __ BCC $21d5 ; (make_shapes.s38 + 0)
.s37:
21d3 : e6 44 __ INC T2 + 1 
.s38:
21d5 : c9 63 __ CMP #$63
21d7 : d0 e7 __ BNE $21c0 ; (make_shapes.l15 + 0)
.s16:
21d9 : b9 23 56 LDA $5623,y ; (shapes[0][0] + 664)
21dc : 49 ff __ EOR #$ff
21de : 99 63 54 STA $5463,y ; (shapes[0][0] + 216)
21e1 : b9 9b 55 LDA $559b,y ; (shapes[0][0] + 528)
21e4 : 49 ff __ EOR #$ff
21e6 : 99 6b 54 STA $546b,y ; (shapes[0][0] + 224)
21e9 : a9 93 __ LDA #$93
21eb : 85 43 __ STA T2 + 0 
21ed : a9 55 __ LDA #$55
21ef : 85 44 __ STA T2 + 1 
21f1 : a9 8b __ LDA #$8b
21f3 : 85 45 __ STA T3 + 0 
21f5 : a9 57 __ LDA #$57
21f7 : 85 46 __ STA T3 + 1 
.l33:
21f9 : b1 43 __ LDA (T2 + 0),y 
21fb : 49 ff __ EOR #$ff
21fd : 91 45 __ STA (T3 + 0),y 
21ff : 18 __ __ CLC
2200 : a5 43 __ LDA T2 + 0 
2202 : 69 08 __ ADC #$08
2204 : 85 43 __ STA T2 + 0 
2206 : 90 03 __ BCC $220b ; (make_shapes.s40 + 0)
.s39:
2208 : e6 44 __ INC T2 + 1 
220a : 18 __ __ CLC
.s40:
220b : a5 45 __ LDA T3 + 0 
220d : 69 08 __ ADC #$08
220f : 85 45 __ STA T3 + 0 
2211 : 90 02 __ BCC $2215 ; (make_shapes.s42 + 0)
.s41:
2213 : e6 46 __ INC T3 + 1 
.s42:
2215 : c9 5b __ CMP #$5b
2217 : d0 e0 __ BNE $21f9 ; (make_shapes.l33 + 0)
.s17:
2219 : a5 1c __ LDA ACCU + 1 
221b : 69 00 __ ADC #$00
221d : 85 1c __ STA ACCU + 1 
221f : 90 01 __ BCC $2222 ; (make_shapes.s44 + 0)
.s43:
2221 : e8 __ __ INX
.s44:
2222 : e6 1b __ INC ACCU + 0 
2224 : e0 01 __ CPX #$01
2226 : d0 90 __ BNE $21b8 ; (make_shapes.l14 + 0)
.s24:
2228 : a8 __ __ TAY
2229 : d0 8d __ BNE $21b8 ; (make_shapes.l14 + 0)
.s18:
222b : 85 1d __ STA ACCU + 2 
222d : aa __ __ TAX
.l19:
222e : 86 1b __ STX ACCU + 0 
2230 : bc 35 42 LDY $4235,x ; (round[0] + 0)
2233 : 84 1c __ STY ACCU + 1 
2235 : a2 00 __ LDX #$00
2237 : 86 45 __ STX T3 + 0 
.l20:
2239 : bd 2e 44 LDA $442e,x ; (bitshift[0] + 8)
223c : 25 1c __ AND ACCU + 1 
223e : f0 07 __ BEQ $2247 ; (make_shapes.s22 + 0)
.s21:
2240 : bd 46 44 LDA $4446,x ; (bitshift[0] + 32)
2243 : 05 45 __ ORA T3 + 0 
2245 : 85 45 __ STA T3 + 0 
.s22:
2247 : e8 __ __ INX
2248 : e0 08 __ CPX #$08
224a : d0 ed __ BNE $2239 ; (make_shapes.l20 + 0)
.s23:
224c : 98 __ __ TYA
224d : a6 1b __ LDX ACCU + 0 
224f : 9d 5b 58 STA $585b,x ; (shapes[0][0] + 1232)
2252 : a5 45 __ LDA T3 + 0 
2254 : 9d 63 58 STA $5863,x ; (shapes[0][0] + 1240)
2257 : 8a __ __ TXA
2258 : 49 07 __ EOR #$07
225a : aa __ __ TAX
225b : 98 __ __ TYA
225c : 9d 6b 58 STA $586b,x ; (shapes[0][0] + 1248)
225f : a5 45 __ LDA T3 + 0 
2261 : 9d 73 58 STA $5873,x ; (shapes[0][0] + 1256)
2264 : e6 1d __ INC ACCU + 2 
2266 : a6 1d __ LDX ACCU + 2 
2268 : e0 08 __ CPX #$08
226a : 90 c2 __ BCC $222e ; (make_shapes.l19 + 0)
.s3:
226c : 60 __ __ RTS
.s10:
226d : c9 0a __ CMP #$0a
226f : e6 43 __ INC T2 + 0 
2271 : e8 __ __ INX
2272 : b0 05 __ BCS $2279 ; (make_shapes.s25 + 0)
.s11:
2274 : a5 43 __ LDA T2 + 0 
2276 : 4c 6f 21 JMP $216f ; (make_shapes.l12 + 0)
.s25:
2279 : 8a __ __ TXA
227a : 4c 6f 21 JMP $216f ; (make_shapes.l12 + 0)
--------------------------------------------------------------------
make_poses: ; make_poses()->void
; 269, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
227d : a9 00 __ LDA #$00
227f : a2 90 __ LDX #$90
2281 : 20 f4 20 JSR $20f4 ; (vdc_mem_addr.s4 + 0)
2284 : a9 00 __ LDA #$00
2286 : 85 1b __ STA ACCU + 0 
.l5:
2288 : 4a __ __ LSR
2289 : 4a __ __ LSR
228a : 4a __ __ LSR
228b : aa __ __ TAX
228c : bd f8 41 LDA $41f8,x ; (__multab60L + 0)
228f : 85 1c __ STA ACCU + 1 
2291 : a5 1b __ LDA ACCU + 0 
2293 : 29 07 __ AND #$07
2295 : 85 1d __ STA ACCU + 2 
2297 : a9 00 __ LDA #$00
2299 : 85 1e __ STA ACCU + 3 
.l6:
229b : 0a __ __ ASL
229c : 0a __ __ ASL
229d : 0a __ __ ASL
229e : 85 43 __ STA T4 + 0 
22a0 : a2 00 __ LDX #$00
.l19:
22a2 : 38 __ __ SEC
22a3 : e5 1d __ SBC ACCU + 2 
22a5 : 85 44 __ STA T5 + 0 
22a7 : a9 08 __ LDA #$08
22a9 : 85 45 __ STA T9 + 0 
.l8:
22ab : a4 44 __ LDY T5 + 0 
22ad : c0 0c __ CPY #$0c
22af : 90 04 __ BCC $22b5 ; (make_poses.s9 + 0)
.s18:
22b1 : a9 00 __ LDA #$00
22b3 : b0 0b __ BCS $22c0 ; (make_poses.l10 + 0)
.s9:
22b5 : 8a __ __ TXA
22b6 : 79 00 42 ADC $4200,y ; (__multab5L + 0)
22b9 : 18 __ __ CLC
22ba : 65 1c __ ADC ACCU + 1 
22bc : a8 __ __ TAY
22bd : b9 3d 42 LDA $423d,y ; (bird_art[0][0][0] + 0)
.l10:
22c0 : 2c 00 d6 BIT $d600 
22c3 : 10 fb __ BPL $22c0 ; (make_poses.l10 + 0)
.s11:
22c5 : 8d 01 d6 STA $d601 
22c8 : e6 44 __ INC T5 + 0 
22ca : c6 45 __ DEC T9 + 0 
22cc : d0 dd __ BNE $22ab ; (make_poses.l8 + 0)
.s12:
22ce : a0 08 __ LDY #$08
.l13:
22d0 : 2c 00 d6 BIT $d600 
22d3 : 10 fb __ BPL $22d0 ; (make_poses.l13 + 0)
.s14:
22d5 : a9 00 __ LDA #$00
22d7 : 8d 01 d6 STA $d601 
22da : 88 __ __ DEY
22db : d0 f3 __ BNE $22d0 ; (make_poses.l13 + 0)
.s15:
22dd : e8 __ __ INX
22de : e0 05 __ CPX #$05
22e0 : b0 04 __ BCS $22e6 ; (make_poses.s16 + 0)
.s7:
22e2 : a5 43 __ LDA T4 + 0 
22e4 : 90 bc __ BCC $22a2 ; (make_poses.l19 + 0)
.s16:
22e6 : e6 1e __ INC ACCU + 3 
22e8 : a5 1e __ LDA ACCU + 3 
22ea : c9 03 __ CMP #$03
22ec : d0 ad __ BNE $229b ; (make_poses.l6 + 0)
.s17:
22ee : e6 1b __ INC ACCU + 0 
22f0 : a5 1b __ LDA ACCU + 0 
22f2 : c9 18 __ CMP #$18
22f4 : d0 92 __ BNE $2288 ; (make_poses.l5 + 0)
.s3:
22f6 : 60 __ __ RTS
--------------------------------------------------------------------
pipe_shapes: ; pipe_shapes(u8)->void
; 286, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
22f7 : 0a __ __ ASL
22f8 : 85 1b __ STA ACCU + 0 
22fa : a9 00 __ LDA #$00
22fc : 2a __ __ ROL
22fd : 85 1c __ STA ACCU + 1 
22ff : a9 0a __ LDA #$0a
2301 : 85 43 __ STA T5 + 0 
2303 : 85 1d __ STA ACCU + 2 
.l5:
2305 : a5 43 __ LDA T5 + 0 
2307 : c9 0d __ CMP #$0d
2309 : d0 04 __ BNE $230f ; (pipe_shapes.s7 + 0)
.s6:
230b : a9 01 __ LDA #$01
230d : d0 02 __ BNE $2311 ; (pipe_shapes.s8 + 0)
.s7:
230f : a9 00 __ LDA #$00
.s8:
2311 : 85 44 __ STA T6 + 0 
2313 : a9 00 __ LDA #$00
2315 : 85 45 __ STA T7 + 0 
.l9:
2317 : a9 00 __ LDA #$00
2319 : 85 1e __ STA ACCU + 3 
231b : 85 46 __ STA T8 + 0 
.l42:
231d : a5 44 __ LDA T6 + 0 
231f : f0 06 __ BEQ $2327 ; (pipe_shapes.s16 + 0)
.s10:
2321 : a2 ff __ LDX #$ff
2323 : a0 f8 __ LDY #$f8
2325 : d0 24 __ BNE $234b ; (pipe_shapes.s11 + 0)
.s16:
2327 : a5 43 __ LDA T5 + 0 
2329 : c9 0c __ CMP #$0c
232b : d0 06 __ BNE $2333 ; (pipe_shapes.s18 + 0)
.s17:
232d : a0 30 __ LDY #$30
.s41:
232f : a2 00 __ LDX #$00
2331 : f0 18 __ BEQ $234b ; (pipe_shapes.s11 + 0)
.s18:
2333 : c9 10 __ CMP #$10
2335 : d0 04 __ BNE $233b ; (pipe_shapes.s20 + 0)
.s19:
2337 : a0 38 __ LDY #$38
2339 : d0 f4 __ BNE $232f ; (pipe_shapes.s41 + 0)
.s20:
233b : c9 0a __ CMP #$0a
233d : f0 04 __ BEQ $2343 ; (pipe_shapes.s21 + 0)
.s22:
233f : c9 0e __ CMP #$0e
2341 : d0 04 __ BNE $2347 ; (pipe_shapes.s23 + 0)
.s21:
2343 : a0 00 __ LDY #$00
2345 : f0 e8 __ BEQ $232f ; (pipe_shapes.s41 + 0)
.s23:
2347 : a0 18 __ LDY #$18
2349 : a2 00 __ LDX #$00
.s11:
234b : 98 __ __ TYA
234c : 18 __ __ CLC
234d : 65 46 __ ADC T8 + 0 
234f : 90 02 __ BCC $2353 ; (pipe_shapes.s40 + 0)
.s39:
2351 : e8 __ __ INX
2352 : 18 __ __ CLC
.s40:
2353 : 65 1b __ ADC ACCU + 0 
2355 : a8 __ __ TAY
2356 : 8a __ __ TXA
2357 : 65 1c __ ADC ACCU + 1 
2359 : aa __ __ TAX
235a : a5 43 __ LDA T5 + 0 
235c : c9 0d __ CMP #$0d
235e : 8a __ __ TXA
235f : b0 6b __ BCS $23cc ; (pipe_shapes.s33 + 0)
.s12:
2361 : 30 16 __ BMI $2379 ; (pipe_shapes.s15 + 0)
.s32:
2363 : d0 04 __ BNE $2369 ; (pipe_shapes.s13 + 0)
.s31:
2365 : c0 08 __ CPY #$08
2367 : 90 10 __ BCC $2379 ; (pipe_shapes.s15 + 0)
.s13:
2369 : 8a __ __ TXA
236a : d0 0d __ BNE $2379 ; (pipe_shapes.s15 + 0)
.s30:
236c : c0 38 __ CPY #$38
236e : b0 09 __ BCS $2379 ; (pipe_shapes.s15 + 0)
.s14:
2370 : a6 46 __ LDX T8 + 0 
2372 : bd 46 44 LDA $4446,x ; (bitshift[0] + 32)
2375 : 05 1e __ ORA ACCU + 3 
2377 : 85 1e __ STA ACCU + 3 
.s15:
2379 : e6 46 __ INC T8 + 0 
237b : a5 46 __ LDA T8 + 0 
237d : c9 08 __ CMP #$08
237f : 90 9c __ BCC $231d ; (pipe_shapes.l42 + 0)
.s24:
2381 : a5 1d __ LDA ACCU + 2 
2383 : 0a __ __ ASL
2384 : 0a __ __ ASL
2385 : 0a __ __ ASL
2386 : 18 __ __ CLC
2387 : 65 45 __ ADC T7 + 0 
2389 : aa __ __ TAX
238a : a5 1e __ LDA ACCU + 3 
238c : 9d 8b 53 STA $538b,x ; (shapes[0][0] + 0)
238f : e6 45 __ INC T7 + 0 
2391 : a5 45 __ LDA T7 + 0 
2393 : c9 08 __ CMP #$08
2395 : 90 80 __ BCC $2317 ; (pipe_shapes.l9 + 0)
.s25:
2397 : a5 43 __ LDA T5 + 0 
2399 : c9 10 __ CMP #$10
239b : e6 1d __ INC ACCU + 2 
239d : e6 43 __ INC T5 + 0 
239f : b0 03 __ BCS $23a4 ; (pipe_shapes.s26 + 0)
23a1 : 4c 05 23 JMP $2305 ; (pipe_shapes.l5 + 0)
.s26:
23a4 : a2 00 __ LDX #$00
23a6 : 86 1d __ STX ACCU + 2 
.l27:
23a8 : a9 ff __ LDA #$ff
23aa : b0 0d __ BCS $23b9 ; (pipe_shapes.l38 + 0)
.s29:
23ac : a5 1d __ LDA ACCU + 2 
23ae : 69 08 __ ADC #$08
23b0 : 38 __ __ SEC
23b1 : e5 1b __ SBC ACCU + 0 
23b3 : 29 07 __ AND #$07
23b5 : a8 __ __ TAY
23b6 : b9 f1 42 LDA $42f1,y ; (stripe[0] + 0)
.l38:
23b9 : a4 1d __ LDY ACCU + 2 
23bb : 99 b3 53 STA $53b3,y ; (shapes[0][0] + 40)
23be : e8 __ __ INX
23bf : e0 08 __ CPX #$08
23c1 : b0 08 __ BCS $23cb ; (pipe_shapes.s3 + 0)
.s28:
23c3 : e0 06 __ CPX #$06
23c5 : e6 1d __ INC ACCU + 2 
23c7 : 90 e3 __ BCC $23ac ; (pipe_shapes.s29 + 0)
23c9 : b0 dd __ BCS $23a8 ; (pipe_shapes.l27 + 0)
.s3:
23cb : 60 __ __ RTS
.s33:
23cc : d0 ab __ BNE $2379 ; (pipe_shapes.s15 + 0)
.s37:
23ce : c0 40 __ CPY #$40
23d0 : b0 a7 __ BCS $2379 ; (pipe_shapes.s15 + 0)
.s34:
23d2 : a6 45 __ LDX T7 + 0 
23d4 : ca __ __ DEX
23d5 : d0 99 __ BNE $2370 ; (pipe_shapes.s14 + 0)
.s35:
23d7 : 98 __ __ TYA
23d8 : f0 96 __ BEQ $2370 ; (pipe_shapes.s14 + 0)
.s36:
23da : c9 3f __ CMP #$3f
23dc : d0 9b __ BNE $2379 ; (pipe_shapes.s15 + 0)
23de : f0 90 __ BEQ $2370 ; (pipe_shapes.s14 + 0)
--------------------------------------------------------------------
reset_game: ; reset_game(u8)->void
; 580, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s1:
23e0 : a5 53 __ LDA T3 + 0 
23e2 : 8d e2 bf STA $bfe2 ; (reset_game@stack + 0)
.s4:
23e5 : a9 00 __ LDA #$00
23e7 : 8d 4e 5b STA $5b4e ; (score + 0)
23ea : 8d 4f 5b STA $5b4f ; (score + 1)
23ed : 8d 50 5b STA $5b50 ; (velocity + 0)
23f0 : 8d 51 5b STA $5b51 ; (velocity + 1)
23f3 : 8d 54 5b STA $5b54 ; (phase + 0)
23f6 : 8d 56 5b STA $5b56 ; (scroll + 0)
23f9 : a9 80 __ LDA #$80
23fb : 8d 52 5b STA $5b52 ; (bird_y + 0)
23fe : a9 05 __ LDA #$05
2400 : 8d 53 5b STA $5b53 ; (bird_y + 1)
2403 : a9 0a __ LDA #$0a
2405 : 8d 55 5b STA $5b55 ; (speed + 0)
2408 : ad 3e 5b LDA $5b3e ; (pipes[0].x + 0)
240b : 8d e6 bf STA $bfe6 ; (old[0] + 0)
240e : ad 3f 5b LDA $5b3f ; (pipes[0].x + 1)
2411 : 8d e7 bf STA $bfe7 ; (old[0] + 1)
2414 : a9 54 __ LDA #$54
2416 : 8d 3e 5b STA $5b3e ; (pipes[0].x + 0)
2419 : a9 00 __ LDA #$00
241b : 8d 3f 5b STA $5b3f ; (pipes[0].x + 1)
241e : ad 42 5b LDA $5b42 ; (pipes[0] + 4)
2421 : 8d e8 bf STA $bfe8 ; (old[0] + 2)
2424 : ad 43 5b LDA $5b43 ; (pipes[0] + 5)
2427 : 8d e9 bf STA $bfe9 ; (old[0] + 3)
242a : ad 46 5b LDA $5b46 ; (pipes[0] + 8)
242d : 8d ea bf STA $bfea ; (old[0] + 4)
2430 : ad 47 5b LDA $5b47 ; (pipes[0] + 9)
2433 : 8d eb bf STA $bfeb ; (old[0] + 5)
2436 : ad 4a 5b LDA $5b4a ; (pipes[0] + 12)
2439 : 8d ec bf STA $bfec ; (old[0] + 6)
243c : ad 4b 5b LDA $5b4b ; (pipes[0] + 13)
243f : 8d ed bf STA $bfed ; (old[0] + 7)
2442 : 20 72 25 JSR $2572 ; (gap_next.s4 + 0)
2445 : 8d 40 5b STA $5b40 ; (pipes[0].gap + 0)
2448 : a9 00 __ LDA #$00
244a : 8d 41 5b STA $5b41 ; (pipes[0].passed + 0)
244d : 8d 43 5b STA $5b43 ; (pipes[0] + 5)
2450 : a9 71 __ LDA #$71
2452 : 8d 42 5b STA $5b42 ; (pipes[0] + 4)
2455 : 20 72 25 JSR $2572 ; (gap_next.s4 + 0)
2458 : 8d 44 5b STA $5b44 ; (pipes[0] + 6)
245b : a9 00 __ LDA #$00
245d : 8d 45 5b STA $5b45 ; (pipes[0] + 7)
2460 : 8d 47 5b STA $5b47 ; (pipes[0] + 9)
2463 : a9 8e __ LDA #$8e
2465 : 8d 46 5b STA $5b46 ; (pipes[0] + 8)
2468 : 20 72 25 JSR $2572 ; (gap_next.s4 + 0)
246b : 8d 48 5b STA $5b48 ; (pipes[0] + 10)
246e : a9 00 __ LDA #$00
2470 : 8d 49 5b STA $5b49 ; (pipes[0] + 11)
2473 : 8d 4b 5b STA $5b4b ; (pipes[0] + 13)
2476 : a9 ab __ LDA #$ab
2478 : 8d 4a 5b STA $5b4a ; (pipes[0] + 12)
247b : 20 72 25 JSR $2572 ; (gap_next.s4 + 0)
247e : 8d 4c 5b STA $5b4c ; (pipes[0] + 14)
2481 : a9 00 __ LDA #$00
2483 : 8d 4d 5b STA $5b4d ; (pipes[0] + 15)
2486 : a9 01 __ LDA #$01
2488 : 8d 57 5b STA $5b57 ; (redrawn + 0)
248b : a5 17 __ LDA P10 ; (full + 0)
248d : f0 03 __ BEQ $2492 ; (reset_game.s6 + 0)
248f : 4c 1d 25 JMP $251d ; (reset_game.s5 + 0)
.s6:
2492 : 85 53 __ STA T3 + 0 
2494 : a2 15 __ LDX #$15
2496 : 86 14 __ STX P7 
.l7:
2498 : 0a __ __ ASL
2499 : a8 __ __ TAY
249a : b9 e6 bf LDA $bfe6,y ; (old[0] + 0)
249d : 18 __ __ CLC
249e : 69 08 __ ADC #$08
24a0 : 85 16 __ STA P9 
24a2 : b9 e7 bf LDA $bfe7,y ; (old[0] + 1)
24a5 : 69 00 __ ADC #$00
24a7 : 85 44 __ STA T1 + 1 
24a9 : b9 e6 bf LDA $bfe6,y ; (old[0] + 0)
24ac : 38 __ __ SEC
24ad : e9 01 __ SBC #$01
24af : 85 15 __ STA P8 
24b1 : aa __ __ TAX
24b2 : b9 e7 bf LDA $bfe7,y ; (old[0] + 1)
24b5 : e9 00 __ SBC #$00
24b7 : 10 05 __ BPL $24be ; (reset_game.s9 + 0)
.s8:
24b9 : a9 00 __ LDA #$00
24bb : 85 15 __ STA P8 
24bd : aa __ __ TAX
.s9:
24be : 85 46 __ STA T2 + 1 
24c0 : b9 e7 bf LDA $bfe7,y ; (old[0] + 1)
24c3 : 30 09 __ BMI $24ce ; (reset_game.s16 + 0)
.s21:
24c5 : d0 48 __ BNE $250f ; (reset_game.s10 + 0)
.s20:
24c7 : b9 e6 bf LDA $bfe6,y ; (old[0] + 0)
24ca : c9 49 __ CMP #$49
24cc : b0 41 __ BCS $250f ; (reset_game.s10 + 0)
.s16:
24ce : 24 44 __ BIT T1 + 1 
24d0 : 30 0d __ BMI $24df ; (reset_game.s13 + 0)
.s19:
24d2 : a5 46 __ LDA T2 + 1 
24d4 : c5 44 __ CMP T1 + 1 
24d6 : d0 02 __ BNE $24da ; (reset_game.s18 + 0)
.s17:
24d8 : e4 16 __ CPX P9 
.s18:
24da : b0 03 __ BCS $24df ; (reset_game.s13 + 0)
.s12:
24dc : 20 9f 25 JSR $259f ; (redraw@proxy + 0)
.s13:
24df : e6 53 __ INC T3 + 0 
24e1 : a5 53 __ LDA T3 + 0 
24e3 : c9 04 __ CMP #$04
24e5 : d0 b1 __ BNE $2498 ; (reset_game.l7 + 0)
.s14:
24e7 : ad 69 73 LDA $7369 ; (panel_y + 0)
24ea : 69 07 __ ADC #$07
24ec : 85 14 __ STA P7 
24ee : a9 1c __ LDA #$1c
24f0 : 85 15 __ STA P8 
24f2 : a9 34 __ LDA #$34
24f4 : 85 16 __ STA P9 
24f6 : 20 a8 3e JSR $3ea8 ; (redraw@proxy + 0)
24f9 : a9 04 __ LDA #$04
24fb : 85 11 __ STA P4 
24fd : a9 00 __ LDA #$00
24ff : 85 12 __ STA P5 
.s3:
2501 : 85 13 __ STA P6 
2503 : 20 87 28 JSR $2887 ; (number.s4 + 0)
2506 : 20 d4 28 JSR $28d4 ; (bird_draw.s1 + 0)
2509 : ad e2 bf LDA $bfe2 ; (reset_game@stack + 0)
250c : 85 53 __ STA T3 + 0 
250e : 60 __ __ RTS
.s10:
250f : a5 46 __ LDA T2 + 1 
2511 : d0 cc __ BNE $24df ; (reset_game.s13 + 0)
.s15:
2513 : e0 50 __ CPX #$50
2515 : b0 c8 __ BCS $24df ; (reset_game.s13 + 0)
.s11:
2517 : a9 50 __ LDA #$50
2519 : 85 16 __ STA P9 
251b : 90 bf __ BCC $24dc ; (reset_game.s12 + 0)
.s5:
251d : a9 00 __ LDA #$00
251f : 85 15 __ STA P8 
2521 : a9 19 __ LDA #$19
2523 : 85 14 __ STA P7 
2525 : a9 50 __ LDA #$50
2527 : 85 16 __ STA P9 
2529 : 20 9f 25 JSR $259f ; (redraw@proxy + 0)
252c : ad 39 5b LDA $5b39 ; (row_addr[0] + 46)
252f : 18 __ __ CLC
2530 : 69 02 __ ADC #$02
2532 : 85 0d __ STA P0 
2534 : a9 1b __ LDA #$1b
2536 : 85 0f __ STA P2 
2538 : a9 0d __ LDA #$0d
253a : 85 10 __ STA P3 
253c : ad 3a 5b LDA $5b3a ; (row_addr[0] + 47)
253f : 69 00 __ ADC #$00
2541 : 85 0e __ STA P1 
2543 : 20 f0 27 JSR $27f0 ; (physical_cell.s4 + 0)
2546 : e6 0f __ INC P2 
2548 : 18 __ __ CLC
2549 : a5 0d __ LDA P0 
254b : 69 46 __ ADC #$46
254d : 85 0d __ STA P0 
254f : 90 02 __ BCC $2553 ; (reset_game.s23 + 0)
.s22:
2551 : e6 0e __ INC P1 
.s23:
2553 : 20 f0 27 JSR $27f0 ; (physical_cell.s4 + 0)
2556 : a9 00 __ LDA #$00
2558 : 85 12 __ STA P5 
255a : 85 13 __ STA P6 
255c : a9 04 __ LDA #$04
255e : 85 11 __ STA P4 
2560 : 20 87 28 JSR $2887 ; (number.s4 + 0)
2563 : ad 0e 83 LDA $830e ; (best + 0)
2566 : 85 12 __ STA P5 
2568 : a9 4a __ LDA #$4a
256a : 85 11 __ STA P4 
256c : ad 0f 83 LDA $830f ; (best + 1)
256f : 4c 01 25 JMP $2501 ; (reset_game.s3 + 0)
--------------------------------------------------------------------
gap_next: ; gap_next()->u8
; 205, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
2572 : ad fa 42 LDA $42fa ; (random_state + 1)
2575 : 85 1c __ STA ACCU + 1 
2577 : ad f9 42 LDA $42f9 ; (random_state + 0)
257a : 29 01 __ AND #$01
257c : f0 02 __ BEQ $2580 ; (gap_next.s6 + 0)
.s5:
257e : a9 b4 __ LDA #$b4
.s6:
2580 : aa __ __ TAX
2581 : ad f9 42 LDA $42f9 ; (random_state + 0)
2584 : 46 1c __ LSR ACCU + 1 
2586 : 6a __ __ ROR
2587 : 85 1b __ STA ACCU + 0 
2589 : 8d f9 42 STA $42f9 ; (random_state + 0)
258c : 8a __ __ TXA
258d : 45 1c __ EOR ACCU + 1 
258f : 85 1c __ STA ACCU + 1 
2591 : 8d fa 42 STA $42fa ; (random_state + 1)
2594 : a9 0c __ LDA #$0c
2596 : 20 a2 41 JSR $41a2 ; (divmod + 53)
2599 : 18 __ __ CLC
259a : a5 05 __ LDA WORK + 2 
259c : 69 02 __ ADC #$02
.s3:
259e : 60 __ __ RTS
--------------------------------------------------------------------
redraw@proxy: ; redraw@proxy
259f : a9 00 __ LDA #$00
25a1 : 85 13 __ STA P6 
--------------------------------------------------------------------
redraw: ; redraw(u8,u8,u8,u8)->void
; 509, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s1:
25a3 : a2 03 __ LDX #$03
25a5 : b5 53 __ LDA T11 + 0,x 
25a7 : 9d ee bf STA $bfee,x ; (redraw@stack + 0)
25aa : ca __ __ DEX
25ab : 10 f8 __ BPL $25a5 ; (redraw.s1 + 2)
.s4:
25ad : a9 01 __ LDA #$01
25af : 8d f8 5b STA $5bf8 ; (bird_stale + 0)
25b2 : a5 13 __ LDA P6 ; (top + 0)
25b4 : c5 14 __ CMP P7 ; (bottom + 0)
25b6 : 90 0b __ BCC $25c3 ; (redraw.s5 + 0)
.s3:
25b8 : a2 03 __ LDX #$03
25ba : bd ee bf LDA $bfee,x ; (redraw@stack + 0)
25bd : 95 53 __ STA T11 + 0,x 
25bf : ca __ __ DEX
25c0 : 10 f8 __ BPL $25ba ; (redraw.s3 + 2)
25c2 : 60 __ __ RTS
.s5:
25c3 : 85 4c __ STA T5 + 0 
25c5 : 38 __ __ SEC
25c6 : a5 16 __ LDA P9 ; (right + 0)
25c8 : e5 15 __ SBC P8 ; (left + 0)
25ca : 85 4d __ STA T8 + 0 
25cc : a5 13 __ LDA P6 ; (top + 0)
25ce : 4c d3 25 JMP $25d3 ; (redraw.l63 + 0)
.s6:
25d1 : e6 4c __ INC T5 + 0 
.l63:
25d3 : c9 15 __ CMP #$15
25d5 : d0 09 __ BNE $25e0 ; (redraw.s51 + 0)
.s7:
25d7 : a9 05 __ LDA #$05
25d9 : 85 55 __ STA T18 + 0 
.s55:
25db : 85 56 __ STA T19 + 0 
25dd : 4c f4 25 JMP $25f4 ; (redraw.s8 + 0)
.s51:
25e0 : c9 16 __ CMP #$16
25e2 : 90 08 __ BCC $25ec ; (redraw.s53 + 0)
.s52:
25e4 : a9 00 __ LDA #$00
25e6 : 85 55 __ STA T18 + 0 
25e8 : a9 0d __ LDA #$0d
25ea : b0 ef __ BCS $25db ; (redraw.s55 + 0)
.s53:
25ec : a9 04 __ LDA #$04
25ee : 85 56 __ STA T19 + 0 
25f0 : a9 20 __ LDA #$20
25f2 : 85 55 __ STA T18 + 0 
.s8:
25f4 : a5 4c __ LDA T5 + 0 
25f6 : 0a __ __ ASL
25f7 : aa __ __ TAX
25f8 : bd 0b 5b LDA $5b0b,x ; (row_addr[0] + 0)
25fb : 85 4e __ STA T9 + 0 
25fd : 18 __ __ CLC
25fe : 69 f9 __ ADC #$f9
2600 : 85 50 __ STA T10 + 0 
2602 : bd 0c 5b LDA $5b0c,x ; (row_addr[0] + 1)
2605 : 85 4f __ STA T9 + 1 
2607 : 69 5b __ ADC #$5b
2609 : 85 51 __ STA T10 + 1 
260b : 18 __ __ CLC
260c : a9 c9 __ LDA #$c9
260e : 65 4e __ ADC T9 + 0 
2610 : 85 53 __ STA T11 + 0 
2612 : a9 63 __ LDA #$63
2614 : 65 4f __ ADC T9 + 1 
2616 : 85 54 __ STA T11 + 1 
2618 : a5 13 __ LDA P6 ; (top + 0)
261a : c9 15 __ CMP #$15
261c : b0 60 __ BCS $267e ; (redraw.s20 + 0)
.s9:
261e : a9 00 __ LDA #$00
2620 : 85 43 __ STA T13 + 0 
2622 : 85 52 __ STA T12 + 0 
.l10:
2624 : 0a __ __ ASL
2625 : 0a __ __ ASL
2626 : aa __ __ TAX
2627 : bd 3e 5b LDA $5b3e,x ; (pipes[0].x + 0)
262a : 38 __ __ SEC
262b : e9 01 __ SBC #$01
262d : 85 49 __ STA T3 + 0 
262f : bd 3f 5b LDA $5b3f,x ; (pipes[0].x + 1)
2632 : e9 00 __ SBC #$00
2634 : 85 4a __ STA T3 + 1 
2636 : bd 40 5b LDA $5b40,x ; (pipes[0].gap + 0)
2639 : 85 47 __ STA T2 + 0 
263b : c5 13 __ CMP P6 ; (top + 0)
263d : 90 02 __ BCC $2641 ; (redraw.s11 + 0)
.s58:
263f : d0 0b __ BNE $264c ; (redraw.s25 + 0)
.s11:
2641 : 18 __ __ CLC
2642 : 69 07 __ ADC #$07
2644 : b0 2c __ BCS $2672 ; (redraw.s12 + 0)
.s50:
2646 : c5 4c __ CMP T5 + 0 
2648 : 90 02 __ BCC $264c ; (redraw.s25 + 0)
.s59:
264a : d0 26 __ BNE $2672 ; (redraw.s12 + 0)
.s25:
264c : 18 __ __ CLC
264d : a5 49 __ LDA T3 + 0 
264f : 69 09 __ ADC #$09
2651 : 85 45 __ STA T1 + 0 
2653 : a5 4a __ LDA T3 + 1 
2655 : 69 00 __ ADC #$00
2657 : 30 19 __ BMI $2672 ; (redraw.s12 + 0)
.s49:
2659 : 85 46 __ STA T1 + 1 
265b : d0 06 __ BNE $2663 ; (redraw.s26 + 0)
.s48:
265d : a5 15 __ LDA P8 ; (left + 0)
265f : c5 45 __ CMP T1 + 0 
2661 : b0 0f __ BCS $2672 ; (redraw.s12 + 0)
.s26:
2663 : a5 4a __ LDA T3 + 1 
2665 : 10 03 __ BPL $266a ; (redraw.s47 + 0)
2667 : 4c fd 26 JMP $26fd ; (redraw.s27 + 0)
.s47:
266a : d0 06 __ BNE $2672 ; (redraw.s12 + 0)
.s46:
266c : a5 49 __ LDA T3 + 0 
266e : c5 16 __ CMP P9 ; (right + 0)
2670 : 90 f5 __ BCC $2667 ; (redraw.s26 + 4)
.s12:
2672 : e6 52 __ INC T12 + 0 
2674 : a5 52 __ LDA T12 + 0 
2676 : c9 04 __ CMP #$04
2678 : d0 aa __ BNE $2624 ; (redraw.l10 + 0)
.s13:
267a : a5 43 __ LDA T13 + 0 
267c : d0 44 __ BNE $26c2 ; (redraw.s14 + 0)
.s20:
267e : a5 15 __ LDA P8 ; (left + 0)
2680 : c5 16 __ CMP P9 ; (right + 0)
2682 : b0 30 __ BCS $26b4 ; (redraw.s18 + 0)
.l21:
2684 : 85 47 __ STA T2 + 0 
2686 : a8 __ __ TAY
2687 : a5 55 __ LDA T18 + 0 
2689 : d1 50 __ CMP (T10 + 0),y 
268b : d0 08 __ BNE $2695 ; (redraw.s22 + 0)
.s24:
268d : a5 56 __ LDA T19 + 0 
268f : d1 53 __ CMP (T11 + 0),y 
2691 : f0 17 __ BEQ $26aa ; (redraw.s23 + 0)
.s60:
2693 : a5 55 __ LDA T18 + 0 
.s22:
2695 : 85 0f __ STA P2 
2697 : a5 56 __ LDA T19 + 0 
2699 : 85 10 __ STA P3 
269b : 98 __ __ TYA
269c : 18 __ __ CLC
269d : 65 4e __ ADC T9 + 0 
269f : 85 0d __ STA P0 
26a1 : a5 4f __ LDA T9 + 1 
26a3 : 69 00 __ ADC #$00
26a5 : 85 0e __ STA P1 
26a7 : 20 f0 27 JSR $27f0 ; (physical_cell.s4 + 0)
.s23:
26aa : a6 47 __ LDX T2 + 0 
26ac : e8 __ __ INX
26ad : e4 16 __ CPX P9 ; (right + 0)
26af : b0 03 __ BCS $26b4 ; (redraw.s18 + 0)
.s61:
26b1 : 8a __ __ TXA
26b2 : 90 d0 __ BCC $2684 ; (redraw.l21 + 0)
.s18:
26b4 : e6 13 __ INC P6 ; (top + 0)
26b6 : a5 13 __ LDA P6 ; (top + 0)
26b8 : c5 14 __ CMP P7 ; (bottom + 0)
26ba : b0 03 __ BCS $26bf ; (redraw.s18 + 11)
26bc : 4c d1 25 JMP $25d1 ; (redraw.s6 + 0)
26bf : 4c b8 25 JMP $25b8 ; (redraw.s3 + 0)
.s14:
26c2 : a5 15 __ LDA P8 ; (left + 0)
26c4 : c5 16 __ CMP P9 ; (right + 0)
26c6 : b0 ec __ BCS $26b4 ; (redraw.s18 + 0)
.s56:
26c8 : 85 4b __ STA T4 + 0 
26ca : a8 __ __ TAY
.l15:
26cb : b1 50 __ LDA (T10 + 0),y 
26cd : d9 58 5b CMP $5b58,y ; (row_g[0] + 0)
26d0 : d0 07 __ BNE $26d9 ; (redraw.s16 + 0)
.s19:
26d2 : b1 53 __ LDA (T11 + 0),y 
26d4 : d9 a8 5b CMP $5ba8,y ; (row_c[0] + 0)
26d7 : f0 1a __ BEQ $26f3 ; (redraw.s17 + 0)
.s16:
26d9 : b9 58 5b LDA $5b58,y ; (row_g[0] + 0)
26dc : 85 0f __ STA P2 
26de : 18 __ __ CLC
26df : a5 4e __ LDA T9 + 0 
26e1 : 65 4b __ ADC T4 + 0 
26e3 : 85 0d __ STA P0 
26e5 : a5 4f __ LDA T9 + 1 
26e7 : 69 00 __ ADC #$00
26e9 : 85 0e __ STA P1 
26eb : b9 a8 5b LDA $5ba8,y ; (row_c[0] + 0)
26ee : 85 10 __ STA P3 
26f0 : 20 f0 27 JSR $27f0 ; (physical_cell.s4 + 0)
.s17:
26f3 : e6 4b __ INC T4 + 0 
26f5 : a4 4b __ LDY T4 + 0 
26f7 : c4 16 __ CPY P9 ; (right + 0)
26f9 : 90 d0 __ BCC $26cb ; (redraw.l15 + 0)
26fb : b0 b7 __ BCS $26b4 ; (redraw.s18 + 0)
.s27:
26fd : a5 43 __ LDA T13 + 0 
26ff : d0 32 __ BNE $2733 ; (redraw.s28 + 0)
.s45:
2701 : 18 __ __ CLC
2702 : a9 58 __ LDA #$58
2704 : 65 15 __ ADC P8 ; (left + 0)
2706 : 85 0d __ STA P0 
2708 : a9 5b __ LDA #$5b
270a : 69 00 __ ADC #$00
270c : 85 0e __ STA P1 
270e : a5 55 __ LDA T18 + 0 
2710 : 85 0f __ STA P2 
2712 : a5 4d __ LDA T8 + 0 
2714 : 85 11 __ STA P4 
2716 : 20 cc 27 JSR $27cc ; (memset@proxy + 0)
2719 : 18 __ __ CLC
271a : a5 4d __ LDA T8 + 0 
271c : 85 11 __ STA P4 
271e : a9 a8 __ LDA #$a8
2720 : 65 15 __ ADC P8 ; (left + 0)
2722 : 85 0d __ STA P0 
2724 : a9 5b __ LDA #$5b
2726 : 69 00 __ ADC #$00
2728 : 85 0e __ STA P1 
272a : a5 56 __ LDA T19 + 0 
272c : 85 0f __ STA P2 
272e : 20 cc 27 JSR $27cc ; (memset@proxy + 0)
2731 : e6 43 __ INC T13 + 0 
.s28:
2733 : a5 4a __ LDA T3 + 1 
2735 : 30 0c __ BMI $2743 ; (redraw.s29 + 0)
.s44:
2737 : d0 06 __ BNE $273f ; (redraw.s42 + 0)
.s43:
2739 : a5 49 __ LDA T3 + 0 
273b : c5 15 __ CMP P8 ; (left + 0)
273d : 90 04 __ BCC $2743 ; (redraw.s29 + 0)
.s42:
273f : a9 00 __ LDA #$00
2741 : f0 05 __ BEQ $2748 ; (redraw.s30 + 0)
.s29:
2743 : 38 __ __ SEC
2744 : a5 15 __ LDA P8 ; (left + 0)
2746 : e5 49 __ SBC T3 + 0 
.s30:
2748 : 85 1b __ STA ACCU + 0 
274a : a5 46 __ LDA T1 + 1 
274c : f0 08 __ BEQ $2756 ; (redraw.s41 + 0)
.s31:
274e : a5 16 __ LDA P9 ; (right + 0)
.s62:
2750 : 38 __ __ SEC
2751 : e5 49 __ SBC T3 + 0 
2753 : 4c 5e 27 JMP $275e ; (redraw.s32 + 0)
.s41:
2756 : a5 16 __ LDA P9 ; (right + 0)
2758 : c5 45 __ CMP T1 + 0 
275a : 90 f4 __ BCC $2750 ; (redraw.s62 + 0)
.s40:
275c : a9 09 __ LDA #$09
.s32:
275e : 85 45 __ STA T1 + 0 
2760 : 38 __ __ SEC
2761 : a5 47 __ LDA T2 + 0 
2763 : e9 01 __ SBC #$01
2765 : 85 47 __ STA T2 + 0 
2767 : a9 00 __ LDA #$00
2769 : e9 00 __ SBC #$00
276b : 85 48 __ STA T2 + 1 
276d : d0 06 __ BNE $2775 ; (redraw.s35 + 0)
.s39:
276f : a5 4c __ LDA T5 + 0 
2771 : c5 47 __ CMP T2 + 0 
2773 : f0 13 __ BEQ $2788 ; (redraw.s33 + 0)
.s35:
2775 : 18 __ __ CLC
2776 : a5 47 __ LDA T2 + 0 
2778 : 69 08 __ ADC #$08
277a : 85 47 __ STA T2 + 0 
277c : a5 48 __ LDA T2 + 1 
277e : 69 00 __ ADC #$00
2780 : d0 27 __ BNE $27a9 ; (redraw.s36 + 0)
.s38:
2782 : a5 4c __ LDA T5 + 0 
2784 : c5 47 __ CMP T2 + 0 
2786 : d0 21 __ BNE $27a9 ; (redraw.s36 + 0)
.s33:
2788 : a5 1b __ LDA ACCU + 0 
278a : c5 45 __ CMP T1 + 0 
278c : 90 03 __ BCC $2791 ; (redraw.s34 + 0)
278e : 4c 72 26 JMP $2672 ; (redraw.s12 + 0)
.s34:
2791 : aa __ __ TAX
2792 : 65 49 __ ADC T3 + 0 
2794 : a8 __ __ TAY
.l57:
2795 : bd 0b 44 LDA $440b,x ; (pipe_tiles[0][0] + 11)
2798 : 99 58 5b STA $5b58,y ; (row_g[0] + 0)
279b : a9 05 __ LDA #$05
279d : 99 a8 5b STA $5ba8,y ; (row_c[0] + 0)
27a0 : c8 __ __ INY
27a1 : e8 __ __ INX
27a2 : e4 45 __ CPX T1 + 0 
27a4 : 90 ef __ BCC $2795 ; (redraw.l57 + 0)
27a6 : 4c 72 26 JMP $2672 ; (redraw.s12 + 0)
.s36:
27a9 : a6 1b __ LDX ACCU + 0 
27ab : e4 45 __ CPX T1 + 0 
27ad : b0 f7 __ BCS $27a6 ; (redraw.l57 + 17)
.s37:
27af : a9 58 __ LDA #$58
27b1 : 65 49 __ ADC T3 + 0 
27b3 : 85 47 __ STA T2 + 0 
27b5 : a9 5b __ LDA #$5b
27b7 : 69 00 __ ADC #$00
27b9 : 85 48 __ STA T2 + 1 
.l54:
27bb : bd 00 44 LDA $4400,x ; (pipe_tiles[0][0] + 0)
27be : a4 1b __ LDY ACCU + 0 
27c0 : e8 __ __ INX
27c1 : 86 1b __ STX ACCU + 0 
27c3 : 91 47 __ STA (T2 + 0),y 
27c5 : e4 45 __ CPX T1 + 0 
27c7 : 90 f2 __ BCC $27bb ; (redraw.l54 + 0)
27c9 : 4c 72 26 JMP $2672 ; (redraw.s12 + 0)
--------------------------------------------------------------------
memset@proxy: ; memset@proxy
27cc : a9 00 __ LDA #$00
27ce : 85 10 __ STA P3 
27d0 : a9 00 __ LDA #$00
27d2 : 85 12 __ STA P5 
--------------------------------------------------------------------
memset: ; memset(void*,i16,i16)->void
;  28, "/Users/lukaszdziwosz/Desktop/80Terminal/80Terminal_C128/.tools/oscar64/include/string.h"
.s4:
27d4 : a5 0f __ LDA P2 
27d6 : a6 12 __ LDX P5 
27d8 : f0 0c __ BEQ $27e6 ; (memset.s4 + 18)
27da : a0 00 __ LDY #$00
27dc : 91 0d __ STA (P0),y 
27de : c8 __ __ INY
27df : d0 fb __ BNE $27dc ; (memset.s4 + 8)
27e1 : e6 0e __ INC P1 
27e3 : ca __ __ DEX
27e4 : d0 f6 __ BNE $27dc ; (memset.s4 + 8)
27e6 : a4 11 __ LDY P4 
27e8 : f0 05 __ BEQ $27ef ; (memset.s3 + 0)
27ea : 88 __ __ DEY
27eb : 91 0d __ STA (P0),y 
27ed : d0 fb __ BNE $27ea ; (memset.s4 + 22)
.s3:
27ef : 60 __ __ RTS
--------------------------------------------------------------------
physical_cell: ; physical_cell(u16,u8,u8)->void
; 179, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
27f0 : a9 f9 __ LDA #$f9
27f2 : 85 1b __ STA ACCU + 0 
27f4 : a6 0e __ LDX P1 ; (a + 1)
27f6 : 8a __ __ TXA
27f7 : 18 __ __ CLC
27f8 : 69 5b __ ADC #$5b
27fa : 85 1c __ STA ACCU + 1 
27fc : a5 0f __ LDA P2 ; (g + 0)
27fe : a4 0d __ LDY P0 ; (a + 0)
2800 : d1 1b __ CMP (ACCU + 0),y 
2802 : d0 04 __ BNE $2808 ; (physical_cell.s5 + 0)
.s13:
2804 : a9 00 __ LDA #$00
2806 : f0 04 __ BEQ $280c ; (physical_cell.s6 + 0)
.s5:
2808 : 91 1b __ STA (ACCU + 0),y 
280a : a9 01 __ LDA #$01
.s6:
280c : 85 43 __ STA T2 + 0 
280e : a9 c9 __ LDA #$c9
2810 : 85 1b __ STA ACCU + 0 
2812 : 8a __ __ TXA
2813 : 18 __ __ CLC
2814 : 69 63 __ ADC #$63
2816 : 85 1c __ STA ACCU + 1 
2818 : a5 10 __ LDA P3 ; (col + 0)
281a : d1 1b __ CMP (ACCU + 0),y 
281c : f0 0b __ BEQ $2829 ; (physical_cell.s12 + 0)
.s7:
281e : 91 1b __ STA (ACCU + 0),y 
2820 : a5 43 __ LDA T2 + 0 
2822 : 09 02 __ ORA #$02
2824 : 85 43 __ STA T2 + 0 
2826 : 4c 2d 28 JMP $282d ; (physical_cell.s8 + 0)
.s12:
2829 : a5 43 __ LDA T2 + 0 
282b : f0 59 __ BEQ $2886 ; (physical_cell.s3 + 0)
.s8:
282d : 0a __ __ ASL
282e : 0a __ __ ASL
282f : 05 43 __ ORA T2 + 0 
2831 : 85 1b __ STA ACCU + 0 
2833 : a9 99 __ LDA #$99
2835 : 85 43 __ STA T2 + 0 
2837 : 8a __ __ TXA
2838 : 18 __ __ CLC
2839 : 69 6b __ ADC #$6b
283b : 85 44 __ STA T2 + 1 
283d : b1 43 __ LDA (T2 + 0),y 
283f : 85 1c __ STA ACCU + 1 
2841 : 05 1b __ ORA ACCU + 0 
2843 : 91 43 __ STA (T2 + 0),y 
2845 : a5 1c __ LDA ACCU + 1 
2847 : d0 31 __ BNE $287a ; (physical_cell.s9 + 0)
.s11:
2849 : ad 0a 83 LDA $830a ; (dirty_count + 0)
284c : 85 1b __ STA ACCU + 0 
284e : 18 __ __ CLC
284f : 69 01 __ ADC #$01
2851 : 8d 0a 83 STA $830a ; (dirty_count + 0)
2854 : ad 0b 83 LDA $830b ; (dirty_count + 1)
2857 : 85 1c __ STA ACCU + 1 
2859 : 69 00 __ ADC #$00
285b : 8d 0b 83 STA $830b ; (dirty_count + 1)
285e : 06 1b __ ASL ACCU + 0 
2860 : 26 1c __ ROL ACCU + 1 
2862 : 18 __ __ CLC
2863 : a9 6a __ LDA #$6a
2865 : 65 1b __ ADC ACCU + 0 
2867 : 85 1b __ STA ACCU + 0 
2869 : a9 73 __ LDA #$73
286b : 65 1c __ ADC ACCU + 1 
286d : 85 1c __ STA ACCU + 1 
286f : 98 __ __ TYA
2870 : a0 00 __ LDY #$00
2872 : 91 1b __ STA (ACCU + 0),y 
2874 : 8a __ __ TXA
2875 : c8 __ __ INY
2876 : 91 1b __ STA (ACCU + 0),y 
2878 : a9 00 __ LDA #$00
.s9:
287a : 29 03 __ AND #$03
287c : d0 08 __ BNE $2886 ; (physical_cell.s3 + 0)
.s10:
287e : ee 0c 83 INC $830c ; (front_count + 0)
2881 : d0 03 __ BNE $2886 ; (physical_cell.s3 + 0)
.s14:
2883 : ee 0d 83 INC $830d ; (front_count + 1)
.s3:
2886 : 60 __ __ RTS
--------------------------------------------------------------------
number: ; number(u8,u16)->void
; 197, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
2887 : 18 __ __ CLC
2888 : a5 11 __ LDA P4 ; (x + 0)
288a : 69 03 __ ADC #$03
288c : 85 11 __ STA P4 ; (x + 0)
288e : a5 12 __ LDA P5 ; (n + 0)
2890 : 85 1b __ STA ACCU + 0 
2892 : a9 04 __ LDA #$04
2894 : 85 47 __ STA T3 + 0 
2896 : a9 0d __ LDA #$0d
2898 : 85 10 __ STA P3 
289a : a5 13 __ LDA P6 ; (n + 1)
289c : 4c a7 28 JMP $28a7 ; (number.l5 + 0)
.s6:
289f : a5 45 __ LDA T0 + 0 
28a1 : c6 11 __ DEC P4 ; (x + 0)
28a3 : 85 1b __ STA ACCU + 0 
28a5 : a5 46 __ LDA T0 + 1 
.l5:
28a7 : 85 1c __ STA ACCU + 1 
28a9 : ad 39 5b LDA $5b39 ; (row_addr[0] + 46)
28ac : 18 __ __ CLC
28ad : 65 11 __ ADC P4 ; (x + 0)
28af : 85 0d __ STA P0 
28b1 : ad 3a 5b LDA $5b3a ; (row_addr[0] + 47)
28b4 : 69 00 __ ADC #$00
28b6 : 85 0e __ STA P1 
28b8 : a9 0a __ LDA #$0a
28ba : 20 a2 41 JSR $41a2 ; (divmod + 53)
28bd : a5 1b __ LDA ACCU + 0 
28bf : 85 45 __ STA T0 + 0 
28c1 : a5 1c __ LDA ACCU + 1 
28c3 : 85 46 __ STA T0 + 1 
28c5 : 18 __ __ CLC
28c6 : a5 05 __ LDA WORK + 2 
28c8 : 69 11 __ ADC #$11
28ca : 85 0f __ STA P2 
28cc : 20 f0 27 JSR $27f0 ; (physical_cell.s4 + 0)
28cf : c6 47 __ DEC T3 + 0 
28d1 : d0 cc __ BNE $289f ; (number.s6 + 0)
.s3:
28d3 : 60 __ __ RTS
--------------------------------------------------------------------
bird_draw: ; bird_draw()->void
; 315, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s1:
28d4 : a5 53 __ LDA T13 + 0 
28d6 : 8d f6 bf STA $bff6 ; (bird_draw@stack + 0)
28d9 : a5 54 __ LDA T14 + 0 
28db : 8d f7 bf STA $bff7 ; (bird_draw@stack + 1)
.s4:
28de : ad ff 42 LDA $42ff ; (bird_row + 0)
28e1 : 85 52 __ STA T12 + 0 
28e3 : ad 52 5b LDA $5b52 ; (bird_y + 0)
28e6 : 85 4c __ STA T6 + 0 
28e8 : ad 53 5b LDA $5b53 ; (bird_y + 1)
28eb : 4a __ __ LSR
28ec : 66 4c __ ROR T6 + 0 
28ee : 4a __ __ LSR
28ef : 66 4c __ ROR T6 + 0 
28f1 : 4a __ __ LSR
28f2 : 66 4c __ ROR T6 + 0 
28f4 : 4a __ __ LSR
28f5 : 66 4c __ ROR T6 + 0 
28f7 : a6 4c __ LDX T6 + 0 
28f9 : 86 4d __ STX T7 + 0 
28fb : 4a __ __ LSR
28fc : 66 4d __ ROR T7 + 0 
28fe : 4a __ __ LSR
28ff : 66 4d __ ROR T7 + 0 
2901 : 4a __ __ LSR
2902 : 66 4d __ ROR T7 + 0 
2904 : a5 4d __ LDA T7 + 0 
2906 : 8d ff 42 STA $42ff ; (bird_row + 0)
2909 : a5 52 __ LDA T12 + 0 
290b : c9 ff __ CMP #$ff
290d : f0 1f __ BEQ $292e ; (bird_draw.s48 + 0)
.s5:
290f : 85 53 __ STA T13 + 0 
2911 : 4c 18 29 JMP $2918 ; (bird_draw.l6 + 0)
.s16:
2914 : e6 53 __ INC T13 + 0 
2916 : a5 53 __ LDA T13 + 0 
.l6:
2918 : 85 4e __ STA T8 + 0 
291a : 18 __ __ CLC
291b : a5 52 __ LDA T12 + 0 
291d : 69 02 __ ADC #$02
291f : b0 04 __ BCS $2925 ; (bird_draw.s7 + 0)
.s58:
2921 : c5 53 __ CMP T13 + 0 
2923 : 90 09 __ BCC $292e ; (bird_draw.s48 + 0)
.s7:
2925 : a5 53 __ LDA T13 + 0 
2927 : c9 15 __ CMP #$15
2929 : b0 03 __ BCS $292e ; (bird_draw.s48 + 0)
292b : 4c d0 29 JMP $29d0 ; (bird_draw.s8 + 0)
.s48:
292e : a9 01 __ LDA #$01
2930 : cd 3d 5b CMP $5b3d ; (state + 0)
2933 : d0 0b __ BNE $2940 ; (bird_draw.s59 + 0)
.s49:
2935 : ad 10 83 LDA $8310 ; (simulation_count + 0)
2938 : 29 0c __ AND #$0c
293a : 4a __ __ LSR
293b : 4a __ __ LSR
293c : aa __ __ TAX
293d : bd fb 42 LDA $42fb,x ; (flap[0] + 0)
.s59:
2940 : 0a __ __ ASL
2941 : 0a __ __ ASL
2942 : 0a __ __ ASL
2943 : 45 4c __ EOR T6 + 0 
2945 : 29 f8 __ AND #$f8
2947 : 45 4c __ EOR T6 + 0 
2949 : 8d 12 83 STA $8312 ; (bird_pose + 0)
294c : a5 4d __ LDA T7 + 0 
294e : ac 13 83 LDY $8313 ; (shown_set + 0)
2951 : cd fc 43 CMP $43fc ; (shown_row + 0)
2954 : f0 06 __ BEQ $295c ; (bird_draw.s50 + 0)
.s57:
2956 : 98 __ __ TYA
2957 : 49 01 __ EOR #$01
2959 : a8 __ __ TAY
295a : a5 4d __ LDA T7 + 0 
.s50:
295c : 8c 14 83 STY $8314 ; (bird_set + 0)
295f : c5 52 __ CMP T12 + 0 
2961 : d0 05 __ BNE $2968 ; (bird_draw.s52 + 0)
.s51:
2963 : ad f8 5b LDA $5bf8 ; (bird_stale + 0)
2966 : f0 5d __ BEQ $29c5 ; (bird_draw.s3 + 0)
.s52:
2968 : 84 1b __ STY ACCU + 0 
296a : a9 00 __ LDA #$00
296c : 85 4b __ STA T5 + 0 
296e : 8d f8 5b STA $5bf8 ; (bird_stale + 0)
2971 : 85 1c __ STA ACCU + 1 
2973 : a9 0f __ LDA #$0f
2975 : 20 35 41 JSR $4135 ; (mul16by8 + 0)
2978 : 18 __ __ CLC
2979 : a5 1b __ LDA ACCU + 0 
297b : 69 60 __ ADC #$60
297d : 85 46 __ STA T2 + 0 
297f : 18 __ __ CLC
.l53:
2980 : a5 4d __ LDA T7 + 0 
2982 : 65 4b __ ADC T5 + 0 
2984 : b0 3f __ BCS $29c5 ; (bird_draw.s3 + 0)
.s56:
2986 : c9 15 __ CMP #$15
2988 : b0 3b __ BCS $29c5 ; (bird_draw.s3 + 0)
.s54:
298a : 0a __ __ ASL
298b : 85 45 __ STA T1 + 0 
298d : a9 1e __ LDA #$1e
298f : 85 49 __ STA T4 + 0 
2991 : a0 00 __ LDY #$00
.l62:
2993 : 84 47 __ STY T3 + 0 
2995 : a6 45 __ LDX T1 + 0 
2997 : a5 46 __ LDA T2 + 0 
2999 : 85 0f __ STA P2 
299b : bd 0b 5b LDA $5b0b,x ; (row_addr[0] + 0)
299e : 18 __ __ CLC
299f : 65 49 __ ADC T4 + 0 
29a1 : 85 0d __ STA P0 
29a3 : bd 0c 5b LDA $5b0c,x ; (row_addr[0] + 1)
29a6 : 69 00 __ ADC #$00
29a8 : 85 0e __ STA P1 
29aa : b9 16 44 LDA $4416,y ; (bird_colours[0] + 0)
29ad : 85 10 __ STA P3 
29af : 20 f0 27 JSR $27f0 ; (physical_cell.s4 + 0)
29b2 : e6 46 __ INC T2 + 0 
29b4 : e6 49 __ INC T4 + 0 
29b6 : a4 47 __ LDY T3 + 0 
29b8 : c8 __ __ INY
29b9 : c0 05 __ CPY #$05
29bb : d0 d6 __ BNE $2993 ; (bird_draw.l62 + 0)
.s55:
29bd : e6 4b __ INC T5 + 0 
29bf : a5 4b __ LDA T5 + 0 
29c1 : c9 03 __ CMP #$03
29c3 : 90 bb __ BCC $2980 ; (bird_draw.l53 + 0)
.s3:
29c5 : ad f6 bf LDA $bff6 ; (bird_draw@stack + 0)
29c8 : 85 53 __ STA T13 + 0 
29ca : ad f7 bf LDA $bff7 ; (bird_draw@stack + 1)
29cd : 85 54 __ STA T14 + 0 
29cf : 60 __ __ RTS
.s8:
29d0 : c5 4d __ CMP T7 + 0 
29d2 : 90 0f __ BCC $29e3 ; (bird_draw.s9 + 0)
.s46:
29d4 : a5 4d __ LDA T7 + 0 
29d6 : 69 01 __ ADC #$01
29d8 : 90 03 __ BCC $29dd ; (bird_draw.s47 + 0)
29da : 4c 14 29 JMP $2914 ; (bird_draw.s16 + 0)
.s47:
29dd : c5 53 __ CMP T13 + 0 
29df : b0 f9 __ BCS $29da ; (bird_draw.s46 + 6)
.s63:
29e1 : a5 53 __ LDA T13 + 0 
.s9:
29e3 : c9 15 __ CMP #$15
29e5 : d0 04 __ BNE $29eb ; (bird_draw.s11 + 0)
.s10:
29e7 : a9 01 __ LDA #$01
29e9 : d0 02 __ BNE $29ed ; (bird_draw.s12 + 0)
.s11:
29eb : a9 00 __ LDA #$00
.s12:
29ed : 85 54 __ STA T14 + 0 
29ef : a5 53 __ LDA T13 + 0 
29f1 : 0a __ __ ASL
29f2 : 85 4f __ STA T9 + 0 
29f4 : a9 1e __ LDA #$1e
29f6 : 85 50 __ STA T10 + 0 
.l13:
29f8 : a6 4f __ LDX T9 + 0 
29fa : bd 0b 5b LDA $5b0b,x ; (row_addr[0] + 0)
29fd : 18 __ __ CLC
29fe : 65 50 __ ADC T10 + 0 
2a00 : 85 0d __ STA P0 
2a02 : bd 0c 5b LDA $5b0c,x ; (row_addr[0] + 1)
2a05 : 69 00 __ ADC #$00
2a07 : 85 0e __ STA P1 
2a09 : a5 54 __ LDA T14 + 0 
2a0b : f0 07 __ BEQ $2a14 ; (bird_draw.s17 + 0)
.s14:
2a0d : a9 05 __ LDA #$05
2a0f : 85 51 __ STA T11 + 0 
2a11 : 4c af 2a JMP $2aaf ; (bird_draw.s15 + 0)
.s17:
2a14 : 85 46 __ STA T2 + 0 
2a16 : a2 20 __ LDX #$20
2a18 : 86 43 __ STX T0 + 0 
2a1a : a2 04 __ LDX #$04
2a1c : 86 51 __ STX T11 + 0 
.l18:
2a1e : 0a __ __ ASL
2a1f : 0a __ __ ASL
2a20 : aa __ __ TAX
2a21 : 38 __ __ SEC
2a22 : a5 50 __ LDA T10 + 0 
2a24 : fd 3e 5b SBC $5b3e,x ; (pipes[0].x + 0)
2a27 : a8 __ __ TAY
2a28 : a9 00 __ LDA #$00
2a2a : fd 3f 5b SBC $5b3f,x ; (pipes[0].x + 1)
2a2d : 85 4a __ STA T4 + 1 
2a2f : 49 80 __ EOR #$80
2a31 : c9 7f __ CMP #$7f
2a33 : d0 02 __ BNE $2a37 ; (bird_draw.s45 + 0)
.s44:
2a35 : c0 ff __ CPY #$ff
.s45:
2a37 : 90 69 __ BCC $2aa2 ; (bird_draw.s24 + 0)
.s19:
2a39 : a5 4a __ LDA T4 + 1 
2a3b : 30 06 __ BMI $2a43 ; (bird_draw.s20 + 0)
.s43:
2a3d : d0 63 __ BNE $2aa2 ; (bird_draw.s24 + 0)
.s42:
2a3f : c0 08 __ CPY #$08
2a41 : b0 5f __ BCS $2aa2 ; (bird_draw.s24 + 0)
.s20:
2a43 : a5 53 __ LDA T13 + 0 
2a45 : dd 40 5b CMP $5b40,x ; (pipes[0].gap + 0)
2a48 : 90 0d __ BCC $2a57 ; (bird_draw.s21 + 0)
.s40:
2a4a : bd 40 5b LDA $5b40,x ; (pipes[0].gap + 0)
2a4d : 69 06 __ ADC #$06
2a4f : b0 51 __ BCS $2aa2 ; (bird_draw.s24 + 0)
.s41:
2a51 : c5 4e __ CMP T8 + 0 
2a53 : 90 02 __ BCC $2a57 ; (bird_draw.s21 + 0)
.s61:
2a55 : d0 4b __ BNE $2aa2 ; (bird_draw.s24 + 0)
.s21:
2a57 : bd 40 5b LDA $5b40,x ; (pipes[0].gap + 0)
2a5a : 38 __ __ SEC
2a5b : e9 01 __ SBC #$01
2a5d : 85 47 __ STA T3 + 0 
2a5f : a9 00 __ LDA #$00
2a61 : e9 00 __ SBC #$00
2a63 : 85 48 __ STA T3 + 1 
2a65 : d0 06 __ BNE $2a6d ; (bird_draw.s30 + 0)
.s39:
2a67 : a5 4e __ LDA T8 + 0 
2a69 : c5 47 __ CMP T3 + 0 
2a6b : f0 59 __ BEQ $2ac6 ; (bird_draw.s22 + 0)
.s30:
2a6d : 18 __ __ CLC
2a6e : a5 47 __ LDA T3 + 0 
2a70 : 69 08 __ ADC #$08
2a72 : 85 47 __ STA T3 + 0 
2a74 : a5 48 __ LDA T3 + 1 
2a76 : 69 00 __ ADC #$00
2a78 : d0 06 __ BNE $2a80 ; (bird_draw.s31 + 0)
.s38:
2a7a : a5 4e __ LDA T8 + 0 
2a7c : c5 47 __ CMP T3 + 0 
2a7e : f0 46 __ BEQ $2ac6 ; (bird_draw.s22 + 0)
.s31:
2a80 : a5 4a __ LDA T4 + 1 
2a82 : d0 1e __ BNE $2aa2 ; (bird_draw.s24 + 0)
.s37:
2a84 : c0 07 __ CPY #$07
2a86 : b0 1a __ BCS $2aa2 ; (bird_draw.s24 + 0)
.s32:
2a88 : a9 04 __ LDA #$04
2a8a : 85 51 __ STA T11 + 0 
2a8c : 98 __ __ TYA
2a8d : d0 07 __ BNE $2a96 ; (bird_draw.s34 + 0)
.s33:
2a8f : a9 0a __ LDA #$0a
.s60:
2a91 : 85 43 __ STA T0 + 0 
2a93 : 4c a2 2a JMP $2aa2 ; (bird_draw.s24 + 0)
.s34:
2a96 : c9 06 __ CMP #$06
2a98 : d0 04 __ BNE $2a9e ; (bird_draw.s36 + 0)
.s35:
2a9a : a9 0c __ LDA #$0c
2a9c : d0 f3 __ BNE $2a91 ; (bird_draw.s60 + 0)
.s36:
2a9e : a9 0b __ LDA #$0b
2aa0 : 85 43 __ STA T0 + 0 
.s24:
2aa2 : e6 46 __ INC T2 + 0 
2aa4 : a5 46 __ LDA T2 + 0 
2aa6 : c9 04 __ CMP #$04
2aa8 : f0 03 __ BEQ $2aad ; (bird_draw.s64 + 0)
2aaa : 4c 1e 2a JMP $2a1e ; (bird_draw.l18 + 0)
.s64:
2aad : a5 43 __ LDA T0 + 0 
.s15:
2aaf : 85 0f __ STA P2 
2ab1 : a5 51 __ LDA T11 + 0 
2ab3 : 85 10 __ STA P3 
2ab5 : 20 f0 27 JSR $27f0 ; (physical_cell.s4 + 0)
2ab8 : e6 50 __ INC T10 + 0 
2aba : a5 50 __ LDA T10 + 0 
2abc : c9 23 __ CMP #$23
2abe : b0 03 __ BCS $2ac3 ; (bird_draw.s15 + 20)
2ac0 : 4c f8 29 JMP $29f8 ; (bird_draw.l13 + 0)
2ac3 : 4c 14 29 JMP $2914 ; (bird_draw.s16 + 0)
.s22:
2ac6 : a9 05 __ LDA #$05
2ac8 : 85 51 __ STA T11 + 0 
2aca : c0 ff __ CPY #$ff
2acc : d0 04 __ BNE $2ad2 ; (bird_draw.s25 + 0)
.s23:
2ace : a9 0d __ LDA #$0d
2ad0 : d0 bf __ BNE $2a91 ; (bird_draw.s60 + 0)
.s25:
2ad2 : 98 __ __ TYA
2ad3 : d0 04 __ BNE $2ad9 ; (bird_draw.s27 + 0)
.s26:
2ad5 : a9 0e __ LDA #$0e
2ad7 : d0 b8 __ BNE $2a91 ; (bird_draw.s60 + 0)
.s27:
2ad9 : c9 07 __ CMP #$07
2adb : d0 04 __ BNE $2ae1 ; (bird_draw.s29 + 0)
.s28:
2add : a9 10 __ LDA #$10
2adf : d0 b0 __ BNE $2a91 ; (bird_draw.s60 + 0)
.s29:
2ae1 : a9 0f __ LDA #$0f
2ae3 : d0 ac __ BNE $2a91 ; (bird_draw.s60 + 0)
--------------------------------------------------------------------
game_over: ; game_over()->void
; 616, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
2ae5 : a9 1e __ LDA #$1e
2ae7 : 8d 32 83 STA $8332 ; (death_delay + 0)
2aea : a9 02 __ LDA #$02
2aec : 8d 3d 5b STA $5b3d ; (state + 0)
2aef : a9 4a __ LDA #$4a
2af1 : 85 11 __ STA P4 
2af3 : ad 0f 83 LDA $830f ; (best + 1)
2af6 : cd 4f 5b CMP $5b4f ; (score + 1)
2af9 : d0 06 __ BNE $2b01 ; (game_over.s8 + 0)
.s7:
2afb : ad 0e 83 LDA $830e ; (best + 0)
2afe : cd 4e 5b CMP $5b4e ; (score + 0)
.s8:
2b01 : b0 0c __ BCS $2b0f ; (game_over.s6 + 0)
.s5:
2b03 : ad 4e 5b LDA $5b4e ; (score + 0)
2b06 : 8d 0e 83 STA $830e ; (best + 0)
2b09 : ad 4f 5b LDA $5b4f ; (score + 1)
2b0c : 8d 0f 83 STA $830f ; (best + 1)
.s6:
2b0f : ad 0e 83 LDA $830e ; (best + 0)
2b12 : 85 12 __ STA P5 
2b14 : ad 0f 83 LDA $830f ; (best + 1)
2b17 : 85 13 __ STA P6 
2b19 : 20 87 28 JSR $2887 ; (number.s4 + 0)
--------------------------------------------------------------------
banner: ; banner()->void
; 476, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
2b1c : a2 00 __ LDX #$00
2b1e : ad 3d 5b LDA $5b3d ; (state + 0)
2b21 : 85 4a __ STA T5 + 0 
2b23 : d0 08 __ BNE $2b2d ; (banner.s6 + 0)
.s5:
2b25 : a9 01 __ LDA #$01
2b27 : 85 4b __ STA T6 + 0 
2b29 : a9 02 __ LDA #$02
2b2b : d0 04 __ BNE $2b31 ; (banner.s7 + 0)
.s6:
2b2d : 86 4b __ STX T6 + 0 
2b2f : a9 06 __ LDA #$06
.s7:
2b31 : 86 4c __ STX T7 + 0 
2b33 : 8d 69 73 STA $7369 ; (panel_y + 0)
2b36 : 85 48 __ STA T3 + 0 
2b38 : a9 0d __ LDA #$0d
2b3a : 85 10 __ STA P3 
.l8:
2b3c : a5 48 __ LDA T3 + 0 
2b3e : 0a __ __ ASL
2b3f : 85 49 __ STA T4 + 0 
2b41 : a0 00 __ LDY #$00
2b43 : 84 4d __ STY T8 + 0 
2b45 : 84 47 __ STY T1 + 0 
.l24:
2b47 : a5 4c __ LDA T7 + 0 
2b49 : f0 08 __ BEQ $2b53 ; (banner.s11 + 0)
.s9:
2b4b : c9 07 __ CMP #$07
2b4d : d0 11 __ BNE $2b60 ; (banner.s12 + 0)
.s10:
2b4f : a9 02 __ LDA #$02
2b51 : 85 47 __ STA T1 + 0 
.s11:
2b53 : a5 4d __ LDA T8 + 0 
2b55 : c9 01 __ CMP #$01
2b57 : a9 00 __ LDA #$00
2b59 : 69 9a __ ADC #$9a
2b5b : 65 47 __ ADC T1 + 0 
2b5d : 4c 62 2b JMP $2b62 ; (banner.l22 + 0)
.s12:
2b60 : a9 00 __ LDA #$00
.l22:
2b62 : 85 0f __ STA P2 
2b64 : 98 __ __ TYA
2b65 : 18 __ __ CLC
2b66 : 69 1c __ ADC #$1c
2b68 : 85 47 __ STA T1 + 0 
2b6a : a6 49 __ LDX T4 + 0 
2b6c : 18 __ __ CLC
2b6d : 7d 0b 5b ADC $5b0b,x ; (row_addr[0] + 0)
2b70 : 85 0d __ STA P0 
2b72 : bd 0c 5b LDA $5b0c,x ; (row_addr[0] + 1)
2b75 : 69 00 __ ADC #$00
2b77 : 85 0e __ STA P1 
2b79 : 20 f0 27 JSR $27f0 ; (physical_cell.s4 + 0)
2b7c : e6 4d __ INC T8 + 0 
2b7e : a5 4d __ LDA T8 + 0 
2b80 : c9 18 __ CMP #$18
2b82 : b0 11 __ BCS $2b95 ; (banner.s14 + 0)
.s13:
2b84 : a5 47 __ LDA T1 + 0 
2b86 : 69 e5 __ ADC #$e5
2b88 : a8 __ __ TAY
2b89 : a9 00 __ LDA #$00
2b8b : 85 47 __ STA T1 + 0 
2b8d : a5 4d __ LDA T8 + 0 
2b8f : c9 17 __ CMP #$17
2b91 : d0 cd __ BNE $2b60 ; (banner.s12 + 0)
2b93 : f0 b2 __ BEQ $2b47 ; (banner.l24 + 0)
.s14:
2b95 : e6 48 __ INC T3 + 0 
2b97 : e6 4c __ INC T7 + 0 
2b99 : a5 4c __ LDA T7 + 0 
2b9b : c9 08 __ CMP #$08
2b9d : 90 9d __ BCC $2b3c ; (banner.l8 + 0)
.s15:
2b9f : a5 4b __ LDA T6 + 0 
2ba1 : f0 1a __ BEQ $2bbd ; (banner.s18 + 0)
.s16:
2ba3 : a9 2c __ LDA #$2c
2ba5 : 85 13 __ STA P6 
2ba7 : a9 bd __ LDA #$bd
2ba9 : 85 12 __ STA P5 
2bab : 20 27 2c JSR $2c27 ; (panel_text@proxy + 0)
2bae : a9 05 __ LDA #$05
.s23:
2bb0 : 85 11 __ STA P4 
2bb2 : a9 2c __ LDA #$2c
2bb4 : a0 c7 __ LDY #$c7
.s17:
2bb6 : 84 12 __ STY P5 
2bb8 : 85 13 __ STA P6 
2bba : 4c 2b 2c JMP $2c2b ; (panel_text.s4 + 0)
.s18:
2bbd : a5 4a __ LDA T5 + 0 
2bbf : c9 02 __ CMP #$02
2bc1 : d0 49 __ BNE $2c0c ; (banner.s20 + 0)
.s19:
2bc3 : a9 01 __ LDA #$01
2bc5 : 85 11 __ STA P4 
2bc7 : a9 2c __ LDA #$2c
2bc9 : 85 13 __ STA P6 
2bcb : a9 d5 __ LDA #$d5
2bcd : 85 12 __ STA P5 
2bcf : 20 2b 2c JSR $2c2b ; (panel_text.s4 + 0)
2bd2 : ad 4e 5b LDA $5b4e ; (score + 0)
2bd5 : 85 0f __ STA P2 
2bd7 : a9 35 __ LDA #$35
2bd9 : 85 0d __ STA P0 
2bdb : a9 2d __ LDA #$2d
2bdd : 85 0e __ STA P1 
2bdf : ad 4f 5b LDA $5b4f ; (score + 1)
2be2 : 85 10 __ STA P3 
2be4 : 20 df 2c JSR $2cdf ; (score_line.s4 + 0)
2be7 : a9 03 __ LDA #$03
2be9 : 85 11 __ STA P4 
2beb : 20 28 42 JSR $4228 ; (panel_text@proxy + 0)
2bee : ad 0e 83 LDA $830e ; (best + 0)
2bf1 : 85 0f __ STA P2 
2bf3 : a9 3c __ LDA #$3c
2bf5 : 85 0d __ STA P0 
2bf7 : a9 2d __ LDA #$2d
2bf9 : 85 0e __ STA P1 
2bfb : ad 0f 83 LDA $830f ; (best + 1)
2bfe : 85 10 __ STA P3 
2c00 : 20 df 2c JSR $2cdf ; (score_line.s4 + 0)
2c03 : e6 11 __ INC P4 
2c05 : 20 28 42 JSR $4228 ; (panel_text@proxy + 0)
2c08 : a9 06 __ LDA #$06
2c0a : d0 a4 __ BNE $2bb0 ; (banner.s23 + 0)
.s20:
2c0c : c9 03 __ CMP #$03
2c0e : d0 16 __ BNE $2c26 ; (banner.s3 + 0)
.s21:
2c10 : a9 2d __ LDA #$2d
2c12 : 85 13 __ STA P6 
2c14 : a9 43 __ LDA #$43
2c16 : 85 12 __ STA P5 
2c18 : 20 27 2c JSR $2c27 ; (panel_text@proxy + 0)
2c1b : a9 05 __ LDA #$05
2c1d : 85 11 __ STA P4 
2c1f : a9 2d __ LDA #$2d
2c21 : a0 4a __ LDY #$4a
2c23 : 4c b6 2b JMP $2bb6 ; (banner.s17 + 0)
.s3:
2c26 : 60 __ __ RTS
--------------------------------------------------------------------
panel_text@proxy: ; panel_text@proxy
2c27 : a9 02 __ LDA #$02
2c29 : 85 11 __ STA P4 
--------------------------------------------------------------------
panel_text: ; panel_text(u8,const u8*)->void
; 454, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
2c2b : a0 00 __ LDY #$00
2c2d : b1 12 __ LDA (P5),y ; (s + 0)
2c2f : d0 01 __ BNE $2c32 ; (panel_text.s5 + 0)
2c31 : 60 __ __ RTS
.s5:
2c32 : 85 46 __ STA T4 + 0 
2c34 : a5 12 __ LDA P5 ; (s + 0)
2c36 : 85 43 __ STA T0 + 0 
2c38 : a5 13 __ LDA P6 ; (s + 1)
2c3a : 85 44 __ STA T0 + 1 
2c3c : ad 69 73 LDA $7369 ; (panel_y + 0)
2c3f : 18 __ __ CLC
2c40 : 65 11 __ ADC P4 ; (y + 0)
2c42 : 85 1b __ STA ACCU + 0 
2c44 : a2 00 __ LDX #$00
.l15:
2c46 : c8 __ __ INY
2c47 : d0 02 __ BNE $2c4b ; (panel_text.s18 + 0)
.s17:
2c49 : e6 44 __ INC T0 + 1 
.s18:
2c4b : e8 __ __ INX
2c4c : b1 43 __ LDA (T0 + 0),y 
2c4e : d0 f6 __ BNE $2c46 ; (panel_text.l15 + 0)
.s6:
2c50 : a5 46 __ LDA T4 + 0 
2c52 : f0 68 __ BEQ $2cbc ; (panel_text.s3 + 0)
.s7:
2c54 : 86 45 __ STX T2 + 0 
2c56 : a5 1b __ LDA ACCU + 0 
2c58 : 0a __ __ ASL
2c59 : 85 46 __ STA T4 + 0 
2c5b : 38 __ __ SEC
2c5c : a9 18 __ LDA #$18
2c5e : e5 45 __ SBC T2 + 0 
2c60 : a8 __ __ TAY
2c61 : a9 00 __ LDA #$00
2c63 : e9 00 __ SBC #$00
2c65 : aa __ __ TAX
2c66 : 0a __ __ ASL
2c67 : 98 __ __ TYA
2c68 : 69 00 __ ADC #$00
2c6a : a8 __ __ TAY
2c6b : 8a __ __ TXA
2c6c : 69 00 __ ADC #$00
2c6e : 4a __ __ LSR
2c6f : 98 __ __ TYA
2c70 : 6a __ __ ROR
2c71 : 18 __ __ CLC
2c72 : 69 1c __ ADC #$1c
2c74 : 85 45 __ STA T2 + 0 
2c76 : a9 0d __ LDA #$0d
2c78 : 85 10 __ STA P3 
.l8:
2c7a : a6 46 __ LDX T4 + 0 
2c7c : bd 0b 5b LDA $5b0b,x ; (row_addr[0] + 0)
2c7f : 18 __ __ CLC
2c80 : 65 45 __ ADC T2 + 0 
2c82 : 85 0d __ STA P0 
2c84 : bd 0c 5b LDA $5b0c,x ; (row_addr[0] + 1)
2c87 : 69 00 __ ADC #$00
2c89 : 85 0e __ STA P1 
2c8b : a0 00 __ LDY #$00
2c8d : b1 12 __ LDA (P5),y ; (s + 0)
2c8f : c9 30 __ CMP #$30
2c91 : 90 11 __ BCC $2ca4 ; (panel_text.s11 + 0)
.s9:
2c93 : c9 3a __ CMP #$3a
2c95 : b0 05 __ BCS $2c9c ; (panel_text.s12 + 0)
.s10:
2c97 : e9 1e __ SBC #$1e
2c99 : 4c a9 2c JMP $2ca9 ; (panel_text.s16 + 0)
.s12:
2c9c : c9 41 __ CMP #$41
2c9e : 90 04 __ BCC $2ca4 ; (panel_text.s11 + 0)
.s13:
2ca0 : c9 5b __ CMP #$5b
2ca2 : 90 03 __ BCC $2ca7 ; (panel_text.s14 + 0)
.s11:
2ca4 : 98 __ __ TYA
2ca5 : f0 02 __ BEQ $2ca9 ; (panel_text.s16 + 0)
.s14:
2ca7 : e9 c0 __ SBC #$c0
.s16:
2ca9 : 85 0f __ STA P2 
2cab : 20 f0 27 JSR $27f0 ; (physical_cell.s4 + 0)
2cae : e6 12 __ INC P5 ; (s + 0)
2cb0 : d0 02 __ BNE $2cb4 ; (panel_text.s20 + 0)
.s19:
2cb2 : e6 13 __ INC P6 ; (s + 1)
.s20:
2cb4 : e6 45 __ INC T2 + 0 
2cb6 : a0 00 __ LDY #$00
2cb8 : b1 12 __ LDA (P5),y ; (s + 0)
2cba : d0 be __ BNE $2c7a ; (panel_text.l8 + 0)
.s3:
2cbc : 60 __ __ RTS
--------------------------------------------------------------------
2cbd : __ __ __ BYT 46 4c 41 50 50 59 20 38 30 00                   : FLAPPY 80.
--------------------------------------------------------------------
2cc7 : __ __ __ BYT 53 50 41 43 45 20 4f 52 20 46 49 52 45 00       : SPACE OR FIRE.
--------------------------------------------------------------------
2cd5 : __ __ __ BYT 47 41 4d 45 20 4f 56 45 52 00                   : GAME OVER.
--------------------------------------------------------------------
score_line: ; score_line(const u8*,u16)->const u8*
; 466, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
2cdf : a0 00 __ LDY #$00
.l5:
2ce1 : b1 0d __ LDA (P0),y ; (label + 0)
2ce3 : 99 15 83 STA $8315,y ; (line[0] + 0)
2ce6 : c8 __ __ INY
2ce7 : c0 06 __ CPY #$06
2ce9 : d0 f6 __ BNE $2ce1 ; (score_line.l5 + 0)
.s6:
2ceb : a9 00 __ LDA #$00
2ced : 8d 1f 83 STA $831f ; (line[0] + 10)
2cf0 : a5 0f __ LDA P2 ; (n + 0)
2cf2 : 85 1b __ STA ACCU + 0 
2cf4 : a5 10 __ LDA P3 ; (n + 1)
2cf6 : 85 1c __ STA ACCU + 1 
2cf8 : a9 0a __ LDA #$0a
2cfa : 20 a2 41 JSR $41a2 ; (divmod + 53)
2cfd : 18 __ __ CLC
2cfe : a5 05 __ LDA WORK + 2 
2d00 : 69 30 __ ADC #$30
2d02 : 8d 1e 83 STA $831e ; (line[0] + 9)
2d05 : a9 0a __ LDA #$0a
2d07 : 20 a2 41 JSR $41a2 ; (divmod + 53)
2d0a : 18 __ __ CLC
2d0b : a5 05 __ LDA WORK + 2 
2d0d : 69 30 __ ADC #$30
2d0f : 8d 1d 83 STA $831d ; (line[0] + 8)
2d12 : a9 0a __ LDA #$0a
2d14 : 20 a2 41 JSR $41a2 ; (divmod + 53)
2d17 : 18 __ __ CLC
2d18 : a5 05 __ LDA WORK + 2 
2d1a : 69 30 __ ADC #$30
2d1c : 8d 1c 83 STA $831c ; (line[0] + 7)
2d1f : a9 0a __ LDA #$0a
2d21 : 20 a2 41 JSR $41a2 ; (divmod + 53)
2d24 : 18 __ __ CLC
2d25 : a5 05 __ LDA WORK + 2 
2d27 : 69 30 __ ADC #$30
2d29 : 8d 1b 83 STA $831b ; (line[0] + 6)
2d2c : a9 15 __ LDA #$15
2d2e : 85 1b __ STA ACCU + 0 
2d30 : a9 83 __ LDA #$83
2d32 : 85 1c __ STA ACCU + 1 
.s3:
2d34 : 60 __ __ RTS
--------------------------------------------------------------------
2d35 : __ __ __ BYT 53 43 4f 52 45 20 00                            : SCORE .
--------------------------------------------------------------------
2d3c : __ __ __ BYT 42 45 53 54 20 20 00                            : BEST  .
--------------------------------------------------------------------
2d43 : __ __ __ BYT 50 41 55 53 45 44 00                            : PAUSED.
--------------------------------------------------------------------
2d4a : __ __ __ BYT 50 20 54 4f 20 43 4f 4e 54 49 4e 55 45 00       : P TO CONTINUE.
--------------------------------------------------------------------
wait_frame: ; wait_frame()->void
; 171, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
2d58 : ad 00 d6 LDA $d600 
2d5b : 29 20 __ AND #$20
2d5d : f0 21 __ BEQ $2d80 ; (wait_frame.l6 + 0)
.s5:
2d5f : 20 8f 2d JSR $2d8f ; (stopwatch.l4 + 0)
2d62 : ad 20 83 LDA $8320 ; (show_time + 0)
2d65 : 38 __ __ SEC
2d66 : e5 1b __ SBC ACCU + 0 
2d68 : 85 1b __ STA ACCU + 0 
2d6a : ad 21 83 LDA $8321 ; (show_time + 1)
2d6d : e5 1c __ SBC ACCU + 1 
2d6f : 85 1c __ STA ACCU + 1 
2d71 : a9 27 __ LDA #$27
2d73 : c5 1c __ CMP ACCU + 1 
2d75 : f0 03 __ BEQ $2d7a ; (wait_frame.s8 + 0)
.s9:
2d77 : b0 07 __ BCS $2d80 ; (wait_frame.l6 + 0)
2d79 : 60 __ __ RTS
.s8:
2d7a : a5 1b __ LDA ACCU + 0 
2d7c : c9 11 __ CMP #$11
2d7e : b0 0e __ BCS $2d8e ; (wait_frame.s3 + 0)
.l6:
2d80 : ad 00 d6 LDA $d600 
2d83 : 29 20 __ AND #$20
2d85 : d0 f9 __ BNE $2d80 ; (wait_frame.l6 + 0)
.l7:
2d87 : ad 00 d6 LDA $d600 
2d8a : 29 20 __ AND #$20
2d8c : f0 f9 __ BEQ $2d87 ; (wait_frame.l7 + 0)
.s3:
2d8e : 60 __ __ RTS
--------------------------------------------------------------------
stopwatch: ; stopwatch()->u16
; 157, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.l4:
2d8f : ac 05 dd LDY $dd05 
2d92 : ad 04 dd LDA $dd04 
2d95 : cc 05 dd CPY $dd05 
2d98 : d0 f5 __ BNE $2d8f ; (stopwatch.l4 + 0)
.s3:
2d9a : 84 1c __ STY ACCU + 1 
2d9c : 85 1b __ STA ACCU + 0 
2d9e : 60 __ __ RTS
--------------------------------------------------------------------
show_frame: ; show_frame()->void
; 852, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s1:
2d9f : a5 53 __ LDA T0 + 0 
2da1 : 8d f0 bf STA $bff0 ; (show_frame@stack + 0)
2da4 : a5 54 __ LDA T0 + 1 
2da6 : 8d f1 bf STA $bff1 ; (show_frame@stack + 1)
.s4:
2da9 : 20 8f 2d JSR $2d8f ; (stopwatch.l4 + 0)
2dac : a9 1c __ LDA #$1c
2dae : 8d 00 d6 STA $d600 
2db1 : a5 1b __ LDA ACCU + 0 
2db3 : 8d 20 83 STA $8320 ; (show_time + 0)
2db6 : a5 1c __ LDA ACCU + 1 
2db8 : 8d 21 83 STA $8321 ; (show_time + 1)
2dbb : ad 82 44 LDA $4482 ; (saved_regs[0] + 28)
2dbe : 29 0f __ AND #$0f
2dc0 : 09 10 __ ORA #$10
2dc2 : 85 53 __ STA T0 + 0 
2dc4 : ad 54 5b LDA $5b54 ; (phase + 0)
2dc7 : 18 __ __ CLC
2dc8 : 69 01 __ ADC #$01
2dca : 0a __ __ ASL
2dcb : 0a __ __ ASL
2dcc : 0a __ __ ASL
2dcd : 0a __ __ ASL
2dce : 0a __ __ ASL
2dcf : 05 53 __ ORA T0 + 0 
.l5:
2dd1 : 2c 00 d6 BIT $d600 
2dd4 : 10 fb __ BPL $2dd1 ; (show_frame.l5 + 0)
.s6:
2dd6 : 8d 01 d6 STA $d601 
2dd9 : ad 22 83 LDA $8322 ; (flash + 0)
2ddc : f0 18 __ BEQ $2df6 ; (show_frame.s11 + 0)
.s7:
2dde : a9 1a __ LDA #$1a
2de0 : 8d 00 d6 STA $d600 
2de3 : ce 22 83 DEC $8322 ; (flash + 0)
2de6 : f0 04 __ BEQ $2dec ; (show_frame.s101 + 0)
.s8:
2de8 : a9 0f __ LDA #$0f
2dea : d0 02 __ BNE $2dee ; (show_frame.l9 + 0)
.s101:
2dec : a9 06 __ LDA #$06
.l9:
2dee : 2c 00 d6 BIT $d600 
2df1 : 10 fb __ BPL $2dee ; (show_frame.l9 + 0)
.s10:
2df3 : 8d 01 d6 STA $d601 
.s11:
2df6 : 20 df 31 JSR $31df ; (load_pose.s4 + 0)
2df9 : ad 14 83 LDA $8314 ; (bird_set + 0)
2dfc : 8d 13 83 STA $8313 ; (shown_set + 0)
2dff : ad ff 42 LDA $42ff ; (bird_row + 0)
2e02 : 8d fc 43 STA $43fc ; (shown_row + 0)
2e05 : ad 00 d6 LDA $d600 
2e08 : 29 20 __ AND #$20
2e0a : d0 08 __ BNE $2e14 ; (show_frame.s12 + 0)
.s100:
2e0c : ee 27 83 INC $8327 ; (blank_overruns + 0)
2e0f : d0 03 __ BNE $2e14 ; (show_frame.s12 + 0)
.s121:
2e11 : ee 28 83 INC $8328 ; (blank_overruns + 1)
.s12:
2e14 : ee 29 83 INC $8329 ; (frame_count + 0)
2e17 : d0 03 __ BNE $2e1c ; (show_frame.s105 + 0)
.s104:
2e19 : ee 2a 83 INC $832a ; (frame_count + 1)
.s105:
2e1c : ad 2b 83 LDA $832b ; (flip + 0)
2e1f : d0 25 __ BNE $2e46 ; (show_frame.s13 + 0)
.s16:
2e21 : ad 0d 83 LDA $830d ; (front_count + 1)
2e24 : 0d 0c 83 ORA $830c ; (front_count + 0)
2e27 : f0 18 __ BEQ $2e41 ; (show_frame.s20 + 0)
.s17:
2e29 : a9 03 __ LDA #$03
2e2b : 85 11 __ STA P4 
2e2d : ad 2c 83 LDA $832c ; (page + 0)
2e30 : f0 08 __ BEQ $2e3a ; (show_frame.s99 + 0)
.s18:
2e32 : a9 00 __ LDA #$00
2e34 : 85 0f __ STA P2 
2e36 : a9 10 __ LDA #$10
2e38 : d0 02 __ BNE $2e3c ; (show_frame.s19 + 0)
.s99:
2e3a : 85 0f __ STA P2 
.s19:
2e3c : 85 10 __ STA P3 
2e3e : 20 89 32 JSR $3289 ; (write_cells.s4 + 0)
.s20:
2e41 : ad 57 5b LDA $5b57 ; (redrawn + 0)
2e44 : d0 2e __ BNE $2e74 ; (show_frame.s21 + 0)
.s13:
2e46 : ae 3d 5b LDX $5b3d ; (state + 0)
2e49 : ca __ __ DEX
2e4a : d0 1d __ BNE $2e69 ; (show_frame.s3 + 0)
.s14:
2e4c : ad 2d 83 LDA $832d ; (prerendered + 0)
2e4f : 4c 65 2e JMP $2e65 ; (show_frame.l123 + 0)
.s15:
2e52 : ad 2d 83 LDA $832d ; (prerendered + 0)
2e55 : 85 53 __ STA T0 + 0 
2e57 : 85 17 __ STA P10 
2e59 : e6 53 __ INC T0 + 0 
2e5b : a5 53 __ LDA T0 + 0 
2e5d : 8d 2d 83 STA $832d ; (prerendered + 0)
2e60 : 20 a0 34 JSR $34a0 ; (prerender.s1 + 0)
2e63 : a5 53 __ LDA T0 + 0 
.l123:
2e65 : c9 04 __ CMP #$04
2e67 : 90 e9 __ BCC $2e52 ; (show_frame.s15 + 0)
.s3:
2e69 : ad f0 bf LDA $bff0 ; (show_frame@stack + 0)
2e6c : 85 53 __ STA T0 + 0 
2e6e : ad f1 bf LDA $bff1 ; (show_frame@stack + 1)
2e71 : 85 54 __ STA T0 + 1 
2e73 : 60 __ __ RTS
.s21:
2e74 : a9 ff __ LDA #$ff
2e76 : 8d 25 83 STA $8325 ; (copy_dst + 0)
2e79 : 8d 26 83 STA $8326 ; (copy_dst + 1)
2e7c : 8d 23 83 STA $8323 ; (copy_src + 0)
2e7f : 8d 24 83 STA $8324 ; (copy_src + 1)
2e82 : a9 00 __ LDA #$00
2e84 : 8d 2d 83 STA $832d ; (prerendered + 0)
2e87 : 85 43 __ STA T1 + 0 
2e89 : a9 10 __ LDA #$10
2e8b : 85 44 __ STA T1 + 1 
2e8d : ad 2c 83 LDA $832c ; (page + 0)
2e90 : f0 06 __ BEQ $2e98 ; (show_frame.s98 + 0)
.s22:
2e92 : a9 00 __ LDA #$00
2e94 : 85 53 __ STA T0 + 0 
2e96 : f0 06 __ BEQ $2e9e ; (show_frame.s23 + 0)
.s98:
2e98 : 85 53 __ STA T0 + 0 
2e9a : 85 44 __ STA T1 + 1 
2e9c : a9 10 __ LDA #$10
.s23:
2e9e : 85 54 __ STA T0 + 1 
2ea0 : ae 57 5b LDX $5b57 ; (redrawn + 0)
2ea3 : ca __ __ DEX
2ea4 : d0 03 __ BNE $2ea9 ; (show_frame.s59 + 0)
2ea6 : 4c 83 30 JMP $3083 ; (show_frame.s24 + 0)
.s59:
2ea9 : ad 69 73 LDA $7369 ; (panel_y + 0)
2eac : 85 51 __ STA T8 + 0 
2eae : 4c b5 2e JMP $2eb5 ; (show_frame.l60 + 0)
.s103:
2eb1 : e6 51 __ INC T8 + 0 
2eb3 : a5 51 __ LDA T8 + 0 
.l60:
2eb5 : aa __ __ TAX
2eb6 : ad 69 73 LDA $7369 ; (panel_y + 0)
2eb9 : 18 __ __ CLC
2eba : 69 08 __ ADC #$08
2ebc : 90 03 __ BCC $2ec1 ; (show_frame.s97 + 0)
2ebe : 4c 5e 2f JMP $2f5e ; (show_frame.s61 + 0)
.s97:
2ec1 : c5 51 __ CMP T8 + 0 
2ec3 : 90 02 __ BCC $2ec7 ; (show_frame.s90 + 0)
.s117:
2ec5 : d0 f7 __ BNE $2ebe ; (show_frame.l60 + 9)
.s90:
2ec7 : ad 0a 83 LDA $830a ; (dirty_count + 0)
2eca : 0a __ __ ASL
2ecb : 85 43 __ STA T1 + 0 
2ecd : a9 6a __ LDA #$6a
2ecf : 85 53 __ STA T0 + 0 
2ed1 : a9 73 __ LDA #$73
2ed3 : 85 54 __ STA T0 + 1 
2ed5 : ad 0b 83 LDA $830b ; (dirty_count + 1)
2ed8 : 2a __ __ ROL
2ed9 : aa __ __ TAX
2eda : 05 43 __ ORA T1 + 0 
2edc : f0 56 __ BEQ $2f34 ; (show_frame.s95 + 0)
.s91:
2ede : 18 __ __ CLC
2edf : a9 6a __ LDA #$6a
2ee1 : 65 43 __ ADC T1 + 0 
2ee3 : 85 43 __ STA T1 + 0 
2ee5 : 8a __ __ TXA
2ee6 : 69 73 __ ADC #$73
2ee8 : 85 44 __ STA T1 + 1 
2eea : a9 6a __ LDA #$6a
2eec : 85 45 __ STA T2 + 0 
2eee : a9 73 __ LDA #$73
2ef0 : 85 46 __ STA T2 + 1 
2ef2 : a9 99 __ LDA #$99
2ef4 : 85 49 __ STA T4 + 0 
.l92:
2ef6 : a0 00 __ LDY #$00
2ef8 : b1 45 __ LDA (T2 + 0),y 
2efa : 85 47 __ STA T3 + 0 
2efc : c8 __ __ INY
2efd : b1 45 __ LDA (T2 + 0),y 
2eff : aa __ __ TAX
2f00 : 18 __ __ CLC
2f01 : 69 6b __ ADC #$6b
2f03 : 85 4a __ STA T4 + 1 
2f05 : a4 47 __ LDY T3 + 0 
2f07 : b1 49 __ LDA (T4 + 0),y 
2f09 : f0 14 __ BEQ $2f1f ; (show_frame.s94 + 0)
.s93:
2f0b : 98 __ __ TYA
2f0c : a0 00 __ LDY #$00
2f0e : 91 53 __ STA (T0 + 0),y 
2f10 : 8a __ __ TXA
2f11 : c8 __ __ INY
2f12 : 91 53 __ STA (T0 + 0),y 
2f14 : 18 __ __ CLC
2f15 : a5 53 __ LDA T0 + 0 
2f17 : 69 02 __ ADC #$02
2f19 : 85 53 __ STA T0 + 0 
2f1b : 90 02 __ BCC $2f1f ; (show_frame.s94 + 0)
.s118:
2f1d : e6 54 __ INC T0 + 1 
.s94:
2f1f : 18 __ __ CLC
2f20 : a5 45 __ LDA T2 + 0 
2f22 : 69 02 __ ADC #$02
2f24 : 85 45 __ STA T2 + 0 
2f26 : 90 02 __ BCC $2f2a ; (show_frame.s120 + 0)
.s119:
2f28 : e6 46 __ INC T2 + 1 
.s120:
2f2a : c5 43 __ CMP T1 + 0 
2f2c : d0 c8 __ BNE $2ef6 ; (show_frame.l92 + 0)
.s96:
2f2e : a5 46 __ LDA T2 + 1 
2f30 : c5 44 __ CMP T1 + 1 
2f32 : d0 c2 __ BNE $2ef6 ; (show_frame.l92 + 0)
.s95:
2f34 : 38 __ __ SEC
2f35 : a5 53 __ LDA T0 + 0 
2f37 : e9 6a __ SBC #$6a
2f39 : aa __ __ TAX
2f3a : a5 54 __ LDA T0 + 1 
2f3c : e9 73 __ SBC #$73
2f3e : c9 80 __ CMP #$80
2f40 : 6a __ __ ROR
2f41 : 8d 0b 83 STA $830b ; (dirty_count + 1)
2f44 : 8a __ __ TXA
2f45 : 6a __ __ ROR
2f46 : 8d 0a 83 STA $830a ; (dirty_count + 0)
.s57:
2f49 : a9 00 __ LDA #$00
2f4b : 8d 57 5b STA $5b57 ; (redrawn + 0)
2f4e : 20 8f 2d JSR $2d8f ; (stopwatch.l4 + 0)
2f51 : a5 1b __ LDA ACCU + 0 
2f53 : 8d 20 83 STA $8320 ; (show_time + 0)
2f56 : a5 1c __ LDA ACCU + 1 
2f58 : 8d 21 83 STA $8321 ; (show_time + 1)
2f5b : 4c 46 2e JMP $2e46 ; (show_frame.s13 + 0)
.s61:
2f5e : 8a __ __ TXA
2f5f : 0a __ __ ASL
2f60 : aa __ __ TAX
2f61 : bd 0b 5b LDA $5b0b,x ; (row_addr[0] + 0)
2f64 : 85 45 __ STA T2 + 0 
2f66 : 18 __ __ CLC
2f67 : 69 1c __ ADC #$1c
2f69 : 85 47 __ STA T3 + 0 
2f6b : bd 0c 5b LDA $5b0c,x ; (row_addr[0] + 1)
2f6e : aa __ __ TAX
2f6f : 69 00 __ ADC #$00
2f71 : 85 48 __ STA T3 + 1 
2f73 : 18 __ __ CLC
2f74 : 65 44 __ ADC T1 + 1 
2f76 : 85 4a __ STA T4 + 1 
2f78 : 18 __ __ CLC
2f79 : a5 48 __ LDA T3 + 1 
2f7b : 65 54 __ ADC T0 + 1 
2f7d : a8 __ __ TAY
2f7e : 4d 26 83 EOR $8326 ; (copy_dst + 1)
2f81 : f0 0d __ BEQ $2f90 ; (show_frame.s65 + 0)
.s62:
2f83 : a9 12 __ LDA #$12
2f85 : 8d 00 d6 STA $d600 
.l63:
2f88 : 2c 00 d6 BIT $d600 
2f8b : 10 fb __ BPL $2f88 ; (show_frame.l63 + 0)
.s64:
2f8d : 8c 01 d6 STY $d601 
.s65:
2f90 : a9 13 __ LDA #$13
2f92 : 8d 00 d6 STA $d600 
.l66:
2f95 : 2c 00 d6 BIT $d600 
2f98 : 10 fb __ BPL $2f95 ; (show_frame.l66 + 0)
.s67:
2f9a : a5 47 __ LDA T3 + 0 
2f9c : 8d 01 d6 STA $d601 
2f9f : ad 24 83 LDA $8324 ; (copy_src + 1)
2fa2 : 45 4a __ EOR T4 + 1 
2fa4 : f0 0f __ BEQ $2fb5 ; (show_frame.s71 + 0)
.s68:
2fa6 : a9 20 __ LDA #$20
2fa8 : 8d 00 d6 STA $d600 
.l69:
2fab : 2c 00 d6 BIT $d600 
2fae : 10 fb __ BPL $2fab ; (show_frame.l69 + 0)
.s70:
2fb0 : a5 4a __ LDA T4 + 1 
2fb2 : 8d 01 d6 STA $d601 
.s71:
2fb5 : a9 21 __ LDA #$21
2fb7 : 8d 00 d6 STA $d600 
.l72:
2fba : 2c 00 d6 BIT $d600 
2fbd : 10 fb __ BPL $2fba ; (show_frame.l72 + 0)
.s73:
2fbf : a5 47 __ LDA T3 + 0 
2fc1 : 8d 01 d6 STA $d601 
2fc4 : a9 1e __ LDA #$1e
2fc6 : 8d 00 d6 STA $d600 
.l74:
2fc9 : 2c 00 d6 BIT $d600 
2fcc : 10 fb __ BPL $2fc9 ; (show_frame.l74 + 0)
.s75:
2fce : a9 18 __ LDA #$18
2fd0 : 8d 01 d6 STA $d601 
2fd3 : 18 __ __ CLC
2fd4 : a5 44 __ LDA T1 + 1 
2fd6 : 69 08 __ ADC #$08
2fd8 : 18 __ __ CLC
2fd9 : 65 48 __ ADC T3 + 1 
2fdb : 85 4e __ STA T6 + 1 
2fdd : 18 __ __ CLC
2fde : a5 47 __ LDA T3 + 0 
2fe0 : 69 18 __ ADC #$18
2fe2 : 90 03 __ BCC $2fe7 ; (show_frame.s116 + 0)
.s115:
2fe4 : e6 4a __ INC T4 + 1 
2fe6 : 18 __ __ CLC
.s116:
2fe7 : a5 54 __ LDA T0 + 1 
2fe9 : 69 08 __ ADC #$08
2feb : 18 __ __ CLC
2fec : 65 48 __ ADC T3 + 1 
2fee : 85 48 __ STA T3 + 1 
2ff0 : 18 __ __ CLC
2ff1 : a5 47 __ LDA T3 + 0 
2ff3 : 69 18 __ ADC #$18
2ff5 : 98 __ __ TYA
2ff6 : 69 00 __ ADC #$00
2ff8 : 45 48 __ EOR T3 + 1 
2ffa : f0 0f __ BEQ $300b ; (show_frame.s79 + 0)
.s76:
2ffc : a9 12 __ LDA #$12
2ffe : 8d 00 d6 STA $d600 
.l77:
3001 : 2c 00 d6 BIT $d600 
3004 : 10 fb __ BPL $3001 ; (show_frame.l77 + 0)
.s78:
3006 : a5 48 __ LDA T3 + 1 
3008 : 8d 01 d6 STA $d601 
.s79:
300b : a9 13 __ LDA #$13
300d : 8d 00 d6 STA $d600 
.l80:
3010 : 2c 00 d6 BIT $d600 
3013 : 10 fb __ BPL $3010 ; (show_frame.l80 + 0)
.s81:
3015 : a5 47 __ LDA T3 + 0 
3017 : 8d 01 d6 STA $d601 
301a : a5 4e __ LDA T6 + 1 
301c : 45 4a __ EOR T4 + 1 
301e : f0 0f __ BEQ $302f ; (show_frame.s85 + 0)
.s82:
3020 : a9 20 __ LDA #$20
3022 : 8d 00 d6 STA $d600 
.l83:
3025 : 2c 00 d6 BIT $d600 
3028 : 10 fb __ BPL $3025 ; (show_frame.l83 + 0)
.s84:
302a : a5 4e __ LDA T6 + 1 
302c : 8d 01 d6 STA $d601 
.s85:
302f : a9 21 __ LDA #$21
3031 : 8d 00 d6 STA $d600 
.l86:
3034 : 2c 00 d6 BIT $d600 
3037 : 10 fb __ BPL $3034 ; (show_frame.l86 + 0)
.s87:
3039 : a5 47 __ LDA T3 + 0 
303b : 8d 01 d6 STA $d601 
303e : a9 1e __ LDA #$1e
3040 : 8d 00 d6 STA $d600 
.l88:
3043 : 2c 00 d6 BIT $d600 
3046 : 10 fb __ BPL $3043 ; (show_frame.l88 + 0)
.s89:
3048 : a9 18 __ LDA #$18
304a : 8d 01 d6 STA $d601 
304d : 18 __ __ CLC
304e : a5 47 __ LDA T3 + 0 
3050 : 69 18 __ ADC #$18
3052 : 8d 25 83 STA $8325 ; (copy_dst + 0)
3055 : a5 48 __ LDA T3 + 1 
3057 : 69 00 __ ADC #$00
3059 : 8d 26 83 STA $8326 ; (copy_dst + 1)
305c : 18 __ __ CLC
305d : a5 47 __ LDA T3 + 0 
305f : 69 18 __ ADC #$18
3061 : 8d 23 83 STA $8323 ; (copy_src + 0)
3064 : a5 4e __ LDA T6 + 1 
3066 : 69 00 __ ADC #$00
3068 : 8d 24 83 STA $8324 ; (copy_src + 1)
306b : 18 __ __ CLC
306c : a9 b5 __ LDA #$b5
306e : 65 45 __ ADC T2 + 0 
3070 : 85 45 __ STA T2 + 0 
3072 : 8a __ __ TXA
3073 : 69 6b __ ADC #$6b
3075 : 85 46 __ STA T2 + 1 
3077 : a9 00 __ LDA #$00
3079 : a0 17 __ LDY #$17
.l102:
307b : 91 45 __ STA (T2 + 0),y 
307d : 88 __ __ DEY
307e : 10 fb __ BPL $307b ; (show_frame.l102 + 0)
3080 : 4c b1 2e JMP $2eb1 ; (show_frame.s103 + 0)
.s24:
3083 : 86 4a __ STX T4 + 1 
3085 : a5 44 __ LDA T1 + 1 
3087 : 09 08 __ ORA #$08
3089 : 85 46 __ STA T2 + 1 
308b : a5 54 __ LDA T0 + 1 
308d : 09 08 __ ORA #$08
308f : 85 48 __ STA T3 + 1 
.l25:
3091 : ad 26 83 LDA $8326 ; (copy_dst + 1)
3094 : 45 54 __ EOR T0 + 1 
3096 : f0 0f __ BEQ $30a7 ; (show_frame.s29 + 0)
.s26:
3098 : a9 12 __ LDA #$12
309a : 8d 00 d6 STA $d600 
.l27:
309d : 2c 00 d6 BIT $d600 
30a0 : 10 fb __ BPL $309d ; (show_frame.l27 + 0)
.s28:
30a2 : a5 54 __ LDA T0 + 1 
30a4 : 8d 01 d6 STA $d601 
.s29:
30a7 : a9 13 __ LDA #$13
30a9 : 8d 00 d6 STA $d600 
.l30:
30ac : 2c 00 d6 BIT $d600 
30af : 10 fb __ BPL $30ac ; (show_frame.l30 + 0)
.s31:
30b1 : a5 53 __ LDA T0 + 0 
30b3 : 8d 01 d6 STA $d601 
30b6 : ad 24 83 LDA $8324 ; (copy_src + 1)
30b9 : 45 44 __ EOR T1 + 1 
30bb : f0 0f __ BEQ $30cc ; (show_frame.s35 + 0)
.s32:
30bd : a9 20 __ LDA #$20
30bf : 8d 00 d6 STA $d600 
.l33:
30c2 : 2c 00 d6 BIT $d600 
30c5 : 10 fb __ BPL $30c2 ; (show_frame.l33 + 0)
.s34:
30c7 : a5 44 __ LDA T1 + 1 
30c9 : 8d 01 d6 STA $d601 
.s35:
30cc : a9 21 __ LDA #$21
30ce : 8d 00 d6 STA $d600 
.l36:
30d1 : 2c 00 d6 BIT $d600 
30d4 : 10 fb __ BPL $30d1 ; (show_frame.l36 + 0)
.s37:
30d6 : a5 43 __ LDA T1 + 0 
30d8 : 8d 01 d6 STA $d601 
30db : a9 1e __ LDA #$1e
30dd : 8d 00 d6 STA $d600 
.l38:
30e0 : 2c 00 d6 BIT $d600 
30e3 : 10 fb __ BPL $30e0 ; (show_frame.l38 + 0)
.s39:
30e5 : a9 fa __ LDA #$fa
30e7 : 8d 01 d6 STA $d601 
30ea : 18 __ __ CLC
30eb : a5 46 __ LDA T2 + 1 
30ed : 65 4a __ ADC T4 + 1 
30ef : a8 __ __ TAY
30f0 : 18 __ __ CLC
30f1 : a5 43 __ LDA T1 + 0 
30f3 : 69 fa __ ADC #$fa
30f5 : 85 43 __ STA T1 + 0 
30f7 : 90 03 __ BCC $30fc ; (show_frame.s107 + 0)
.s106:
30f9 : e6 44 __ INC T1 + 1 
30fb : 18 __ __ CLC
.s107:
30fc : a5 48 __ LDA T3 + 1 
30fe : 65 4a __ ADC T4 + 1 
3100 : 85 4e __ STA T6 + 1 
3102 : 18 __ __ CLC
3103 : a5 53 __ LDA T0 + 0 
3105 : 69 fa __ ADC #$fa
3107 : 85 53 __ STA T0 + 0 
3109 : a5 54 __ LDA T0 + 1 
310b : 69 00 __ ADC #$00
310d : 85 54 __ STA T0 + 1 
310f : 45 4e __ EOR T6 + 1 
3111 : f0 0f __ BEQ $3122 ; (show_frame.s43 + 0)
.s40:
3113 : a9 12 __ LDA #$12
3115 : 8d 00 d6 STA $d600 
.l41:
3118 : 2c 00 d6 BIT $d600 
311b : 10 fb __ BPL $3118 ; (show_frame.l41 + 0)
.s42:
311d : a5 4e __ LDA T6 + 1 
311f : 8d 01 d6 STA $d601 
.s43:
3122 : a9 13 __ LDA #$13
3124 : 8d 00 d6 STA $d600 
.l44:
3127 : 2c 00 d6 BIT $d600 
312a : 10 fb __ BPL $3127 ; (show_frame.l44 + 0)
.s45:
312c : 8e 01 d6 STX $d601 
312f : 98 __ __ TYA
3130 : 45 44 __ EOR T1 + 1 
3132 : f0 0d __ BEQ $3141 ; (show_frame.s49 + 0)
.s46:
3134 : a9 20 __ LDA #$20
3136 : 8d 00 d6 STA $d600 
.l47:
3139 : 2c 00 d6 BIT $d600 
313c : 10 fb __ BPL $3139 ; (show_frame.l47 + 0)
.s48:
313e : 8c 01 d6 STY $d601 
.s49:
3141 : a9 21 __ LDA #$21
3143 : 8d 00 d6 STA $d600 
.l50:
3146 : 2c 00 d6 BIT $d600 
3149 : 10 fb __ BPL $3146 ; (show_frame.l50 + 0)
.s51:
314b : 8e 01 d6 STX $d601 
314e : a9 1e __ LDA #$1e
3150 : 8d 00 d6 STA $d600 
.l52:
3153 : 2c 00 d6 BIT $d600 
3156 : 10 fb __ BPL $3153 ; (show_frame.l52 + 0)
.s53:
3158 : a9 fa __ LDA #$fa
315a : 8d 01 d6 STA $d601 
315d : 8a __ __ TXA
315e : 18 __ __ CLC
315f : 69 fa __ ADC #$fa
3161 : 8d 25 83 STA $8325 ; (copy_dst + 0)
3164 : a5 4e __ LDA T6 + 1 
3166 : 69 00 __ ADC #$00
3168 : 8d 26 83 STA $8326 ; (copy_dst + 1)
316b : 8a __ __ TXA
316c : 18 __ __ CLC
316d : 69 fa __ ADC #$fa
316f : 8d 23 83 STA $8323 ; (copy_src + 0)
3172 : 90 02 __ BCC $3176 ; (show_frame.s109 + 0)
.s108:
3174 : c8 __ __ INY
3175 : 18 __ __ CLC
.s109:
3176 : 8c 24 83 STY $8324 ; (copy_src + 1)
3179 : 8a __ __ TXA
317a : 69 fa __ ADC #$fa
317c : aa __ __ TAX
317d : a5 4a __ LDA T4 + 1 
317f : 69 00 __ ADC #$00
3181 : 85 4a __ STA T4 + 1 
3183 : c9 06 __ CMP #$06
3185 : b0 03 __ BCS $318a ; (show_frame.s122 + 0)
3187 : 4c 91 30 JMP $3091 ; (show_frame.l25 + 0)
.s122:
318a : d0 04 __ BNE $3190 ; (show_frame.s54 + 0)
.s58:
318c : e0 d7 __ CPX #$d7
318e : 90 f7 __ BCC $3187 ; (show_frame.s109 + 17)
.s54:
3190 : ad 0a 83 LDA $830a ; (dirty_count + 0)
3193 : 85 53 __ STA T0 + 0 
3195 : a9 00 __ LDA #$00
3197 : 8d 0a 83 STA $830a ; (dirty_count + 0)
319a : ae 0b 83 LDX $830b ; (dirty_count + 1)
319d : 8d 0b 83 STA $830b ; (dirty_count + 1)
31a0 : 8a __ __ TXA
31a1 : 05 53 __ ORA T0 + 0 
31a3 : d0 03 __ BNE $31a8 ; (show_frame.s55 + 0)
31a5 : 4c 49 2f JMP $2f49 ; (show_frame.s57 + 0)
.s55:
31a8 : a9 6a __ LDA #$6a
31aa : 85 43 __ STA T1 + 0 
31ac : a9 73 __ LDA #$73
31ae : 85 44 __ STA T1 + 1 
.l56:
31b0 : a0 00 __ LDY #$00
31b2 : b1 43 __ LDA (T1 + 0),y 
31b4 : 18 __ __ CLC
31b5 : 69 99 __ ADC #$99
31b7 : 85 45 __ STA T2 + 0 
31b9 : a9 6b __ LDA #$6b
31bb : c8 __ __ INY
31bc : 71 43 __ ADC (T1 + 0),y 
31be : 85 46 __ STA T2 + 1 
31c0 : a9 00 __ LDA #$00
31c2 : a8 __ __ TAY
31c3 : 91 45 __ STA (T2 + 0),y 
31c5 : 18 __ __ CLC
31c6 : a5 43 __ LDA T1 + 0 
31c8 : 69 02 __ ADC #$02
31ca : 85 43 __ STA T1 + 0 
31cc : 90 02 __ BCC $31d0 ; (show_frame.s114 + 0)
.s113:
31ce : e6 44 __ INC T1 + 1 
.s114:
31d0 : a5 53 __ LDA T0 + 0 
31d2 : d0 01 __ BNE $31d5 ; (show_frame.s111 + 0)
.s110:
31d4 : ca __ __ DEX
.s111:
31d5 : c6 53 __ DEC T0 + 0 
31d7 : d0 d7 __ BNE $31b0 ; (show_frame.l56 + 0)
.s112:
31d9 : 8a __ __ TXA
31da : d0 d4 __ BNE $31b0 ; (show_frame.l56 + 0)
31dc : 4c 49 2f JMP $2f49 ; (show_frame.s57 + 0)
--------------------------------------------------------------------
load_pose: ; load_pose()->void
; 397, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
31df : ad 14 83 LDA $8314 ; (bird_set + 0)
31e2 : 0a __ __ ASL
31e3 : 0a __ __ ASL
31e4 : 6d 54 5b ADC $5b54 ; (phase + 0)
31e7 : aa __ __ TAX
31e8 : ad 12 83 LDA $8312 ; (bird_pose + 0)
31eb : dd 5e 44 CMP $445e,x ; (set_pose[0][0] + 0)
31ee : d0 01 __ BNE $31f1 ; (load_pose.s5 + 0)
31f0 : 60 __ __ RTS
.s5:
31f1 : 9d 5e 44 STA $445e,x ; (set_pose[0][0] + 0)
31f4 : a9 12 __ LDA #$12
31f6 : 8d 00 d6 STA $d600 
31f9 : ad 12 83 LDA $8312 ; (bird_pose + 0)
31fc : 85 1b __ STA ACCU + 0 
31fe : a9 00 __ LDA #$00
3200 : 85 1c __ STA ACCU + 1 
3202 : a9 f0 __ LDA #$f0
3204 : 20 35 41 JSR $4135 ; (mul16by8 + 0)
3207 : 18 __ __ CLC
3208 : a5 1c __ LDA ACCU + 1 
320a : 69 90 __ ADC #$90
320c : aa __ __ TAX
320d : 38 __ __ SEC
320e : a9 00 __ LDA #$00
3210 : ed 14 83 SBC $8314 ; (bird_set + 0)
3213 : 29 f0 __ AND #$f0
3215 : ac 54 5b LDY $5b54 ; (phase + 0)
3218 : 19 fb 41 ORA $41fb,y ; (__multab8192L + 0)
321b : 85 1d __ STA ACCU + 2 
321d : b9 0c 42 LDA $420c,y ; (__multab8192H + 0)
3220 : 18 __ __ CLC
3221 : 69 26 __ ADC #$26
.l6:
3223 : 2c 00 d6 BIT $d600 
3226 : 10 fb __ BPL $3223 ; (load_pose.l6 + 0)
.s7:
3228 : 8d 01 d6 STA $d601 
322b : a0 13 __ LDY #$13
322d : 8c 00 d6 STY $d600 
.l8:
3230 : 2c 00 d6 BIT $d600 
3233 : 10 fb __ BPL $3230 ; (load_pose.l8 + 0)
.s9:
3235 : a8 __ __ TAY
3236 : a5 1d __ LDA ACCU + 2 
3238 : 8d 01 d6 STA $d601 
323b : 8a __ __ TXA
323c : 49 ff __ EOR #$ff
323e : f0 0d __ BEQ $324d ; (load_pose.s13 + 0)
.s10:
3240 : a9 20 __ LDA #$20
3242 : 8d 00 d6 STA $d600 
.l11:
3245 : 2c 00 d6 BIT $d600 
3248 : 10 fb __ BPL $3245 ; (load_pose.l11 + 0)
.s12:
324a : 8e 01 d6 STX $d601 
.s13:
324d : a9 21 __ LDA #$21
324f : 8d 00 d6 STA $d600 
.l14:
3252 : 2c 00 d6 BIT $d600 
3255 : 10 fb __ BPL $3252 ; (load_pose.l14 + 0)
.s15:
3257 : a5 1b __ LDA ACCU + 0 
3259 : 8d 01 d6 STA $d601 
325c : a9 1e __ LDA #$1e
325e : 8d 00 d6 STA $d600 
.l16:
3261 : 2c 00 d6 BIT $d600 
3264 : 10 fb __ BPL $3261 ; (load_pose.l16 + 0)
.s17:
3266 : a9 f0 __ LDA #$f0
3268 : 8d 01 d6 STA $d601 
326b : 18 __ __ CLC
326c : a5 1d __ LDA ACCU + 2 
326e : 69 f0 __ ADC #$f0
3270 : 8d 25 83 STA $8325 ; (copy_dst + 0)
3273 : 90 02 __ BCC $3277 ; (load_pose.s19 + 0)
.s18:
3275 : c8 __ __ INY
3276 : 18 __ __ CLC
.s19:
3277 : 8c 26 83 STY $8326 ; (copy_dst + 1)
327a : a5 1b __ LDA ACCU + 0 
327c : 69 f0 __ ADC #$f0
327e : 8d 23 83 STA $8323 ; (copy_src + 0)
3281 : a5 1c __ LDA ACCU + 1 
3283 : 69 90 __ ADC #$90
3285 : 8d 24 83 STA $8324 ; (copy_src + 1)
.s3:
3288 : 60 __ __ RTS
--------------------------------------------------------------------
write_cells: ; write_cells(u16,u8)->void
; 769, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
3289 : ad 0a 83 LDA $830a ; (dirty_count + 0)
328c : 0a __ __ ASL
328d : aa __ __ TAX
328e : ad 0b 83 LDA $830b ; (dirty_count + 1)
3291 : 2a __ __ ROL
3292 : 85 1c __ STA ACCU + 1 
3294 : 8a __ __ TXA
3295 : 18 __ __ CLC
3296 : 69 6a __ ADC #$6a
3298 : 85 45 __ STA T2 + 0 
329a : a9 73 __ LDA #$73
329c : 65 1c __ ADC ACCU + 1 
329e : 85 46 __ STA T2 + 1 
32a0 : a5 11 __ LDA P4 ; (bits + 0)
32a2 : 85 47 __ STA T3 + 0 
32a4 : a9 6a __ LDA #$6a
32a6 : 85 48 __ STA T4 + 0 
32a8 : a9 73 __ LDA #$73
32aa : 85 49 __ STA T4 + 1 
32ac : 8a __ __ TXA
32ad : 05 1c __ ORA ACCU + 1 
32af : f0 48 __ BEQ $32f9 ; (write_cells.s17 + 0)
.s5:
32b1 : a5 11 __ LDA P4 ; (bits + 0)
32b3 : 29 05 __ AND #$05
32b5 : 85 4a __ STA T5 + 0 
32b7 : a9 ff __ LDA #$ff
32b9 : 85 1b __ STA ACCU + 0 
32bb : 85 1c __ STA ACCU + 1 
32bd : a9 6a __ LDA #$6a
32bf : 85 4b __ STA T6 + 0 
32c1 : a9 73 __ LDA #$73
32c3 : 85 4c __ STA T6 + 1 
.l6:
32c5 : a0 00 __ LDY #$00
32c7 : b1 4b __ LDA (T6 + 0),y 
32c9 : 85 4d __ STA T7 + 0 
32cb : a9 99 __ LDA #$99
32cd : 85 43 __ STA T1 + 0 
32cf : 18 __ __ CLC
32d0 : c8 __ __ INY
32d1 : b1 4b __ LDA (T6 + 0),y 
32d3 : 85 4e __ STA T7 + 1 
32d5 : 69 6b __ ADC #$6b
32d7 : 85 44 __ STA T1 + 1 
32d9 : a4 4d __ LDY T7 + 0 
32db : b1 43 __ LDA (T1 + 0),y 
32dd : 25 4a __ AND T5 + 0 
32df : f0 03 __ BEQ $32e4 ; (write_cells.s16 + 0)
32e1 : 4c 1d 34 JMP $341d ; (write_cells.s7 + 0)
.s16:
32e4 : 18 __ __ CLC
32e5 : a5 4b __ LDA T6 + 0 
32e7 : 69 02 __ ADC #$02
32e9 : 85 4b __ STA T6 + 0 
32eb : 90 02 __ BCC $32ef ; (write_cells.s58 + 0)
.s57:
32ed : e6 4c __ INC T6 + 1 
.s58:
32ef : c5 45 __ CMP T2 + 0 
32f1 : d0 d2 __ BNE $32c5 ; (write_cells.l6 + 0)
.s46:
32f3 : a5 4c __ LDA T6 + 1 
32f5 : c5 46 __ CMP T2 + 1 
32f7 : d0 cc __ BNE $32c5 ; (write_cells.l6 + 0)
.s17:
32f9 : a5 45 __ LDA T2 + 0 
32fb : c9 6a __ CMP #$6a
32fd : d0 06 __ BNE $3305 ; (write_cells.s18 + 0)
.s45:
32ff : a5 46 __ LDA T2 + 1 
3301 : c9 73 __ CMP #$73
3303 : f0 78 __ BEQ $337d ; (write_cells.s34 + 0)
.s18:
3305 : a5 47 __ LDA T3 + 0 
3307 : 29 0a __ AND #$0a
3309 : 85 47 __ STA T3 + 0 
330b : 18 __ __ CLC
330c : a5 10 __ LDA P3 ; (base + 1)
330e : 69 08 __ ADC #$08
3310 : 85 10 __ STA P3 ; (base + 1)
3312 : a9 ff __ LDA #$ff
3314 : 85 1b __ STA ACCU + 0 
3316 : 85 1c __ STA ACCU + 1 
3318 : a9 6a __ LDA #$6a
331a : 85 4b __ STA T6 + 0 
331c : a9 73 __ LDA #$73
331e : 85 4c __ STA T6 + 1 
3320 : a9 99 __ LDA #$99
3322 : 85 4f __ STA T8 + 0 
.l19:
3324 : a0 00 __ LDY #$00
3326 : b1 4b __ LDA (T6 + 0),y 
3328 : 85 4d __ STA T7 + 0 
332a : 18 __ __ CLC
332b : c8 __ __ INY
332c : b1 4b __ LDA (T6 + 0),y 
332e : 85 4e __ STA T7 + 1 
3330 : 69 6b __ ADC #$6b
3332 : 85 50 __ STA T8 + 1 
3334 : a4 4d __ LDY T7 + 0 
3336 : b1 4f __ LDA (T8 + 0),y 
3338 : 85 51 __ STA T11 + 0 
333a : 25 47 __ AND T3 + 0 
333c : d0 5c __ BNE $339a ; (write_cells.s20 + 0)
.s29:
333e : a5 51 __ LDA T11 + 0 
3340 : a6 11 __ LDX P4 ; (bits + 0)
3342 : e0 0c __ CPX #$0c
3344 : f0 05 __ BEQ $334b ; (write_cells.s30 + 0)
.s36:
3346 : 29 0c __ AND #$0c
3348 : 4c 4f 33 JMP $334f ; (write_cells.s31 + 0)
.s30:
334b : 29 03 __ AND #$03
334d : 0a __ __ ASL
334e : 0a __ __ ASL
.s31:
334f : 91 4f __ STA (T8 + 0),y 
3351 : f0 15 __ BEQ $3368 ; (write_cells.s33 + 0)
.s32:
3353 : 98 __ __ TYA
3354 : a0 00 __ LDY #$00
3356 : 91 48 __ STA (T4 + 0),y 
3358 : a5 4e __ LDA T7 + 1 
335a : c8 __ __ INY
335b : 91 48 __ STA (T4 + 0),y 
335d : 18 __ __ CLC
335e : a5 48 __ LDA T4 + 0 
3360 : 69 02 __ ADC #$02
3362 : 85 48 __ STA T4 + 0 
3364 : 90 02 __ BCC $3368 ; (write_cells.s33 + 0)
.s59:
3366 : e6 49 __ INC T4 + 1 
.s33:
3368 : 18 __ __ CLC
3369 : a5 4b __ LDA T6 + 0 
336b : 69 02 __ ADC #$02
336d : 85 4b __ STA T6 + 0 
336f : 90 02 __ BCC $3373 ; (write_cells.s61 + 0)
.s60:
3371 : e6 4c __ INC T6 + 1 
.s61:
3373 : c5 45 __ CMP T2 + 0 
3375 : d0 ad __ BNE $3324 ; (write_cells.l19 + 0)
.s35:
3377 : a5 4c __ LDA T6 + 1 
3379 : c5 46 __ CMP T2 + 1 
337b : d0 a7 __ BNE $3324 ; (write_cells.l19 + 0)
.s34:
337d : a9 00 __ LDA #$00
337f : 8d 0c 83 STA $830c ; (front_count + 0)
3382 : 8d 0d 83 STA $830d ; (front_count + 1)
3385 : a5 48 __ LDA T4 + 0 
3387 : e9 6a __ SBC #$6a
3389 : aa __ __ TAX
338a : a5 49 __ LDA T4 + 1 
338c : e9 73 __ SBC #$73
338e : c9 80 __ CMP #$80
3390 : 6a __ __ ROR
3391 : 8d 0b 83 STA $830b ; (dirty_count + 1)
3394 : 8a __ __ TXA
3395 : 6a __ __ ROR
3396 : 8d 0a 83 STA $830a ; (dirty_count + 0)
.s3:
3399 : 60 __ __ RTS
.s20:
339a : a5 1c __ LDA ACCU + 1 
339c : c5 4e __ CMP T7 + 1 
339e : d0 04 __ BNE $33a4 ; (write_cells.s44 + 0)
.s43:
33a0 : a5 1b __ LDA ACCU + 0 
33a2 : c5 4d __ CMP T7 + 0 
.s44:
33a4 : b0 5c __ BCS $3402 ; (write_cells.s39 + 0)
.s21:
33a6 : 98 __ __ TYA
33a7 : 38 __ __ SEC
33a8 : e5 1b __ SBC ACCU + 0 
33aa : aa __ __ TAX
33ab : a5 4e __ LDA T7 + 1 
33ad : e5 1c __ SBC ACCU + 1 
33af : d0 51 __ BNE $3402 ; (write_cells.s39 + 0)
.s42:
33b1 : e0 03 __ CPX #$03
33b3 : b0 4d __ BCS $3402 ; (write_cells.s39 + 0)
.s55:
33b5 : a9 c9 __ LDA #$c9
33b7 : 85 43 __ STA T1 + 0 
33b9 : a4 1b __ LDY ACCU + 0 
33bb : 90 03 __ BCC $33c0 ; (write_cells.l22 + 0)
.s25:
33bd : 8d 01 d6 STA $d601 
.l22:
33c0 : a5 1c __ LDA ACCU + 1 
33c2 : c5 4e __ CMP T7 + 1 
33c4 : d0 02 __ BNE $33c8 ; (write_cells.s38 + 0)
.s37:
33c6 : c4 4d __ CPY T7 + 0 
.s38:
33c8 : 90 26 __ BCC $33f0 ; (write_cells.s23 + 0)
.s65:
33ca : a4 4d __ LDY T7 + 0 
.s26:
33cc : a9 c9 __ LDA #$c9
33ce : 85 1b __ STA ACCU + 0 
33d0 : 18 __ __ CLC
33d1 : a9 63 __ LDA #$63
33d3 : 65 4e __ ADC T7 + 1 
33d5 : 85 1c __ STA ACCU + 1 
33d7 : b1 1b __ LDA (ACCU + 0),y 
.l27:
33d9 : 2c 00 d6 BIT $d600 
33dc : 10 fb __ BPL $33d9 ; (write_cells.l27 + 0)
.s28:
33de : 8d 01 d6 STA $d601 
33e1 : 98 __ __ TYA
33e2 : 18 __ __ CLC
33e3 : 69 01 __ ADC #$01
33e5 : 85 1b __ STA ACCU + 0 
33e7 : a5 4e __ LDA T7 + 1 
33e9 : 69 00 __ ADC #$00
33eb : 85 1c __ STA ACCU + 1 
33ed : 4c 3e 33 JMP $333e ; (write_cells.s29 + 0)
.s23:
33f0 : 69 63 __ ADC #$63
33f2 : 85 44 __ STA T1 + 1 
33f4 : b1 43 __ LDA (T1 + 0),y 
33f6 : c8 __ __ INY
33f7 : d0 02 __ BNE $33fb ; (write_cells.l24 + 0)
.s62:
33f9 : e6 1c __ INC ACCU + 1 
.l24:
33fb : 2c 00 d6 BIT $d600 
33fe : 10 fb __ BPL $33fb ; (write_cells.l24 + 0)
3400 : 30 bb __ BMI $33bd ; (write_cells.s25 + 0)
.s39:
3402 : a5 4e __ LDA T7 + 1 
3404 : c5 1c __ CMP ACCU + 1 
3406 : d0 04 __ BNE $340c ; (write_cells.s40 + 0)
.s41:
3408 : c4 1b __ CPY ACCU + 0 
340a : f0 c0 __ BEQ $33cc ; (write_cells.s26 + 0)
.s40:
340c : 98 __ __ TYA
340d : 18 __ __ CLC
340e : 65 0f __ ADC P2 ; (base + 0)
3410 : a8 __ __ TAY
3411 : a5 10 __ LDA P3 ; (base + 1)
3413 : 65 4e __ ADC T7 + 1 
3415 : aa __ __ TAX
3416 : 98 __ __ TYA
3417 : 20 f4 20 JSR $20f4 ; (vdc_mem_addr.s4 + 0)
341a : 4c ca 33 JMP $33ca ; (write_cells.s65 + 0)
.s7:
341d : a5 1c __ LDA ACCU + 1 
341f : c5 4e __ CMP T7 + 1 
3421 : d0 04 __ BNE $3427 ; (write_cells.s54 + 0)
.s53:
3423 : a5 1b __ LDA ACCU + 0 
3425 : c5 4d __ CMP T7 + 0 
.s54:
3427 : b0 5c __ BCS $3485 ; (write_cells.s49 + 0)
.s8:
3429 : 98 __ __ TYA
342a : 38 __ __ SEC
342b : e5 1b __ SBC ACCU + 0 
342d : aa __ __ TAX
342e : a5 4e __ LDA T7 + 1 
3430 : e5 1c __ SBC ACCU + 1 
3432 : d0 51 __ BNE $3485 ; (write_cells.s49 + 0)
.s52:
3434 : e0 03 __ CPX #$03
3436 : b0 4d __ BCS $3485 ; (write_cells.s49 + 0)
.s56:
3438 : a9 f9 __ LDA #$f9
343a : 85 43 __ STA T1 + 0 
343c : a4 1b __ LDY ACCU + 0 
343e : 90 03 __ BCC $3443 ; (write_cells.l9 + 0)
.s12:
3440 : 8d 01 d6 STA $d601 
.l9:
3443 : a5 1c __ LDA ACCU + 1 
3445 : c5 4e __ CMP T7 + 1 
3447 : d0 02 __ BNE $344b ; (write_cells.s48 + 0)
.s47:
3449 : c4 4d __ CPY T7 + 0 
.s48:
344b : 90 26 __ BCC $3473 ; (write_cells.s10 + 0)
.s64:
344d : a4 4d __ LDY T7 + 0 
.s13:
344f : a9 f9 __ LDA #$f9
3451 : 85 1b __ STA ACCU + 0 
3453 : 18 __ __ CLC
3454 : a9 5b __ LDA #$5b
3456 : 65 4e __ ADC T7 + 1 
3458 : 85 1c __ STA ACCU + 1 
345a : b1 1b __ LDA (ACCU + 0),y 
.l14:
345c : 2c 00 d6 BIT $d600 
345f : 10 fb __ BPL $345c ; (write_cells.l14 + 0)
.s15:
3461 : 8d 01 d6 STA $d601 
3464 : 98 __ __ TYA
3465 : 18 __ __ CLC
3466 : 69 01 __ ADC #$01
3468 : 85 1b __ STA ACCU + 0 
346a : a5 4e __ LDA T7 + 1 
346c : 69 00 __ ADC #$00
346e : 85 1c __ STA ACCU + 1 
3470 : 4c e4 32 JMP $32e4 ; (write_cells.s16 + 0)
.s10:
3473 : 69 5b __ ADC #$5b
3475 : 85 44 __ STA T1 + 1 
3477 : b1 43 __ LDA (T1 + 0),y 
3479 : c8 __ __ INY
347a : d0 02 __ BNE $347e ; (write_cells.l11 + 0)
.s63:
347c : e6 1c __ INC ACCU + 1 
.l11:
347e : 2c 00 d6 BIT $d600 
3481 : 10 fb __ BPL $347e ; (write_cells.l11 + 0)
3483 : 30 bb __ BMI $3440 ; (write_cells.s12 + 0)
.s49:
3485 : a5 4e __ LDA T7 + 1 
3487 : c5 1c __ CMP ACCU + 1 
3489 : d0 04 __ BNE $348f ; (write_cells.s50 + 0)
.s51:
348b : c4 1b __ CPY ACCU + 0 
348d : f0 c0 __ BEQ $344f ; (write_cells.s13 + 0)
.s50:
348f : 98 __ __ TYA
3490 : 18 __ __ CLC
3491 : 65 0f __ ADC P2 ; (base + 0)
3493 : a8 __ __ TAY
3494 : a5 10 __ LDA P3 ; (base + 1)
3496 : 65 4e __ ADC T7 + 1 
3498 : aa __ __ TAX
3499 : 98 __ __ TYA
349a : 20 f4 20 JSR $20f4 ; (vdc_mem_addr.s4 + 0)
349d : 4c 4d 34 JMP $344d ; (write_cells.s64 + 0)
--------------------------------------------------------------------
prerender: ; prerender(u8)->void
; 412, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s1:
34a0 : a2 06 __ LDX #$06
34a2 : b5 53 __ LDA T11 + 0,x 
34a4 : 9d f2 bf STA $bff2,x ; (prerender@stack + 0)
34a7 : ca __ __ DEX
34a8 : 10 f8 __ BPL $34a2 ; (prerender.s1 + 2)
.s4:
34aa : a5 17 __ LDA P10 ; (i + 0)
34ac : 0a __ __ ASL
34ad : 0a __ __ ASL
34ae : a8 __ __ TAY
34af : b9 3e 5b LDA $5b3e,y ; (pipes[0].x + 0)
34b2 : e9 01 __ SBC #$01
34b4 : 85 47 __ STA T2 + 0 
34b6 : b9 3f 5b LDA $5b3f,y ; (pipes[0].x + 1)
34b9 : e9 00 __ SBC #$00
34bb : 85 48 __ STA T2 + 1 
34bd : 30 0b __ BMI $34ca ; (prerender.s5 + 0)
.s39:
34bf : f0 03 __ BEQ $34c4 ; (prerender.s38 + 0)
34c1 : 4c bb 36 JMP $36bb ; (prerender.s3 + 0)
.s38:
34c4 : a5 47 __ LDA T2 + 0 
34c6 : c9 50 __ CMP #$50
34c8 : b0 f7 __ BCS $34c1 ; (prerender.s39 + 2)
.s5:
34ca : b9 3f 5b LDA $5b3f,y ; (pipes[0].x + 1)
34cd : 49 80 __ EOR #$80
34cf : c9 7f __ CMP #$7f
34d1 : d0 05 __ BNE $34d8 ; (prerender.s37 + 0)
.s36:
34d3 : b9 3e 5b LDA $5b3e,y ; (pipes[0].x + 0)
34d6 : c9 f8 __ CMP #$f8
.s37:
34d8 : 90 e7 __ BCC $34c1 ; (prerender.s39 + 2)
.s6:
34da : a9 ff __ LDA #$ff
34dc : 8d 25 83 STA $8325 ; (copy_dst + 0)
34df : 8d 26 83 STA $8326 ; (copy_dst + 1)
34e2 : a2 10 __ LDX #$10
34e4 : ad 2c 83 LDA $832c ; (page + 0)
34e7 : f0 08 __ BEQ $34f1 ; (prerender.s35 + 0)
.s7:
34e9 : 86 4a __ STX T3 + 1 
34eb : a9 00 __ LDA #$00
34ed : 85 4c __ STA T4 + 1 
34ef : b0 04 __ BCS $34f5 ; (prerender.s8 + 0)
.s35:
34f1 : 86 4c __ STX T4 + 1 
34f3 : 85 4a __ STA T3 + 1 
.s8:
34f5 : b9 40 5b LDA $5b40,y ; (pipes[0].gap + 0)
34f8 : 85 57 __ STA T13 + 0 
34fa : 24 48 __ BIT T2 + 1 
34fc : 10 03 __ BPL $3501 ; (prerender.s32 + 0)
34fe : 4c c6 36 JMP $36c6 ; (prerender.s9 + 0)
.s32:
3501 : a5 47 __ LDA T2 + 0 
3503 : 85 4d __ STA T5 + 0 
3505 : 18 __ __ CLC
3506 : 69 0b __ ADC #$0b
3508 : aa __ __ TAX
3509 : a9 00 __ LDA #$00
350b : 85 43 __ STA T0 + 0 
350d : a5 48 __ LDA T2 + 1 
350f : 69 00 __ ADC #$00
3511 : d0 08 __ BNE $351b ; (prerender.s10 + 0)
.s34:
3513 : e0 51 __ CPX #$51
3515 : b0 04 __ BCS $351b ; (prerender.s10 + 0)
.s33:
3517 : a9 0b __ LDA #$0b
3519 : 90 05 __ BCC $3520 ; (prerender.s11 + 0)
.s10:
351b : 38 __ __ SEC
351c : a9 50 __ LDA #$50
351e : e5 4d __ SBC T5 + 0 
.s11:
3520 : a2 ff __ LDX #$ff
3522 : 8e 23 83 STX $8323 ; (copy_src + 0)
3525 : 8e 24 83 STX $8324 ; (copy_src + 1)
3528 : a8 __ __ TAY
3529 : 18 __ __ CLC
352a : 65 4d __ ADC T5 + 0 
352c : 85 4e __ STA T6 + 0 
352e : c9 50 __ CMP #$50
3530 : d0 04 __ BNE $3536 ; (prerender.s13 + 0)
.s12:
3532 : a9 01 __ LDA #$01
3534 : d0 02 __ BNE $3538 ; (prerender.s14 + 0)
.s13:
3536 : a9 00 __ LDA #$00
.s14:
3538 : 85 15 __ STA P8 
353a : a5 4d __ LDA T5 + 0 
353c : 85 0f __ STA P2 
353e : 18 __ __ CLC
353f : 69 01 __ ADC #$01
3541 : 85 11 __ STA P4 
3543 : a5 4c __ LDA T4 + 1 
3545 : 85 10 __ STA P3 
3547 : a5 4a __ LDA T3 + 1 
3549 : 69 00 __ ADC #$00
354b : 85 12 __ STA P5 
354d : a6 57 __ LDX T13 + 0 
354f : ca __ __ DEX
3550 : 86 4f __ STX T8 + 0 
3552 : 86 13 __ STX P6 
3554 : 98 __ __ TYA
3555 : 38 __ __ SEC
3556 : e5 15 __ SBC P8 
3558 : 85 14 __ STA P7 
355a : a5 15 __ LDA P8 
355c : f0 08 __ BEQ $3566 ; (prerender.s31 + 0)
.s15:
355e : 38 __ __ SEC
355f : a9 4f __ LDA #$4f
3561 : e5 0f __ SBC P2 
3563 : 18 __ __ CLC
3564 : 65 43 __ ADC T0 + 0 
.s31:
3566 : 85 45 __ STA T1 + 0 
3568 : aa __ __ TAX
3569 : bd 00 44 LDA $4400,x ; (pipe_tiles[0][0] + 0)
356c : 85 58 __ STA T15 + 0 
356e : 85 16 __ STA P9 
3570 : 20 de 36 JSR $36de ; (copy_rows.s4 + 0)
3573 : 18 __ __ CLC
3574 : a5 57 __ LDA T13 + 0 
3576 : 69 07 __ ADC #$07
3578 : 85 51 __ STA T10 + 0 
357a : a9 00 __ LDA #$00
357c : a4 4f __ LDY T8 + 0 
357e : 6a __ __ ROR
357f : 85 52 __ STA T10 + 1 
3581 : 30 09 __ BMI $358c ; (prerender.s16 + 0)
.s30:
3583 : a5 51 __ LDA T10 + 0 
3585 : c5 4f __ CMP T8 + 0 
3587 : b0 03 __ BCS $358c ; (prerender.s16 + 0)
3589 : 4c 0e 36 JMP $360e ; (prerender.s17 + 0)
.s16:
358c : 84 59 __ STY T16 + 0 
358e : a5 4c __ LDA T4 + 1 
3590 : 09 08 __ ORA #$08
3592 : 85 54 __ STA T11 + 1 
3594 : a5 4a __ LDA T3 + 1 
3596 : 09 08 __ ORA #$08
3598 : 85 56 __ STA T12 + 1 
.l40:
359a : a6 45 __ LDX T1 + 0 
359c : a9 01 __ LDA #$01
359e : 85 13 __ STA P6 
35a0 : bd 0b 44 LDA $440b,x ; (pipe_tiles[0][0] + 11)
35a3 : 85 16 __ STA P9 
35a5 : 98 __ __ TYA
35a6 : 0a __ __ ASL
35a7 : aa __ __ TAX
35a8 : bd 0b 5b LDA $5b0b,x ; (row_addr[0] + 0)
35ab : 18 __ __ CLC
35ac : 65 4d __ ADC T5 + 0 
35ae : 85 4f __ STA T8 + 0 
35b0 : 85 0f __ STA P2 
35b2 : bd 0c 5b LDA $5b0c,x ; (row_addr[0] + 1)
35b5 : 69 00 __ ADC #$00
35b7 : 85 50 __ STA T8 + 1 
35b9 : 18 __ __ CLC
35ba : 65 4c __ ADC T4 + 1 
35bc : 85 10 __ STA P3 
35be : 18 __ __ CLC
35bf : a5 4a __ LDA T3 + 1 
35c1 : 65 50 __ ADC T8 + 1 
35c3 : aa __ __ TAX
35c4 : 18 __ __ CLC
35c5 : a5 0f __ LDA P2 
35c7 : 69 01 __ ADC #$01
35c9 : 85 11 __ STA P4 
35cb : 90 01 __ BCC $35ce ; (prerender.s42 + 0)
.s41:
35cd : e8 __ __ INX
.s42:
35ce : 86 12 __ STX P5 
35d0 : 20 de 36 JSR $36de ; (copy_rows.s4 + 0)
35d3 : a6 45 __ LDX T1 + 0 
35d5 : a9 01 __ LDA #$01
35d7 : 85 13 __ STA P6 
35d9 : bd 1b 44 LDA $441b,x ; (cap_attr[0] + 0)
35dc : 85 16 __ STA P9 
35de : 18 __ __ CLC
35df : a5 54 __ LDA T11 + 1 
35e1 : 65 50 __ ADC T8 + 1 
35e3 : 85 10 __ STA P3 
35e5 : 18 __ __ CLC
35e6 : a5 56 __ LDA T12 + 1 
35e8 : 65 50 __ ADC T8 + 1 
35ea : aa __ __ TAX
35eb : a5 4f __ LDA T8 + 0 
35ed : 85 0f __ STA P2 
35ef : 18 __ __ CLC
35f0 : 69 01 __ ADC #$01
35f2 : 85 11 __ STA P4 
35f4 : 90 01 __ BCC $35f7 ; (prerender.s44 + 0)
.s43:
35f6 : e8 __ __ INX
.s44:
35f7 : 86 12 __ STX P5 
35f9 : 20 de 36 JSR $36de ; (copy_rows.s4 + 0)
35fc : 18 __ __ CLC
35fd : a5 59 __ LDA T16 + 0 
35ff : 69 08 __ ADC #$08
3601 : 85 59 __ STA T16 + 0 
3603 : a8 __ __ TAY
3604 : 24 52 __ BIT T10 + 1 
3606 : 30 92 __ BMI $359a ; (prerender.l40 + 0)
.s29:
3608 : a5 51 __ LDA T10 + 0 
360a : c5 59 __ CMP T16 + 0 
360c : b0 8c __ BCS $359a ; (prerender.l40 + 0)
.s17:
360e : a5 57 __ LDA T13 + 0 
3610 : 0a __ __ ASL
3611 : aa __ __ TAX
3612 : a5 58 __ LDA T15 + 0 
3614 : 85 16 __ STA P9 
3616 : bd 1b 5b LDA $5b1b,x ; (row_addr[0] + 16)
3619 : 18 __ __ CLC
361a : 65 4d __ ADC T5 + 0 
361c : 85 0f __ STA P2 
361e : bd 1c 5b LDA $5b1c,x ; (row_addr[0] + 17)
3621 : 69 00 __ ADC #$00
3623 : aa __ __ TAX
3624 : 18 __ __ CLC
3625 : 65 4c __ ADC T4 + 1 
3627 : 85 10 __ STA P3 
3629 : 8a __ __ TXA
362a : 18 __ __ CLC
362b : 65 4a __ ADC T3 + 1 
362d : aa __ __ TAX
362e : 18 __ __ CLC
362f : a5 0f __ LDA P2 
3631 : 69 01 __ ADC #$01
3633 : 85 11 __ STA P4 
3635 : 90 01 __ BCC $3638 ; (prerender.s46 + 0)
.s45:
3637 : e8 __ __ INX
.s46:
3638 : 86 12 __ STX P5 
363a : 38 __ __ SEC
363b : a9 14 __ LDA #$14
363d : e5 57 __ SBC T13 + 0 
363f : 38 __ __ SEC
3640 : e9 07 __ SBC #$07
3642 : 85 13 __ STA P6 
3644 : 20 de 36 JSR $36de ; (copy_rows.s4 + 0)
3647 : a5 4d __ LDA T5 + 0 
3649 : c9 1e __ CMP #$1e
364b : b0 6e __ BCS $36bb ; (prerender.s3 + 0)
.s18:
364d : a5 4e __ LDA T6 + 0 
364f : c9 1e __ CMP #$1e
3651 : 90 68 __ BCC $36bb ; (prerender.s3 + 0)
.s19:
3653 : ad 52 5b LDA $5b52 ; (bird_y + 0)
3656 : 85 43 __ STA T0 + 0 
3658 : ad 53 5b LDA $5b53 ; (bird_y + 1)
365b : 4a __ __ LSR
365c : 66 43 __ ROR T0 + 0 
365e : 4a __ __ LSR
365f : 66 43 __ ROR T0 + 0 
3661 : 4a __ __ LSR
3662 : 66 43 __ ROR T0 + 0 
3664 : 4a __ __ LSR
3665 : 66 43 __ ROR T0 + 0 
3667 : 4a __ __ LSR
3668 : 66 43 __ ROR T0 + 0 
366a : 4a __ __ LSR
366b : 66 43 __ ROR T0 + 0 
366d : 4a __ __ LSR
366e : a5 43 __ LDA T0 + 0 
3670 : 6a __ __ ROR
3671 : 85 45 __ STA T1 + 0 
3673 : d0 04 __ BNE $3679 ; (prerender.s20 + 0)
.s28:
3675 : a9 00 __ LDA #$00
3677 : f0 03 __ BEQ $367c ; (prerender.s21 + 0)
.s20:
3679 : 38 __ __ SEC
367a : e9 01 __ SBC #$01
.s21:
367c : 85 47 __ STA T2 + 0 
367e : 18 __ __ CLC
367f : a5 45 __ LDA T1 + 0 
3681 : 69 03 __ ADC #$03
3683 : 85 45 __ STA T1 + 0 
3685 : a9 00 __ LDA #$00
3687 : 6a __ __ ROR
3688 : 85 46 __ STA T1 + 1 
368a : 30 06 __ BMI $3692 ; (prerender.l22 + 0)
.s27:
368c : a5 45 __ LDA T1 + 0 
368e : c5 47 __ CMP T2 + 0 
3690 : 90 29 __ BCC $36bb ; (prerender.s3 + 0)
.l22:
3692 : a5 47 __ LDA T2 + 0 
3694 : c9 15 __ CMP #$15
3696 : b0 1b __ BCS $36b3 ; (prerender.s25 + 0)
.s23:
3698 : c5 57 __ CMP T13 + 0 
369a : 90 04 __ BCC $36a0 ; (prerender.s24 + 0)
.s26:
369c : c5 51 __ CMP T10 + 0 
369e : 90 13 __ BCC $36b3 ; (prerender.s25 + 0)
.s24:
36a0 : 0a __ __ ASL
36a1 : aa __ __ TAX
36a2 : bd 0b 5b LDA $5b0b,x ; (row_addr[0] + 0)
36a5 : 38 __ __ SEC
36a6 : e9 e3 __ SBC #$e3
36a8 : a8 __ __ TAY
36a9 : bd 0c 5b LDA $5b0c,x ; (row_addr[0] + 1)
36ac : e9 ff __ SBC #$ff
36ae : aa __ __ TAX
36af : 98 __ __ TYA
36b0 : 20 b2 37 JSR $37b2 ; (hidden_stale.s4 + 0)
.s25:
36b3 : e6 47 __ INC T2 + 0 
36b5 : 24 46 __ BIT T1 + 1 
36b7 : 30 d9 __ BMI $3692 ; (prerender.l22 + 0)
36b9 : 10 d1 __ BPL $368c ; (prerender.s27 + 0)
.s3:
36bb : a2 06 __ LDX #$06
36bd : bd f2 bf LDA $bff2,x ; (prerender@stack + 0)
36c0 : 95 53 __ STA T11 + 0,x 
36c2 : ca __ __ DEX
36c3 : 10 f8 __ BPL $36bd ; (prerender.s3 + 2)
36c5 : 60 __ __ RTS
.s9:
36c6 : a9 00 __ LDA #$00
36c8 : 85 4d __ STA T5 + 0 
36ca : 38 __ __ SEC
36cb : e5 47 __ SBC T2 + 0 
36cd : 85 43 __ STA T0 + 0 
36cf : 49 ff __ EOR #$ff
36d1 : 18 __ __ CLC
36d2 : 69 0c __ ADC #$0c
36d4 : c9 51 __ CMP #$51
36d6 : b0 03 __ BCS $36db ; (prerender.s9 + 21)
36d8 : 4c 20 35 JMP $3520 ; (prerender.s11 + 0)
36db : 4c 1b 35 JMP $351b ; (prerender.s10 + 0)
--------------------------------------------------------------------
copy_rows: ; copy_rows(u16,u16,u8,u8,u8,u8)->void
; 378, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
36de : a5 13 __ LDA P6 ; (rows + 0)
36e0 : f0 57 __ BEQ $3739 ; (copy_rows.s3 + 0)
.l29:
36e2 : a5 14 __ LDA P7 ; (n + 0)
36e4 : d0 54 __ BNE $373a ; (copy_rows.s5 + 0)
.s25:
36e6 : a5 0f __ LDA P2 ; (dst + 0)
36e8 : a6 10 __ LDX P3 ; (dst + 1)
36ea : 20 f4 20 JSR $20f4 ; (vdc_mem_addr.s4 + 0)
36ed : a5 0f __ LDA P2 ; (dst + 0)
36ef : 8d 25 83 STA $8325 ; (copy_dst + 0)
36f2 : a5 10 __ LDA P3 ; (dst + 1)
36f4 : 8d 26 83 STA $8326 ; (copy_dst + 1)
36f7 : a9 ff __ LDA #$ff
36f9 : 8d 23 83 STA $8323 ; (copy_src + 0)
36fc : 8d 24 83 STA $8324 ; (copy_src + 1)
.s30:
36ff : a5 15 __ LDA P8 ; (edge + 0)
3701 : f0 17 __ BEQ $371a ; (copy_rows.s23 + 0)
.s20:
3703 : a9 1f __ LDA #$1f
3705 : 8d 00 d6 STA $d600 
.l21:
3708 : 2c 00 d6 BIT $d600 
370b : 10 fb __ BPL $3708 ; (copy_rows.l21 + 0)
.s22:
370d : a5 16 __ LDA P9 ; (tile + 0)
370f : 8d 01 d6 STA $d601 
3712 : ee 25 83 INC $8325 ; (copy_dst + 0)
3715 : d0 03 __ BNE $371a ; (copy_rows.s23 + 0)
.s26:
3717 : ee 26 83 INC $8326 ; (copy_dst + 1)
.s23:
371a : 18 __ __ CLC
371b : a5 11 __ LDA P4 ; (src + 0)
371d : 69 50 __ ADC #$50
371f : 85 11 __ STA P4 ; (src + 0)
3721 : 90 03 __ BCC $3726 ; (copy_rows.s28 + 0)
.s27:
3723 : e6 12 __ INC P5 ; (src + 1)
3725 : 18 __ __ CLC
.s28:
3726 : a5 0f __ LDA P2 ; (dst + 0)
3728 : 69 50 __ ADC #$50
372a : 85 0f __ STA P2 ; (dst + 0)
372c : a5 10 __ LDA P3 ; (dst + 1)
372e : 69 00 __ ADC #$00
3730 : c6 13 __ DEC P6 ; (rows + 0)
3732 : f0 05 __ BEQ $3739 ; (copy_rows.s3 + 0)
.s24:
3734 : 85 10 __ STA P3 ; (dst + 1)
3736 : 4c e2 36 JMP $36e2 ; (copy_rows.l29 + 0)
.s3:
3739 : 60 __ __ RTS
.s5:
373a : ad 26 83 LDA $8326 ; (copy_dst + 1)
373d : 45 10 __ EOR P3 ; (dst + 1)
373f : f0 0f __ BEQ $3750 ; (copy_rows.s9 + 0)
.s6:
3741 : a9 12 __ LDA #$12
3743 : 8d 00 d6 STA $d600 
.l7:
3746 : 2c 00 d6 BIT $d600 
3749 : 10 fb __ BPL $3746 ; (copy_rows.l7 + 0)
.s8:
374b : a5 10 __ LDA P3 ; (dst + 1)
374d : 8d 01 d6 STA $d601 
.s9:
3750 : a9 13 __ LDA #$13
3752 : 8d 00 d6 STA $d600 
.l10:
3755 : 2c 00 d6 BIT $d600 
3758 : 10 fb __ BPL $3755 ; (copy_rows.l10 + 0)
.s11:
375a : a5 0f __ LDA P2 ; (dst + 0)
375c : 8d 01 d6 STA $d601 
375f : ad 24 83 LDA $8324 ; (copy_src + 1)
3762 : 45 12 __ EOR P5 ; (src + 1)
3764 : f0 0f __ BEQ $3775 ; (copy_rows.s15 + 0)
.s12:
3766 : a9 20 __ LDA #$20
3768 : 8d 00 d6 STA $d600 
.l13:
376b : 2c 00 d6 BIT $d600 
376e : 10 fb __ BPL $376b ; (copy_rows.l13 + 0)
.s14:
3770 : a5 12 __ LDA P5 ; (src + 1)
3772 : 8d 01 d6 STA $d601 
.s15:
3775 : a9 21 __ LDA #$21
3777 : 8d 00 d6 STA $d600 
.l16:
377a : 2c 00 d6 BIT $d600 
377d : 10 fb __ BPL $377a ; (copy_rows.l16 + 0)
.s17:
377f : a5 11 __ LDA P4 ; (src + 0)
3781 : 8d 01 d6 STA $d601 
3784 : a9 1e __ LDA #$1e
3786 : 8d 00 d6 STA $d600 
.l18:
3789 : 2c 00 d6 BIT $d600 
378c : 10 fb __ BPL $3789 ; (copy_rows.l18 + 0)
.s19:
378e : a5 14 __ LDA P7 ; (n + 0)
3790 : 8d 01 d6 STA $d601 
3793 : 18 __ __ CLC
3794 : 65 11 __ ADC P4 ; (src + 0)
3796 : 8d 23 83 STA $8323 ; (copy_src + 0)
3799 : a5 12 __ LDA P5 ; (src + 1)
379b : 69 00 __ ADC #$00
379d : 8d 24 83 STA $8324 ; (copy_src + 1)
37a0 : 18 __ __ CLC
37a1 : a5 14 __ LDA P7 ; (n + 0)
37a3 : 65 0f __ ADC P2 ; (dst + 0)
37a5 : 8d 25 83 STA $8325 ; (copy_dst + 0)
37a8 : a5 10 __ LDA P3 ; (dst + 1)
37aa : 69 00 __ ADC #$00
37ac : 8d 26 83 STA $8326 ; (copy_dst + 1)
37af : 4c ff 36 JMP $36ff ; (copy_rows.s30 + 0)
--------------------------------------------------------------------
hidden_stale: ; hidden_stale(u16,u8)->void
; 342, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
37b2 : 85 1b __ STA ACCU + 0 
37b4 : 18 __ __ CLC
37b5 : 69 99 __ ADC #$99
37b7 : 85 43 __ STA T1 + 0 
37b9 : 8a __ __ TXA
37ba : 69 6b __ ADC #$6b
37bc : 85 44 __ STA T1 + 1 
37be : a0 00 __ LDY #$00
37c0 : b1 43 __ LDA (T1 + 0),y 
37c2 : 85 1c __ STA ACCU + 1 
37c4 : 09 0c __ ORA #$0c
37c6 : 91 43 __ STA (T1 + 0),y 
37c8 : a5 1c __ LDA ACCU + 1 
37ca : d0 2e __ BNE $37fa ; (hidden_stale.s3 + 0)
.s5:
37cc : ad 0a 83 LDA $830a ; (dirty_count + 0)
37cf : 85 43 __ STA T1 + 0 
37d1 : 18 __ __ CLC
37d2 : 69 01 __ ADC #$01
37d4 : 8d 0a 83 STA $830a ; (dirty_count + 0)
37d7 : ad 0b 83 LDA $830b ; (dirty_count + 1)
37da : 85 44 __ STA T1 + 1 
37dc : 69 00 __ ADC #$00
37de : 8d 0b 83 STA $830b ; (dirty_count + 1)
37e1 : 06 43 __ ASL T1 + 0 
37e3 : 26 44 __ ROL T1 + 1 
37e5 : 18 __ __ CLC
37e6 : a9 6a __ LDA #$6a
37e8 : 65 43 __ ADC T1 + 0 
37ea : 85 43 __ STA T1 + 0 
37ec : a9 73 __ LDA #$73
37ee : 65 44 __ ADC T1 + 1 
37f0 : 85 44 __ STA T1 + 1 
37f2 : a5 1b __ LDA ACCU + 0 
37f4 : 91 43 __ STA (T1 + 0),y 
37f6 : 8a __ __ TXA
37f7 : c8 __ __ INY
37f8 : 91 43 __ STA (T1 + 0),y 
.s3:
37fa : 60 __ __ RTS
--------------------------------------------------------------------
keys: ; keys()->u8
; 135, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
37fb : a9 7f __ LDA #$7f
37fd : 8d 00 dc STA $dc00 
3800 : ad 01 dc LDA $dc01 
3803 : aa __ __ TAX
3804 : 29 10 __ AND #$10
3806 : f0 04 __ BEQ $380c ; (keys.s11 + 0)
.s12:
3808 : a0 00 __ LDY #$00
380a : f0 02 __ BEQ $380e ; (keys.s13 + 0)
.s11:
380c : a0 01 __ LDY #$01
.s13:
380e : a9 df __ LDA #$df
3810 : 8d 00 dc STA $dc00 
3813 : 8a __ __ TXA
3814 : 0a __ __ ASL
3815 : 30 04 __ BMI $381b ; (keys.s5 + 0)
.s10:
3817 : 98 __ __ TYA
3818 : 09 10 __ ORA #$10
381a : a8 __ __ TAY
.s5:
381b : ad 01 dc LDA $dc01 
381e : 29 02 __ AND #$02
3820 : a2 ff __ LDX #$ff
3822 : 8e 00 dc STX $dc00 
3825 : aa __ __ TAX
3826 : d0 02 __ BNE $382a ; (keys.s6 + 0)
.s9:
3828 : c8 __ __ INY
3829 : c8 __ __ INY
.s6:
382a : ad 00 dc LDA $dc00 
382d : 29 10 __ AND #$10
382f : d0 04 __ BNE $3835 ; (keys.s7 + 0)
.s8:
3831 : 98 __ __ TYA
3832 : 09 01 __ ORA #$01
3834 : 60 __ __ RTS
.s7:
3835 : 98 __ __ TYA
.s3:
3836 : 60 __ __ RTS
--------------------------------------------------------------------
prepare_frame: ; prepare_frame(u8)->void
; 750, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s1:
3837 : a2 0a __ LDX #$0a
3839 : b5 53 __ LDA T0 + 0,x 
383b : 9d d2 bf STA $bfd2,x ; (prepare_frame@stack + 0)
383e : ca __ __ DEX
383f : 10 f8 __ BPL $3839 ; (prepare_frame.s1 + 2)
.s4:
3841 : ee 2f 83 INC $832f ; (tempo + 0)
3844 : a9 00 __ LDA #$00
3846 : 8d 30 83 STA $8330 ; (stepped + 0)
3849 : a9 01 __ LDA #$01
384b : 8d 2e 83 STA $832e ; (frame_ticks + 0)
384e : ad 2f 83 LDA $832f ; (tempo + 0)
3851 : c9 05 __ CMP #$05
3853 : d0 0c __ BNE $3861 ; (prepare_frame.s137 + 0)
.s5:
3855 : a9 00 __ LDA #$00
3857 : 8d 2f 83 STA $832f ; (tempo + 0)
385a : a9 02 __ LDA #$02
385c : 8d 2e 83 STA $832e ; (frame_ticks + 0)
385f : d0 02 __ BNE $3863 ; (prepare_frame.s138 + 0)
.s137:
3861 : a9 01 __ LDA #$01
.s138:
3863 : 85 5d __ STA T15 + 0 
.l6:
3865 : ee 10 83 INC $8310 ; (simulation_count + 0)
3868 : d0 03 __ BNE $386d ; (prepare_frame.s144 + 0)
.s143:
386a : ee 11 83 INC $8311 ; (simulation_count + 1)
.s144:
386d : ad 31 83 LDA $8331 ; (previous_keys + 0)
3870 : 49 ff __ EOR #$ff
3872 : 25 18 __ AND P11 ; (held + 0)
3874 : 85 53 __ STA T0 + 0 
3876 : a5 18 __ LDA P11 ; (held + 0)
3878 : 8d 31 83 STA $8331 ; (previous_keys + 0)
387b : ad 3d 5b LDA $5b3d ; (state + 0)
387e : c9 02 __ CMP #$02
3880 : d0 03 __ BNE $3885 ; (prepare_frame.s13 + 0)
3882 : 4c 9b 3d JMP $3d9b ; (prepare_frame.s7 + 0)
.s13:
3885 : c9 04 __ CMP #$04
3887 : d0 03 __ BNE $388c ; (prepare_frame.s24 + 0)
3889 : 4c 46 3d JMP $3d46 ; (prepare_frame.s14 + 0)
.s24:
388c : aa __ __ TAX
388d : d0 33 __ BNE $38c2 ; (prepare_frame.s25 + 0)
.s135:
388f : ee f9 42 INC $42f9 ; (random_state + 0)
3892 : d0 03 __ BNE $3897 ; (prepare_frame.s153 + 0)
.s152:
3894 : ee fa 42 INC $42fa ; (random_state + 1)
.s153:
3897 : a5 53 __ LDA T0 + 0 
3899 : 29 01 __ AND #$01
389b : f0 16 __ BEQ $38b3 ; (prepare_frame.s9 + 0)
.s136:
389d : 8d 3d 5b STA $5b3d ; (state + 0)
38a0 : 20 8e 3e JSR $3e8e ; (clear_panel.s4 + 0)
38a3 : a9 de __ LDA #$de
38a5 : 8d 50 5b STA $5b50 ; (velocity + 0)
38a8 : a9 ff __ LDA #$ff
38aa : 8d 51 5b STA $5b51 ; (velocity + 1)
38ad : 20 d4 28 JSR $28d4 ; (bird_draw.s1 + 0)
.s12:
38b0 : 20 c1 3d JSR $3dc1 ; (sound_flap.s4 + 0)
.s9:
38b3 : c6 5d __ DEC T15 + 0 
38b5 : d0 ae __ BNE $3865 ; (prepare_frame.l6 + 0)
.s3:
38b7 : a2 0a __ LDX #$0a
38b9 : bd d2 bf LDA $bfd2,x ; (prepare_frame@stack + 0)
38bc : 95 53 __ STA T0 + 0,x 
38be : ca __ __ DEX
38bf : 10 f8 __ BPL $38b9 ; (prepare_frame.s3 + 2)
38c1 : 60 __ __ RTS
.s25:
38c2 : a5 53 __ LDA T0 + 0 
38c4 : 29 02 __ AND #$02
38c6 : f0 03 __ BEQ $38cb ; (prepare_frame.s29 + 0)
38c8 : 4c 2b 3d JMP $3d2b ; (prepare_frame.s26 + 0)
.s29:
38cb : ad 3d 5b LDA $5b3d ; (state + 0)
38ce : c9 03 __ CMP #$03
38d0 : f0 e1 __ BEQ $38b3 ; (prepare_frame.s9 + 0)
.s30:
38d2 : 46 53 __ LSR T0 + 0 
38d4 : 90 0d __ BCC $38e3 ; (prepare_frame.s32 + 0)
.s31:
38d6 : a9 de __ LDA #$de
38d8 : 8d 50 5b STA $5b50 ; (velocity + 0)
38db : a9 ff __ LDA #$ff
38dd : 8d 51 5b STA $5b51 ; (velocity + 1)
38e0 : 20 c1 3d JSR $3dc1 ; (sound_flap.s4 + 0)
.s32:
38e3 : ad 50 5b LDA $5b50 ; (velocity + 0)
38e6 : a8 __ __ TAY
38e7 : 18 __ __ CLC
38e8 : 69 02 __ ADC #$02
38ea : 8d 50 5b STA $5b50 ; (velocity + 0)
38ed : ad 51 5b LDA $5b51 ; (velocity + 1)
38f0 : aa __ __ TAX
38f1 : 69 00 __ ADC #$00
38f3 : 8d 51 5b STA $5b51 ; (velocity + 1)
38f6 : 8a __ __ TXA
38f7 : 30 10 __ BMI $3909 ; (prepare_frame.s34 + 0)
.s134:
38f9 : d0 04 __ BNE $38ff ; (prepare_frame.s33 + 0)
.s133:
38fb : c0 2f __ CPY #$2f
38fd : 90 0a __ BCC $3909 ; (prepare_frame.s34 + 0)
.s33:
38ff : a9 30 __ LDA #$30
3901 : 8d 50 5b STA $5b50 ; (velocity + 0)
3904 : a9 00 __ LDA #$00
3906 : 8d 51 5b STA $5b51 ; (velocity + 1)
.s34:
3909 : ad 52 5b LDA $5b52 ; (bird_y + 0)
390c : 18 __ __ CLC
390d : 6d 50 5b ADC $5b50 ; (velocity + 0)
3910 : 8d 52 5b STA $5b52 ; (bird_y + 0)
3913 : ad 53 5b LDA $5b53 ; (bird_y + 1)
3916 : 6d 51 5b ADC $5b51 ; (velocity + 1)
3919 : 8d 53 5b STA $5b53 ; (bird_y + 1)
391c : 10 10 __ BPL $392e ; (prepare_frame.s129 + 0)
.s35:
391e : a9 00 __ LDA #$00
3920 : 8d 50 5b STA $5b50 ; (velocity + 0)
3923 : 8d 51 5b STA $5b51 ; (velocity + 1)
3926 : 8d 52 5b STA $5b52 ; (bird_y + 0)
3929 : 8d 53 5b STA $5b53 ; (bird_y + 1)
392c : f0 25 __ BEQ $3953 ; (prepare_frame.s36 + 0)
.s129:
392e : a9 09 __ LDA #$09
3930 : cd 53 5b CMP $5b53 ; (bird_y + 1)
3933 : f0 04 __ BEQ $3939 ; (prepare_frame.s131 + 0)
.s132:
3935 : 90 09 __ BCC $3940 ; (prepare_frame.s130 + 0)
3937 : b0 1a __ BCS $3953 ; (prepare_frame.s36 + 0)
.s131:
3939 : ad 52 5b LDA $5b52 ; (bird_y + 0)
393c : c9 c1 __ CMP #$c1
393e : 90 13 __ BCC $3953 ; (prepare_frame.s36 + 0)
.s130:
3940 : a9 c0 __ LDA #$c0
3942 : 8d 52 5b STA $5b52 ; (bird_y + 0)
3945 : a9 09 __ LDA #$09
3947 : 8d 53 5b STA $5b53 ; (bird_y + 1)
394a : 20 d4 28 JSR $28d4 ; (bird_draw.s1 + 0)
394d : 20 eb 3d JSR $3deb ; (crash.s4 + 0)
3950 : 4c 25 3d JMP $3d25 ; (prepare_frame.s18 + 0)
.s36:
3953 : ad 55 5b LDA $5b55 ; (speed + 0)
3956 : 18 __ __ CLC
3957 : 6d 56 5b ADC $5b56 ; (scroll + 0)
395a : aa __ __ TAX
395b : 29 07 __ AND #$07
395d : 8d 56 5b STA $5b56 ; (scroll + 0)
3960 : 8a __ __ TXA
3961 : 4a __ __ LSR
3962 : 4a __ __ LSR
3963 : 4a __ __ LSR
3964 : 18 __ __ CLC
3965 : 6d 54 5b ADC $5b54 ; (phase + 0)
3968 : 85 53 __ STA T0 + 0 
396a : b0 04 __ BCS $3970 ; (prepare_frame.s37 + 0)
.s128:
396c : c9 04 __ CMP #$04
396e : 90 1e __ BCC $398e ; (prepare_frame.s39 + 0)
.s37:
3970 : ad 2d 83 LDA $832d ; (prerendered + 0)
3973 : b0 13 __ BCS $3988 ; (prepare_frame.l161 + 0)
.s38:
3975 : ad 2d 83 LDA $832d ; (prerendered + 0)
3978 : 85 55 __ STA T1 + 0 
397a : 85 17 __ STA P10 
397c : e6 55 __ INC T1 + 0 
397e : a5 55 __ LDA T1 + 0 
3980 : 8d 2d 83 STA $832d ; (prerendered + 0)
3983 : 20 a0 34 JSR $34a0 ; (prerender.s1 + 0)
3986 : a5 55 __ LDA T1 + 0 
.l161:
3988 : c9 04 __ CMP #$04
398a : 90 e9 __ BCC $3975 ; (prepare_frame.s38 + 0)
.s156:
398c : a5 53 __ LDA T0 + 0 
.s39:
398e : 8d 54 5b STA $5b54 ; (phase + 0)
3991 : c9 04 __ CMP #$04
3993 : 90 6f __ BCC $3a04 ; (prepare_frame.s44 + 0)
.s40:
3995 : e9 04 __ SBC #$04
3997 : 8d 54 5b STA $5b54 ; (phase + 0)
399a : a9 01 __ LDA #$01
399c : 8d 30 83 STA $8330 ; (stepped + 0)
399f : a9 00 __ LDA #$00
39a1 : 8d 2d 83 STA $832d ; (prerendered + 0)
39a4 : 85 5c __ STA T12 + 0 
.l41:
39a6 : 0a __ __ ASL
39a7 : 0a __ __ ASL
39a8 : 85 57 __ STA T2 + 0 
39aa : a8 __ __ TAY
39ab : b9 3e 5b LDA $5b3e,y ; (pipes[0].x + 0)
39ae : aa __ __ TAX
39af : 18 __ __ CLC
39b0 : 69 ff __ ADC #$ff
39b2 : 99 3e 5b STA $5b3e,y ; (pipes[0].x + 0)
39b5 : b9 3f 5b LDA $5b3f,y ; (pipes[0].x + 1)
39b8 : 85 54 __ STA T0 + 1 
39ba : 69 ff __ ADC #$ff
39bc : 99 3f 5b STA $5b3f,y ; (pipes[0].x + 1)
39bf : a5 54 __ LDA T0 + 1 
39c1 : 49 80 __ EOR #$80
39c3 : c9 7f __ CMP #$7f
39c5 : d0 02 __ BNE $39c9 ; (prepare_frame.s127 + 0)
.s126:
39c7 : e0 f9 __ CPX #$f9
.s127:
39c9 : 8a __ __ TXA
39ca : b0 1b __ BCS $39e7 ; (prepare_frame.s73 + 0)
.s42:
39cc : 69 73 __ ADC #$73
39ce : 99 3e 5b STA $5b3e,y ; (pipes[0].x + 0)
39d1 : a5 54 __ LDA T0 + 1 
39d3 : 69 00 __ ADC #$00
39d5 : 99 3f 5b STA $5b3f,y ; (pipes[0].x + 1)
39d8 : 20 72 25 JSR $2572 ; (gap_next.s4 + 0)
39db : a6 57 __ LDX T2 + 0 
39dd : 9d 40 5b STA $5b40,x ; (pipes[0].gap + 0)
39e0 : a9 00 __ LDA #$00
39e2 : 9d 41 5b STA $5b41,x ; (pipes[0].passed + 0)
39e5 : f0 15 __ BEQ $39fc ; (prepare_frame.s43 + 0)
.s73:
39e7 : e9 02 __ SBC #$02
39e9 : 85 55 __ STA T1 + 0 
39eb : a5 54 __ LDA T0 + 1 
39ed : e9 00 __ SBC #$00
39ef : 10 03 __ BPL $39f4 ; (prepare_frame.s125 + 0)
39f1 : 4c 34 3b JMP $3b34 ; (prepare_frame.s74 + 0)
.s125:
39f4 : d0 06 __ BNE $39fc ; (prepare_frame.s43 + 0)
.s124:
39f6 : a5 55 __ LDA T1 + 0 
39f8 : c9 50 __ CMP #$50
39fa : 90 f5 __ BCC $39f1 ; (prepare_frame.s73 + 10)
.s43:
39fc : e6 5c __ INC T12 + 0 
39fe : a5 5c __ LDA T12 + 0 
3a00 : c9 04 __ CMP #$04
3a02 : d0 a2 __ BNE $39a6 ; (prepare_frame.l41 + 0)
.s44:
3a04 : a9 00 __ LDA #$00
3a06 : 85 5b __ STA T5 + 0 
.l45:
3a08 : 0a __ __ ASL
3a09 : 0a __ __ ASL
3a0a : 85 57 __ STA T2 + 0 
3a0c : a8 __ __ TAY
3a0d : b9 3e 5b LDA $5b3e,y ; (pipes[0].x + 0)
3a10 : 0a __ __ ASL
3a11 : 85 53 __ STA T0 + 0 
3a13 : b9 3f 5b LDA $5b3f,y ; (pipes[0].x + 1)
3a16 : 2a __ __ ROL
3a17 : 06 53 __ ASL T0 + 0 
3a19 : 2a __ __ ROL
3a1a : 06 53 __ ASL T0 + 0 
3a1c : 2a __ __ ROL
3a1d : aa __ __ TAX
3a1e : ad 54 5b LDA $5b54 ; (phase + 0)
3a21 : 0a __ __ ASL
3a22 : 85 55 __ STA T1 + 0 
3a24 : a9 00 __ LDA #$00
3a26 : 2a __ __ ROL
3a27 : 85 56 __ STA T1 + 1 
3a29 : 38 __ __ SEC
3a2a : a5 53 __ LDA T0 + 0 
3a2c : e5 55 __ SBC T1 + 0 
3a2e : 85 59 __ STA T3 + 0 
3a30 : 8a __ __ TXA
3a31 : e5 56 __ SBC T1 + 1 
3a33 : 85 5a __ STA T3 + 1 
3a35 : b9 41 5b LDA $5b41,y ; (pipes[0].passed + 0)
3a38 : d0 0f __ BNE $3a49 ; (prepare_frame.s157 + 0)
.s62:
3a3a : a5 5a __ LDA T3 + 1 
3a3c : 30 10 __ BMI $3a4e ; (prepare_frame.s63 + 0)
.s72:
3a3e : f0 03 __ BEQ $3a43 ; (prepare_frame.s71 + 0)
3a40 : 4c 26 3b JMP $3b26 ; (prepare_frame.s46 + 0)
.s71:
3a43 : a5 59 __ LDA T3 + 0 
3a45 : c9 b1 __ CMP #$b1
3a47 : 90 05 __ BCC $3a4e ; (prepare_frame.s63 + 0)
.s157:
3a49 : a5 5a __ LDA T3 + 1 
3a4b : 4c 26 3b JMP $3b26 ; (prepare_frame.s46 + 0)
.s63:
3a4e : a9 01 __ LDA #$01
3a50 : 99 41 5b STA $5b41,y ; (pipes[0].passed + 0)
3a53 : ac 4f 5b LDY $5b4f ; (score + 1)
3a56 : a9 04 __ LDA #$04
3a58 : 85 11 __ STA P4 
3a5a : 84 13 __ STY P6 
3a5c : ae 4e 5b LDX $5b4e ; (score + 0)
3a5f : 86 12 __ STX P5 
3a61 : c0 27 __ CPY #$27
3a63 : d0 02 __ BNE $3a67 ; (prepare_frame.s70 + 0)
.s69:
3a65 : e0 0f __ CPX #$0f
.s70:
3a67 : b0 11 __ BCS $3a7a ; (prepare_frame.s65 + 0)
.s64:
3a69 : 8a __ __ TXA
3a6a : 69 01 __ ADC #$01
3a6c : 85 12 __ STA P5 
3a6e : 8d 4e 5b STA $5b4e ; (score + 0)
3a71 : aa __ __ TAX
3a72 : 90 01 __ BCC $3a75 ; (prepare_frame.s155 + 0)
.s154:
3a74 : c8 __ __ INY
.s155:
3a75 : 84 13 __ STY P6 
3a77 : 8c 4f 5b STY $5b4f ; (score + 1)
.s65:
3a7a : 86 1b __ STX ACCU + 0 
3a7c : 84 1c __ STY ACCU + 1 
3a7e : a9 0a __ LDA #$0a
3a80 : 20 a2 41 JSR $41a2 ; (divmod + 53)
3a83 : a5 05 __ LDA WORK + 2 
3a85 : d0 0a __ BNE $3a91 ; (prepare_frame.s68 + 0)
.s66:
3a87 : ad 55 5b LDA $5b55 ; (speed + 0)
3a8a : c9 0c __ CMP #$0c
3a8c : b0 03 __ BCS $3a91 ; (prepare_frame.s68 + 0)
.s67:
3a8e : ee 55 5b INC $5b55 ; (speed + 0)
.s68:
3a91 : 20 87 28 JSR $2887 ; (number.s4 + 0)
3a94 : a9 00 __ LDA #$00
3a96 : 85 10 __ STA P3 
3a98 : 85 11 __ STA P4 
3a9a : a9 01 __ LDA #$01
3a9c : 85 0d __ STA P0 
3a9e : a9 33 __ LDA #$33
3aa0 : 85 0e __ STA P1 
3aa2 : a9 43 __ LDA #$43
3aa4 : 85 0f __ STA P2 
3aa6 : a9 07 __ LDA #$07
3aa8 : 85 12 __ STA P5 
3aaa : a9 10 __ LDA #$10
3aac : 85 13 __ STA P6 
3aae : 20 3d 3e JSR $3e3d ; (start.s4 + 0)
3ab1 : a9 00 __ LDA #$00
3ab3 : 8d 47 83 STA $8347 ; (jump_freq[0] + 2)
3ab6 : a9 5a __ LDA #$5a
3ab8 : 8d 48 83 STA $8348 ; (jump_freq[0] + 3)
3abb : a9 04 __ LDA #$04
3abd : 8d 43 83 STA $8343 ; (jump_at[0] + 1)
.s47:
3ac0 : a5 5a __ LDA T3 + 1 
3ac2 : 30 51 __ BMI $3b15 ; (prepare_frame.s51 + 0)
.s59:
3ac4 : d0 06 __ BNE $3acc ; (prepare_frame.s48 + 0)
.s58:
3ac6 : a5 59 __ LDA T3 + 0 
3ac8 : c9 b1 __ CMP #$b1
3aca : 90 49 __ BCC $3b15 ; (prepare_frame.s51 + 0)
.s48:
3acc : a6 57 __ LDX T2 + 0 
3ace : bd 40 5b LDA $5b40,x ; (pipes[0].gap + 0)
3ad1 : 4a __ __ LSR
3ad2 : 85 54 __ STA T0 + 1 
3ad4 : a9 00 __ LDA #$00
3ad6 : 6a __ __ ROR
3ad7 : 85 53 __ STA T0 + 0 
3ad9 : ad 53 5b LDA $5b53 ; (bird_y + 1)
3adc : 30 2e __ BMI $3b0c ; (prepare_frame.s49 + 0)
.s57:
3ade : c5 54 __ CMP T0 + 1 
3ae0 : d0 05 __ BNE $3ae7 ; (prepare_frame.s56 + 0)
.s55:
3ae2 : ad 52 5b LDA $5b52 ; (bird_y + 0)
3ae5 : c5 53 __ CMP T0 + 0 
.s56:
3ae7 : 90 23 __ BCC $3b0c ; (prepare_frame.s49 + 0)
.s50:
3ae9 : a5 53 __ LDA T0 + 0 
3aeb : 69 7f __ ADC #$7f
3aed : aa __ __ TAX
3aee : a5 54 __ LDA T0 + 1 
3af0 : 69 03 __ ADC #$03
3af2 : a8 __ __ TAY
3af3 : ad 52 5b LDA $5b52 ; (bird_y + 0)
3af6 : 18 __ __ CLC
3af7 : 69 c0 __ ADC #$c0
3af9 : 85 55 __ STA T1 + 0 
3afb : ad 53 5b LDA $5b53 ; (bird_y + 1)
3afe : 69 00 __ ADC #$00
3b00 : 30 13 __ BMI $3b15 ; (prepare_frame.s51 + 0)
.s54:
3b02 : 85 56 __ STA T1 + 1 
3b04 : c4 56 __ CPY T1 + 1 
3b06 : d0 02 __ BNE $3b0a ; (prepare_frame.s53 + 0)
.s52:
3b08 : e4 55 __ CPX T1 + 0 
.s53:
3b0a : b0 09 __ BCS $3b15 ; (prepare_frame.s51 + 0)
.s49:
3b0c : 20 d4 28 JSR $28d4 ; (bird_draw.s1 + 0)
3b0f : 20 eb 3d JSR $3deb ; (crash.s4 + 0)
3b12 : 4c b3 38 JMP $38b3 ; (prepare_frame.s9 + 0)
.s51:
3b15 : e6 5b __ INC T5 + 0 
3b17 : a5 5b __ LDA T5 + 0 
3b19 : c9 04 __ CMP #$04
3b1b : b0 03 __ BCS $3b20 ; (prepare_frame.s19 + 0)
3b1d : 4c 08 3a JMP $3a08 ; (prepare_frame.l45 + 0)
.s19:
3b20 : 20 d4 28 JSR $28d4 ; (bird_draw.s1 + 0)
3b23 : 4c b3 38 JMP $38b3 ; (prepare_frame.s9 + 0)
.s46:
3b26 : 49 80 __ EOR #$80
3b28 : c9 81 __ CMP #$81
3b2a : d0 04 __ BNE $3b30 ; (prepare_frame.s61 + 0)
.s60:
3b2c : a5 59 __ LDA T3 + 0 
3b2e : c9 18 __ CMP #$18
.s61:
3b30 : b0 e3 __ BCS $3b15 ; (prepare_frame.s51 + 0)
3b32 : 90 8c __ BCC $3ac0 ; (prepare_frame.s47 + 0)
.s74:
3b34 : b9 40 5b LDA $5b40,y ; (pipes[0].gap + 0)
3b37 : 85 4f __ STA T13 + 0 
3b39 : 8a __ __ TXA
3b3a : 18 __ __ CLC
3b3b : 69 08 __ ADC #$08
3b3d : a8 __ __ TAY
3b3e : a5 54 __ LDA T0 + 1 
3b40 : 69 00 __ ADC #$00
3b42 : 85 58 __ STA T2 + 1 
3b44 : a5 55 __ LDA T1 + 0 
3b46 : 30 04 __ BMI $3b4c ; (prepare_frame.s75 + 0)
.s145:
3b48 : c9 23 __ CMP #$23
3b4a : b0 0f __ BCS $3b5b ; (prepare_frame.s77 + 0)
.s75:
3b4c : a5 54 __ LDA T0 + 1 
3b4e : 30 0b __ BMI $3b5b ; (prepare_frame.s77 + 0)
.s123:
3b50 : d0 04 __ BNE $3b56 ; (prepare_frame.s76 + 0)
.s122:
3b52 : e0 17 __ CPX #$17
3b54 : 90 05 __ BCC $3b5b ; (prepare_frame.s77 + 0)
.s76:
3b56 : a9 01 __ LDA #$01
3b58 : 8d f8 5b STA $5bf8 ; (bird_stale + 0)
.s77:
3b5b : 8a __ __ TXA
3b5c : 18 __ __ CLC
3b5d : 69 c7 __ ADC #$c7
3b5f : 85 59 __ STA T3 + 0 
3b61 : a9 63 __ LDA #$63
3b63 : 65 54 __ ADC T0 + 1 
3b65 : 85 5a __ STA T3 + 1 
3b67 : 8a __ __ TXA
3b68 : 18 __ __ CLC
3b69 : 69 f7 __ ADC #$f7
3b6b : 85 53 __ STA T0 + 0 
3b6d : a9 5b __ LDA #$5b
3b6f : 65 54 __ ADC T0 + 1 
3b71 : 85 54 __ STA T0 + 1 
3b73 : 24 55 __ BIT T1 + 0 
3b75 : 30 03 __ BMI $3b7a ; (prepare_frame.s120 + 0)
3b77 : 4c 80 3c JMP $3c80 ; (prepare_frame.s78 + 0)
.s120:
3b7a : 38 __ __ SEC
3b7b : a9 00 __ LDA #$00
3b7d : e5 55 __ SBC T1 + 0 
3b7f : aa __ __ TAX
3b80 : bd 14 42 LDA $4214,x ; (__shltab1023L + 0)
3b83 : 85 55 __ STA T1 + 0 
3b85 : bd 1e 42 LDA $421e,x ; (__shltab1023H + 0)
3b88 : 29 03 __ AND #$03
3b8a : 85 56 __ STA T1 + 1 
3b8c : a5 58 __ LDA T2 + 1 
3b8e : d0 04 __ BNE $3b94 ; (prepare_frame.s90 + 0)
.s121:
3b90 : c0 51 __ CPY #$51
3b92 : 90 10 __ BCC $3ba4 ; (prepare_frame.s93 + 0)
.s90:
3b94 : 98 __ __ TYA
3b95 : 29 0f __ AND #$0f
3b97 : f0 0b __ BEQ $3ba4 ; (prepare_frame.s93 + 0)
.s158:
3b99 : aa __ __ TAX
3b9a : a5 56 __ LDA T1 + 1 
.l91:
3b9c : 4a __ __ LSR
3b9d : 66 55 __ ROR T1 + 0 
3b9f : ca __ __ DEX
3ba0 : d0 fa __ BNE $3b9c ; (prepare_frame.l91 + 0)
.s92:
3ba2 : 85 56 __ STA T1 + 1 
.s93:
3ba4 : 18 __ __ CLC
3ba5 : a5 4f __ LDA T13 + 0 
3ba7 : 69 07 __ ADC #$07
3ba9 : 85 57 __ STA T2 + 0 
3bab : a9 00 __ LDA #$00
3bad : 2a __ __ ROL
3bae : 85 58 __ STA T2 + 1 
3bb0 : a5 56 __ LDA T1 + 1 
3bb2 : 29 02 __ AND #$02
3bb4 : 85 44 __ STA T4 + 1 
3bb6 : a5 55 __ LDA T1 + 0 
3bb8 : 29 01 __ AND #$01
3bba : 85 5b __ STA T5 + 0 
3bbc : 38 __ __ SEC
3bbd : a5 57 __ LDA T2 + 0 
3bbf : e9 08 __ SBC #$08
3bc1 : 85 45 __ STA T6 + 0 
3bc3 : a5 58 __ LDA T2 + 1 
3bc5 : e9 00 __ SBC #$00
3bc7 : 85 46 __ STA T6 + 1 
3bc9 : a5 55 __ LDA T1 + 0 
3bcb : 29 02 __ AND #$02
3bcd : 85 47 __ STA T7 + 0 
3bcf : a5 56 __ LDA T1 + 1 
3bd1 : 29 01 __ AND #$01
3bd3 : 85 4a __ STA T8 + 1 
3bd5 : a5 55 __ LDA T1 + 0 
3bd7 : 29 80 __ AND #$80
3bd9 : 85 4b __ STA T9 + 0 
3bdb : a5 55 __ LDA T1 + 0 
3bdd : 29 04 __ AND #$04
3bdf : 85 55 __ STA T1 + 0 
3be1 : a2 00 __ LDX #$00
.l159:
3be3 : e4 4f __ CPX T13 + 0 
3be5 : 90 08 __ BCC $3bef ; (prepare_frame.s96 + 0)
.s94:
3be7 : a5 58 __ LDA T2 + 1 
3be9 : d0 3c __ BNE $3c27 ; (prepare_frame.s95 + 0)
.s118:
3beb : e4 57 __ CPX T2 + 0 
3bed : 90 38 __ BCC $3c27 ; (prepare_frame.s95 + 0)
.s96:
3bef : a5 46 __ LDA T6 + 1 
3bf1 : d0 04 __ BNE $3bf7 ; (prepare_frame.s107 + 0)
.s117:
3bf3 : e4 45 __ CPX T6 + 0 
3bf5 : f0 4f __ BEQ $3c46 ; (prepare_frame.s97 + 0)
.s107:
3bf7 : a5 58 __ LDA T2 + 1 
3bf9 : d0 04 __ BNE $3bff ; (prepare_frame.s108 + 0)
.s116:
3bfb : e4 57 __ CPX T2 + 0 
3bfd : f0 47 __ BEQ $3c46 ; (prepare_frame.s97 + 0)
.s108:
3bff : a5 47 __ LDA T7 + 0 
3c01 : f0 06 __ BEQ $3c09 ; (prepare_frame.s110 + 0)
.s109:
3c03 : a9 0a __ LDA #$0a
3c05 : a0 01 __ LDY #$01
3c07 : 91 53 __ STA (T0 + 0),y 
.s110:
3c09 : a5 55 __ LDA T1 + 0 
3c0b : f0 06 __ BEQ $3c13 ; (prepare_frame.s112 + 0)
.s111:
3c0d : a9 0b __ LDA #$0b
3c0f : a0 02 __ LDY #$02
3c11 : 91 53 __ STA (T0 + 0),y 
.s112:
3c13 : a5 4b __ LDA T9 + 0 
3c15 : f0 06 __ BEQ $3c1d ; (prepare_frame.s114 + 0)
.s113:
3c17 : a9 0c __ LDA #$0c
3c19 : a0 07 __ LDY #$07
3c1b : 91 53 __ STA (T0 + 0),y 
.s114:
3c1d : a5 4a __ LDA T8 + 1 
3c1f : f0 06 __ BEQ $3c27 ; (prepare_frame.s95 + 0)
.s115:
3c21 : a9 20 __ LDA #$20
3c23 : a0 08 __ LDY #$08
.s139:
3c25 : 91 53 __ STA (T0 + 0),y 
.s95:
3c27 : e8 __ __ INX
3c28 : e0 15 __ CPX #$15
3c2a : 90 03 __ BCC $3c2f ; (prepare_frame.s141 + 0)
3c2c : 4c fc 39 JMP $39fc ; (prepare_frame.s43 + 0)
.s141:
3c2f : a5 59 __ LDA T3 + 0 
3c31 : 69 50 __ ADC #$50
3c33 : 85 59 __ STA T3 + 0 
3c35 : 90 03 __ BCC $3c3a ; (prepare_frame.s147 + 0)
.s146:
3c37 : e6 5a __ INC T3 + 1 
3c39 : 18 __ __ CLC
.s147:
3c3a : a5 53 __ LDA T0 + 0 
3c3c : 69 50 __ ADC #$50
3c3e : 85 53 __ STA T0 + 0 
3c40 : 90 a1 __ BCC $3be3 ; (prepare_frame.l159 + 0)
.s148:
3c42 : e6 54 __ INC T0 + 1 
3c44 : b0 9d __ BCS $3be3 ; (prepare_frame.l159 + 0)
.s97:
3c46 : a5 5b __ LDA T5 + 0 
3c48 : f0 0a __ BEQ $3c54 ; (prepare_frame.s99 + 0)
.s98:
3c4a : a9 05 __ LDA #$05
3c4c : a0 00 __ LDY #$00
3c4e : 91 59 __ STA (T3 + 0),y 
3c50 : a9 0d __ LDA #$0d
3c52 : 91 53 __ STA (T0 + 0),y 
.s99:
3c54 : a5 47 __ LDA T7 + 0 
3c56 : f0 06 __ BEQ $3c5e ; (prepare_frame.s101 + 0)
.s100:
3c58 : a9 0e __ LDA #$0e
3c5a : a0 01 __ LDY #$01
3c5c : 91 53 __ STA (T0 + 0),y 
.s101:
3c5e : a5 55 __ LDA T1 + 0 
3c60 : f0 06 __ BEQ $3c68 ; (prepare_frame.s103 + 0)
.s102:
3c62 : a9 0f __ LDA #$0f
3c64 : a0 02 __ LDY #$02
3c66 : 91 53 __ STA (T0 + 0),y 
.s103:
3c68 : a5 4a __ LDA T8 + 1 
3c6a : f0 06 __ BEQ $3c72 ; (prepare_frame.s105 + 0)
.s104:
3c6c : a9 10 __ LDA #$10
3c6e : a0 08 __ LDY #$08
3c70 : 91 53 __ STA (T0 + 0),y 
.s105:
3c72 : a5 44 __ LDA T4 + 1 
3c74 : f0 b1 __ BEQ $3c27 ; (prepare_frame.s95 + 0)
.s106:
3c76 : a9 04 __ LDA #$04
3c78 : a0 09 __ LDY #$09
3c7a : 91 59 __ STA (T3 + 0),y 
3c7c : a9 20 __ LDA #$20
3c7e : d0 a5 __ BNE $3c25 ; (prepare_frame.s139 + 0)
.s78:
3c80 : a5 58 __ LDA T2 + 1 
3c82 : d0 04 __ BNE $3c88 ; (prepare_frame.s89 + 0)
.s119:
3c84 : c0 51 __ CPY #$51
3c86 : 90 0b __ BCC $3c93 ; (prepare_frame.s79 + 0)
.s89:
3c88 : a9 ff __ LDA #$ff
3c8a : 85 55 __ STA T1 + 0 
3c8c : a9 03 __ LDA #$03
3c8e : 85 56 __ STA T1 + 1 
3c90 : 4c 94 3b JMP $3b94 ; (prepare_frame.s90 + 0)
.s79:
3c93 : a5 4f __ LDA T13 + 0 
3c95 : 69 07 __ ADC #$07
3c97 : 85 55 __ STA T1 + 0 
3c99 : a9 00 __ LDA #$00
3c9b : 2a __ __ ROL
3c9c : 85 56 __ STA T1 + 1 
3c9e : 38 __ __ SEC
3c9f : a5 55 __ LDA T1 + 0 
3ca1 : e9 08 __ SBC #$08
3ca3 : 85 57 __ STA T2 + 0 
3ca5 : a5 56 __ LDA T1 + 1 
3ca7 : e9 00 __ SBC #$00
3ca9 : 85 58 __ STA T2 + 1 
3cab : a2 00 __ LDX #$00
.l160:
3cad : e4 4f __ CPX T13 + 0 
3caf : 90 08 __ BCC $3cb9 ; (prepare_frame.s82 + 0)
.s80:
3cb1 : a5 56 __ LDA T1 + 1 
3cb3 : d0 51 __ BNE $3d06 ; (prepare_frame.s81 + 0)
.s88:
3cb5 : e4 55 __ CPX T1 + 0 
3cb7 : 90 4d __ BCC $3d06 ; (prepare_frame.s81 + 0)
.s82:
3cb9 : a5 58 __ LDA T2 + 1 
3cbb : d0 04 __ BNE $3cc1 ; (prepare_frame.s84 + 0)
.s87:
3cbd : e4 57 __ CPX T2 + 0 
3cbf : f0 08 __ BEQ $3cc9 ; (prepare_frame.s83 + 0)
.s84:
3cc1 : a5 56 __ LDA T1 + 1 
3cc3 : d0 2b __ BNE $3cf0 ; (prepare_frame.s85 + 0)
.s86:
3cc5 : e4 55 __ CPX T1 + 0 
3cc7 : d0 27 __ BNE $3cf0 ; (prepare_frame.s85 + 0)
.s83:
3cc9 : a9 05 __ LDA #$05
3ccb : a0 00 __ LDY #$00
3ccd : 91 59 __ STA (T3 + 0),y 
3ccf : a9 04 __ LDA #$04
3cd1 : a0 09 __ LDY #$09
3cd3 : 91 59 __ STA (T3 + 0),y 
3cd5 : a9 0d __ LDA #$0d
3cd7 : a0 00 __ LDY #$00
3cd9 : 91 53 __ STA (T0 + 0),y 
3cdb : a9 0e __ LDA #$0e
3cdd : c8 __ __ INY
3cde : 91 53 __ STA (T0 + 0),y 
3ce0 : a9 0f __ LDA #$0f
3ce2 : c8 __ __ INY
3ce3 : 91 53 __ STA (T0 + 0),y 
3ce5 : a9 10 __ LDA #$10
3ce7 : a0 08 __ LDY #$08
3ce9 : 91 53 __ STA (T0 + 0),y 
3ceb : a9 20 __ LDA #$20
3ced : c8 __ __ INY
3cee : d0 14 __ BNE $3d04 ; (prepare_frame.s140 + 0)
.s85:
3cf0 : a9 0a __ LDA #$0a
3cf2 : a0 01 __ LDY #$01
3cf4 : 91 53 __ STA (T0 + 0),y 
3cf6 : a9 0b __ LDA #$0b
3cf8 : c8 __ __ INY
3cf9 : 91 53 __ STA (T0 + 0),y 
3cfb : a9 0c __ LDA #$0c
3cfd : a0 07 __ LDY #$07
3cff : 91 53 __ STA (T0 + 0),y 
3d01 : a9 20 __ LDA #$20
3d03 : c8 __ __ INY
.s140:
3d04 : 91 53 __ STA (T0 + 0),y 
.s81:
3d06 : e8 __ __ INX
3d07 : e0 15 __ CPX #$15
3d09 : 90 03 __ BCC $3d0e ; (prepare_frame.s142 + 0)
3d0b : 4c fc 39 JMP $39fc ; (prepare_frame.s43 + 0)
.s142:
3d0e : a5 59 __ LDA T3 + 0 
3d10 : 69 50 __ ADC #$50
3d12 : 85 59 __ STA T3 + 0 
3d14 : 90 03 __ BCC $3d19 ; (prepare_frame.s150 + 0)
.s149:
3d16 : e6 5a __ INC T3 + 1 
3d18 : 18 __ __ CLC
.s150:
3d19 : a5 53 __ LDA T0 + 0 
3d1b : 69 50 __ ADC #$50
3d1d : 85 53 __ STA T0 + 0 
3d1f : 90 8c __ BCC $3cad ; (prepare_frame.l160 + 0)
.s151:
3d21 : e6 54 __ INC T0 + 1 
3d23 : b0 88 __ BCS $3cad ; (prepare_frame.l160 + 0)
.s18:
3d25 : 20 e5 2a JSR $2ae5 ; (game_over.s4 + 0)
3d28 : 4c b3 38 JMP $38b3 ; (prepare_frame.s9 + 0)
.s26:
3d2b : a9 03 __ LDA #$03
3d2d : cd 3d 5b CMP $5b3d ; (state + 0)
3d30 : d0 0b __ BNE $3d3d ; (prepare_frame.s28 + 0)
.s27:
3d32 : a9 01 __ LDA #$01
3d34 : 8d 3d 5b STA $5b3d ; (state + 0)
3d37 : 20 8e 3e JSR $3e8e ; (clear_panel.s4 + 0)
3d3a : 4c 20 3b JMP $3b20 ; (prepare_frame.s19 + 0)
.s28:
3d3d : 8d 3d 5b STA $5b3d ; (state + 0)
3d40 : 20 1c 2b JSR $2b1c ; (banner.s4 + 0)
3d43 : 4c b3 38 JMP $38b3 ; (prepare_frame.s9 + 0)
.s14:
3d46 : ad 50 5b LDA $5b50 ; (velocity + 0)
3d49 : a8 __ __ TAY
3d4a : 69 01 __ ADC #$01
3d4c : 8d 50 5b STA $5b50 ; (velocity + 0)
3d4f : ad 51 5b LDA $5b51 ; (velocity + 1)
3d52 : aa __ __ TAX
3d53 : 69 00 __ ADC #$00
3d55 : 8d 51 5b STA $5b51 ; (velocity + 1)
3d58 : 8a __ __ TXA
3d59 : 30 10 __ BMI $3d6b ; (prepare_frame.s16 + 0)
.s23:
3d5b : d0 04 __ BNE $3d61 ; (prepare_frame.s15 + 0)
.s22:
3d5d : c0 2f __ CPY #$2f
3d5f : 90 0a __ BCC $3d6b ; (prepare_frame.s16 + 0)
.s15:
3d61 : a9 30 __ LDA #$30
3d63 : 8d 50 5b STA $5b50 ; (velocity + 0)
3d66 : a9 00 __ LDA #$00
3d68 : 8d 51 5b STA $5b51 ; (velocity + 1)
.s16:
3d6b : ad 52 5b LDA $5b52 ; (bird_y + 0)
3d6e : 18 __ __ CLC
3d6f : 6d 50 5b ADC $5b50 ; (velocity + 0)
3d72 : 8d 52 5b STA $5b52 ; (bird_y + 0)
3d75 : ad 53 5b LDA $5b53 ; (bird_y + 1)
3d78 : 6d 51 5b ADC $5b51 ; (velocity + 1)
3d7b : 8d 53 5b STA $5b53 ; (bird_y + 1)
3d7e : 49 80 __ EOR #$80
3d80 : c9 89 __ CMP #$89
3d82 : d0 05 __ BNE $3d89 ; (prepare_frame.s21 + 0)
.s20:
3d84 : ad 52 5b LDA $5b52 ; (bird_y + 0)
3d87 : c9 c0 __ CMP #$c0
.s21:
3d89 : 90 af __ BCC $3d3a ; (prepare_frame.s27 + 8)
.s17:
3d8b : a9 c0 __ LDA #$c0
3d8d : 8d 52 5b STA $5b52 ; (bird_y + 0)
3d90 : a9 09 __ LDA #$09
3d92 : 8d 53 5b STA $5b53 ; (bird_y + 1)
3d95 : 20 d4 28 JSR $28d4 ; (bird_draw.s1 + 0)
3d98 : 4c 25 3d JMP $3d25 ; (prepare_frame.s18 + 0)
.s7:
3d9b : ad 32 83 LDA $8332 ; (death_delay + 0)
3d9e : f0 06 __ BEQ $3da6 ; (prepare_frame.s10 + 0)
.s8:
3da0 : ce 32 83 DEC $8332 ; (death_delay + 0)
3da3 : 4c b3 38 JMP $38b3 ; (prepare_frame.s9 + 0)
.s10:
3da6 : 46 53 __ LSR T0 + 0 
3da8 : 90 f9 __ BCC $3da3 ; (prepare_frame.s8 + 3)
.s11:
3daa : 85 17 __ STA P10 
3dac : a9 01 __ LDA #$01
3dae : 8d 3d 5b STA $5b3d ; (state + 0)
3db1 : 20 e0 23 JSR $23e0 ; (reset_game.s1 + 0)
3db4 : a9 de __ LDA #$de
3db6 : 8d 50 5b STA $5b50 ; (velocity + 0)
3db9 : a9 ff __ LDA #$ff
3dbb : 8d 51 5b STA $5b51 ; (velocity + 1)
3dbe : 4c b0 38 JMP $38b0 ; (prepare_frame.s12 + 0)
--------------------------------------------------------------------
sound_flap: ; sound_flap()->void
;  16, "/Users/lukaszdziwosz/Desktop/Flappy80/src/sound.h"
.s4:
3dc1 : a9 00 __ LDA #$00
3dc3 : 85 0e __ STA P1 
3dc5 : 85 10 __ STA P3 
3dc7 : 8d 04 d4 STA $d404 
3dca : a9 35 __ LDA #$35
3dcc : 8d 05 d4 STA $d405 
3dcf : a9 02 __ LDA #$02
3dd1 : 8d 06 d4 STA $d406 
3dd4 : a9 18 __ LDA #$18
3dd6 : 85 0f __ STA P2 
3dd8 : a9 06 __ LDA #$06
3dda : 85 11 __ STA P4 
3ddc : a9 04 __ LDA #$04
3dde : 85 12 __ STA P5 
--------------------------------------------------------------------
start@proxy: ; start@proxy
3de0 : a9 00 __ LDA #$00
3de2 : 85 0d __ STA P0 
3de4 : a9 80 __ LDA #$80
3de6 : 85 13 __ STA P6 
3de8 : 4c 3d 3e JMP $3e3d ; (start.s4 + 0)
--------------------------------------------------------------------
crash: ; crash()->void
; 611, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
3deb : a9 04 __ LDA #$04
3ded : 8d 3d 5b STA $5b3d ; (state + 0)
3df0 : a9 00 __ LDA #$00
3df2 : 8d 04 d4 STA $d404 
3df5 : 8d 50 5b STA $5b50 ; (velocity + 0)
3df8 : 8d 51 5b STA $5b51 ; (velocity + 1)
3dfb : a9 03 __ LDA #$03
3dfd : 8d 22 83 STA $8322 ; (flash + 0)
3e00 : a9 08 __ LDA #$08
3e02 : 8d 05 d4 STA $d405 
3e05 : a9 88 __ LDA #$88
3e07 : 8d 06 d4 STA $d406 
3e0a : a9 66 __ LDA #$66
3e0c : 85 0e __ STA P1 
3e0e : a9 0e __ LDA #$0e
3e10 : 85 0f __ STA P2 
3e12 : a9 cd __ LDA #$cd
3e14 : 85 10 __ STA P3 
3e16 : a9 fe __ LDA #$fe
3e18 : 85 11 __ STA P4 
3e1a : a9 05 __ LDA #$05
3e1c : 85 12 __ STA P5 
3e1e : 20 e0 3d JSR $3de0 ; (start@proxy + 0)
3e21 : a9 02 __ LDA #$02
3e23 : 85 0d __ STA P0 
3e25 : a9 40 __ LDA #$40
3e27 : 85 13 __ STA P6 
3e29 : a9 cd __ LDA #$cd
3e2b : 85 0e __ STA P1 
3e2d : a9 4c __ LDA #$4c
3e2f : 85 0f __ STA P2 
3e31 : a9 66 __ LDA #$66
3e33 : 85 10 __ STA P3 
3e35 : a9 fc __ LDA #$fc
3e37 : 85 11 __ STA P4 
3e39 : a9 1a __ LDA #$1a
3e3b : 85 12 __ STA P5 
--------------------------------------------------------------------
start: ; start(u8,u16,i16,u8,u8)->void
;  73, "/Users/lukaszdziwosz/Desktop/Flappy80/src/sound.c"
.s4:
3e3d : a6 0d __ LDX P0 ; (v + 0)
3e3f : bc 11 42 LDY $4211,x ; (__multab7L + 0)
3e42 : 84 43 __ STY T4 + 0 
3e44 : a9 00 __ LDA #$00
3e46 : 9d 42 83 STA $8342,x ; (jump_at[0] + 0)
3e49 : 99 04 d4 STA $d404,y 
3e4c : 8a __ __ TXA
3e4d : 0a __ __ ASL
3e4e : a8 __ __ TAY
3e4f : a5 0e __ LDA P1 ; (f + 0)
3e51 : 99 33 83 STA $8333,y ; (freq[0] + 0)
3e54 : a5 0f __ LDA P2 ; (f + 1)
3e56 : 99 34 83 STA $8334,y ; (freq[0] + 1)
3e59 : a5 10 __ LDA P3 ; (s + 0)
3e5b : 99 39 83 STA $8339,y ; (step[0] + 0)
3e5e : a5 11 __ LDA P4 ; (s + 1)
3e60 : 99 3a 83 STA $833a,y ; (step[0] + 1)
3e63 : a5 12 __ LDA P5 ; (n + 0)
3e65 : 9d fd 43 STA $43fd,x ; (timer[0] + 0)
3e68 : a5 13 __ LDA P6 ; (w + 0)
3e6a : 9d 3f 83 STA $833f,x ; (wave[0] + 0)
3e6d : 8a __ __ TXA
3e6e : 20 7b 3e JSR $3e7b ; (apply.s4 + 0)
3e71 : a5 13 __ LDA P6 ; (w + 0)
3e73 : 09 01 __ ORA #$01
3e75 : a6 43 __ LDX T4 + 0 
3e77 : 9d 04 d4 STA $d404,x 
.s3:
3e7a : 60 __ __ RTS
--------------------------------------------------------------------
apply: ; apply(u8)->void
;  65, "/Users/lukaszdziwosz/Desktop/Flappy80/src/sound.c"
.s4:
3e7b : aa __ __ TAX
3e7c : 0a __ __ ASL
3e7d : bc 11 42 LDY $4211,x ; (__multab7L + 0)
3e80 : aa __ __ TAX
3e81 : bd 33 83 LDA $8333,x ; (freq[0] + 0)
3e84 : 99 00 d4 STA $d400,y 
3e87 : bd 34 83 LDA $8334,x ; (freq[0] + 1)
3e8a : 99 01 d4 STA $d401,y 
.s3:
3e8d : 60 __ __ RTS
--------------------------------------------------------------------
clear_panel: ; clear_panel()->void
; 560, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
3e8e : a9 1c __ LDA #$1c
3e90 : 85 15 __ STA P8 
3e92 : a9 34 __ LDA #$34
3e94 : 85 16 __ STA P9 
3e96 : ad 57 5b LDA $5b57 ; (redrawn + 0)
3e99 : d0 05 __ BNE $3ea0 ; (clear_panel.s5 + 0)
.s6:
3e9b : a9 02 __ LDA #$02
3e9d : 8d 57 5b STA $5b57 ; (redrawn + 0)
.s5:
3ea0 : ad 69 73 LDA $7369 ; (panel_y + 0)
3ea3 : 18 __ __ CLC
3ea4 : 69 08 __ ADC #$08
3ea6 : 85 14 __ STA P7 
--------------------------------------------------------------------
redraw@proxy: ; redraw@proxy
3ea8 : ad 69 73 LDA $7369 ; (panel_y + 0)
3eab : 85 13 __ STA P6 
3ead : 4c a3 25 JMP $25a3 ; (redraw.s1 + 0)
--------------------------------------------------------------------
sound_tick: ; sound_tick(u8)->void
;  12, "/Users/lukaszdziwosz/Desktop/Flappy80/src/sound.h"
.s4:
3eb0 : a5 0e __ LDA P1 ; (ticks + 0)
3eb2 : d0 01 __ BNE $3eb5 ; (sound_tick.l5 + 0)
3eb4 : 60 __ __ RTS
.l5:
3eb5 : a2 00 __ LDX #$00
3eb7 : ad fd 43 LDA $43fd ; (timer[0] + 0)
3eba : d0 0d __ BNE $3ec9 ; (sound_tick.l7 + 0)
.l23:
3ebc : e8 __ __ INX
3ebd : e0 03 __ CPX #$03
3ebf : 90 03 __ BCC $3ec4 ; (sound_tick.s6 + 0)
3ec1 : 4c 67 3f JMP $3f67 ; (sound_tick.s14 + 0)
.s6:
3ec4 : bd fd 43 LDA $43fd,x ; (timer[0] + 0)
3ec7 : f0 f3 __ BEQ $3ebc ; (sound_tick.l23 + 0)
.l7:
3ec9 : 86 47 __ STX T6 + 0 
3ecb : 85 48 __ STA T7 + 0 
3ecd : 8a __ __ TXA
3ece : 0a __ __ ASL
3ecf : 85 46 __ STA T5 + 0 
3ed1 : a8 __ __ TAY
3ed2 : b9 3a 83 LDA $833a,y ; (step[0] + 1)
3ed5 : 19 39 83 ORA $8339,y ; (step[0] + 0)
3ed8 : f0 55 __ BEQ $3f2f ; (sound_tick.s11 + 0)
.s8:
3eda : b9 3a 83 LDA $833a,y ; (step[0] + 1)
3edd : 29 80 __ AND #$80
3edf : 10 02 __ BPL $3ee3 ; (sound_tick.s8 + 9)
3ee1 : a9 ff __ LDA #$ff
3ee3 : 85 1d __ STA ACCU + 2 
3ee5 : b9 39 83 LDA $8339,y ; (step[0] + 0)
3ee8 : 18 __ __ CLC
3ee9 : 79 33 83 ADC $8333,y ; (freq[0] + 0)
3eec : 85 43 __ STA T0 + 0 
3eee : b9 3a 83 LDA $833a,y ; (step[0] + 1)
3ef1 : 79 34 83 ADC $8334,y ; (freq[0] + 1)
3ef4 : 85 44 __ STA T0 + 1 
3ef6 : a5 1d __ LDA ACCU + 2 
3ef8 : 69 00 __ ADC #$00
3efa : 85 45 __ STA T0 + 2 
3efc : a5 1d __ LDA ACCU + 2 
3efe : 69 00 __ ADC #$00
3f00 : 10 15 __ BPL $3f17 ; (sound_tick.s17 + 0)
.s9:
3f02 : a9 00 __ LDA #$00
.s22:
3f04 : 85 44 __ STA T0 + 1 
.s10:
3f06 : 99 33 83 STA $8333,y ; (freq[0] + 0)
3f09 : a5 44 __ LDA T0 + 1 
3f0b : 99 34 83 STA $8334,y ; (freq[0] + 1)
3f0e : 8a __ __ TXA
3f0f : 20 7b 3e JSR $3e7b ; (apply.s4 + 0)
3f12 : a6 47 __ LDX T6 + 0 
3f14 : 4c 2f 3f JMP $3f2f ; (sound_tick.s11 + 0)
.s17:
3f17 : d0 04 __ BNE $3f1d ; (sound_tick.s25 + 0)
.s18:
3f19 : a5 45 __ LDA T0 + 2 
3f1b : f0 04 __ BEQ $3f21 ; (sound_tick.s19 + 0)
.s25:
3f1d : a9 ff __ LDA #$ff
3f1f : d0 e3 __ BNE $3f04 ; (sound_tick.s22 + 0)
.s19:
3f21 : a9 ff __ LDA #$ff
3f23 : c5 44 __ CMP T0 + 1 
3f25 : d0 02 __ BNE $3f29 ; (sound_tick.s21 + 0)
.s20:
3f27 : c5 43 __ CMP T0 + 0 
.s21:
3f29 : 90 d9 __ BCC $3f04 ; (sound_tick.s22 + 0)
.s24:
3f2b : a5 43 __ LDA T0 + 0 
3f2d : b0 d7 __ BCS $3f06 ; (sound_tick.s10 + 0)
.s11:
3f2f : c6 48 __ DEC T7 + 0 
3f31 : a5 48 __ LDA T7 + 0 
3f33 : 9d fd 43 STA $43fd,x ; (timer[0] + 0)
3f36 : dd 42 83 CMP $8342,x ; (jump_at[0] + 0)
3f39 : d0 19 __ BNE $3f54 ; (sound_tick.s16 + 0)
.s12:
3f3b : bd 42 83 LDA $8342,x ; (jump_at[0] + 0)
3f3e : f0 14 __ BEQ $3f54 ; (sound_tick.s16 + 0)
.s13:
3f40 : a4 46 __ LDY T5 + 0 
3f42 : b9 45 83 LDA $8345,y ; (jump_freq[0] + 0)
3f45 : 99 33 83 STA $8333,y ; (freq[0] + 0)
3f48 : b9 46 83 LDA $8346,y ; (jump_freq[0] + 1)
3f4b : 99 34 83 STA $8334,y ; (freq[0] + 1)
3f4e : 8a __ __ TXA
3f4f : 20 7b 3e JSR $3e7b ; (apply.s4 + 0)
3f52 : a6 47 __ LDX T6 + 0 
.s16:
3f54 : a5 48 __ LDA T7 + 0 
3f56 : f0 03 __ BEQ $3f5b ; (sound_tick.s15 + 0)
3f58 : 4c bc 3e JMP $3ebc ; (sound_tick.l23 + 0)
.s15:
3f5b : bd 3f 83 LDA $833f,x ; (wave[0] + 0)
3f5e : bc 11 42 LDY $4211,x ; (__multab7L + 0)
3f61 : 99 04 d4 STA $d404,y 
3f64 : 4c bc 3e JMP $3ebc ; (sound_tick.l23 + 0)
.s14:
3f67 : c6 0e __ DEC P1 ; (ticks + 0)
3f69 : f0 03 __ BEQ $3f6e ; (sound_tick.s3 + 0)
3f6b : 4c b5 3e JMP $3eb5 ; (sound_tick.l5 + 0)
.s3:
3f6e : 60 __ __ RTS
--------------------------------------------------------------------
stage_frame: ; stage_frame()->void
; 819, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s1:
3f6f : a2 04 __ LDX #$04
3f71 : b5 53 __ LDA T2 + 0,x 
3f73 : 9d f7 bf STA $bff7,x ; (stage_frame@stack + 0)
3f76 : ca __ __ DEX
3f77 : 10 f8 __ BPL $3f71 ; (stage_frame.s1 + 2)
.s4:
3f79 : ad 30 83 LDA $8330 ; (stepped + 0)
3f7c : 8d 2b 83 STA $832b ; (flip + 0)
3f7f : ae 4b 83 LDX $834b ; (max_dirty + 0)
3f82 : ad 4c 83 LDA $834c ; (max_dirty + 1)
3f85 : cd 0b 83 CMP $830b ; (dirty_count + 1)
3f88 : d0 03 __ BNE $3f8d ; (stage_frame.s37 + 0)
.s36:
3f8a : ec 0a 83 CPX $830a ; (dirty_count + 0)
.s37:
3f8d : b0 0c __ BCS $3f9b ; (stage_frame.s35 + 0)
.s5:
3f8f : ad 0a 83 LDA $830a ; (dirty_count + 0)
3f92 : 8d 4b 83 STA $834b ; (max_dirty + 0)
3f95 : ad 0b 83 LDA $830b ; (dirty_count + 1)
3f98 : 8d 4c 83 STA $834c ; (max_dirty + 1)
.s35:
3f9b : ad 30 83 LDA $8330 ; (stepped + 0)
3f9e : d0 0b __ BNE $3fab ; (stage_frame.s6 + 0)
.s3:
3fa0 : a2 04 __ LDX #$04
3fa2 : bd f7 bf LDA $bff7,x ; (stage_frame@stack + 0)
3fa5 : 95 53 __ STA T2 + 0,x 
3fa7 : ca __ __ DEX
3fa8 : 10 f8 __ BPL $3fa2 ; (stage_frame.s3 + 2)
3faa : 60 __ __ RTS
.s6:
3fab : ad 52 5b LDA $5b52 ; (bird_y + 0)
3fae : 85 54 __ STA T3 + 0 
3fb0 : ad 53 5b LDA $5b53 ; (bird_y + 1)
3fb3 : 4a __ __ LSR
3fb4 : 66 54 __ ROR T3 + 0 
3fb6 : 4a __ __ LSR
3fb7 : 66 54 __ ROR T3 + 0 
3fb9 : 4a __ __ LSR
3fba : 66 54 __ ROR T3 + 0 
3fbc : 4a __ __ LSR
3fbd : 66 54 __ ROR T3 + 0 
3fbf : 4a __ __ LSR
3fc0 : 66 54 __ ROR T3 + 0 
3fc2 : 4a __ __ LSR
3fc3 : 66 54 __ ROR T3 + 0 
3fc5 : 4a __ __ LSR
3fc6 : 66 54 __ ROR T3 + 0 
3fc8 : a9 00 __ LDA #$00
3fca : 85 55 __ STA T4 + 0 
.l7:
3fcc : 0a __ __ ASL
3fcd : 0a __ __ ASL
3fce : a8 __ __ TAY
3fcf : b9 3e 5b LDA $5b3e,y ; (pipes[0].x + 0)
3fd2 : 38 __ __ SEC
3fd3 : e9 01 __ SBC #$01
3fd5 : aa __ __ TAX
3fd6 : b9 3f 5b LDA $5b3f,y ; (pipes[0].x + 1)
3fd9 : e9 00 __ SBC #$00
3fdb : 30 06 __ BMI $3fe3 ; (stage_frame.s21 + 0)
.s34:
3fdd : d0 38 __ BNE $4017 ; (stage_frame.s8 + 0)
.s33:
3fdf : e0 23 __ CPX #$23
3fe1 : b0 34 __ BCS $4017 ; (stage_frame.s8 + 0)
.s21:
3fe3 : b9 3f 5b LDA $5b3f,y ; (pipes[0].x + 1)
3fe6 : 30 2f __ BMI $4017 ; (stage_frame.s8 + 0)
.s32:
3fe8 : d0 07 __ BNE $3ff1 ; (stage_frame.s22 + 0)
.s31:
3fea : b9 3e 5b LDA $5b3e,y ; (pipes[0].x + 0)
3fed : c9 15 __ CMP #$15
3fef : 90 26 __ BCC $4017 ; (stage_frame.s8 + 0)
.s22:
3ff1 : b9 40 5b LDA $5b40,y ; (pipes[0].gap + 0)
3ff4 : 85 56 __ STA T5 + 0 
3ff6 : a5 54 __ LDA T3 + 0 
3ff8 : 85 57 __ STA T6 + 0 
3ffa : 4c 01 40 JMP $4001 ; (stage_frame.l23 + 0)
.s27:
3ffd : a5 54 __ LDA T3 + 0 
3fff : e6 57 __ INC T6 + 0 
.l23:
4001 : 18 __ __ CLC
4002 : 69 03 __ ADC #$03
4004 : 85 43 __ STA T0 + 0 
4006 : a9 00 __ LDA #$00
4008 : a6 57 __ LDX T6 + 0 
400a : 86 52 __ STX T1 + 0 
400c : 6a __ __ ROR
400d : 30 04 __ BMI $4013 ; (stage_frame.s38 + 0)
.s30:
400f : e4 43 __ CPX T0 + 0 
4011 : b0 04 __ BCS $4017 ; (stage_frame.s8 + 0)
.s38:
4013 : e0 15 __ CPX #$15
4015 : 90 63 __ BCC $407a ; (stage_frame.s24 + 0)
.s8:
4017 : e6 55 __ INC T4 + 0 
4019 : a5 55 __ LDA T4 + 0 
401b : c9 04 __ CMP #$04
401d : d0 ad __ BNE $3fcc ; (stage_frame.l7 + 0)
.s9:
401f : a9 0c __ LDA #$0c
4021 : 85 11 __ STA P4 
4023 : ad 2c 83 LDA $832c ; (page + 0)
4026 : 85 52 __ STA T1 + 0 
4028 : f0 06 __ BEQ $4030 ; (stage_frame.s20 + 0)
.s10:
402a : a9 00 __ LDA #$00
402c : 85 0f __ STA P2 
402e : f0 06 __ BEQ $4036 ; (stage_frame.s11 + 0)
.s20:
4030 : a9 00 __ LDA #$00
4032 : 85 0f __ STA P2 
4034 : a9 10 __ LDA #$10
.s11:
4036 : 85 10 __ STA P3 
4038 : 20 89 32 JSR $3289 ; (write_cells.s4 + 0)
.l12:
403b : ad 00 d6 LDA $d600 
403e : 29 20 __ AND #$20
4040 : d0 f9 __ BNE $403b ; (stage_frame.l12 + 0)
.s13:
4042 : a9 0c __ LDA #$0c
4044 : 8d 00 d6 STA $d600 
4047 : a5 52 __ LDA T1 + 0 
4049 : 49 01 __ EOR #$01
404b : 8d 2c 83 STA $832c ; (page + 0)
404e : f0 06 __ BEQ $4056 ; (stage_frame.s15 + 0)
.s14:
4050 : a9 10 __ LDA #$10
4052 : a2 01 __ LDX #$01
4054 : d0 03 __ BNE $4059 ; (stage_frame.l16 + 0)
.s15:
4056 : a9 00 __ LDA #$00
4058 : aa __ __ TAX
.l16:
4059 : 2c 00 d6 BIT $d600 
405c : 10 fb __ BPL $4059 ; (stage_frame.l16 + 0)
.s17:
405e : 8d 01 d6 STA $d601 
4061 : a9 14 __ LDA #$14
4063 : 8d 00 d6 STA $d600 
4066 : 8a __ __ TXA
4067 : f0 04 __ BEQ $406d ; (stage_frame.s40 + 0)
.s41:
4069 : a9 18 __ LDA #$18
406b : d0 02 __ BNE $406f ; (stage_frame.l18 + 0)
.s40:
406d : a9 08 __ LDA #$08
.l18:
406f : 2c 00 d6 BIT $d600 
4072 : 10 fb __ BPL $406f ; (stage_frame.l18 + 0)
.s19:
4074 : 8d 01 d6 STA $d601 
4077 : 4c a0 3f JMP $3fa0 ; (stage_frame.s3 + 0)
.s24:
407a : e4 56 __ CPX T5 + 0 
407c : 90 0f __ BCC $408d ; (stage_frame.s25 + 0)
.s28:
407e : a5 56 __ LDA T5 + 0 
4080 : 69 06 __ ADC #$06
4082 : 90 03 __ BCC $4087 ; (stage_frame.s29 + 0)
4084 : 4c fd 3f JMP $3ffd ; (stage_frame.s27 + 0)
.s29:
4087 : c5 57 __ CMP T6 + 0 
4089 : 90 02 __ BCC $408d ; (stage_frame.s25 + 0)
.s39:
408b : d0 f7 __ BNE $4084 ; (stage_frame.s28 + 6)
.s25:
408d : 06 52 __ ASL T1 + 0 
408f : a9 1e __ LDA #$1e
4091 : 85 53 __ STA T2 + 0 
.l26:
4093 : a6 52 __ LDX T1 + 0 
4095 : bd 0b 5b LDA $5b0b,x ; (row_addr[0] + 0)
4098 : 18 __ __ CLC
4099 : 65 53 __ ADC T2 + 0 
409b : a8 __ __ TAY
409c : bd 0c 5b LDA $5b0c,x ; (row_addr[0] + 1)
409f : 69 00 __ ADC #$00
40a1 : aa __ __ TAX
40a2 : 98 __ __ TYA
40a3 : 20 b2 37 JSR $37b2 ; (hidden_stale.s4 + 0)
40a6 : e6 53 __ INC T2 + 0 
40a8 : a5 53 __ LDA T2 + 0 
40aa : c9 23 __ CMP #$23
40ac : d0 e5 __ BNE $4093 ; (stage_frame.l26 + 0)
40ae : 4c fd 3f JMP $3ffd ; (stage_frame.s27 + 0)
--------------------------------------------------------------------
restore_vdc: ; restore_vdc()->void
; 916, "/Users/lukaszdziwosz/Desktop/Flappy80/src/flappy.c"
.s4:
40b1 : a2 1e __ LDX #$1e
.l5:
40b3 : ca __ __ DEX
40b4 : e0 10 __ CPX #$10
40b6 : f0 fb __ BEQ $40b3 ; (restore_vdc.l5 + 0)
.s6:
40b8 : e0 11 __ CPX #$11
40ba : f0 f7 __ BEQ $40b3 ; (restore_vdc.l5 + 0)
.s7:
40bc : 8a __ __ TXA
40bd : a8 __ __ TAY
40be : bd 66 44 LDA $4466,x ; (saved_regs[0] + 0)
40c1 : 8c 00 d6 STY $d600 
.l8:
40c4 : 2c 00 d6 BIT $d600 
40c7 : 10 fb __ BPL $40c4 ; (restore_vdc.l8 + 0)
.s9:
40c9 : 8d 01 d6 STA $d601 
40cc : 98 __ __ TYA
40cd : d0 e4 __ BNE $40b3 ; (restore_vdc.l5 + 0)
.s3:
40cf : 60 __ __ RTS
--------------------------------------------------------------------
sound_off: ; sound_off()->void
;  13, "/Users/lukaszdziwosz/Desktop/Flappy80/src/sound.h"
.s4:
40d0 : a9 00 __ LDA #$00
40d2 : 8d 04 d4 STA $d404 
40d5 : 8d 0b d4 STA $d40b 
40d8 : 8d 12 d4 STA $d412 
40db : 8d 18 d4 STA $d418 
.s3:
40de : 60 __ __ RTS
--------------------------------------------------------------------
putch: ; putch(u8)->void
;  89, "/Users/lukaszdziwosz/Desktop/80Terminal/80Terminal_C128/.tools/oscar64/include/conio.h"
.s4:
40df : aa __ __ TAX
40e0 : ad 34 42 LDA $4234 ; (giocharmap + 0)
40e3 : f0 2c __ BEQ $4111 ; (putch.s7 + 0)
.s5:
40e5 : e0 0a __ CPX #$0a
40e7 : d0 05 __ BNE $40ee ; (putch.s8 + 0)
.s6:
40e9 : a9 0d __ LDA #$0d
.s18:
40eb : 4c d2 ff JMP $ffd2 
.s8:
40ee : e0 09 __ CPX #$09
40f0 : f0 29 __ BEQ $411b ; (putch.s9 + 0)
.s11:
40f2 : c9 02 __ CMP #$02
40f4 : 90 1b __ BCC $4111 ; (putch.s7 + 0)
.s12:
40f6 : e0 41 __ CPX #$41
40f8 : 90 17 __ BCC $4111 ; (putch.s7 + 0)
.s13:
40fa : e0 7b __ CPX #$7b
40fc : b0 13 __ BCS $4111 ; (putch.s7 + 0)
.s14:
40fe : 8a __ __ TXA
40ff : e0 61 __ CPX #$61
4101 : b0 04 __ BCS $4107 ; (putch.s15 + 0)
.s17:
4103 : c9 5b __ CMP #$5b
4105 : b0 0a __ BCS $4111 ; (putch.s7 + 0)
.s15:
4107 : 49 20 __ EOR #$20
4109 : aa __ __ TAX
410a : ad 34 42 LDA $4234 ; (giocharmap + 0)
410d : c9 02 __ CMP #$02
410f : f0 04 __ BEQ $4115 ; (putch.s16 + 0)
.s7:
4111 : 8a __ __ TXA
4112 : 4c eb 40 JMP $40eb ; (putch.s18 + 0)
.s16:
4115 : 8a __ __ TXA
4116 : 29 5f __ AND #$5f
4118 : 4c eb 40 JMP $40eb ; (putch.s18 + 0)
.s9:
411b : a5 ec __ LDA $ec 
411d : 29 03 __ AND #$03
411f : a8 __ __ TAY
.l10:
4120 : a9 20 __ LDA #$20
4122 : 20 d2 ff JSR $ffd2 
4125 : c8 __ __ INY
4126 : c0 04 __ CPY #$04
4128 : 90 f6 __ BCC $4120 ; (putch.l10 + 0)
.s3:
412a : 60 __ __ RTS
--------------------------------------------------------------------
412b : __ __ __ BYT 54 48 41 4e 4b 20 59 4f 55 00                   : THANK YOU.
--------------------------------------------------------------------
mul16by8: ; mul16by8
4135 : 4a __ __ LSR
4136 : f0 2e __ BEQ $4166 ; (mul16by8 + 49)
4138 : a2 00 __ LDX #$00
413a : a0 00 __ LDY #$00
413c : 90 13 __ BCC $4151 ; (mul16by8 + 28)
413e : a4 1b __ LDY ACCU + 0 
4140 : a6 1c __ LDX ACCU + 1 
4142 : b0 0d __ BCS $4151 ; (mul16by8 + 28)
4144 : 85 02 __ STA $02 
4146 : 18 __ __ CLC
4147 : 98 __ __ TYA
4148 : 65 1b __ ADC ACCU + 0 
414a : a8 __ __ TAY
414b : 8a __ __ TXA
414c : 65 1c __ ADC ACCU + 1 
414e : aa __ __ TAX
414f : a5 02 __ LDA $02 
4151 : 06 1b __ ASL ACCU + 0 
4153 : 26 1c __ ROL ACCU + 1 
4155 : 4a __ __ LSR
4156 : 90 f9 __ BCC $4151 ; (mul16by8 + 28)
4158 : d0 ea __ BNE $4144 ; (mul16by8 + 15)
415a : 18 __ __ CLC
415b : 98 __ __ TYA
415c : 65 1b __ ADC ACCU + 0 
415e : 85 1b __ STA ACCU + 0 
4160 : 8a __ __ TXA
4161 : 65 1c __ ADC ACCU + 1 
4163 : 85 1c __ STA ACCU + 1 
4165 : 60 __ __ RTS
4166 : b0 04 __ BCS $416c ; (mul16by8 + 55)
4168 : 85 1b __ STA ACCU + 0 
416a : 85 1c __ STA ACCU + 1 
416c : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
416d : a5 1c __ LDA ACCU + 1 
416f : d0 3b __ BNE $41ac ; (divmod + 63)
4171 : a5 04 __ LDA WORK + 1 
4173 : d0 1e __ BNE $4193 ; (divmod + 38)
4175 : 85 06 __ STA WORK + 3 
4177 : a2 04 __ LDX #$04
4179 : 06 1b __ ASL ACCU + 0 
417b : 2a __ __ ROL
417c : c5 03 __ CMP WORK + 0 
417e : 90 02 __ BCC $4182 ; (divmod + 21)
4180 : e5 03 __ SBC WORK + 0 
4182 : 26 1b __ ROL ACCU + 0 
4184 : 2a __ __ ROL
4185 : c5 03 __ CMP WORK + 0 
4187 : 90 02 __ BCC $418b ; (divmod + 30)
4189 : e5 03 __ SBC WORK + 0 
418b : 26 1b __ ROL ACCU + 0 
418d : ca __ __ DEX
418e : d0 eb __ BNE $417b ; (divmod + 14)
4190 : 85 05 __ STA WORK + 2 
4192 : 60 __ __ RTS
4193 : a5 1b __ LDA ACCU + 0 
4195 : 85 05 __ STA WORK + 2 
4197 : a5 1c __ LDA ACCU + 1 
4199 : 85 06 __ STA WORK + 3 
419b : a9 00 __ LDA #$00
419d : 85 1b __ STA ACCU + 0 
419f : 85 1c __ STA ACCU + 1 
41a1 : 60 __ __ RTS
41a2 : 85 03 __ STA WORK + 0 
41a4 : a9 00 __ LDA #$00
41a6 : 85 04 __ STA WORK + 1 
41a8 : a5 1c __ LDA ACCU + 1 
41aa : f0 c9 __ BEQ $4175 ; (divmod + 8)
41ac : a5 04 __ LDA WORK + 1 
41ae : d0 1f __ BNE $41cf ; (divmod + 98)
41b0 : a5 03 __ LDA WORK + 0 
41b2 : 30 1b __ BMI $41cf ; (divmod + 98)
41b4 : a9 00 __ LDA #$00
41b6 : 85 06 __ STA WORK + 3 
41b8 : a2 10 __ LDX #$10
41ba : 06 1b __ ASL ACCU + 0 
41bc : 26 1c __ ROL ACCU + 1 
41be : 2a __ __ ROL
41bf : c5 03 __ CMP WORK + 0 
41c1 : 90 02 __ BCC $41c5 ; (divmod + 88)
41c3 : e5 03 __ SBC WORK + 0 
41c5 : 26 1b __ ROL ACCU + 0 
41c7 : 26 1c __ ROL ACCU + 1 
41c9 : ca __ __ DEX
41ca : d0 f2 __ BNE $41be ; (divmod + 81)
41cc : 85 05 __ STA WORK + 2 
41ce : 60 __ __ RTS
41cf : a9 00 __ LDA #$00
41d1 : 85 05 __ STA WORK + 2 
41d3 : 85 06 __ STA WORK + 3 
41d5 : a0 10 __ LDY #$10
41d7 : 18 __ __ CLC
41d8 : 26 1b __ ROL ACCU + 0 
41da : 26 1c __ ROL ACCU + 1 
41dc : 26 05 __ ROL WORK + 2 
41de : 26 06 __ ROL WORK + 3 
41e0 : 38 __ __ SEC
41e1 : a5 05 __ LDA WORK + 2 
41e3 : e5 03 __ SBC WORK + 0 
41e5 : aa __ __ TAX
41e6 : a5 06 __ LDA WORK + 3 
41e8 : e5 04 __ SBC WORK + 1 
41ea : 90 04 __ BCC $41f0 ; (divmod + 131)
41ec : 86 05 __ STX WORK + 2 
41ee : 85 06 __ STA WORK + 3 
41f0 : 88 __ __ DEY
41f1 : d0 e5 __ BNE $41d8 ; (divmod + 107)
41f3 : 26 1b __ ROL ACCU + 0 
41f5 : 26 1c __ ROL ACCU + 1 
41f7 : 60 __ __ RTS
--------------------------------------------------------------------
__multab60L:
41f8 : __ __ __ BYT 00 3c 78                                        : .<x
--------------------------------------------------------------------
__multab8192L:
41fb : __ __ __ BYT 00 00 00 00 00                                  : .....
--------------------------------------------------------------------
__multab5L:
4200 : __ __ __ BYT 00 05 0a 0f 14 19 1e 23 28 2d 32 37             : .......#(-27
--------------------------------------------------------------------
__multab8192H:
420c : __ __ __ BYT 00 20 40 60 80                                  : . @`.
--------------------------------------------------------------------
__multab7L:
4211 : __ __ __ BYT 00 07 0e                                        : ...
--------------------------------------------------------------------
__shltab1023L:
4214 : __ __ __ BYT ff fe fc f8 f0 e0 c0 80 00 00                   : ..........
--------------------------------------------------------------------
__shltab1023H:
421e : __ __ __ BYT 03 07 0f 1f 3f 7f ff ff ff fe                   : ....?.....
--------------------------------------------------------------------
panel_text@proxy: ; panel_text@proxy
4228 : a5 1b __ LDA ACCU + 0 
422a : 85 12 __ STA P5 
422c : a5 1c __ LDA ACCU + 1 
422e : 85 13 __ STA P6 
4230 : 4c 2b 2c JMP $2c2b ; (panel_text.s4 + 0)
--------------------------------------------------------------------
spentry:
4233 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
giocharmap:
4234 : __ __ __ BYT 01                                              : .
--------------------------------------------------------------------
round:
4235 : __ __ __ BYT 0f 3f 7f 7f ff ff ff ff                         : .?......
--------------------------------------------------------------------
bird_art:
423d : __ __ __ BYT 00 1f ff fc 00 01 ff ff fe 00 0c 07 ff f1 00 30 : ...............0
424d : __ __ __ BYT 01 ff f1 00 70 01 ff ff 00 fc 07 ff fe 00 ff ff : ....p...........
425d : __ __ __ BYT ff 00 fe ff ff ff ff ff 7f ff ff fe 00 3f ff ff : .............?..
426d : __ __ __ BYT fc fc 0f ff ff f0 f0 00 ff ff 00 00 00 1f ff fc : ................
427d : __ __ __ BYT 00 01 ff ff fe 00 0f ff ff f1 00 3f ff ff f1 00 : ...........?....
428d : __ __ __ BYT 78 03 ff ff 00 e0 00 ff fe 00 e0 00 ff 00 fe f8 : x...............
429d : __ __ __ BYT 03 ff ff ff 7f ff ff fe 00 3f ff ff fc fc 0f ff : .........?......
42ad : __ __ __ BYT ff f0 f0 00 ff ff 00 00 00 1f ff fc 00 01 ff ff : ................
42bd : __ __ __ BYT fe 00 0f ff ff f1 00 3f ff ff f1 00 7f ff ff ff : .......?........
42cd : __ __ __ BYT 00 ff ff ff fe 00 f8 03 ff 00 fe e0 00 ff ff ff : ................
42dd : __ __ __ BYT 60 00 ff fe 00 30 01 ff fc fc 0c 07 ff f0 f0 00 : `....0..........
42ed : __ __ __ BYT 1f ff 00 00                                     : ....
--------------------------------------------------------------------
stripe:
42f1 : __ __ __ BYT f0 78 3c 1e 0f 87 c3 e1                         : .x<.....
--------------------------------------------------------------------
random_state:
42f9 : __ __ __ BYT e1 ac                                           : ..
--------------------------------------------------------------------
flap:
42fb : __ __ __ BYT 00 01 02 01                                     : ....
--------------------------------------------------------------------
bird_row:
42ff : __ __ __ BYT ff                                              : .
--------------------------------------------------------------------
letters:
4300 : __ __ __ BYT 0e 11 13 15 19 11 0e 04 0c 04 04 04 04 0e 0e 11 : ................
4310 : __ __ __ BYT 01 02 04 08 1f 1e 01 01 0e 01 01 1e 02 06 0a 12 : ................
4320 : __ __ __ BYT 1f 02 02 1f 10 10 1e 01 01 1e 0e 10 10 1e 11 11 : ................
4330 : __ __ __ BYT 0e 1f 01 02 04 08 08 08 0e 11 11 0e 11 11 0e 0e : ................
4340 : __ __ __ BYT 11 11 0f 01 01 0e 0e 11 11 1f 11 11 11 1e 11 11 : ................
4350 : __ __ __ BYT 1e 11 11 1e 0e 11 10 10 10 11 0e 1e 11 11 11 11 : ................
4360 : __ __ __ BYT 11 1e 1f 10 10 1e 10 10 1f 1f 10 10 1e 10 10 10 : ................
4370 : __ __ __ BYT 0e 11 10 17 11 11 0f 11 11 11 1f 11 11 11 0e 04 : ................
4380 : __ __ __ BYT 04 04 04 04 0e 07 02 02 02 02 12 0c 11 12 14 18 : ................
4390 : __ __ __ BYT 14 12 11 10 10 10 10 10 10 1f 11 1b 15 15 11 11 : ................
43a0 : __ __ __ BYT 11 11 19 15 13 11 11 11 0e 11 11 11 11 11 0e 1e : ................
43b0 : __ __ __ BYT 11 11 1e 10 10 10 0e 11 11 11 15 12 0d 1e 11 11 : ................
43c0 : __ __ __ BYT 1e 14 12 11 0f 10 10 0e 01 01 1e 1f 04 04 04 04 : ................
43d0 : __ __ __ BYT 04 04 11 11 11 11 11 11 0e 11 11 11 11 11 0a 04 : ................
43e0 : __ __ __ BYT 11 11 11 15 15 15 0a 11 11 0a 04 0a 11 11 11 11 : ................
43f0 : __ __ __ BYT 0a 04 04 04 04 1f 01 02 04 08 10 1f             : ............
--------------------------------------------------------------------
shown_row:
43fc : __ __ __ BYT ff                                              : .
--------------------------------------------------------------------
timer:
43fd : __ __ __ BSS	3
--------------------------------------------------------------------
pipe_tiles:
4400 : __ __ __ BYT 20 0a 0b 0b 0b 0b 0b 0c 20 20 20 0d 0e 0f 0f 0f :  .......   .....
4410 : __ __ __ BYT 0f 0f 0f 10 20 20                               : ....  
--------------------------------------------------------------------
bird_colours:
4416 : __ __ __ BYT 0d 0d 0d 0f 09                                  : .....
--------------------------------------------------------------------
cap_attr:
441b : __ __ __ BYT 05 05 05 05 05 05 05 05 05 04 04                : ...........
--------------------------------------------------------------------
bitshift:
4426 : __ __ __ BYT 00 00 00 00 00 00 00 00 01 02 04 08 10 20 40 80 : ............. @.
4436 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
4446 : __ __ __ BYT 80 40 20 10 08 04 02 01 00 00 00 00 00 00 00 00 : .@ .............
4456 : __ __ __ BYT 00 00 00 00 00 00 00 00                         : ........
--------------------------------------------------------------------
set_pose:
445e : __ __ __ BSS	8
--------------------------------------------------------------------
saved_regs:
4466 : __ __ __ BSS	37
--------------------------------------------------------------------
saved_font:
448b : __ __ __ BSS	3840
--------------------------------------------------------------------
shapes:
538b : __ __ __ BSS	1920
--------------------------------------------------------------------
row_addr:
5b0b : __ __ __ BSS	50
--------------------------------------------------------------------
state:
5b3d : __ __ __ BSS	1
--------------------------------------------------------------------
pipes:
5b3e : __ __ __ BSS	16
--------------------------------------------------------------------
score:
5b4e : __ __ __ BSS	2
--------------------------------------------------------------------
velocity:
5b50 : __ __ __ BSS	2
--------------------------------------------------------------------
bird_y:
5b52 : __ __ __ BSS	2
--------------------------------------------------------------------
phase:
5b54 : __ __ __ BSS	1
--------------------------------------------------------------------
speed:
5b55 : __ __ __ BSS	1
--------------------------------------------------------------------
scroll:
5b56 : __ __ __ BSS	1
--------------------------------------------------------------------
redrawn:
5b57 : __ __ __ BSS	1
--------------------------------------------------------------------
row_g:
5b58 : __ __ __ BSS	80
--------------------------------------------------------------------
row_c:
5ba8 : __ __ __ BSS	80
--------------------------------------------------------------------
bird_stale:
5bf8 : __ __ __ BSS	1
--------------------------------------------------------------------
screen:
5bf9 : __ __ __ BSS	2000
--------------------------------------------------------------------
attr:
63c9 : __ __ __ BSS	2000
--------------------------------------------------------------------
marked:
6b99 : __ __ __ BSS	2000
--------------------------------------------------------------------
panel_y:
7369 : __ __ __ BSS	1
--------------------------------------------------------------------
dirty:
736a : __ __ __ BSS	4000
--------------------------------------------------------------------
dirty_count:
830a : __ __ __ BSS	2
--------------------------------------------------------------------
front_count:
830c : __ __ __ BSS	2
--------------------------------------------------------------------
best:
830e : __ __ __ BSS	2
--------------------------------------------------------------------
simulation_count:
8310 : __ __ __ BSS	2
--------------------------------------------------------------------
bird_pose:
8312 : __ __ __ BSS	1
--------------------------------------------------------------------
shown_set:
8313 : __ __ __ BSS	1
--------------------------------------------------------------------
bird_set:
8314 : __ __ __ BSS	1
--------------------------------------------------------------------
line:
8315 : __ __ __ BSS	11
--------------------------------------------------------------------
show_time:
8320 : __ __ __ BSS	2
--------------------------------------------------------------------
flash:
8322 : __ __ __ BSS	1
--------------------------------------------------------------------
copy_src:
8323 : __ __ __ BSS	2
--------------------------------------------------------------------
copy_dst:
8325 : __ __ __ BSS	2
--------------------------------------------------------------------
blank_overruns:
8327 : __ __ __ BSS	2
--------------------------------------------------------------------
frame_count:
8329 : __ __ __ BSS	2
--------------------------------------------------------------------
flip:
832b : __ __ __ BSS	1
--------------------------------------------------------------------
page:
832c : __ __ __ BSS	1
--------------------------------------------------------------------
prerendered:
832d : __ __ __ BSS	1
--------------------------------------------------------------------
frame_ticks:
832e : __ __ __ BSS	1
--------------------------------------------------------------------
tempo:
832f : __ __ __ BSS	1
--------------------------------------------------------------------
stepped:
8330 : __ __ __ BSS	1
--------------------------------------------------------------------
previous_keys:
8331 : __ __ __ BSS	1
--------------------------------------------------------------------
death_delay:
8332 : __ __ __ BSS	1
--------------------------------------------------------------------
freq:
8333 : __ __ __ BSS	6
--------------------------------------------------------------------
step:
8339 : __ __ __ BSS	6
--------------------------------------------------------------------
wave:
833f : __ __ __ BSS	3
--------------------------------------------------------------------
jump_at:
8342 : __ __ __ BSS	3
--------------------------------------------------------------------
jump_freq:
8345 : __ __ __ BSS	6
--------------------------------------------------------------------
max_dirty:
834b : __ __ __ BSS	2
