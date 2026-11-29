((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
dL3(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.dw0("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.dw0("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.d.aO(s,"gs://"))w=B.d.k5(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dcu.au(v)){t=$.dcu.h(0,v)
t.toString
return t}u=new C.Tb(d,w,t,"plugins.flutter.io/firebase_storage")
$.dcu.j(0,v,u)
return u},
dw0(d){throw A.r(A.dKW("no-bucket",d,"firebase_storage",null))},
a8m(d,e){A.G(e,$.da9(),!0)
return new C.a8l(e,d)},
bF_(d,e){A.G(e,$.a_U(),!0)
return new C.zC(e,d)},
Tb:function Tb(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
a8l:function a8l(d,e){this.a=d
this.b=e},
aAq:function aAq(){},
bF2:function bF2(d,e,f){this.a=d
this.b=e
this.c=f},
bF3:function bF3(d){this.a=d},
aB8:function aB8(d,e){this.a=d
this.b=e},
zC:function zC(d,e){this.a=d
this.b=e},
dNn(d){return new C.U3(d.a,d.b,d.c,d.d,d.e,d.f)},
a63:function a63(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
doV(d,e){var x=A.de1(e),w=$.da9()
x=new C.auv(x,d)
$.e9().j(0,x,w)
return x},
auv:function auv(d,e){this.a=d
this.b=e},
dNp(d,e,f,g,h){var x,w,v=e.b
v=$.dif().a3I(new C.Mj(e.geU().a.a,null,v),new C.Gc(v,f,"putData"),g,C.dNn(h),d)
x=$.dac()
w=new C.bhf(v,e)
$.e9().j(0,w,x)
w.aZ0(d,e,f,v)
return w},
bho:function bho(){},
bhr:function bhr(d,e){this.a=d
this.b=e},
bhp:function bhp(){},
bhq:function bhq(){},
bhs:function bhs(d){this.a=d},
bhf:function bhf(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
dNr(d,e,f){var x=$.a_U(),w=new C.MM(d,f,e,f)
$.e9().j(0,w,x)
return w},
MM:function MM(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
dv2(d,e,f){var x,w,v,u=null
if(d==null)throw A.r(A.mj("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aO(d)
if(x.gF(d)>1){w=x.h(d,0)
w.toString
A.b7(w)
v=A.D(x.h(d,1))
throw A.r(A.mj(w,x.h(d,2),v,u))}else if(x.gc7(d)&&x.h(d,0)==null)throw A.r(A.mj("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.el(d)},
kQ(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.ab(d)===J.ab(e)&&A.TU(d,0,y.z).f5(0,new C.d1y(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gF(d)!==e.gF(e))return!1
for(x=d.gdA(),x=x.ga7(x);x.E();){w=x.gY()
u=e.gdA()
u=u.ga7(u)
t=w.a
for(;;){if(!u.E()){v=!1
break}s=u.gY()
if(C.kQ(t,s.a))if(C.kQ(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
Dn(d){var x,w,v
if(y.j.b(d))return A.bn(J.eo(d,C.e3t(),y.X))
if(y.f.b(d)){for(x=d.gdA(),x=x.ga7(x),w=0;x.E();){v=x.gY()
w+=(C.Dn(v.a)*31^C.Dn(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gJ(9221120237041091e3)
if(x&&d===0)return B.j.gJ(0)
return J.aE(d)},
d1y:function d1y(d){this.a=d},
yI:function yI(d,e){this.a=d
this.b=e},
Mj:function Mj(d,e,f){this.a=d
this.b=e
this.c=f},
Gc:function Gc(d,e,f){this.a=d
this.b=e
this.c=f},
TZ:function TZ(d){this.a=d},
a5_:function a5_(d,e){this.a=d
this.b=e},
U3:function U3(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a55:function a55(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a50:function a50(d,e,f){this.a=d
this.b=e
this.c=f},
cmd:function cmd(){},
b6H:function b6H(d){this.b=d},
bCd(d,e,f,g,h,i){return new C.aae(i,h,g,f,d,e,null)},
cIL:function cIL(d,e){this.a=d
this.b=e},
bCf:function bCf(d,e){this.a=d
this.b=e},
aae:function aae(d,e,f,g,h,i,j){var _=this
_.c=d
_.e=e
_.w=f
_.x=g
_.y=h
_.z=i
_.a=j},
aj2:function aj2(d,e,f,g,h){var _=this
_.r=_.f=_.e=_.d=$
_.w=null
_.x=d
_.y=$
_.z=null
_.Q=!1
_.at=_.as=null
_.ax=e
_.ch=_.ay=!1
_.CW=f
_.eV$=g
_.bZ$=h
_.c=_.a=null},
cII:function cII(d){this.a=d},
cIH:function cIH(d){this.a=d},
cIJ:function cIJ(d,e){this.a=d
this.b=e},
cIK:function cIK(d,e){this.a=d
this.b=e},
cIF:function cIF(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cIG:function cIG(d){this.a=d},
cID:function cID(d){this.a=d},
cIE:function cIE(d,e){this.a=d
this.b=e},
aMB:function aMB(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i
_.y=j
_.z=k
_.Q=l
_.as=m
_.at=n
_.ax=o
_.ay=p
_.ch=q
_.CW=r
_.cx=s
_.a=t},
ZC:function ZC(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v,w,x,a0){var _=this
_.C=d
_.aD=_.ak=_.ah=$
_.aw=e
_.aP=_.aY=$
_.b9=!1
_.bP=f
_.bn=0
_.bJ=null
_.cl=g
_.dk=h
_.dJ=i
_.di=j
_.Z=k
_.X=l
_.b6=m
_.bk=n
_.fq=o
_.dh=p
_.bM=q
_.eC=r
_.fs=s
_.h7=t
_.e9=u
_.fK=!1
_.h_=v
_.JV$=w
_.dy=x
_.b=_.fy=null
_.c=0
_.y=_.d=null
_.z=!0
_.Q=null
_.as=!1
_.at=null
_.ay=$
_.ch=a0
_.CW=!1
_.cx=$
_.cy=!0
_.db=!1
_.dx=$},
cvQ:function cvQ(){},
cvP:function cvP(){},
cvR:function cvR(d){this.a=d},
cvS:function cvS(d,e){this.a=d
this.b=e},
xs:function xs(d){this.a=d},
ZR:function ZR(d,e){this.a=d
this.b=e},
aON:function aON(d,e){this.d=d
this.a=e},
aLd:function aLd(d,e,f,g){var _=this
_.C=$
_.ah=d
_.JV$=e
_.dy=f
_.b=_.fy=null
_.c=0
_.y=_.d=null
_.z=!0
_.Q=null
_.as=!1
_.at=null
_.ay=$
_.ch=g
_.CW=!1
_.cx=$
_.cy=!0
_.db=!1
_.dx=$},
cIA:function cIA(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v,w,x,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5){var _=this
_.p4=d
_.RG=_.R8=$
_.a=e
_.b=f
_.c=g
_.d=h
_.e=i
_.f=j
_.r=k
_.w=l
_.x=m
_.y=n
_.z=o
_.Q=p
_.as=q
_.at=r
_.ax=s
_.ay=t
_.ch=u
_.CW=v
_.cx=w
_.cy=x
_.db=a0
_.dx=a1
_.dy=a2
_.fr=a3
_.fx=a4
_.fy=a5
_.go=a6
_.id=a7
_.k1=a8
_.k2=a9
_.k3=b0
_.k4=b1
_.ok=b2
_.p1=b3
_.p2=b4
_.p3=b5},
cIB:function cIB(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v,w,x,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5){var _=this
_.p4=d
_.R8=$
_.a=e
_.b=f
_.c=g
_.d=h
_.e=i
_.f=j
_.r=k
_.w=l
_.x=m
_.y=n
_.z=o
_.Q=p
_.as=q
_.at=r
_.ax=s
_.ay=t
_.ch=u
_.CW=v
_.cx=w
_.cy=x
_.db=a0
_.dx=a1
_.dy=a2
_.fr=a3
_.fx=a4
_.fy=a5
_.go=a6
_.id=a7
_.k1=a8
_.k2=a9
_.k3=b0
_.k4=b1
_.ok=b2
_.p1=b3
_.p2=b4
_.p3=b5},
cIC:function cIC(d){this.a=d},
alB:function alB(){},
alD:function alD(){},
alL:function alL(){},
bCg:function bCg(){},
bCh:function bCh(){},
aVI:function aVI(){},
btN:function btN(){},
btM:function btM(d){this.a=d},
btL:function btL(){},
b0L:function b0L(){},
c1n:function c1n(){},
btO:function btO(){},
aLx:function aLx(){},
drq(d){var x
d.L(y.S)
x=A.H(d)
return x.eC},
I4:function I4(d,e){this.a=d
this.b=e},
bCe:function bCe(){},
btK:function btK(){},
axa:function axa(){},
ctq:function ctq(){},
dQ7(){return new C.Hf(null)},
Hf:function Hf(d){this.a=d},
ahr:function ahr(d,e,f,g,h){var _=this
_.w=d
_.x=e
_.y=f
_.z=g
_.Q=!1
_.as=null
_.at=!0
_.ax=-12
_.ay=1
_.ch=null
_.CW=!0
_.cx=0.08
_.cy=0.88
_.db=22
_.dx="classic"
_.dy="a4"
_.fr="noto_sans"
_.fx=h
_.fy=!0
_.k1=_.id=_.go=!1
_.d=$
_.c=_.a=null},
cpW:function cpW(d){this.a=d},
cpX:function cpX(d){this.a=d},
cpV:function cpV(d,e){this.a=d
this.b=e},
cq1:function cq1(d){this.a=d},
cpZ:function cpZ(d){this.a=d},
cq_:function cq_(d){this.a=d},
cq0:function cq0(d,e){this.a=d
this.b=e},
cpY:function cpY(d){this.a=d},
cq2:function cq2(d){this.a=d},
cq3:function cq3(d,e){this.a=d
this.b=e},
cq4:function cq4(d){this.a=d},
cqa:function cqa(d,e){this.a=d
this.b=e},
cq6:function cq6(d){this.a=d},
cq7:function cq7(d){this.a=d},
cq8:function cq8(d){this.a=d},
cq9:function cq9(d,e){this.a=d
this.b=e},
cq5:function cq5(d){this.a=d},
cqb:function cqb(d,e){this.a=d
this.b=e},
cqc:function cqc(d){this.a=d},
cqd:function cqd(d,e){this.a=d
this.b=e},
cqe:function cqe(d){this.a=d},
cqh:function cqh(d){this.a=d},
cqi:function cqi(d){this.a=d},
cqg:function cqg(d){this.a=d},
cqL:function cqL(d){this.a=d},
cqM:function cqM(d){this.a=d},
cqD:function cqD(d){this.a=d},
cqN:function cqN(d){this.a=d},
cqC:function cqC(d,e){this.a=d
this.b=e},
cqk:function cqk(d,e){this.a=d
this.b=e},
cqY:function cqY(d,e){this.a=d
this.b=e},
cqB:function cqB(d,e){this.a=d
this.b=e},
cr0:function cr0(d){this.a=d},
cqA:function cqA(d,e){this.a=d
this.b=e},
cqj:function cqj(d,e){this.a=d
this.b=e},
cr1:function cr1(d){this.a=d},
cqz:function cqz(d,e){this.a=d
this.b=e},
cr2:function cr2(d,e){this.a=d
this.b=e},
cqv:function cqv(d){this.a=d},
cqw:function cqw(d,e){this.a=d
this.b=e},
cqx:function cqx(d){this.a=d},
cr3:function cr3(d){this.a=d},
cqu:function cqu(d){this.a=d},
cr4:function cr4(d){this.a=d},
cqt:function cqt(d,e){this.a=d
this.b=e},
cr5:function cr5(d,e){this.a=d
this.b=e},
cqs:function cqs(d,e){this.a=d
this.b=e},
cr6:function cr6(d){this.a=d},
cqr:function cqr(d,e){this.a=d
this.b=e},
cqO:function cqO(d){this.a=d},
cqq:function cqq(d,e){this.a=d
this.b=e},
cqP:function cqP(d,e,f){this.a=d
this.b=e
this.c=f},
cqK:function cqK(d){this.a=d},
cqo:function cqo(d,e){this.a=d
this.b=e},
cqp:function cqp(d){this.a=d},
cqQ:function cqQ(d){this.a=d},
cqJ:function cqJ(d){this.a=d},
cqR:function cqR(d){this.a=d},
cqI:function cqI(d,e){this.a=d
this.b=e},
cqS:function cqS(d){this.a=d},
cqH:function cqH(d,e){this.a=d
this.b=e},
cqT:function cqT(d){this.a=d},
cqG:function cqG(d,e){this.a=d
this.b=e},
cqU:function cqU(d){this.a=d},
cqF:function cqF(d,e){this.a=d
this.b=e},
cqV:function cqV(d){this.a=d},
cqE:function cqE(d,e){this.a=d
this.b=e},
cqW:function cqW(d){this.a=d},
cqy:function cqy(d,e){this.a=d
this.b=e},
cqX:function cqX(d){this.a=d},
cqn:function cqn(d,e){this.a=d
this.b=e},
cqZ:function cqZ(d){this.a=d},
cqm:function cqm(d){this.a=d},
cr_:function cr_(d){this.a=d},
cql:function cql(d){this.a=d},
cqf:function cqf(d){this.a=d},
dwq(d,e){if(!y.L.b(d)||!(d instanceof A.pX))A.nV(d,e)
A.nV(new A.nY("firebase_storage",d.b,d.a,null),e)},
e0J(d,e,f){var x=A.ou(d,e),w=new A.aN($.aT,f.i("aN<0>"))
w.lB(x)
return w},
hM(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.Js(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.N([B.pJ,new A.bK("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.mF,new A.bK("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.mG,new A.bK("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.mH,new A.bK("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.mI,new A.bK("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.mJ,new A.bK("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.mK,new A.bK("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.nU,new A.bK("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.pQ,new A.bK("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.w0,new A.bK("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.pK,new A.bK("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.pL,new A.bK("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.pM,new A.bK("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.pN,new A.bK("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.pO,new A.bK("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.pP,new A.bK("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.rP,new A.bK("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.w1,new A.bK("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hN(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.Js(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.N([B.pJ,new A.bK("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.mF,new A.bK("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.mG,new A.bK("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.mH,new A.bK("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.mI,new A.bK("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.mJ,new A.bK("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.mK,new A.bK("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.nU,new A.bK("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.pQ,new A.bK("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.w0,new A.bK("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.pK,new A.bK("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.pL,new A.bK("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.pM,new A.bK("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.pN,new A.bK("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.pO,new A.bK("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.pP,new A.bK("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.rP,new A.bK("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.w1,new A.bK("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
hS(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.Js(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.N([B.pJ,new A.bK("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.mF,new A.bK("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.mG,new A.bK("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.mH,new A.bK("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.mI,new A.bK("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.mJ,new A.bK("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.mK,new A.bK("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.w0,new A.bK("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.pK,new A.bK("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.pL,new A.bK("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.pM,new A.bK("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.pN,new A.bK("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.pO,new A.bK("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.pP,new A.bK("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[5],C)
D=c[32]
E=c[27]
C.Tb.prototype={
q(d,e){if(e==null)return!1
return e instanceof C.Tb&&e.d.a.a===this.d.a.a&&e.e===this.e},
gJ(d){return A.aG(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
l(d){return D.cRo.l(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.a8l.prototype={
gcq(){return B.h.gam(this.a.a.a.split("/"))},
bzN(d){var x,w
if(d.e!=null)return d
x=B.h.gam(this.a.a.a.split("/"))
w=$.dDI().bNN(x,null)
if(w==null)return d
return new A.WE(d.a,d.b,d.c,d.d,w,d.f)},
q(d,e){if(e==null)return!1
return e instanceof C.a8l&&e.a.a.a===this.a.a.a&&e.b.q(0,this.b)},
gJ(d){return A.aG(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
l(d){return D.cRM.l(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aAq.prototype={
nf(d,e){return this.bCH(d,e)},
cd(d){return this.nf(d,null)},
bCH(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$nf=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gFn().nf(d,e),$async$nf)
case 3:v=C.bF_(u.b,t.gMh())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$nf,w)},
d_(d,e,f){return this.a.gFn().d_(new C.bF2(this,d,f),e,f)},
bj(d,e){return this.d_(d,null,e)},
hU(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$hU=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gFn().hU(d),$async$hU)
case 3:v=C.bF_(u.b,t.gMh())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$hU,w)},
kr(d,e){return this.a.gFn().bj(new C.bF3(this),y.h).kr(d,e)},
fk(d){return this.kr(d,null)},
$iau:1}
C.aB8.prototype={}
C.zC.prototype={
q(d,e){var x,w
if(e==null)return!1
if(e instanceof C.zC){x=e.b
w=this.b
x=C.a8m(x,e.a.gU()).q(0,C.a8m(w,this.a.gU()))&&x.q(0,w)}else x=!1
return x},
gJ(d){var x=this.b
return A.aG(x,C.a8m(x,this.a.gU()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
l(d){var x=this.a
return D.cRU.l(0)+"(ref: "+C.a8m(this.b,x.gU()).l(0)+", state: "+x.gbh().l(0)+")"}}
C.a63.prototype={
aFy(d,e){var x,w=d.a.a+"|"+e,v=$.dNm,u=v.h(0,w)
if(u==null){u=$.aSf()
x=new C.a63(12e4,6e5,6e5,d,e)
$.e9().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
aiN(d){return C.doV(this,d)}}
C.auv.prototype={
gbQu(){var x=this.b
return new C.Mj(x.geU().a.a,null,x.b)},
gbQv(){var x=this.a.a
return new C.Gc(this.b.b,x,B.h.gam(x.split("/")))},
t3(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$t3=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dif().a3H(s.gbQu(),s.gbQv()),$async$t3)
case 7:r=e
v=r
x=1
break
u=2
x=6
break
case 4:u=3
n=t.pop()
q=A.aa(n)
p=A.bb(n)
C.dwq(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$t3,w)},
aip(d,e){var x=$.doR
$.doR=x+1
return C.dNp(x,this.b,this.a.a,d,e)}}
C.bho.prototype={
aZ0(d,e,f,g){var x=this,w=new C.bhr(x,f).$0()
x.e=A.dt2(w,new C.bhp(),new C.bhq(),A.B(w).i("b_.T"))
x.x=C.dNr(x.w,B.Ej,A.N(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gMh(){var x=this.x
x===$&&A.b()
return x},
gFn(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gFn=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.dR(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.e0J(t,A.p9(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gam(0).cd(new C.bhs(u))
t=u.d
v=(t==null?u.d=new A.bA(new A.aN($.aT,y.x),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gFn,w)}}
C.bhf.prototype={}
C.MM.prototype={
gU(){return C.doV(this.c,this.d.h(0,"path"))}}
C.yI.prototype={
V(){return"InternalStorageTaskState."+this.b}}
C.Mj.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.Mj)||A.a6(e)!==A.a6(x))return!1
if(x===e)return!0
return C.kQ(x.a,e.a)&&C.kQ(x.b,e.b)&&C.kQ(x.c,e.c)},
gJ(d){var x=this,w=[A.a6(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Dn(w)}}
C.Gc.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.Gc)||A.a6(e)!==A.a6(x))return!1
if(x===e)return!0
return C.kQ(x.a,e.a)&&C.kQ(x.b,e.b)&&C.kQ(x.c,e.c)},
gJ(d){var x=this,w=[A.a6(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Dn(w)},
gcq(){return this.c}}
C.TZ.prototype={
q(d,e){if(e==null)return!1
if(!(e instanceof C.TZ)||A.a6(e)!==A.a6(this))return!1
if(this===e)return!0
return C.kQ(this.a,e.a)},
gJ(d){var x=[A.a6(this)]
B.h.B(x,[this.a])
return C.Dn(x)}}
C.a5_.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a5_)||A.a6(e)!==A.a6(x))return!1
if(x===e)return!0
return C.kQ(x.a,e.a)&&C.kQ(x.b,e.b)},
gJ(d){var x=[A.a6(this)]
B.h.B(x,[this.a,this.b])
return C.Dn(x)}}
C.U3.prototype={
Oo(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.U3)||A.a6(e)!==A.a6(x))return!1
if(x===e)return!0
return C.kQ(x.a,e.a)&&C.kQ(x.b,e.b)&&C.kQ(x.c,e.c)&&C.kQ(x.d,e.d)&&C.kQ(x.e,e.e)&&C.kQ(x.f,e.f)},
gJ(d){var x=[A.a6(this)]
B.h.B(x,this.Oo())
return C.Dn(x)}}
C.a55.prototype={
Oo(){var x=this
return[x.a,x.b,x.c,x.d]},
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a55)||A.a6(e)!==A.a6(x))return!1
if(x===e)return!0
return C.kQ(x.a,e.a)&&C.kQ(x.b,e.b)&&C.kQ(x.c,e.c)&&C.kQ(x.d,e.d)},
gJ(d){var x=[A.a6(this)]
B.h.B(x,this.Oo())
return C.Dn(x)}}
C.a50.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a50)||A.a6(e)!==A.a6(x))return!1
if(x===e)return!0
return C.kQ(x.a,e.a)&&C.kQ(x.b,e.b)&&C.kQ(x.c,e.c)},
gJ(d){var x=this,w=[A.a6(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Dn(w)}}
C.cmd.prototype={
cc(d,e){var x=this
if(A.fy(e)){d.cb(4)
d.yC(e)}else if(e instanceof C.yI){d.cb(129)
x.cc(d,e.a)}else if(e instanceof C.Mj){d.cb(130)
x.cc(d,[e.a,e.b,e.c])}else if(e instanceof C.Gc){d.cb(131)
x.cc(d,[e.a,e.b,e.c])}else if(e instanceof C.TZ){d.cb(132)
x.cc(d,[e.a])}else if(e instanceof C.a5_){d.cb(133)
x.cc(d,[e.a,e.b])}else if(e instanceof C.U3){d.cb(134)
x.cc(d,e.Oo())}else if(e instanceof C.a55){d.cb(135)
x.cc(d,e.Oo())}else if(e instanceof C.a50){d.cb(136)
x.cc(d,[e.a,e.b,e.c])}else x.Cv(d,e)},
lV(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.cf(p.cZ(e))
return x==null?null:D.bKK[x]
case 130:w=p.cZ(e)
w.toString
y.W.a(w)
v=J.aO(w)
u=v.h(w,0)
u.toString
A.b7(u)
t=A.D(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.Mj(u,t,A.b7(w))
case 131:w=p.cZ(e)
w.toString
y.W.a(w)
v=J.aO(w)
u=v.h(w,0)
u.toString
A.b7(u)
t=v.h(w,1)
t.toString
A.b7(t)
w=v.h(w,2)
w.toString
return new C.Gc(u,t,A.b7(w))
case 132:w=p.cZ(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.TZ(w==null?null:w.fO(0,y.T,y.X))
case 133:w=p.cZ(e)
w.toString
y.W.a(w)
v=J.aO(w)
u=v.h(w,0)
u.toString
return new C.a5_(A.co(u),A.D(v.h(w,1)))
case 134:w=p.cZ(e)
w.toString
y.W.a(w)
v=J.aO(w)
u=A.D(v.h(w,0))
t=A.D(v.h(w,1))
s=A.D(v.h(w,2))
r=A.D(v.h(w,3))
q=A.D(v.h(w,4))
w=y.n.a(v.h(w,5))
if(w==null)w=null
else{v=y.T
v=w.fO(0,v,v)
w=v}return new C.U3(u,t,s,r,q,w)
case 135:w=p.cZ(e)
w.toString
y.W.a(w)
v=J.aO(w)
u=v.h(w,0)
u.toString
A.co(u)
t=y.d0.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a55(u,t,s,A.co(w))
case 136:w=p.cZ(e)
w.toString
v=y.W
v.a(w)
u=J.aO(w)
t=u.h(w,0)
t.toString
s=y.cX
t=J.is(v.a(t),s)
r=A.D(u.h(w,1))
w=u.h(w,2)
w.toString
return new C.a50(t,r,J.is(v.a(w),s))
default:return p.GN(d,e)}}}
C.b6H.prototype={
a3H(d,e){return this.bRy(d,e)},
bRy(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a3H=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.i3(t,D.Rw,null,y.J).eZ([d,e]),$async$a3H)
case 3:s=r.dv2(q.a(g),t,!1)
s.toString
v=A.b7(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a3H,w)},
a3I(d,e,f,g,h){return this.bRz(d,e,f,g,h)},
bRz(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a3I=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.i3(t,D.Rw,null,y.J).eZ([d,e,f,g,h]),$async$a3I)
case 3:s=r.dv2(q.a(j),t,!1)
s.toString
v=A.b7(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a3I,w)}}
C.cIL.prototype={
V(){return"_SliderType."+this.b}}
C.bCf.prototype={
V(){return"SliderInteraction."+this.b}}
C.aae.prototype={
a6(){var x=new A.avh("Slider ValueIndicator")
x.UW()
return new C.aj2(new A.c7(null,y.B),x,new A.Ud(),null,null)}}
C.aj2.prototype={
gdP(){this.a.toString
var x=this.at
x.toString
return x},
aq(){var x,w=this,v=null
w.aE()
w.d=A.cQ(v,B.eZ,v,1,v,w)
w.e=A.cQ(v,B.eZ,v,1,v,w)
w.f=A.cQ(v,B.ps,v,1,v,w)
w.r=A.cQ(v,B.bi,v,1,v,w)
x=w.f
w.a.toString
x.sA(1)
w.r.sA(w.aqz(w.a.c))
w.y=A.N([D.cS9,new A.h1(w.gaZW(),new A.dD(A.a([],y.k),y.m),y.d)],y.u,y.E)
w.a.toString
if(w.at==null)w.at=A.kY(!0,v,!0,!0,v,v,!1)},
t(){var x=this,w=x.w
if(w!=null)w.aL()
w=x.d
w===$&&A.b()
w.t()
w=x.e
w===$&&A.b()
w.t()
w=x.f
w===$&&A.b()
w.t()
w=x.r
w===$&&A.b()
w.t()
w=x.at
if(w!=null)w.t()
x.aY_()},
bcI(d){var x,w=this,v=w.bj6(d)
if(w.as!==v){w.as=v
x=w.a
if(v!==x.c)x.e.$1(v)}},
acp(d){this.u(new C.cII(this))
this.a.toString},
acn(d){var x=this
x.u(new C.cIH(x))
x.as=null
x.a.toString},
aZX(d){var x,w=this.x,v=$.aP.bb$.x.h(0,w).L(y.I).w
switch(d.a.a){case 2:x=!0
break
case 3:x=!1
break
case 1:x=v===B.dR
break
case 0:x=v===B.bY
break
default:x=null}w=$.aP.bb$.x.h(0,w).gaV()
w.toString
y.Q.a(w)
return x?w.aHS():w.aFu()},
bdz(d){if(d!==this.ay)this.u(new C.cIJ(this,d))},
be3(d){if(d!==this.ch)this.u(new C.cIK(this,d))},
bj6(d){var x=this.a,w=x.x
x=x.w
return d*(w-x)+x},
aqz(d){var x=this.a,w=x.x,v=x.w,u=w>v?(d-v)/(w-v):0,t=x.y
x=B.l.aN(u*t)
return x/t},
P(d){this.a.toString
switch(0){case 0:return this.b1v(d)}},
b1v(b9){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4=this,b5=null,b6={},b7=A.H(b9),b8=b6.a=C.drq(b9)
b4.a.toString
switch(!0){case!0:x=new C.cIB(b9,4,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5)
break
case!1:x=new C.cIA(b9,4,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5,b5)
break
default:x=b5}w=A.be(y.C)
if(b4.ch)w.H(0,B.aZ)
if(b4.ay)w.H(0,B.b_)
if(b4.Q)w.H(0,B.oH)
v=b8.dx
if(v==null)v=x.gG3()
if(v instanceof C.axa){u=b8.ay
if(u==null){t=b7.ax
s=t.k3
t=t.k2
u=A.KA(A.bp(153,s.O()>>>16&255,s.O()>>>8&255,s.O()&255),A.bp(B.l.aN(229.5),t.O()>>>16&255,t.O()>>>8&255,t.O()&255))}}else{b4.a.toString
u=b8.ay
if(u==null)u=x.gG2()}r=b8.id
if(r==null)r=x.gG4()
t=A.d0(b9,B.yn)
t=t==null?b5:t.ay
if(t===!0)r=r.c5(B.bJ)
t=b6.a
s=t.a
if(s==null)s=x.a
b4.a.toString
q=t.b
if(q==null)q=x.gxt()
b4.a.toString
p=b6.a.c
if(p==null)p=x.gyd()
b4.a.toString
o=b6.a.d
if(o==null)o=x.gC5()
n=b6.a.e
if(n==null)n=x.gEw()
m=b6.a.r
if(m==null)m=x.gEy()
l=b6.a.f
if(l==null)l=x.gEz()
b4.a.toString
k=b6.a.w
if(k==null)k=x.gDT()
b4.a.toString
j=b6.a.x
if(j==null)j=x.gF9()
i=b6.a.y
if(i==null)i=x.gEv()
h=b6.a.z
if(h==null)h=x.gEx()
b4.a.toString
g=b6.a.Q
if(g==null)g=x.gmy()
f=b6.a.at
if(f==null)f=x.gEA()
e=new C.cIF(b6,b4,w,x).$0()
d=b6.a.db
if(d==null)d=x.gFW()
a0=b6.a.cx
if(a0==null)a0=x.gFS()
a1=b6.a.cy
if(a1==null)a1=x.gFR()
a2=b6.a.CW
if(a2==null)a2=x.gFr()
b4.a.toString
a3=b6.a
a4=a3.go
if(a4==null)a4=D.Nw
a5=a3.p1
if(a5==null)a5=x.p1
a6=b6.a.p2
x=a6==null?x.p2:a6
b6.a=t.aeU(k,q,i,n,h,m,l,f,j,p,e,a2,a3.ok,o,a4,g,a1,a5,a0,x,s,d,u,v,r)
b4.a.toString
d=A.dK(b5,w,y.at)
if(d==null)a7=b5
else a7=d
if(a7==null)a7=A.bIE(w)
b4.a.toString
a8=b5
switch(b7.w.a){case 0:case 1:case 2:case 3:case 4:break
case 5:a8=new C.cID(b4)
break}switch(A.aM(b9,B.uP,y.w).w.CW.a){case 1:x=D.bZi
break
case 0:x=D.bZA
break
default:x=b5}w=b6.a.id
a9=w==null?b5:w.r
if(a9==null)a9=14
b0=a9===0?14:a9
w=A.d0(b9,B.cC)
w=w==null?b5:w.gde()
b1=(w==null?B.c7:w).lK(0,1.3)
w=b1.bV(b0)
t=b4.aqz(b4.a.c)
s=b4.a
q=s.y
s=s.z
p=b6.a
o=new C.cIG(b9).$0()
n=b4.a
m=n.x
n=n.w
n=m>n?b4.gbcH():b5
b2=new A.KC(b4.CW,new C.aMB(t,b5,q,s,p,w/b0,o,n,b4.gaco(),b4.gacm(),b5,a8,b4,b4.ay,b4.ch,D.cg4,b4.x),b5)
b3=b6.a.ok
if(b3!=null)b2=new A.S(b3,b2,b5)
w=b4.y
w===$&&A.b()
return A.arQ(w,!1,new A.UV(b4.ax,new C.cIE(b6,b4),b2,B.ab3,b5),!0,b4.gdP(),!1,a7,b5,b4.gbdy(),b4.gbe2(),x)},
b2P(d){var x,w=this,v=A.dbF(new C.aON(w,null),w.CW,B.X,!0)
A:{if(D.agG===d){x=B.b0
break A}if(D.Nw===d){w.a.toString
x=v
break A}if(D.agD===d){w.a.toString
x=B.b0
break A}if(D.E4===d||D.agE===d||D.agF===d){x=v
break A}x=null}return x}}
C.aMB.prototype={
bN(d){var x,w=this,v=null,u=w.ay,t=d.L(y.I).w,s=A.H(d),r=A.aM(d,B.uQ,y.w).w.cx
t=new C.ZC(u,A.CA(v,v,v,v,v,B.N,v,v,B.ky,B.cQ),w.ax,w.d,w.e,s.w,w.at,w.f,w.r,w.w,w.x,w.y,w.z,w.Q,w.as,t,w.ch,w.CW,w.cx,!1,new A.cr(),A.bt(y.g))
t.bL()
t.IK()
x=new A.as8(A.I(y.bL,y.y))
s=A.ba_(v,v)
s.w=x
s.ch=t.gaco()
s.CW=t.gbvs()
s.cx=t.gacm()
s.cy=t.gb8Y()
s.b=r
t.aY=s
s=A.Xc(v,-1,v)
s.w=x
s.C=t.gbgL()
s.ah=t.gbgS()
s.b=r
t.aP=s
s=u.d
s===$&&A.b()
t.ah=A.cY(B.bT,s,v)
s=u.e
s===$&&A.b()
t.ak=A.cY(B.bT,s,v)
u=u.f
u===$&&A.b()
t.aD=A.cY(B.kC,u,v)
return t},
bX(d,e){var x,w,v=this
e.sbHS(v.f)
e.sA(v.d)
e.saPv(v.e)
e.svO(v.r)
e.saRG(v.w)
e.sqB(v.x)
e.saPn(v.y)
e.slu(v.z)
e.bM=v.Q
e.eC=v.as
e.sds(d.L(y.I).w)
e.saPC(v.at)
e.bP=v.ax
e.sbQy(A.H(d).w)
e.sdl(v.ch)
e.sbLR(v.CW)
x=A.aM(d,B.uQ,y.w).w.cx
w=e.aY
w===$&&A.b()
w.b=x
w=e.aP
w===$&&A.b()
w.b=x
e.sbB0(v.cx)}}
C.ZC.prototype={
gaaF(){var x=this.gazW()
return new A.X(x,new C.cvQ(),A.ac(x).i("X<1,am>")).ic(0,B.lb)},
gaaE(){var x=this.gazW()
return new A.X(x,new C.cvP(),A.ac(x).i("X<1,am>")).ic(0,B.lb)},
gazW(){var x,w,v,u=this,t=u.b6
t.CW.toString
if(t.ok!=null){x=u.dh
w=u.Z
t=t.cy.Uf(x!=null,w>0).b}else t=48
x=u.b6
w=u.dh
v=u.Z
x=x.cy.Uf(w!=null,v>0)
w=u.b6
return A.a([new A.al(48,t),x,w.cx.a5e(u.dh!=null,w)],y.e)},
ga_5(){var x=this.b6
return x.db.aON(!1,this,x)},
sA(d){var x,w,v=this,u=v.Z,t=u>0?v.No(d):d
if(t===v.cl)return
v.cl=t
u=v.Z
x=v.C.r
if(u>0){x===$&&A.b()
u=x.x
u===$&&A.b()
w=Math.abs(t-u)
x.e=w!==0?new A.bQ(B.l.aN(75e3*(1/w))):B.bi
x.z=B.f5
x.o1(t,B.kC,null)}else{x===$&&A.b()
x.sA(t)}v.cY()},
saPv(d){var x=this
if(d==x.dk)return
x.dk=d
x.bR()
x.cY()},
sbQy(d){if(this.dJ===d)return
this.dJ=d
this.cY()},
saPC(d){return},
sbHS(d){if(d===this.Z)return
this.Z=d
this.bR()},
svO(d){if(d===this.X)return
this.X=d
this.IK()},
saRG(d){if(d.q(0,this.b6))return
this.b6=d
this.IK()},
sqB(d){if(d===this.bk)return
this.bk=d
this.IK()},
saPn(d){if(d.q(0,this.fq))return
this.fq=d
this.bR()},
slu(d){var x,w,v=this
if(J.p(d,v.dh))return
x=v.dh
v.dh=d
w=d!=null
if(x!=null!==w){x=v.C.f
if(w){x===$&&A.b()
x.cI()}else{x===$&&A.b()
x.e_()}v.bR()
v.cY()}},
sds(d){if(d===this.fs)return
this.fs=d
this.IK()},
sdl(d){var x,w,v=this
if(d===v.h7)return
v.h7=d
x=v.C
w=x.d
if(d){w===$&&A.b()
w.cI()
if(v.gMd()){x=x.e
x===$&&A.b()
x.cI()}}else{w===$&&A.b()
w.e_()
if(v.gMd()){x=x.e
x===$&&A.b()
x.e_()}}v.cY()},
sbLR(d){if(d===this.e9)return
this.e9=d
this.aBA(d)},
sbLS(d){var x=this
if(d===x.fK)return
x.fK=d
x.aBA(x.e9)},
sbB0(d){if(d===this.h_)return
this.h_=d
this.cY()},
aBA(d){var x,w=this
if(d&&w.fK){x=w.C.d
x===$&&A.b()
x.cI()}else if(!w.b9&&!w.h7){x=w.C.d
x===$&&A.b()
x.e_()}},
gMd(){var x=this.b6.go
x.toString
A:{if(D.Nw===x){x=this.Z>0
break A}if(D.agD===x){x=this.Z
x=x<=0
break A}if(D.agE===x||D.agF===x){x=!0
break A}if(D.agG===x||D.E4===x){x=!1
break A}x=null}return x},
IK(){var x=this,w=null,v=x.aw
v.sag(A.fQ(w,w,w,w,w,w,w,w,w,x.b6.id,x.X))
v.sds(x.fs)
v.sde(new A.m2(x.bk))
v.vP()
x.aK()},
MA(){this.a6g()
this.aw.aK()
this.IK()},
bz(d){var x,w,v=this
v.aXK(d)
x=v.ah
x===$&&A.b()
w=v.ghR()
x.a.aF(w)
x=v.ak
x===$&&A.b()
x.a.aF(w)
x=v.aD
x===$&&A.b()
x.a.aF(w)
x=v.C.r
x===$&&A.b()
x.dq()
x.eQ$.H(0,w)},
bl(){var x,w=this,v=w.ah
v===$&&A.b()
x=w.ghR()
v.a.a8(x)
v=w.ak
v===$&&A.b()
v.a.a8(x)
v=w.aD
v===$&&A.b()
v.a.a8(x)
v=w.C.r
v===$&&A.b()
v.a8(x)
w.aXL()},
t(){var x=this,w=x.aY
w===$&&A.b()
w.p2.al(0)
w.te()
w=x.aP
w===$&&A.b()
w.xk()
w.te()
x.aw.t()
w=x.aD
w===$&&A.b()
w.t()
w=x.ak
w===$&&A.b()
w.t()
w=x.ah
w===$&&A.b()
w.t()
x.jK()},
bc0(d){var x
switch(this.fs.a){case 0:x=1-d
break
case 1:x=d
break
default:x=null}return x},
No(d){var x=A.ao(d,0,1),w=this.Z
return w>0?B.l.aN(x*w)/w:x},
aA2(d){var x,w,v,u=this,t=u.C
if(t.c==null)return
if(!u.b9&&u.dh!=null){switch(u.h_.a){case 0:case 1:u.b9=!0
x=u.i7(d)
w=u.ga_5()
v=u.ga_5()
u.bn=u.bc0((x.a-w.a)/(v.c-v.a))
break
case 3:x=u.bJ
x.toString
if(x.k(0,u.i7(d))){u.b9=!0
u.bn=u.cl}break
case 2:u.b9=!0
u.bn=u.cl
break}if(u.b9){u.bM.$1(u.No(u.cl))
x=u.dh
x.toString
x.$1(u.No(u.bn))
x=t.d
x===$&&A.b()
x.cI()
if(u.gMd()){x=t.e
x===$&&A.b()
x.cI()
x=t.w
if(x!=null)x.aL()
t.w=A.ek(new A.bQ(5e5),new C.cvR(u))}}}},
a8z(){var x,w,v=this,u=v.C
if(u.c==null)return
x=v.b9
if(x){v.eC.$1(v.No(v.bn))
x=v.b9=!1
v.bn=0
w=u.d
w===$&&A.b()
w.e_()
if(v.gMd()?u.w==null:x){u=u.e
u===$&&A.b()
u.e_()}}},
acp(d){this.aA2(d.a)},
bvt(d){var x,w,v,u=this
if(u.C.c==null)return
switch(u.h_.a){case 0:case 2:case 3:if(u.b9&&u.dh!=null){x=d.e
x.toString
w=u.ga_5()
v=x/(w.c-w.a)
w=u.bn
switch(u.fs.a){case 0:x=-v
break
case 1:x=v
break
default:x=null}x=w+x
u.bn=x
w=u.dh
w.toString
w.$1(u.No(x))}break
case 1:break}},
acn(d){this.a8z()},
bgM(d){this.aA2(d.a)},
bgT(d){this.a8z()},
lO(d){return!0},
qm(d,e){var x,w=this
if(w.C.c==null)return
if(y.Z.b(d)&&w.dh!=null){x=w.aY
x===$&&A.b()
x.rg(d)
x=w.aP
x===$&&A.b()
x.rg(d)}if(w.dh!=null&&w.bJ!=null){x=w.bJ
x.toString
w.sbLS(x.k(0,d.geE()))}},
cF(d){return 144+this.gaaF()},
cD(d){return 144+this.gaaF()},
cE(d){var x=this.b6.a
x.toString
return Math.max(x,this.gaaE())},
cC(d){var x=this.b6.a
x.toString
return Math.max(x,this.gaaE())},
gnY(){return!0},
e6(d){var x,w=d.b
w=w<1/0?w:144+this.gaaF()
x=d.d
if(!(x<1/0)){x=this.b6.a
x.toString
x=Math.max(x,this.gaaE())}return new A.al(w,x)},
bp(a9,b0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=this,a6=null,a7=a5.C,a8=a7.r
a8===$&&A.b()
a8=a8.x
a8===$&&A.b()
x=a5.fs
A:{w=B.dR===x
if(w&&a5.dk==null){a8=new A.bf(1-a8,a6)
break A}if(w){v=a5.dk
v.toString
v=new A.bf(1-a8,1-v)
a8=v
break A}if(B.bY===x){a8=new A.bf(a8,a5.dk)
break A}a8=a6}u=a8.a
t=a6
s=a8.b
t=s
r=u
a8=a5.b6
v=a5.Z
q=a8.db.aOO(v>0,b0,a5,a8)
p=a5.api(q,r)
if(a5.dh!=null){a5.b6.CW.toString
a5.bJ=A.v0(p,24)}if(t!=null){a8=q.a
o=new A.V(a8+t*(q.c-a8),q.gcz().b)}else o=a6
a8=a5.b6.p1
if(a8==null)n=a6
else{a8=a8.az(A.be(y.C))
n=a8==null?a6:a8.a}a8=a5.b6.p1
if(a8==null)m=a6
else{a8=a8.az(A.be(y.C))
m=a8==null?a6:a8.b}a8=a5.b6
l=a8.p2
a8=a8.p1
if(a8==null)k=a6
else{a8=a8.az(A.ex([B.b7],y.C))
k=a8==null?a6:a8.a}if(a5.b9&&n!=null&&k!=null&&l!=null){j=n>0?k:n
if(l>0)l-=(n-k)/2
n=j}a8=a5.b6
v=a8.db
v.toString
a8=a8.bF_(l)
i=a5.aD
i===$&&A.b()
h=a5.fs
g=a5.Z
v.bQ2(a9,b0,i,g>0,a5.dh!=null,a5,o,a8,h,p)
a8=a5.ah
a8===$&&A.b()
if(a8.gbU()!==B.bW){v=a5.b6
v.CW.toString
if(a5.fq.gaa(0))a5.gW()
f=a9.gdZ()
a8=new A.bF(0,24,y.t).aJ(a8.gA())
$.b0()
i=A.bS()
i.r=v.ax.gA()
f.ju(p,a8,i)}a8=a5.Z
if(a8>0){v=a5.b6
e=q.d-q.b
i=q.a
d=q.c-i-e
if(d/a8>=3*v.cx.a5e(a5.dh!=null,v).a){a0=q.gcz().b
for(a8=e/2,a1=0;v=a5.Z,a1<=v;++a1){h=a5.b6
g=a5.aD
a2=a5.fs
h.cx.bQ3(a9,new A.V(i+a1/v*d+a8,a0),g,a5.dh!=null,a5,h,a2,p)}a8=v}}v=!1
if(a5.dh!=null){if(a5.gMd()){v=a5.ak
v===$&&A.b()
v=v.gbU()!==B.bW}else v=!1
v=v||a5.b6.go===D.E4}if(v)a7.z=new C.cvS(a5,p)
else a7.z=null
a7=a5.b6
v=a7.cy
v.toString
i=a5.ah
h=a5.aD
if(n!=null&&m!=null)a7=a7.bEY(new A.cz(new A.al(n,m),y.s))
g=a5.fs
a2=a5.cl
a3=a5.bk
a4=a5.fq
if(a4.gaa(0))a4=a5.gW()
v.a39(a9,p,i,h,a8>0,a5.aw,a5,a4,a7,g,a3,a2)},
api(d,e){var x,w,v,u,t,s,r,q,p=this
p.b6.db.gbMY()
x=d.d-d.b
w=p.Z>0
v=d.a
u=d.c
t=u-v
s=w?v+e*(t-x)+x/2:v+e*t
t=p.b6
r=p.dh
q=x>t.cy.Uf(r!=null,w).a/2?x/2:0
return new A.V(A.ao(s,v+q,u-q),d.gcz().b)},
gbt_(){var x,w=this
switch(w.fs.a){case 0:x=1-w.cl
break
case 1:x=w.cl
break
default:x=null}return w.api(w.ga_5(),x)},
xv(d,e,f){d.sdm(A.VX(this.gbt_(),48,48))
d.ajr(e)},
hO(d){var x,w=this
w.le(d)
d.a=!0
d.sahd(w.dh!=null)
d.bx=new A.i2(w.X,B.eg)
d.r=!0
d.saID(!0)
d.sa2n(w.dh!=null)
d.sqq(w.h7)
x=w.bP
if(x!=null)d.sSI(x)
d.aP=w.fs
d.r=!0
if(w.dh!=null){d.sSK(w.gbM3())
d.sSH(w.gbGY())
d.sSJ(w.gbP0())}x=w.cl
d.C=new A.i2(""+B.l.aN(x*100)+"%",B.eg)
d.r=!0
d.ah=new A.i2(""+B.l.aN(A.ao(x+w.gZd(),0,1)*100)+"%",B.eg)
d.ak=new A.i2(""+B.l.aN(A.ao(x-w.gZd(),0,1)*100)+"%",B.eg)},
gZd(){var x=this.Z
return 1/x},
bP1(){if(this.dh!=null){var x=this.C
if(x.c==null)return
if(!this.h7)x.gdP().ie()}},
aHS(){var x,w=this
if(w.dh!=null){w.bM.$1(A.ao(w.cl,0,1))
x=A.ao(w.cl+w.gZd(),0,1)
w.dh.$1(x)
w.eC.$1(x)
if(w.C.c==null)return}},
aFu(){var x,w=this
if(w.dh!=null){w.bM.$1(A.ao(w.cl,0,1))
x=A.ao(w.cl-w.gZd(),0,1)
w.dh.$1(x)
w.eC.$1(x)
if(w.C.c==null)return}}}
C.xs.prototype={}
C.ZR.prototype={
V(){return"_SliderAdjustmentType."+this.b}}
C.aON.prototype={
bN(d){var x,w=new C.aLd(this.d,!1,new A.cr(),A.bt(y.g))
w.bL()
x=w.ah.e
x===$&&A.b()
w.C=A.cY(B.bT,x,null)
return w},
bX(d,e){e.ah=this.d}}
C.aLd.prototype={
gnY(){return!0},
bz(d){var x,w,v=this
v.aXO(d)
x=v.C
x===$&&A.b()
w=v.ghR()
x.a.aF(w)
x=v.ah.r
x===$&&A.b()
x.dq()
x.eQ$.H(0,w)},
bl(){var x,w=this,v=w.C
v===$&&A.b()
x=w.ghR()
v.a.a8(x)
v=w.ah.r
v===$&&A.b()
v.a8(x)
w.aXP()},
bp(d,e){var x=this.ah.z
if(x!=null)x.$2(d,e)},
e6(d){return new A.al(A.ao(0,d.a,d.b),A.ao(0,d.c,d.d))},
t(){var x=this.C
x===$&&A.b()
x.t()
this.jK()}}
C.cIA.prototype={
gh4(){var x,w=this,v=w.R8
if(v===$){x=A.H(w.p4)
w.R8!==$&&A.by()
v=w.R8=x.ax}return v},
gxt(){return this.gh4().b},
gyd(){return this.gh4().b.bH(0.24)},
gC5(){return this.gh4().b.bH(0.54)},
gEw(){var x=this.gh4().k3
return A.bp(82,x.O()>>>16&255,x.O()>>>8&255,x.O()&255)},
gEy(){var x=this.gh4().k3
return A.bp(31,x.O()>>>16&255,x.O()>>>8&255,x.O()&255)},
gEz(){var x=this.gh4().k3
return A.bp(31,x.O()>>>16&255,x.O()>>>8&255,x.O()&255)},
gDT(){return this.gh4().c.bH(0.54)},
gF9(){return this.gh4().b.bH(0.54)},
gEv(){return this.gh4().c.bH(0.12)},
gEx(){var x=this.gh4().k3
return A.bp(31,x.O()>>>16&255,x.O()>>>8&255,x.O()&255)},
gmy(){return this.gh4().b},
gEA(){var x=this.gh4(),w=x.k3
return A.KA(A.bp(97,w.O()>>>16&255,w.O()>>>8&255,w.O()&255),x.k2)},
gdC(){return this.gh4().b.bH(0.12)},
gG4(){var x=A.H(this.p4).ok.y
x.toString
return x.bc(this.gh4().c)},
gG2(){var x,w,v,u=this,t=u.RG
if(t===$){x=C.drq(u.p4)
u.RG!==$&&A.by()
u.RG=x
t=x}if(t.dx instanceof C.btO){w=u.gh4()
v=w.xr
return v==null?w.k3:v}return u.gh4().b},
gG3(){return D.arr},
gFR(){return D.Rj},
gFW(){return D.Rk},
gFr(){return D.Ri},
gFS(){return D.afK}}
C.cIB.prototype={
gh4(){var x,w=this,v=w.R8
if(v===$){x=A.H(w.p4)
w.R8!==$&&A.by()
v=w.R8=x.ax}return v},
gxt(){return this.gh4().b},
gyd(){var x=this.gh4(),w=x.RG
return w==null?x.k2:w},
gC5(){return this.gh4().b.bH(0.54)},
gEw(){var x=this.gh4().k3
return A.bp(97,x.O()>>>16&255,x.O()>>>8&255,x.O()&255)},
gEy(){var x=this.gh4().k3
return A.bp(31,x.O()>>>16&255,x.O()>>>8&255,x.O()&255)},
gEz(){var x=this.gh4().k3
return A.bp(31,x.O()>>>16&255,x.O()>>>8&255,x.O()&255)},
gDT(){return this.gh4().c.bH(0.38)},
gF9(){var x=this.gh4(),w=x.rx
x=w==null?x.k3:w
return A.bp(97,x.O()>>>16&255,x.O()>>>8&255,x.O()&255)},
gEv(){var x=this.gh4().k3
return A.bp(97,x.O()>>>16&255,x.O()>>>8&255,x.O()&255)},
gEx(){var x=this.gh4().k3
return A.bp(97,x.O()>>>16&255,x.O()>>>8&255,x.O()&255)},
gmy(){return this.gh4().b},
gEA(){var x=this.gh4(),w=x.k3
return A.KA(A.bp(97,w.O()>>>16&255,w.O()>>>8&255,w.O()&255),x.k2)},
gdC(){return A.u1(new C.cIC(this))},
gG4(){var x=A.H(this.p4).ok.at
x.toString
return x.bc(this.gh4().c)},
gG2(){return this.gh4().b},
gG3(){return D.aqH},
gFR(){return D.Rj},
gFW(){return D.Rk},
gFr(){return D.Ri},
gFS(){return D.afK}}
C.alB.prototype={
bz(d){this.h2(d)
$.lq.vB$.a.H(0,this.gA9())},
bl(){$.lq.vB$.a.T(0,this.gA9())
this.fV()}}
C.alD.prototype={
bz(d){this.h2(d)
$.lq.vB$.a.H(0,this.gA9())},
bl(){$.lq.vB$.a.T(0,this.gA9())
this.fV()}}
C.alL.prototype={
co(){this.cS()
this.cP()
this.fX()},
t(){var x=this,w=x.bZ$
if(w!=null)w.a8(x.gfN())
x.bZ$=null
x.aA()}}
C.bCg.prototype={}
C.bCh.prototype={}
C.aVI.prototype={
a5d(d,e,f,g,h){var x,w,v,u,t,s,r=h.cy.Uf(e,d).a
h.CW.toString
x=h.a
x.toString
if(J.p(h.b,B.ah)&&J.p(h.c,B.ah))w=0
else w=x
x=h.ok==null
v=x?Math.max(24,r/2):0
u=f.a+v
t=f.b+(g.gW().b-w)/2
v=g.gW()
x=x?Math.max(r,48):0
s=u+v.a-x
return new A.as(Math.min(u,s),t,Math.max(u,s),t+w)},
aON(d,e,f){return this.a5d(d,!1,B.X,e,f)},
aOO(d,e,f,g){return this.a5d(d,!1,e,f,g)}}
C.btN.prototype={
bQ2(a0,a1,a2,a3,a4,a5,a6,a7,a8,a9){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=a7.a
if(d==null||d<=0)return
$.b0()
x=A.bS()
w=new A.jf(a7.e,a7.b).aJ(a2.gA())
w.toString
x.r=w.gA()
v=A.bS()
w=new A.jf(a7.r,a7.c).aJ(a2.gA())
w.toString
v.r=w.gA()
switch(a8.a){case 1:w=new A.bf(x,v)
break
case 0:w=new A.bf(v,x)
break
default:w=null}u=w.a
t=null
s=w.b
t=s
r=this.a5d(a3,a4,a1,a5,a7)
w=r.d
q=r.b
p=w-q
o=p/2
n=new A.c4(o,o)
p=(p+2)/2
m=new A.c4(p,p)
l=a8===B.bY
k=a8===B.dR
p=a9.a
o=r.c
d/=2
if(p<o-d){j=a0.gdZ()
i=k?q-1:q
h=k?w+1:w
g=l?n:m
j.fR(A.awX(p-d,i,o,h,g),t)}o=r.a
if(p>o+d){j=a0.gdZ()
i=l?q-1:q
h=l?w+1:w
g=l?m:n
j.fR(A.awX(o,i,p+d,h,g),u)}if(a6!=null){d=a6.a
f=l?d>p:d<p}else f=!1
if(f){e=A.bS()
d=new A.jf(a7.f,a7.d).aJ(a2.gA())
d.toString
e.r=d.gA()
d=a6.a
if(l)a0.gdZ().fR(A.NN(p,q,d,w,B.aV,n,B.aV,n),e)
else a0.gdZ().fR(A.NN(d,q,p,w,n,B.aV,n,B.aV),e)}},
gbMY(){return!0}}
C.btM.prototype={
a5e(d,e){var x=this.a
if(x==null){x=e.a
x.toString
x/=4}x*=2
return new A.al(x,x)},
bQ3(d,e,f,g,h,i,j,k){var x,w,v,u,t,s,r,q,p=e.a-k.a
A:{x=B.bY===j
if(x&&p>0){w=new A.bf(i.z,i.x)
break A}v=B.dR===j
if(v&&p<0){w=new A.bf(i.z,i.x)
break A}if(!x)w=v
else w=!0
if(w){w=new A.bf(i.y,i.w)
break A}w=null}u=w.a
t=null
s=w.b
t=s
$.b0()
r=A.bS()
w=new A.jf(u,t).aJ(f.gA())
w.toString
r.r=w.gA()
q=this.a5e(g,i).a/2
if(q>0)d.gdZ().ju(e,q,r)}}
C.btL.prototype={
Uf(d,e){return new A.al(20,20)},
a39(d,e,f,g,h,i,j,k,l,m,n,o){var x,w,v,u=d.gdZ(),t=y.t,s=new A.jf(l.at,l.Q).aJ(g.gA())
s.toString
x=new A.bF(10,10,t).aJ(g.gA())
w=new A.bF(1,6,t).aJ(f.gA())
v=new A.ea($.b0().r,B.bN,null,null,A.a([],y.v))
t=2*x
v.bC(new A.Ah(A.VX(e,t,t),0,6.283185307179586))
u.afJ(v,B.a0,w,!0)
t=A.bS()
t.r=s.gA()
u.ju(e,x,t)}}
C.b0L.prototype={
a39(d,e,f,g,h,i,j,k,l,m,n,o){var x=d.gdZ(),w=f.gA(),v=l.ay
v.toString
D.arS.ai3(v,x,e,i,j,w,k,l.ch,n)}}
C.c1n.prototype={
a56(d,e,f,g,h,i){var x=this.aCh(e,g),w=x/2,v=A.e5(f.cp(null),d).a,u=Math.max(0,w-v+8),t=h.a,s=Math.max(0,w-(t-v-8))
if(x<t)return u-s
else{w=8*i
if(u-s>0)return u-w
else return-s+w}},
aCh(d,e){return(Math.max(20,d.b.c)+8)*e},
ai3(d,e,f,g,h,i,j,k,l){var x,w,v,u,t,s,r,q,p,o
if(i===0)return
x=this.aCh(g,i)
w=this.a56(f,g,h,i,j,l)
v=-x/2+w
u=new A.as(v,-34,v+x,-6)
v=$.b0()
t=A.bS()
t.r=d.gA()
s=e.a
J.bY(s.save())
s.translate(f.a,f.b-16)
e.C0(i,i)
r=u.giy()/2
q=A.rN(B.la,A.a1d(new A.c4(r,r)),1).hs(u)
p=new A.ea(v.r,B.bN,null,null,A.a([],y.v))
p.bC(new A.fD(-10,-10))
p.bC(new A.fD(10,-10))
p.bC(new A.AE())
p.bC(new A.kq(q))
if(k!=null){o=A.bS()
o.r=k.gA()
o.c=1
o.b=B.dF
e.kj(p,o)}e.kj(p,t)
s.translate(0,-36)
v=g.b
g.bp(e,new A.V(w,16).av(0,new A.V(v.c/2,v.a.c.gaT()/2)))
s.restore()}}
C.btO.prototype={}
C.aLx.prototype={}
C.I4.prototype={
V(){return"ShowValueIndicator."+this.b}}
C.bCe.prototype={}
C.btK.prototype={}
C.axa.prototype={
a39(d,e,f,g,h,i,j,k,l,m,n,o){var x=d.gdZ(),w=f.gA(),v=l.ay
v.toString
D.as6.ai3(v,x,e,i,j,w,k,l.ch,n)}}
C.ctq.prototype={
a56(d,e,f,g,h,i){var x=this.azX(e,g,i),w=x/2,v=A.e5(f.cp(null),d).a,u=Math.max(0,w-v+8),t=h.a,s=Math.max(0,w-(t-v-8))
if(x<t)return u-s
else{w=8*i
if(u-s>0)return u-w
else return-s+w}},
azX(d,e,f){return(Math.max(16*f,d.b.c)+32)*e},
ai3(d,e,f,g,h,i,j,k,l){var x,w,v,u,t,s,r,q,p
if(i===0)return
x=this.azX(g,i,l)
w=this.a56(f,g,h,i,j,l)
v=g.b.a.c.gaT()+16
u=-x/2+w
t=-8-v
s=t+v
r=new A.ea($.b0().r,B.bN,null,null,A.a([],y.v))
r.bC(new A.fD(-8,-8))
r.bC(new A.fD(8,-8))
r.bC(new A.AE())
q=A.bS()
q.r=d.gA()
r.bC(new A.kq(A.p2(new A.as(u,t,u+x,s),B.na)))
u=e.a
J.bY(u.save())
u.translate(f.a,f.b-14)
e.C0(i,i)
if(k!=null){p=A.bS()
p.r=k.gA()
p.c=1
p.b=B.dF
e.kj(r,p)}e.kj(r,q)
t=s-t
u.translate(0,-8-t)
s=g.b
g.bp(e,new A.V(w,t/2).av(0,new A.V(s.c/2,s.a.c.gaT()/2)))
u.restore()}}
C.Hf.prototype={
a6(){var x=A.N(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.cB),w=$.ax()
return new C.ahr(x,new A.ay(new A.b4("REC",B.am,B.ad),w),new A.ay(B.at,w),new A.ay(new A.b4("Thank you for your payment! \ud83d\udcda",B.am,B.ad),w),B.iS)}}
C.ahr.prototype={
aq(){this.aE()
this.Oj()},
t(){var x=this,w=x.x,v=w.X$=$.ax()
w.Z$=0
w=x.y
w.X$=v
w.Z$=0
w=x.z
w.X$=v
w.Z$=0
x.aA()},
Oj(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$Oj=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gU()
k=$.aD()
j=y.T
i=l.G(k,j)
if(i==null||i.length===0){p=l.G($.cy(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.hg(B.it,null,y.z),$async$Oj)
case 5:k=l.G(k,j)
if(k==null){l=l.G($.cy(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.dp():o
case 4:if(i.length===0){r.u(new C.cpW(r))
x=1
break}u=7
l=$.h
n=(l==null?$.h=$.M():l).D("[DEFAULT]")
A.G(n,$.a9(),!0)
x=10
return A.d(A.a4(new A.L(n)).n("libraries").v(i).n("settings").v("receipt_template").a_(),$async$Oj)
case 10:q=e
if(q.gb2()&&r.c!=null){l=q.I()
r.anS(l==null?A.I(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.u(new C.cpX(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Oj,w)},
anS(d){this.u(new C.cpV(this,d))},
I1(d,e,f){return this.boS(d,e,f)},
boS(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$I1=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.QM(f)
if(s!=null){r=s
if(r.gbE()>300||r.gaT()>300){p=r
o=r.gbE()>=r.gaT()?300:null
r=A.Jr(p,r.gaT()>r.gbE()?300:null,B.wC,o)}k=new Uint8Array(A.cp(A.aRH(r,9)))
if(J.ab(k)>102400){r=A.Jr(r,220,B.wC,220)
k=new Uint8Array(A.cp(A.aRH(r,9)))}}}catch(i){k=f}u=4
p=$.h
m=(p==null?$.h=$.M():p).D("[DEFAULT]")
A.G(m,$.a9(),!0)
p=C.dL3(new A.L(m))
o=p.c
if(o==null){o=$.dct
if(o==null){o=$.aSf()
l=new C.a63(12e4,6e5,6e5,null,"")
$.e9().j(0,l,o)
$.dct=l
o=l}o=p.c=o.aFy(p.d,p.e)}p=C.a8m(p,o.aiN("/"))
o=p.a
q=C.a8m(p.b,o.b.aiN(o.a.bCY("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.aip(p,o.bzN(new A.WE(null,null,null,null,"image/png",null)))
A.G(o,$.dac(),!0)
x=7
return A.d(new C.aB8(o,l),$async$I1)
case 7:x=8
return A.d(q.a.t3(),$async$I1)
case 8:l=h
v=l
x=1
break
u=2
x=6
break
case 4:u=3
j=t.pop()
p=k
v="data:image/png;base64,"+B.eT.giR().bs(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$I1,w)},
Dc(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Dc=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gU()
f=g.G($.aD(),y.T)
if(f==null){g=g.G($.cy(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.dp():i
if(J.ab(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dP(null,new C.cq1(r),g,!1,null,!1,!1,y.b),$async$Dc)
case 3:p=a0
if(p==null){x=1
break}r.u(new C.cq2(r))
$.jE=!0
u=5
o=new A.FY()
x=8
return A.d(o.SS(80,800,p),$async$Dc)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.jk(),$async$Dc)
case 9:m=a0
l=A.bbn(m,220)
x=10
return A.d(r.I1(q,"stamp",l),$async$Dc)
case 10:k=a0
if(r.c!=null){r.u(new C.cq3(r,k))
g=r.c
g.toString
A.anH(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.aa(e)
g=r.c
if(g!=null)A.Rg(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jE=!1
$.qI=new A.ad(Date.now(),0,!1)
$.pP=null
A.qJ()
if(r.c!=null)r.u(new C.cq4(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Dc,w)},
Dd(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Dd=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gU()
d=e.G($.aD(),y.T)
if(d==null){d=e.G($.cy(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.dp():i
if(J.ab(q)===0){x=1
break}e=e.G($.cy(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dP(null,new C.cqa(r,h),e,!1,null,!1,!1,y.N),$async$Dd)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.d.aO(h,"data:image")||h.length>2000)e.a=r.a7Q(h,250)
if(r.c!=null){r.u(new C.cqb(e,r))
e=r.c
e.toString
A.anH(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.iz:B.j8
r.u(new C.cqc(r))
$.jE=!0
u=5
o=new A.FY()
x=8
return A.d(o.SS(80,800,p),$async$Dd)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.jk(),$async$Dd)
case 9:m=a2
l=A.bbn(m,235)
x=10
return A.d(r.I1(q,"watermark",l),$async$Dd)
case 10:k=a2
if(r.c!=null){r.u(new C.cqd(r,k))
e=r.c
e.toString
A.anH(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.aa(a0)
e=r.c
if(e!=null)A.Rg(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jE=!1
$.qI=new A.ad(Date.now(),0,!1)
$.pP=null
A.qJ()
if(r.c!=null)r.u(new C.cqe(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Dd,w)},
a7Q(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.d.k(d,",")?d.split(",")[1]:d
r=J.DM(x)
r=A.aw(r,"\n","")
w=A.aw(r,"\r","")
v=B.fi.bs(w)
u=A.QM(v)
if(u==null)return d
t=u
if(t.gbE()>e||t.gaT()>e){r=t
q=t.gbE()>=t.gaT()?e:null
t=A.Jr(r,t.gaT()>t.gbE()?e:null,B.wC,q)}s=new Uint8Array(A.cp(A.aRH(t,9)))
if(J.ab(s)>61440){t=A.Jr(t,180,B.wC,180)
s=new Uint8Array(A.cp(A.aRH(t,9)))}r=s
r=B.eT.giR().bs(r)
return"data:image/png;base64,"+r}catch(p){return d}},
Ii(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4
var $async$Ii=A.j(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:a1=r.gU()
a2=a1.G($.aD(),y.T)
if(a2==null||a2.length===0){i=a1.G($.cy(),y.P).gA()
h=i==null?null:i.a
a2=h==null?A.dp():h}if(a2.length===0){x=1
break}r.u(new C.cqh(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.d.aO(q,"data:image")||q.length>2000){q=r.a7Q(q,250)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.d.aO(p,"data:image")||p.length>2000){p=r.a7Q(p,250)
r.as=p}if(p.length>256e3){p=""
r.as=null}}g=B.d.p(r.x.a.a)
o=g.length===0?"REC":g
i=y.N
f=y.z
n=A.cT(r.w,i,f)
J.U(n,"prefix",o)
J.U(n,"customTerms",B.d.p(r.y.a.a))
J.U(n,"footerText",B.d.p(r.z.a.a))
e=p
if(e==null)e=""
J.U(n,"stampUrl",e)
J.U(n,"stampEnabled",r.at)
J.U(n,"stampRotation",r.ax)
J.U(n,"stampScale",r.ay)
e=q
if(e==null)e=""
J.U(n,"watermarkUrl",e)
J.U(n,"watermarkEnabled",r.CW)
J.U(n,"watermarkOpacity",r.cx)
J.U(n,"watermarkScale",r.cy)
J.U(n,"headerFontSize",r.db)
J.U(n,"receiptStyle",r.dx)
J.U(n,"pageSize",r.dy)
J.U(n,"fontFamily",r.fr)
J.U(n,"primaryColor",B.d.be(B.d.d5(B.j.fS(r.fx.O(),16),8,"0"),2).toUpperCase())
m=n
n=$.h
d=(n==null?$.h=$.M():n).D("[DEFAULT]")
A.G(d,$.a9(),!0)
n=A.a4(new A.L(d)).n("libraries").v(a2).n("settings").v("receipt_template")
l=A.cT(m,i,f)
f=$.aX().aj()
J.U(l,"updatedAt",new A.ai(f,f))
f=A.dt(!0)
l=A.dF(l)
l.toString
x=7
return A.d(n.a.ba(l,f),$async$Ii)
case 7:u=9
x=12
return A.d(A.cl(),$async$Ii)
case 12:k=a6
x=13
return A.d(k.bd("String","cached_receipt_template_"+a2,B.ca.jU(m,null)),$async$Ii)
case 13:u=4
x=11
break
case 9:u=8
a3=t.pop()
x=11
break
case 8:x=4
break
case 11:r.Q=!1
a1.c0($.a02())
n=r.c
if(n!=null)n.L(y.q).f.a2(D.cgU)
s.push(6)
x=5
break
case 4:u=3
a4=t.pop()
j=A.aa(a4)
n=r.c
if(n!=null)n.L(y.q).f.a2(A.aR(null,null,null,null,null,B.z,null,A.c("Error saving template: "+A.q(j),null,null,null,null,null,null,null,null),null,B.L,null,null,null,null,null,null,null,null,null,null))
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.u(new C.cqi(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Ii,w)},
OK(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7
var $async$OK=A.j(function(a8,a9){if(a8===1){u.push(a9)
x=v}for(;;)switch(x){case 0:d=t.gU().G($.cy(),y.P).gA()
a0=d==null?A.ddd(4280171146,"Station Road, City Centre","","","",B.LQ,"+91 9800000000",new A.ad(Date.now(),0,!1),"",!1,B.CY,B.j9,"","",18,"","+91 9800000000","preview_lib",null,null,"","","","CC","Study Library Center","6 AM - 11 PM","","preview_admin","",null,"",B.Cs,7,"Maintain silence.","999293",10,B.fI,"","en",new A.ad(Date.now(),0,!1),"",!0,24,B.y9,"","Your Peaceful Study Haven","","","","","","",""):d
a1=A.aA9(null,"Main Street, Parli",null,null,null,"City College","Pharmacy",new A.ad(Date.now(),0,!1),null,B.iB,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.iu,null,null,"","XXXX-XXXX-1234",null,null,B.di,null,!1,"CC20260002",null,!1,!1,!1,!1,null,null,null,null,"CC20260002",B.cI,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.ag,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a2=A.uW(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.eJ,3,!1,"PLAN-001",!0,!1,a0.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
a3=t.w
a4=a3.h(0,"Security Deposit")
a5=a4!==!1
a6=B.d.p(t.x.a.a)
a4=(a6.length!==0?a6:"REC")+"-"
n=Date.now()
m=a0.a
l=Date.now()
k=a1.a
j=a2.a
i=a5?1500:1000
h=a5?500:null
g=Date.now()
f=new A.ad(Date.now(),0,!1).d9(2592e9)
s=A.tz(i,null,new A.ad(Date.now(),0,!1),B.iB,null,null,null,null,a4+A.bx(new A.ad(n,0,!1))+"-0001",null,null,!1,!1,m,null,"UPI",null,j,a4+A.bx(new A.ad(l,0,!1))+"-0001",null,null,h,null,B.hl,k,null,null,null,null,new A.ad(g,0,!1),f)
v=3
r=A.cT(a3,y.N,y.X)
J.U(r,"customTerms",B.d.p(t.y.a.a))
J.U(r,"stampUrl",t.as)
J.U(r,"stampEnabled",t.at)
J.U(r,"stampRotation",t.ax)
J.U(r,"stampScale",t.ay)
J.U(r,"watermarkUrl",t.ch)
J.U(r,"watermarkEnabled",t.CW)
J.U(r,"watermarkOpacity",t.cx)
J.U(r,"watermarkScale",t.cy)
J.U(r,"headerFontSize",t.db)
J.U(r,"receiptStyle",t.dx)
J.U(r,"pageSize",t.dy)
J.U(r,"fontFamily",t.fr)
J.U(r,"primaryColor",B.d.be(B.d.d5(B.j.fS(t.fx.O(),16),8,"0"),2).toUpperCase())
J.U(r,"footerText",B.d.p(t.z.a.a))
q=r
x=6
return A.d(new A.BJ().aNJ(s,a1,a2,a0,q,"12"),$async$OK)
case 6:p=a9
x=7
return A.d(A.boo(!0,B.ok,"Fee_Receipt_Sample.pdf",new C.cqg(p),!1),$async$OK)
case 7:v=1
x=5
break
case 3:v=2
a7=u.pop()
o=A.aa(a7)
r=t.c
if(r!=null)r.L(y.q).f.a2(A.aR(null,null,null,null,null,B.z,null,A.c("Could not generate preview: "+A.q(o),null,null,null,null,null,null,null,null),null,B.L,null,null,null,null,null,null,null,null,null,null))
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$OK,w)},
P(d6){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7=this,c8=null,c9="Seat Number",d0="Signature",d1=A.H(d6),d2=c7.gU(),d3=d2.a3($.cy(),y.P).gA(),d4=d3==null,d5=d4?c8:d3.d
if(d5==null)d5=""
x=c7.ch
x=x!=null&&x.length!==0?x:d5
d2.nE($.a02(),new C.cqL(c7),y.U)
if(c7.fy)return A.ch(A.cv(c8,c8,c8,!0,!0,c8,c8,1,c8,c8,c8,!1,c8,!1,c8,c8,c8,c8,!0,c8,c8,c8,c8,c8,D.aka,c8,c8,c8,1,c8,!0),c8,B.ba,c8,!1,c8,c8)
d2=c7.gboN()
w=A.aK(c8,c8,c8,B.wx,c8,c8,d2,c8,c8,c8,"Preview PDF Receipt",c8)
v=c7.go
u=v?B.iE:B.q5
t=y.p
u=A.cv(A.a([w,A.aK(c8,c8,c8,u,c8,c8,v?c8:c7.gayv(),c8,c8,c8,"Save Settings",c8)],t),c8,c8,!0,!0,c8,c8,1,c8,c8,c8,!1,c8,!1,c8,c8,c8,c8,!0,c8,c8,c8,c8,c8,D.aka,c8,c8,c8,1,c8,!0)
s=A.H(d6)
r=(d4?c8:B.d.p(d3.b).length!==0)===!0?B.d.p(d3.b):"The Cozy Corner Study Centre"
q=d4?c8:d3.d
if(q==null)q=""
p=(d4?c8:B.d.p(d3.c).length!==0)===!0?B.d.p(d3.c):"Station Road, City Centre"
if(d4)w=c8
else{w=d3.e
w=B.d.p(w).length!==0}if(w===!0){w=d3.e
o=B.d.p(w)}else o="+91 98000 00000"
n=(d4?c8:B.d.p(d3.dy).length!==0)===!0?B.d.p(d3.dy):"Your Peaceful Study Haven"
d4=c7.x
w=B.d.p(d4.a.a)
m=w.length===0?"REC":w.toUpperCase()
w=Date.now()
v=c7.w
l=v.h(0,"Logo")
k=v.h(0,"Org Name")
j=v.h(0,"Address")
i=v.h(0,"Contact")
h=v.h(0,"Tagline")
g=v.h(0,"Receipt #")
f=v.h(0,"Date")
e=v.h(0,"Student Name")
d=v.h(0,c9)
a0=v.h(0,"Plan Name")
a1=v.h(0,"Valid From")
a2=v.h(0,"Payment Method")
a3=v.h(0,"Security Deposit")
a4=a3!==!1
a3=v.h(0,"Next Due Date")
a5=v.h(0,"Terms")
a6=v.h(0,d0)
a7=a6!==!1
a6=c7.z
a8=B.d.p(a6.a.a)
if(a8.length!==0)a9=A.aw(a8,"{libraryName}",r)
else a9="Thank you for choosing "+r
b0=c7.fx.p5()<0.45?B.B:B.cF
b1=c7.fx.m(0.08)
b2=c7.fx.m(0.35)
a8=A.i(16)
b3=A.W(B.JV,c7.fx,c8,c8,18)
b4=s.ok.x
d2=A.u(A.a([b3,B.D,A.K(A.c("Live Instant Receipt Preview (A4)",1,B.Y,c8,c8,b4==null?c8:b4.b0(B.w),c8,c8,c8),1,c8),A.em(B.Z3,D.cIJ,d2,A.eR(c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,B.ao))],t),B.k,B.f,B.i,0,c8,c8)
b3=A.i(12)
b4=A.a3(B.bD,1)
b5=y.V
b6=A.a([new A.b2(0,B.ab,B.a0.m(0.05),B.eh,10)],b5)
b7=A.i(12)
b8=A.a([],t)
if(c7.CW&&x.length!==0){b9=B.l.ad(c7.cx,0.02,0.35)
c0=B.l.ad(c7.cy,0.4,1.05)
b8.push(A.mQ(0,A.aF(A.mi(A.CE(B.a4,c7.ax2(x,150),c0,c8,c8,!0),b9),c8,c8)))}b9=A.a([],t)
if(l!==!1){l=A.i(8)
c0=A.a3(b2,1)
c1=q.length!==0?A.j2(A.i(7),c7.ax3(q,B.d3,36),B.bP):A.W(B.Az,c7.fx,c8,c8,20)
B.h.B(b9,A.a([A.w(c8,c1,B.n,c8,c8,new A.x(b1,c8,c0,l,c8,c8,B.t),c8,36,c8,c8,c8,c8,c8,36),B.al],t))}l=A.a([],t)
if(k!==!1)l.push(A.c(r.toUpperCase(),1,B.Y,c8,c8,c7.mZ(c7.fx,B.l.ad(c7.db*0.56,11,16),B.b3),c8,c8,c8))
if(h===!0)l.push(A.c(n,c8,c8,c8,c8,c7.boL(B.by,8.5,B.fp),c8,c8,c8))
if(j!==!1)l.push(A.c(p,1,B.Y,c8,c8,c7.I_(B.ay,8.5),c8,c8,c8))
if(i!==!1)l.push(A.c("Helpline: "+o,c8,c8,c8,c8,c7.mZ(B.by,8.5,B.a1),c8,c8,c8))
b9.push(A.K(A.z(l,B.x,c8,B.f,B.i,0,B.o),1,c8))
l=A.i(12)
k=A.a3(b2,1)
b9.push(A.z(A.a([A.w(c8,A.c("\u2022 PAYMENT CONFIRMED",c8,c8,c8,c8,c7.mZ(c7.fx,7.5,B.w),c8,c8,c8),B.n,c8,c8,new A.x(b1,c8,k,l,c8,c8,B.t),c8,c8,c8,c8,B.vV,c8,c8,c8),B.aL,A.c("ORIGINAL STUDENT COPY",c8,c8,c8,c8,c7.mZ(B.dZ,6.5,B.w),c8,c8,c8)],t),B.eW,c8,B.f,B.i,0,B.o))
b9=A.u(b9,B.x,B.f,B.i,0,c8,c8)
l=A.uy(b2,c8,14,c8,c8)
k=A.i(6)
j=A.a3(b2,1)
i=A.a([A.c("RECEIPT INFO",c8,c8,c8,c8,c7.mZ(c7.fx,7,B.w),c8,c8,c8),B.d2],t)
if(g!==!1)i.push(A.c("No: "+(m+"-"+A.bx(new A.ad(w,0,!1))+"-0001"),c8,c8,c8,c8,c7.mZ(B.bB,8,B.w),c8,c8,c8))
if(f!==!1)i.push(A.c("Date: 28 Nov 2026",c8,c8,c8,c8,c7.I_(B.bB,8),c8,c8,c8))
if(a2!==!1)i.push(A.c("Mode: UPI",c8,c8,c8,c8,c7.mZ(c7.fx,8,B.w),c8,c8,c8))
w=A.K(A.w(c8,A.z(i,B.x,c8,B.f,B.i,0,B.o),B.n,c8,c8,new A.x(c8,c8,j,k,c8,c8,B.t),c8,c8,c8,c8,B.rz,c8,c8,c8),1,c8)
k=A.i(6)
j=A.a3(b2,1)
i=A.a([A.c("STUDENT & DESK",c8,c8,c8,c8,c7.mZ(c7.fx,7,B.w),c8,c8,c8),B.d2],t)
if(e!==!1)i.push(A.c("Sample Student",c8,c8,c8,c8,c7.mZ(B.bB,8,B.w),c8,c8,c8))
if(d!==!1)i.push(A.c("Seat #12",c8,c8,c8,c8,c7.mZ(c7.fx,8,B.w),c8,c8,c8))
w=A.u(A.a([w,B.D,A.K(A.w(c8,A.z(i,B.x,c8,B.f,B.i,0,B.o),B.n,c8,c8,new A.x(c8,c8,j,k,c8,c8,B.t),c8,c8,c8,c8,B.rz,c8,c8,c8),1,c8)],t),B.x,B.f,B.i,0,c8,c8)
k=A.i(6)
j=A.a3(B.bD,1)
i=c7.fx
i=A.w(c8,A.u(A.a([A.K(A.c("PLAN / SERVICE",c8,c8,c8,c8,c7.mZ(b0,7,B.w),c8,c8,c8),1,c8),A.c("AMOUNT",c8,c8,c8,c8,c7.mZ(b0,7,B.w),c8,c8,c8)],t),B.k,B.f,B.i,0,c8,c8),B.n,i,c8,c8,c8,c8,c8,c8,B.rA,c8,c8,c8)
h=a0!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
h=A.a([A.c(h,c8,c8,c8,c8,c7.mZ(B.bB,9.5,B.w),c8,c8,c8)],t)
if(a1!==!1)h.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",c8,c8,c8,c8,c7.I_(B.by,8),c8,c8,c8))
if(a4)h.push(A.c("+ Security Deposit: \u20b9500",c8,c8,c8,c8,c7.I_(B.by,8),c8,c8,c8))
if(a3===!0)h.push(A.c("Next Due: 01 Jan 2027",c8,c8,c8,c8,c7.mZ(c7.fx,8,B.a1),c8,c8,c8))
h=A.K(A.z(h,B.x,c8,B.f,B.i,0,B.o),1,c8)
g=c7.fx
f=A.i(6)
e=a4?"\u20b91,500":"\u20b91,000"
k=A.w(c8,A.z(A.a([i,new A.S(D.aDh,A.u(A.a([h,A.w(c8,A.c(e,c8,c8,c8,c8,c7.mZ(b0,10.5,B.b3),c8,c8,c8),B.n,c8,c8,new A.x(g,c8,c8,f,c8,c8,B.t),c8,c8,c8,c8,B.d_,c8,c8,c8)],t),B.k,B.av,B.i,0,c8,c8),c8)],t),B.k,c8,B.f,B.i,0,B.o),B.bP,c8,c8,new A.x(c8,c8,j,k,c8,c8,B.t),c8,c8,c8,c8,c8,c8,c8,c8)
j=A.a([],t)
if(a5!==!1){i=B.d.p(c7.y.a.a)
i=i.length!==0?i:"\u2022 Fees once paid are non-refundable."
j.push(A.c(i,2,B.Y,c8,c8,c7.I_(B.by,7.8),c8,c8,c8))}j.push(B.aL)
j.push(A.c(a9,1,B.Y,c8,c8,c7.mZ(c7.fx,8,B.a1),c8,c8,c8))
j=A.a([A.K(A.z(j,B.x,c8,B.f,B.i,0,B.o),1,c8)],t)
if(c7.at||a7){i=A.a([],t)
if(c7.at){h=c7.as
h=h!=null&&h.length!==0}else h=!1
if(h){h=c7.ax
g=B.l.ad(c7.ay*0.55,0.35,0.9)
f=c7.as
f.toString
i.push(A.P9(h*3.14159/180,A.CE(B.a4,c7.ax2(f,42),g,c8,c8,!0)))}if(a7)B.h.B(i,A.a([B.an,A.z(A.a([A.w(c8,c8,B.n,B.dZ,c8,c8,c8,1,c8,c8,c8,c8,c8,56),B.aL,A.c("Authorized",c8,c8,c8,c8,c7.I_(B.by,7.5),c8,c8,c8)],t),B.k,c8,B.f,B.i,0,B.o)],t))
B.h.B(j,A.a([B.D,A.u(i,B.k,B.f,B.C,0,c8,c8)],t))}b8.push(new A.S(B.bQ,A.z(A.a([b9,l,w,B.O,k,B.O,A.u(j,B.eW,B.av,B.i,0,c8,c8)],t),B.x,c8,B.f,B.i,0,B.o),c8))
d2=A.bR(new A.S(B.bQ,A.z(A.a([d2,B.ai,A.w(c8,A.j2(b7,new A.d1(B.bZ,c8,B.bp,B.z,b8,c8),B.bP),B.n,c8,c8,new A.x(B.B,c8,b4,b3,b6,c8,B.t),c8,c8,c8,c8,c8,c8,c8,1/0)],t),B.x,c8,B.f,B.i,0,B.o),c8),c8,c8,0,c8,c8,new A.at(a8,new A.aI(b2,1.4,B.S,-1)))
w=A.i(16)
l=d1.ax
k=l.to
j=k==null
if(j){i=l.C
if(i==null)i=l.k3}else i=k
i=i.m(0.6)
h=l.d
g=h==null
f=g?l.b:h
e=A.i(10)
d=l.e
a0=d==null
f=A.w(c8,A.W(D.aJq,a0?l.c:d,c8,c8,20),B.n,c8,c8,new A.x(f,c8,c8,e,c8,c8,B.t),c8,c8,c8,c8,B.aM,c8,c8,c8)
e=d1.ok
a1=e.w
a2=a1==null
a3=A.c("Layout & Branding Identity",1,B.Y,c8,c8,a2?c8:a1.b0(B.w),c8,c8,c8)
a5=e.Q
a8=a5==null
if(a8)b3=c8
else{b3=l.ry
if(b3==null){b3=l.C
if(b3==null)b3=l.k3}b3=a5.bc(b3)}b3=A.u(A.a([f,B.a3,A.K(A.z(A.a([a3,A.c("Receipt architecture, paper standard and brand accent",2,B.Y,c8,c8,b3,c8,c8,c8)],t),B.x,c8,B.f,B.i,0,B.o),1,c8)],t),B.k,B.f,B.i,0,c8,c8)
a3=l.RG
f=a3==null
b4=(f?l.k2:a3).m(0.4)
b6=A.i(12)
if(j){b7=l.C
if(b7==null)b7=l.k3}else b7=k
b7=A.a3(b7.m(0.7),1)
b8=g?l.b:h
b9=A.i(10)
b8=A.w(c8,A.W(B.de,a0?l.c:d,c8,c8,22),B.n,c8,c8,new A.x(b8,c8,c8,b9,c8,c8,B.t),c8,c8,c8,c8,B.cp,c8,c8,c8)
e=e.x
b9=e==null
c0=A.K(A.c("Modern Business Standard",1,B.Y,c8,c8,b9?c8:e.b0(B.w),c8,c8,c8),1,c8)
c1=B.V.m(0.15)
c2=A.i(10)
c2=A.u(A.a([c0,B.D,A.w(c8,D.cA5,B.n,c8,c8,new A.x(c1,c8,A.a3(B.V.m(0.35),1),c2,c8,c8,B.t),c8,c8,c8,c8,B.fX,c8,c8,c8)],t),B.k,B.f,B.i,0,c8,c8)
if(a8)c0=c8
else{c0=l.rx
c0=a5.nl(c0==null?l.k3:c0,1.35)}b6=A.w(c8,A.u(A.a([b8,B.a3,A.K(A.z(A.a([c2,B.aG,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",c8,c8,c8,c8,c0,c8,c8,c8)],t),B.x,c8,B.f,B.i,0,B.o),1,c8)],t),B.x,B.f,B.i,0,c8,c8),B.n,c8,c8,new A.x(b4,c8,b7,b6,c8,c8,B.t),c8,c8,c8,c8,B.bQ,c8,c8,c8)
b4=A.c("Receipt Number Prefix",c8,c8,c8,c8,b9?c8:e.b0(B.w),c8,c8,c8)
b7=B.d.p(d4.a.a)
if(b7.length===0)b7="REC"
b7=A.bN(c8,B.ag,!1,c8,!0,B.z,c8,A.bO(),d4,c8,c8,c8,c8,c8,2,A.ca(c8,B.T,c8,c8,c8,c8,c8,c8,!0,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,"Sample generated number: "+b7+"-"+A.bx(new A.ad(Date.now(),0,!1))+"-0001",c8,c8,c8,c8,"e.g. REC, INV, CC",c8,c8,c8,c8,c8,c8,c8,c8,c8,!0,!0,!1,c8,B.tk,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8),B.H,!0,c8,!0,c8,!1,c8,B.aw,c8,c8,c8,c8,c8,c8,c8,c8,1,c8,c8,!1,"\u2022",c8,new C.cqM(c7),c8,c8,c8,!1,c8,c8,!1,c8,!0,c8,B.ac,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,!0,B.N,c8,B.ni,c8,c8,c8,c8)
d4=A.c("Receipt Brand Accent Color",c8,c8,c8,c8,b9?c8:e.b0(B.w),c8,c8,c8)
b8=A.Z(new A.X(A.a([B.kB,B.iS,B.fj,B.bv,B.fA,B.pa,B.SO,B.Gv],y.c),new C.cqN(c7),y.F),y.l)
b8.push(B.as)
c0=f?l.k2:a3
c1=A.i(20)
if(j){c2=l.C
if(c2==null)c2=l.k3}else c2=k
c2=A.a3(c2,1)
c3=c7.fx
b8.push(A.f1(c8,A.w(c8,A.u(A.a([A.W(B.wa,c3,c8,c8,16),B.an,A.c("#"+B.d.be(B.d.d5(B.j.fS(c3.O(),16),8,"0"),2).toUpperCase(),c8,c8,c8,c8,B.c5,c8,c8,c8)],t),B.k,B.f,B.C,0,c8,c8),B.n,c8,c8,new A.x(c0,c8,c2,c1,c8,c8,B.t),c8,c8,c8,c8,B.cx,c8,c8,c8),B.H,!1,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,new C.cqY(c7,d6),c8,c8,c8,c8,c8,c8,!1,B.c4))
b8=A.c2(A.u(b8,B.k,B.f,B.i,0,c8,c8),c8,B.H,c8,c8,c8,c8,B.ae)
c0=A.c("Receipt Typography & Font",c8,c8,c8,c8,b9?c8:e.b0(B.w),c8,c8,c8)
c1=B.aaa.gdA()
i=A.bR(new A.S(B.e5,A.z(A.a([b3,B.ft,b6,B.Q,b4,B.O,b7,B.Q,d4,B.O,b8,B.Q,c0,B.O,A.c5(B.a2,c1.dK(c1,new C.cr0(c7),y.a).cv(0),B.b4,B.a2,8,8)],t),B.x,c8,B.f,B.i,0,B.o),c8),c8,c8,0,c8,c8,new A.at(w,new A.aI(i,1,B.S,-1)))
w=A.i(16)
if(j){d4=l.C
if(d4==null)d4=l.k3}else d4=k
d4=d4.m(0.6)
b3=g?l.b:h
b4=A.i(10)
b3=A.w(c8,A.W(B.iy,a0?l.c:d,c8,c8,20),B.n,c8,c8,new A.x(b3,c8,c8,b4,c8,c8,B.t),c8,c8,c8,c8,B.aM,c8,c8,c8)
b4=A.c("Official Stamp & Watermark",c8,c8,c8,c8,a2?c8:a1.b0(B.w),c8,c8,c8)
if(a8)b6=c8
else{b6=l.ry
if(b6==null){b6=l.C
if(b6==null)b6=l.k3}b6=a5.bc(b6)}b6=A.u(A.a([A.u(A.a([b3,B.a3,A.K(A.z(A.a([b4,A.c("Anti-counterfeiting security and authentication",c8,B.Y,c8,c8,b6,c8,c8,c8)],t),B.x,c8,B.f,B.i,0,B.o),1,c8)],t),B.k,B.f,B.i,0,c8,c8),A.Ct(c8,c8,c8,c8,!1,B.H,c8,c8,c8,c8,c8,c8,new C.cr1(c7),c8,c8,c8,c8,c8,c8,c8,c8,c7.at)],t),B.k,B.av,B.i,0,c8,c8)
b3=c7.id?c8:c7.gawM()
b4=A.i(10)
b7=c7.as
b8=A.a3(b7!=null&&b7.length!==0?l.b.m(0.5):B.bD,1.5)
c0=A.i(10)
c1=A.a([],t)
b7=c7.as
if(b7!=null&&b7.length!==0){b7=A.i(9)
c2=B.l.ad(c7.ay,0.6,1.6)
c3=c7.ax
c4=c7.as
c4.toString
c1.push(A.j2(b7,A.CE(B.a4,A.P9(c3*3.14159/180,A.wx(c4,B.jq,c8,c8)),c2,c8,c8,!0),B.bP))}else c1.push(D.asO)
b7=l.b
c1.push(A.eb(4,A.w(c8,D.YM,B.n,c8,c8,new A.x(b7,c8,c8,c8,c8,c8,B.ap),c8,c8,c8,c8,B.hB,c8,c8,c8),c8,c8,c8,4,c8,c8))
b3=A.kL(A.bj(!1,b4,!0,A.w(c8,new A.d1(B.a4,c8,B.bp,B.z,c1,c8),B.n,c8,c8,new A.x(B.fV,c8,b8,c0,c8,c8,B.t),c8,80,c8,c8,c8,c8,c8,80),c8,!0,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,b3,c8,c8,c8,c8,c8,c8,c8),c8,c8,"Click to upload or change stamp image",c8,c8,c8,c8,c8,c8)
b4=c7.id
b8=b4?c8:c7.gawM()
b4=b4?B.jQ:D.aRV
c0=c7.as
b4=A.a([A.ce(b4,A.c(c0!=null&&c0.length!==0?"Change Stamp":"Upload Official Stamp",c8,c8,c8,c8,c8,c8,c8,c8),b8,c8)],t)
b8=c7.as
if(b8!=null&&b8.length!==0)B.h.B(b4,A.a([B.aG,A.c5(B.a2,A.a([A.em(E.Ks,D.ajS,c7.id?c8:new C.cr2(c7,d6),c8),A.em(B.Z_,D.cKY,new C.cr3(c7),c8)],t),B.b4,B.a2,4,8)],t))
b4.push(B.aL)
b8=c7.as
b4.push(A.c(b8!=null&&b8.length!==0?"Stamp will appear rotated "+B.l.M(c7.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",c8,c8,c8,c8,B.l0,c8,c8,c8))
b3=A.a([b6,B.a8,A.u(A.a([b3,B.dt,A.K(A.z(b4,B.x,c8,B.f,B.i,0,B.o),1,c8)],t),B.x,B.f,B.i,0,c8,c8)],t)
if(c7.at){b4=g?b7:h
b6=A.i(6)
b8=B.l.M(c7.ax)
b4=A.u(A.a([D.cui,B.c0,A.w(c8,A.c(""+b8+"\xb0",c8,c8,c8,c8,A.A(c8,c8,a0?l.c:d,c8,c8,c8,c8,c8,c8,c8,c8,12,c8,c8,B.w,c8,c8,!0,c8,c8,c8,c8,c8,c8,c8,c8),c8,c8,c8),B.n,c8,c8,new A.x(b4,c8,c8,b6,c8,c8,B.t),c8,c8,c8,c8,B.fG,c8,c8,c8)],t),B.k,B.f,B.i,0,c8,c8)
b6=B.l.ad(c7.ax,-45,45)
b6=C.bCd(90,""+B.l.M(c7.ax)+"\xb0",45,-45,new C.cr4(c7),b6)
b8=A.a([D.cxK,B.as],t)
for(c5=0;c5<4;++c5){c6=D.bMb[c5]
b8.push(new A.S(B.nP,A.fM(c8,c8,A.c(c6.b,c8,c8,c8,c8,B.ce,c8,c8,c8),c8,c8,new C.cr5(c7,c6),c8,Math.abs(c7.ax-c6.a)<1,c8,c8,B.ao),c8))}b8=A.c2(A.u(b8,B.k,B.f,B.i,0,c8,c8),c8,B.H,c8,c8,c8,c8,B.ae)
c0=g?b7:h
c1=A.i(6)
c2=B.l.M(c7.ay*100)
c0=A.u(A.a([D.cPk,B.c0,A.w(c8,A.c(""+c2+"%",c8,c8,c8,c8,A.A(c8,c8,a0?l.c:d,c8,c8,c8,c8,c8,c8,c8,c8,12,c8,c8,B.w,c8,c8,!0,c8,c8,c8,c8,c8,c8,c8,c8),c8,c8,c8),B.n,c8,c8,new A.x(c0,c8,c8,c1,c8,c8,B.t),c8,c8,c8,c8,B.fG,c8,c8,c8)],t),B.k,B.f,B.i,0,c8,c8)
c1=B.l.ad(c7.ay,0.6,1.6)
B.h.B(b3,A.a([B.a8,b4,b6,b8,B.ai,c0,C.bCd(10,""+B.l.M(c7.ay*100)+"%",1.6,0.6,new C.cr6(c7),c1)],t))}b3.push(D.ayK)
b3.push(A.u(A.a([A.u(A.a([A.W(B.WJ,b7,c8,c8,18),B.D,D.cyG],t),B.k,B.f,B.i,0,c8,c8),A.Ct(c8,c8,c8,c8,!1,B.H,c8,c8,c8,c8,c8,c8,new C.cqO(c7),c8,c8,c8,c8,c8,c8,c8,c8,c7.CW)],t),B.k,B.av,B.i,0,c8,c8))
b3.push(B.aG)
b3.push(D.cEY)
if(c7.CW){b4=c7.k1?c8:c7.gawN()
b6=A.i(10)
b8=x.length!==0
c0=A.a3(b8?b7.m(0.5):B.bD,1.5)
c1=A.i(10)
c2=A.a([],t)
if(b8){c3=A.i(9)
c4=B.l.ad(c7.cx*4,0.25,1)
c2.push(A.j2(c3,A.mi(A.wx(x,B.jq,c8,c8),c4),B.bP))}else c2.push(D.asE)
c2.push(A.eb(4,A.w(c8,D.YM,B.n,c8,c8,new A.x(b7,c8,c8,c8,c8,c8,B.ap),c8,c8,c8,c8,B.hB,c8,c8,c8),c8,c8,c8,4,c8,c8))
b4=A.kL(A.bj(!1,b6,!0,A.w(c8,new A.d1(B.a4,c8,B.bp,B.z,c2,c8),B.n,c8,c8,new A.x(B.fV,c8,c0,c1,c8,c8,B.t),c8,80,c8,c8,c8,c8,c8,80),c8,!0,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,b4,c8,c8,c8,c8,c8,c8,c8),c8,c8,"Click to upload or select watermark logo",c8,c8,c8,c8,c8,c8)
b6=c7.k1
c0=b6?c8:c7.gawN()
b6=b6?B.jQ:B.wt
c1=c7.ch
if(c1!=null&&c1.length!==0)c1="Change Watermark Logo"
else c1=d5.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c0=A.a([A.ce(b6,A.c(c1,c8,c8,c8,c8,c8,c8,c8,c8),c0,c8)],t)
if(b8){b6=A.a([],t)
if(B.d.aO(x,"data:"))b6.push(A.em(E.Ks,D.ajS,c7.k1?c8:new C.cqP(c7,x,d6),c8))
b8=c7.ch
if(b8!=null&&b8.length!==0)b6.push(A.em(D.aT9,D.cBc,new C.cqQ(c7),c8))
B.h.B(c0,A.a([B.aG,A.c5(B.a2,b6,B.b4,B.a2,4,8)],t))}c0.push(B.aL)
b6=c7.ch
b8=b6!=null
if(b8&&b6.length!==0)c1="Custom watermark logo active"
else c1=d5.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(b8&&b6.length!==0)b6=A.H(d6).ax.a===B.ax?B.fW:B.bX
else if(d5.length!==0)b6=A.H(d6).ax.a===B.ax?B.pe:B.k2
else b6=A.H(d6).ax.a===B.ax?B.nA:B.hu
c0.push(A.c(c1,c8,c8,c8,c8,A.A(c8,c8,b6,c8,c8,c8,c8,c8,c8,c8,c8,11,c8,c8,B.aT,c8,c8,!0,c8,c8,c8,c8,c8,c8,c8,c8),c8,c8,c8))
c0=A.u(A.a([b4,B.dt,A.K(A.z(c0,B.x,c8,B.f,B.i,0,B.o),1,c8)],t),B.x,B.f,B.i,0,c8,c8)
b4=g?b7:h
b6=A.i(6)
b8=B.l.M(c7.cx*100)
b4=A.u(A.a([D.cAX,B.c0,A.w(c8,A.c(""+b8+"%",c8,c8,c8,c8,A.A(c8,c8,a0?l.c:d,c8,c8,c8,c8,c8,c8,c8,c8,12,c8,c8,B.w,c8,c8,!0,c8,c8,c8,c8,c8,c8,c8,c8),c8,c8,c8),B.n,c8,c8,new A.x(b4,c8,c8,b6,c8,c8,B.t),c8,c8,c8,c8,B.fG,c8,c8,c8)],t),B.k,B.f,B.i,0,c8,c8)
b6=B.l.ad(c7.cx,0.02,0.3)
b6=C.bCd(28,""+B.l.M(c7.cx*100)+"%",0.3,0.02,new C.cqR(c7),b6)
b8=g?b7:h
c1=A.i(6)
c2=B.l.M(c7.cy*100)
b8=A.u(A.a([D.cNm,B.c0,A.w(c8,A.c(""+c2+"%",c8,c8,c8,c8,A.A(c8,c8,a0?l.c:d,c8,c8,c8,c8,c8,c8,c8,c8,12,c8,c8,B.w,c8,c8,!0,c8,c8,c8,c8,c8,c8,c8,c8),c8,c8,c8),B.n,c8,c8,new A.x(b8,c8,c8,c1,c8,c8,B.t),c8,c8,c8,c8,B.fG,c8,c8,c8)],t),B.k,B.f,B.i,0,c8,c8)
c1=B.l.ad(c7.cy,0.4,1)
B.h.B(b3,A.a([B.a8,c0,B.a8,b4,b6,D.c2x,b8,C.bCd(12,""+B.l.M(c7.cy*100)+"%",1,0.4,new C.cqS(c7),c1)],t))}d4=A.bR(new A.S(B.e5,A.z(b3,B.x,c8,B.f,B.i,0,B.o),c8),c8,c8,0,c8,c8,new A.at(w,new A.aI(d4,1,B.S,-1)))
w=A.i(16)
if(j){k=l.C
if(k==null)k=l.k3}k=k.m(0.6)
j=g?b7:h
h=A.i(10)
j=A.w(c8,A.W(D.aHQ,a0?l.c:d,c8,c8,20),B.n,c8,c8,new A.x(j,c8,c8,h,c8,c8,B.t),c8,c8,c8,c8,B.aM,c8,c8,c8)
h=A.c("Receipt Details & Policies",c8,c8,c8,c8,a2?c8:a1.b0(B.w),c8,c8,c8)
if(a8)g=c8
else{g=l.ry
if(g==null){g=l.C
if(g==null)g=l.k3}g=a5.bc(g)}g=A.u(A.a([j,B.a3,A.K(A.z(A.a([h,A.c("Display toggles, student code of conduct and footer",c8,B.Y,c8,c8,g,c8,c8,c8)],t),B.x,c8,B.f,B.i,0,B.o),1,c8)],t),B.k,B.f,B.i,0,c8,c8)
h=v.h(0,c9)
j=A.f9(B.a9,!0,new C.cqT(c7),c8,D.cCI,D.czq,h!==!1)
h=v.h(0,"Terms")
h=A.f9(B.a9,!0,new C.cqU(c7),c8,D.cDU,D.cwk,h!==!1)
d=v.h(0,d0)
d=A.f9(B.a9,!0,new C.cqV(c7),c8,D.cHg,D.cOd,d!==!1)
a0=v.h(0,"Logo")
a0=A.f9(B.a9,!0,new C.cqW(c7),c8,D.cv6,D.czf,a0!==!1)
v=v.h(0,"Contact")
v=A.f9(B.a9,!0,new C.cqX(c7),c8,D.cP5,D.cuh,v!==!1)
a1=A.c("Custom Terms & Policies (Optional)",c8,c8,c8,c8,b9?c8:e.b0(B.w),c8,c8,c8)
a2=A.bN(c8,B.ag,!1,c8,!0,B.z,c8,A.bO(),c7.y,c8,c8,c8,c8,c8,2,D.aXT,B.H,!0,c8,!0,c8,!1,c8,B.aw,c8,c8,c8,c8,c8,c8,c8,c8,4,c8,c8,!1,"\u2022",c8,new C.cqZ(c7),c8,c8,c8,!1,c8,c8,!1,c8,!0,c8,B.ac,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,c8,!0,B.N,c8,B.R,c8,c8,c8,c8)
w=A.bR(new A.S(B.e5,A.z(A.a([g,B.a8,j,h,d,a0,v,B.et,a1,B.aG,D.cMl,B.O,a2,B.Q,A.c("Receipt Footer Note",c8,c8,c8,c8,b9?c8:e.b0(B.w),c8,c8,c8),B.O,A.bV(c8,!1,c8,a6,D.aZf,c8,!1,c8,c8,c8,c8,c8,c8,2,c8,!1,new C.cr_(c7),c8,c8,c8,!1,c8,c8,B.N,c8,B.R,c8,c8)],t),B.x,c8,B.f,B.i,0,B.o),c8),c8,c8,0,c8,c8,new A.at(w,new A.aI(k,1,B.S,-1)))
v=(f?l.k2:a3).m(0.35)
l=A.i(12)
b7=A.W(B.dj,b7,c8,c8,20)
d2=A.aF(new A.cZ(B.nw,A.fr(A.a([d2,B.Q,i,B.Q,d4,B.Q,w,B.Q,A.bR(new A.S(B.az,A.z(A.a([A.u(A.a([b7,B.D,A.c("Where Branding Elements Are Used",c8,c8,c8,c8,b9?c8:e.b0(B.w),c8,c8,c8)],t),B.k,B.f,B.i,0,c8,c8),B.ai,c7.VG("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),c7.VG("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),c7.VG("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),c7.VG("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],t),B.x,c8,B.f,B.i,0,B.o),c8),c8,v,c8,c8,c8,new A.at(l,B.F)),D.cfU],t),c8,B.az,c8,c8,!1),c8),c8,c8)
d4=A.H(d6)
b5=A.a([new A.b2(0,B.ab,B.a0.m(0.08),B.xj,8)],b5)
w=c7.go?c8:c7.gayv()
v=A.b3(c8,c8,c8,B.ji,c8,new A.at(A.i(12),B.F),c8,c8,c8)
t=c7.go
l=t?B.iE:B.ti
return A.ch(u,c8,d2,A.er(!0,A.w(c8,A.bs(l,A.c(t?"Saving Template...":"Save Template Settings",c8,c8,c8,c8,B.dL,c8,c8,c8),w,v),B.n,c8,c8,new A.x(d4.at,c8,c8,c8,b5,c8,B.t),c8,c8,c8,c8,B.lx,c8,c8,c8),!0,!1,B.a9,!0,!0),!1,c8,c8)},
YD(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.A(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.e3Q().$1$textStyle(v)
case"poppins":return A.Dx().$1$textStyle(v)
case"roboto_mono":return C.e3R().$1$textStyle(v)
default:return C.e3P().$1$textStyle(v)}},
mZ(d,e,f){return this.YD(d,null,e,null,f)},
boL(d,e,f){return this.YD(d,null,e,f,null)},
I_(d,e){return this.YD(d,null,e,null,null)},
boM(d,e,f){return this.YD(null,d,e,null,f)},
ax3(d,e,f){var x=null,w=A.eI(d,x,x)
if(w==null)return A.bo(x,f,f)
return A.mF(B.a4,x,x,new C.cqf(f),B.dA,e,x,f,w,x,x,!1,B.dD,f)},
ax2(d,e){return this.ax3(d,B.jq,e)},
VG(d,e){var x,w=null,v=this.c
v.toString
v=A.w(w,w,B.n,w,w,new A.x(A.H(v).ax.b,w,w,w,w,w,B.ap),w,6,w,D.aBd,w,w,w,6)
x=this.c
x.toString
x=A.H(x)
return new A.S(B.iW,A.u(A.a([v,A.K(A.ay9(w,w,w,B.fL,w,w,!0,w,A.fQ(A.a([A.fQ(w,w,w,w,w,w,w,w,w,B.bJ,d+": "),A.fQ(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.N,w,w,B.c7,B.cQ),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["~()","am(am)","au<~>()","~(am)","R({background:ts?,backgroundColor:T?,color:T?,decoration:xh?,decorationColor:T?,decorationStyle:Ih?,decorationThickness:am?,fontFeatures:Q<Ba>?,fontSize:am?,fontStyle:FJ?,fontWeight:mE?,foreground:ts?,height:am?,letterSpacing:am?,locale:qQ?,shadows:Q<oc>?,textBaseline:vc?,textStyle:R?,wordSpacing:am?})","~(a8)","zC(mY)","~(xs)","~(pE)","~(Ez)","~(mA)","~(Cw)","~(zA)","F(Y?)"])
C.bF2.prototype={
$1(d){var x=this.a
return this.b.$1(C.bF_(x.b,x.a.gMh()))},
$S(){return this.c.i("0/(mY)")}}
C.bF3.prototype={
$1(d){var x=this.a
return C.bF_(x.b,x.a.gMh())},
$S:z+6}
C.bhr.prototype={
$0(){var $async$$0=A.j(function(b0,b1){switch(b0){case 2:s=v
x=s.pop()
break
case 1:t.push(b1)
x=u}for(;;)switch(x){case 0:a4=r.a
a5=null
a8=A
a9="plugins.flutter.io/firebase_storage/taskEvent/"
x=3
return A.cE(a4.f,$async$$0,w)
case 3:a6=new a8.wn(a9+b1,B.em).a3C()
u=5
g=new A.lz(A.ig(a6,"stream",y.K),y.o)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cE(g.E(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.gY()
p=D.bU7[J.o(q,"taskState")]
if(p===B.Og){a4.c=!0
o=A.d2(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.xS}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.nY("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.N(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a_U()
a0=new C.MM(d,a0,p,a0)
a2=$.e9()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.aq(A.b1("Future already completed"))
f.i9(A.ou(m,null))}x=12
break}if(p===B.xS){a4.c=!0
a0=A.d2(J.o(q,"snapshot"),f,e)
a1=$.a_U()
j=new C.MM(d,a0,p,a0)
a0=$.e9()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.Ek||p===B.Ej||p===B.Of){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.xS}else a0=!1
x=a0?14:15
break
case 14:k=A.d2(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a_U()
a3=new C.MM(d,a0,p,a0)
a0=$.e9()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cE(A.jq(j),$async$$0,w)
case 16:case 15:if(p===B.Ek){a4.c=!0
f=a4.d
if(f!=null){e=a4.x
e===$&&A.b()
a4=f.a
if((a4.a&30)!==0)A.aq(A.b1("Future already completed"))
a4.mM(e)}x=12
break}x=11
break
case 12:s.push(10)
x=9
break
case 8:s=[5]
case 9:u=5
x=17
return A.cE(g.aL(),$async$$0,w)
case 17:x=s.pop()
break
case 10:u=2
x=7
break
case 5:u=4
a7=t.pop()
i=A.aa(a7)
h=A.bb(a7)
C.dwq(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cE(null,0,w)
case 2:return A.cE(t.at(-1),1,w)}})
var x=0,w=A.u2($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.u4(w)},
$S:1827}
C.bhp.prototype={
$1(d){return d.hd()},
$S:426}
C.bhq.prototype={
$1(d){return d.aL()},
$S:426}
C.bhs.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.dR(x,y.i)},
$S:1829}
C.d1y.prototype={
$1(d){return C.kQ(d.b,J.o(this.a,d.a))},
$S:178}
C.cII.prototype={
$0(){this.a.Q=!0},
$S:0}
C.cIH.prototype={
$0(){this.a.Q=!1},
$S:0}
C.cIJ.prototype={
$0(){this.a.ay=this.b},
$S:0}
C.cIK.prototype={
$0(){this.a.ch=this.b},
$S:0}
C.cIF.prototype={
$0(){var x,w,v,u=this
u.b.a.toString
x=u.c
w=y._
v=A.dK(u.a.a.ax,x,w)
return v==null?A.dK(u.d.gdC(),x,w):v},
$S:375}
C.cIG.prototype={
$0(){return A.aM(this.a,B.oP,y.w).w.a},
$S:404}
C.cID.prototype={
$0(){var x,w=this.a
if(!w.gdP().gdl()){x=w.gdP()
x=x.b&&B.h.f5(x.ghM(),A.m7())}else x=!1
if(x)w.gdP().ie()},
$S:0}
C.cIE.prototype={
$1(d){var x=this.a.a.go
x.toString
return this.b.b2P(x)},
$S:25}
C.cvQ.prototype={
$1(d){return d.a},
$S:224}
C.cvP.prototype={
$1(d){return d.b},
$S:224}
C.cvR.prototype={
$0(){var x=this.a,w=x.C
w.w=null
if(!x.b9){x=w.e
x===$&&A.b()
x=x.gbU()===B.cs}else x=!1
if(x){x=w.e
x===$&&A.b()
x.e_()}},
$S:0}
C.cvS.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n=this.a
if(n.y!=null&&n.aw.e!=null){x=n.b6
w=x.dx
if(w!=null){v=e.ap(0,this.b)
u=x.go===D.E4
if(u)t=B.Qe
else{t=n.ak
t===$&&A.b()}if(u)u=B.Qe
else{u=n.aD
u===$&&A.b()}s=n.Z
r=n.fs
q=n.cl
p=n.bk
o=n.fq
if(o.gaa(0))o=n.gW()
w.a39(d,v,t,u,s>0,n.aw,n,o,x,r,p,q)}}},
$S:42}
C.cIC.prototype={
$1(d){if(d.k(0,B.oH))return this.a.gh4().b.bH(0.1)
if(d.k(0,B.aZ))return this.a.gh4().b.bH(0.08)
if(d.k(0,B.b_))return this.a.gh4().b.bH(0.1)
return B.ah},
$S:12}
C.cpW.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cpX.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cpV.prototype={
$0(){var x,w,v,u,t,s,r,q=null,p=this.a,o=this.b,n=A.D(o.h(0,"prefix"))
if(n==null)n="REC"
p.x.sag(n)
n=A.D(o.h(0,"customTerms"))
if(n==null)n=""
p.y.sag(n)
n=A.D(o.h(0,"footerText"))
if(n==null)n="Thank you for your payment! \ud83d\udcda"
p.z.sag(n)
p.as=A.D(o.h(0,"stampUrl"))
n=A.b5(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.bc(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.bc(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.D(o.h(0,"watermarkUrl"))
n=A.b5(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.bc(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.ad(n==null?0.08:n,0.02,0.4)
n=A.bc(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.ad(n==null?0.88:n,0.1,0.98)
n=A.bc(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.D(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.D(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.ddN(A.D(o.h(0,"fontFamily")))
x=A.D(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.cH("FF"+x,q,16)
p.fx=A.bp(B.l.a1(w,24)&255,B.l.a1(w,16)&255,B.l.a1(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.dV(n,n.r,n.e,A.B(n).i("dV<1>"));s.E();){r=s.d
if(o.au(r))n.j(0,r,A.ir(o.h(0,r)))}p.Q=!1},
$S:0}
C.cq1.prototype={
$1(d){var x=null,w=A.a([A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.aKx,x,x,x,x,new C.cpZ(d),!1,x,x,x,x,x,x,x,x,D.cFm,x,x,x),A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.aUJ,x,x,x,x,new C.cq_(d),!1,x,x,x,x,x,x,x,x,B.Ez,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,B.Xd,x,x,x,x,new C.cq0(v,d),!1,x,x,x,x,x,x,x,x,D.cN4,x,x,x))
return A.er(!0,A.c5(B.a2,w,B.b4,B.a2,0,0),!0,!1,B.a9,!0,!0)},
$S:35}
C.cpZ.prototype={
$0(){A.a7(this.a,!1).R(B.iz)
return null},
$S:0}
C.cq_.prototype={
$0(){A.a7(this.a,!1).R(B.j8)
return null},
$S:0}
C.cq0.prototype={
$0(){A.a7(this.b,!1).R(null)
var x=this.a
x.u(new C.cpY(x))},
$S:0}
C.cpY.prototype={
$0(){return this.a.as=null},
$S:0}
C.cq2.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cq3.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cq4.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cqa.prototype={
$1(d){var x,w=null,v=A.a([A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.B2,w,w,w,w,new C.cq6(d),!1,w,w,w,w,w,w,w,w,B.OF,w,w,w),A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.wy,w,w,w,w,new C.cq7(d),!1,w,w,w,w,w,w,w,w,D.ctq,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,D.aLR,w,w,w,w,new C.cq8(d),!1,w,w,w,w,w,D.cHW,w,w,D.cvy,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.o1,w,w,w,w,new C.cq9(u,d),!1,w,w,w,w,w,w,w,w,D.cxP,w,w,w))
return A.er(!0,A.c5(B.a2,v,B.b4,B.a2,0,0),!0,!1,B.a9,!0,!0)},
$S:35}
C.cq6.prototype={
$0(){A.a7(this.a,!1).R("gallery")
return null},
$S:0}
C.cq7.prototype={
$0(){A.a7(this.a,!1).R("camera")
return null},
$S:0}
C.cq8.prototype={
$0(){A.a7(this.a,!1).R("use_library_logo")
return null},
$S:0}
C.cq9.prototype={
$0(){A.a7(this.b,!1).R(null)
var x=this.a
x.u(new C.cq5(x))},
$S:0}
C.cq5.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cqb.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cqc.prototype={
$0(){return this.a.k1=!0},
$S:0}
C.cqd.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cqe.prototype={
$0(){return this.a.k1=!1},
$S:0}
C.cqh.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cqi.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cqg.prototype={
$1(d){return this.aN6(d)},
aN6(d){var x=0,w=A.n(y.G),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:229}
C.cqL.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.anS(x)},
$S:1830}
C.cqM.prototype={
$1(d){var x=this.a
return x.u(new C.cqD(x))},
$S:8}
C.cqD.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cqN.prototype={
$1(d){var x=null,w=this.a,v=A.a3(w.fx.q(0,d)?B.B:B.ah,3),u=w.fx.q(0,d)?A.a([new A.b2(1,B.ab,d.m(0.5),B.X,8)],y.V):x,t=w.fx.q(0,d)?D.aPa:x
return A.f1(x,A.ks(t,x,B.bg,new A.x(d,x,v,x,u,x,B.ap),B.iV,x,36,D.aAZ,x,36),B.H,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cqC(w,d),x,x,x,x,x,x,!1,B.c4)},
$S:1831}
C.cqC.prototype={
$0(){var x=this.a
return x.u(new C.cqk(x,this.b))},
$S:0}
C.cqk.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cqY.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.aWo(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.u(new C.cqB(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cqB.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cr0.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.fM(x,x,A.c(d.b,x,x,x,x,w.boM(v,12,u?B.w:B.aT),x,x,x),x,x,new C.cqA(w,d),x,u,x,x,x)},
$S:1832}
C.cqA.prototype={
$1(d){var x=this.a
x.u(new C.cqj(x,this.b))},
$S:2}
C.cqj.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cr1.prototype={
$1(d){var x=this.a
return x.u(new C.cqz(x,d))},
$S:2}
C.cqz.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cr2.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q,p
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:p=u.a
p.u(new C.cqv(p))
try{r=p.as
r.toString
t=A.dcW(r,225)
p.u(new C.cqw(p,t))
if(p.c!=null)u.b.L(y.q).f.a2(D.cgq)}catch(o){s=A.aa(o)
if(p.c!=null)u.b.L(y.q).f.a2(A.aR(null,null,null,null,null,B.z,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null),null,B.L,null,null,null,null,null,null,null,null,null,null))}finally{if(p.c!=null)p.u(new C.cqx(p))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cqv.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cqw.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cqx.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cr3.prototype={
$0(){var x=this.a
return x.u(new C.cqu(x))},
$S:0}
C.cqu.prototype={
$0(){return this.a.as=null},
$S:0}
C.cr4.prototype={
$1(d){var x=this.a
return x.u(new C.cqt(x,d))},
$S:92}
C.cqt.prototype={
$0(){return this.a.ax=A.xH(B.l.S(this.b,1))},
$S:0}
C.cr5.prototype={
$1(d){var x=this.a
return x.u(new C.cqs(x,this.b))},
$S:2}
C.cqs.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cr6.prototype={
$1(d){var x=this.a
return x.u(new C.cqr(x,d))},
$S:92}
C.cqr.prototype={
$0(){return this.a.ay=A.xH(B.l.S(this.b,2))},
$S:0}
C.cqO.prototype={
$1(d){var x=this.a
return x.u(new C.cqq(x,d))},
$S:2}
C.cqq.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cqP.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.u(new C.cqK(q))
try{t=A.dcW(u.b,225)
q.u(new C.cqo(q,t))
if(q.c!=null)u.c.L(y.q).f.a2(D.cie)}catch(p){s=A.aa(p)
if(q.c!=null)u.c.L(y.q).f.a2(A.aR(null,null,null,null,null,B.z,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null),null,B.L,null,null,null,null,null,null,null,null,null,null))}finally{if(q.c!=null)q.u(new C.cqp(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cqK.prototype={
$0(){return this.a.k1=!0},
$S:0}
C.cqo.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cqp.prototype={
$0(){return this.a.k1=!1},
$S:0}
C.cqQ.prototype={
$0(){var x=this.a
return x.u(new C.cqJ(x))},
$S:0}
C.cqJ.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cqR.prototype={
$1(d){var x=this.a
return x.u(new C.cqI(x,d))},
$S:92}
C.cqI.prototype={
$0(){return this.a.cx=A.xH(B.l.S(this.b,2))},
$S:0}
C.cqS.prototype={
$1(d){var x=this.a
return x.u(new C.cqH(x,d))},
$S:92}
C.cqH.prototype={
$0(){return this.a.cy=A.xH(B.l.S(this.b,2))},
$S:0}
C.cqT.prototype={
$1(d){var x=this.a
return x.u(new C.cqG(x,d))},
$S:2}
C.cqG.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cqU.prototype={
$1(d){var x=this.a
return x.u(new C.cqF(x,d))},
$S:2}
C.cqF.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cqV.prototype={
$1(d){var x=this.a
return x.u(new C.cqE(x,d))},
$S:2}
C.cqE.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cqW.prototype={
$1(d){var x=this.a
return x.u(new C.cqy(x,d))},
$S:2}
C.cqy.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cqX.prototype={
$1(d){var x=this.a
return x.u(new C.cqn(x,d))},
$S:2}
C.cqn.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cqZ.prototype={
$1(d){var x=this.a
return x.u(new C.cqm(x))},
$S:8}
C.cqm.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cr_.prototype={
$1(d){var x=this.a
return x.u(new C.cql(x))},
$S:8}
C.cql.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cqf.prototype={
$3(d,e,f){var x=this.a
return A.bo(null,x,x)},
$S:1833};(function aliases(){var x=C.alB.prototype
x.aXK=x.bz
x.aXL=x.bl
x=C.alD.prototype
x.aXO=x.bz
x.aXP=x.bl
x=C.alL.prototype
x.aY_=x.t})();(function installTearOffs(){var x=a._static_1,w=a._instance_1u,v=a._instance_0u,u=a.installStaticTearOff
x(C,"e3t","Dn",13)
var t
w(t=C.aj2.prototype,"gbcH","bcI",3)
w(t,"gaco","acp",3)
w(t,"gacm","acn",3)
w(t,"gaZW","aZX",7)
w(t,"gbdy","bdz",5)
w(t,"gbe2","be3",5)
v(t=C.ZC.prototype,"gb8Y","a8z",0)
w(t,"gaco","acp",8)
w(t,"gbvs","bvt",9)
w(t,"gacm","acn",10)
w(t,"gbgL","bgM",11)
w(t,"gbgS","bgT",12)
w(t,"gd2","cF",1)
w(t,"gcA","cD",1)
w(t,"gd4","cE",1)
w(t,"gd1","cC",1)
v(t,"gbP0","bP1",0)
v(t,"gbM3","aHS",0)
v(t,"gbGY","aFu",0)
v(t=C.ahr.prototype,"gawM","Dc",2)
v(t,"gawN","Dd",2)
v(t,"gayv","Ii",2)
v(t,"gboN","OK",2)
u(C,"e3P",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$color$fontSize$height","$2$color$letterSpacing","$3$color$fontSize$height","$2$fontWeight$height","$3$color$fontSize$height","$1$fontFeatures"],["hM",function(){var s=null
return C.hM(s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,s,s,s,s,s,s,d,s,e,s,s,f,s,s,s,s,s)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,a0,a1){return C.hM(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,a0,null,a1)},function(d,e){var s=null
return C.hM(s,s,s,s,s,s,s,s,s,s,d,s,s,e,s,s,s,s,s)},function(d){var s=null
return C.hM(s,s,d,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hM(s,s,s,s,s,s,s,s,s,s,d,s,s,s,s,s,s,s,s)},function(d,e){var s=null
return C.hM(s,s,s,s,s,s,s,s,d,s,e,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e,f,g){var s=null
return C.hM(s,s,s,s,s,s,s,s,d,s,e,s,f,g,s,s,s,s,s)},function(d,e,f,g){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,s,s,f,g,s,s,s,s,s)},function(d,e){var s=null
return C.hM(s,s,d,s,s,s,s,s,s,s,s,s,e,s,s,s,s,s,s)},function(d,e){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,s,s,s,s,s,s,s,s,s)},function(d,e){var s=null
return C.hM(s,s,d,s,s,s,s,s,s,s,e,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hM(s,s,s,s,s,s,s,s,s,s,s,s,d,s,s,s,s,s,s)},function(d,e){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,s,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e){var s=null
return C.hM(s,s,d,s,s,s,s,s,s,s,e,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hM(s,s,s,s,s,s,s,s,d,s,s,s,s,s,s,s,s,s,s)},function(d,e){var s=null
return C.hM(s,s,s,s,s,s,s,s,d,s,e,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,s,s,s,s,s,s,d,s,e,s,f,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,f,s,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hM(s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,d,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,e,s,s,s,s,s,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e){var s=null
return C.hM(s,s,d,s,s,s,s,s,s,s,s,s,s,e,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e){var s=null
return C.hM(s,s,s,s,s,s,s,s,s,s,d,s,e,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hM(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d){var s=null
return C.hM(s,s,s,s,s,s,s,d,s,s,s,s,s,s,s,s,s,s,s)}],4,0)
u(C,"e3Q",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$color$fontSize$height","$2$color$letterSpacing","$3$color$fontSize$height","$2$fontWeight$height","$3$color$fontSize$height","$1$fontFeatures"],["hN",function(){var s=null
return C.hN(s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,s,s,s,s,s,s,d,s,e,s,s,f,s,s,s,s,s)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,a0,a1){return C.hN(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,a0,null,a1)},function(d,e){var s=null
return C.hN(s,s,s,s,s,s,s,s,s,s,d,s,s,e,s,s,s,s,s)},function(d){var s=null
return C.hN(s,s,d,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hN(s,s,s,s,s,s,s,s,s,s,d,s,s,s,s,s,s,s,s)},function(d,e){var s=null
return C.hN(s,s,s,s,s,s,s,s,d,s,e,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e,f,g){var s=null
return C.hN(s,s,s,s,s,s,s,s,d,s,e,s,f,g,s,s,s,s,s)},function(d,e,f,g){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,s,s,f,g,s,s,s,s,s)},function(d,e){var s=null
return C.hN(s,s,d,s,s,s,s,s,s,s,s,s,e,s,s,s,s,s,s)},function(d,e){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,s,s,s,s,s,s,s,s,s)},function(d,e){var s=null
return C.hN(s,s,d,s,s,s,s,s,s,s,e,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hN(s,s,s,s,s,s,s,s,s,s,s,s,d,s,s,s,s,s,s)},function(d,e){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,s,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e){var s=null
return C.hN(s,s,d,s,s,s,s,s,s,s,e,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hN(s,s,s,s,s,s,s,s,d,s,s,s,s,s,s,s,s,s,s)},function(d,e){var s=null
return C.hN(s,s,s,s,s,s,s,s,d,s,e,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,s,s,s,s,s,s,d,s,e,s,f,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,f,s,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hN(s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,d,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,e,s,s,s,s,s,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e){var s=null
return C.hN(s,s,d,s,s,s,s,s,s,s,s,s,s,e,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e){var s=null
return C.hN(s,s,s,s,s,s,s,s,s,s,d,s,e,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hN(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d){var s=null
return C.hN(s,s,s,s,s,s,s,d,s,s,s,s,s,s,s,s,s,s,s)}],4,0)
u(C,"e3R",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$color$fontSize$height","$2$color$letterSpacing","$3$color$fontSize$height","$2$fontWeight$height","$3$color$fontSize$height","$1$fontFeatures"],["hS",function(){var s=null
return C.hS(s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,s,s,s,s,s,s,d,s,e,s,s,f,s,s,s,s,s)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,a0,a1){return C.hS(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,a0,null,a1)},function(d,e){var s=null
return C.hS(s,s,s,s,s,s,s,s,s,s,d,s,s,e,s,s,s,s,s)},function(d){var s=null
return C.hS(s,s,d,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hS(s,s,s,s,s,s,s,s,s,s,d,s,s,s,s,s,s,s,s)},function(d,e){var s=null
return C.hS(s,s,s,s,s,s,s,s,d,s,e,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e,f,g){var s=null
return C.hS(s,s,s,s,s,s,s,s,d,s,e,s,f,g,s,s,s,s,s)},function(d,e,f,g){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,s,s,f,g,s,s,s,s,s)},function(d,e){var s=null
return C.hS(s,s,d,s,s,s,s,s,s,s,s,s,e,s,s,s,s,s,s)},function(d,e){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,s,s,s,s,s,s,s,s,s)},function(d,e){var s=null
return C.hS(s,s,d,s,s,s,s,s,s,s,e,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hS(s,s,s,s,s,s,s,s,s,s,s,s,d,s,s,s,s,s,s)},function(d,e){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,s,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e){var s=null
return C.hS(s,s,d,s,s,s,s,s,s,s,e,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hS(s,s,s,s,s,s,s,s,d,s,s,s,s,s,s,s,s,s,s)},function(d,e){var s=null
return C.hS(s,s,s,s,s,s,s,s,d,s,e,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,s,s,s,s,s,s,d,s,e,s,f,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,s,s,e,s,s,f,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,f,s,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d){var s=null
return C.hS(s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,d,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,e,s,s,s,s,s,s,f,s,s,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e){var s=null
return C.hS(s,s,d,s,s,s,s,s,s,s,s,s,s,e,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d,e){var s=null
return C.hS(s,s,s,s,s,s,s,s,s,s,d,s,e,s,s,s,s,s,s)},function(d,e,f){var s=null
return C.hS(s,s,d,s,s,s,s,s,e,s,s,s,f,s,s,s,s,s,s)},function(d){var s=null
return C.hS(s,s,s,s,s,s,s,d,s,s,s,s,s,s,s,s,s,s,s)}],4,0)})();(function inheritance(){var x=a.mixinHard,w=a.mixin,v=a.inherit,u=a.inheritMany
v(C.Tb,A.arh)
u(A.Y,[C.a8l,C.aAq,C.zC,C.Mj,C.Gc,C.TZ,C.a5_,C.U3,C.a55,C.a50,C.b6H,C.bCg,C.bCh,C.aVI,C.bCe,C.c1n,C.ctq])
u(A.mb,[C.bF2,C.bF3,C.bhp,C.bhq,C.bhs,C.d1y,C.cIE,C.cvQ,C.cvP,C.cIC,C.cq1,C.cqa,C.cqg,C.cqM,C.cqN,C.cr0,C.cqA,C.cr1,C.cr4,C.cr5,C.cr6,C.cqO,C.cqR,C.cqS,C.cqT,C.cqU,C.cqV,C.cqW,C.cqX,C.cqZ,C.cr_,C.cqf])
v(C.aB8,C.aAq)
v(C.a63,A.ark)
v(C.auv,A.x0)
v(C.bho,A.aAr)
u(A.oB,[C.bhr,C.cII,C.cIH,C.cIJ,C.cIK,C.cIF,C.cIG,C.cID,C.cvR,C.cpW,C.cpX,C.cpV,C.cpZ,C.cq_,C.cq0,C.cpY,C.cq2,C.cq3,C.cq4,C.cq6,C.cq7,C.cq8,C.cq9,C.cq5,C.cqb,C.cqc,C.cqd,C.cqe,C.cqh,C.cqi,C.cqD,C.cqC,C.cqk,C.cqY,C.cqB,C.cqj,C.cqz,C.cr2,C.cqv,C.cqw,C.cqx,C.cr3,C.cqu,C.cqt,C.cqs,C.cqr,C.cqq,C.cqP,C.cqK,C.cqo,C.cqp,C.cqQ,C.cqJ,C.cqI,C.cqH,C.cqG,C.cqF,C.cqE,C.cqy,C.cqn,C.cqm,C.cql])
v(C.bhf,C.bho)
v(C.MM,A.mY)
u(A.IR,[C.yI,C.cIL,C.bCf,C.ZR,C.I4])
v(C.cmd,A.WX)
v(C.aae,A.ak)
v(C.alL,A.ap)
v(C.aj2,C.alL)
u(A.a5v,[C.aMB,C.aON])
u(A.ar,[C.alB,C.alD])
v(C.ZC,C.alB)
u(A.oC,[C.cvS,C.cqL])
v(C.xs,A.dG)
v(C.aLd,C.alD)
u(A.WL,[C.cIA,C.cIB])
v(C.aLx,C.bCh)
v(C.btN,C.aLx)
v(C.btM,C.bCg)
u(C.bCe,[C.btL,C.b0L,C.btO,C.btK,C.axa])
v(C.Hf,A.oD)
v(C.ahr,A.nR)
x(C.alB,A.Hp)
x(C.alD,A.Hp)
x(C.alL,A.hD)
w(C.aLx,C.aVI)})()
A.vI(b.typeUniverse,JSON.parse('{"aAq":{"au":["zC"]},"aB8":{"au":["zC"]},"auv":{"x0":[]},"MM":{"mY":[]},"aae":{"ak":[],"v":[]},"xs":{"dG":[]},"aj2":{"ap":["aae"]},"aMB":{"bB":[],"v":[]},"ZC":{"ar":[],"an":[],"bC":[]},"aON":{"bB":[],"v":[]},"aLd":{"ar":[],"an":[],"bC":[]},"dRT":{"fX":[],"cK":[],"cs":[],"v":[]},"Hf":{"ak":[],"v":[]},"ahr":{"ap":["Hf"]}}'))
var y=(function rtii(){var x=A.az
return{E:x("dT<dG>"),P:x("cA<hI?>"),U:x("cA<af<f,@>?>"),J:x("i3<Y?>"),d:x("h1<xs>"),a:x("ut"),g:x("lh"),I:x("oI"),L:x("c9"),O:x("cF<Ow,dG>"),r:x("bK"),D:x("kD"),b:x("Ma"),Y:x("yI"),V:x("a2<b2>"),c:x("a2<T>"),R:x("a2<lO>"),v:x("a2<iS>"),e:x("a2<al>"),p:x("a2<v>"),k:x("a2<~(dT<dG>)>"),B:x("c7<ap<ak>>"),j:x("Q<@>"),W:x("Q<Y?>"),f:x("af<@,@>"),F:x("X<T,v>"),w:x("mK"),K:x("Y"),m:x("dD<~(dT<dG>)>"),Z:x("za"),S:x("dRT"),N:x("f"),h:x("zC"),i:x("mY"),t:x("bF<am>"),u:x("lY"),G:x("e7"),l:x("v"),C:x("fK"),s:x("cz<al?>"),M:x("bA<mY>"),y:x("IM"),x:x("aN<mY>"),Q:x("ZC"),q:x("ql"),o:x("lz<@>"),cB:x("a8"),z:x("@"),bL:x("F"),_:x("T?"),d0:x("TZ?"),cX:x("Gc?"),A:x("Q<Y?>?"),n:x("af<Y?,Y?>?"),at:x("i4?"),X:x("Y?"),T:x("f?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aqH=new C.b0L()
D.arr=new C.axa()
D.Ri=new C.btK()
D.Rj=new C.btL()
D.Rk=new C.btN()
D.arS=new C.c1n()
D.Rw=new C.cmd()
D.as6=new C.ctq()
D.aVh=new A.y(B.AN,36,B.aJ,null,null)
D.asE=new A.d5(B.a4,null,null,D.aVh,null)
D.aO9=new A.y(B.Wi,36,B.aJ,null,null)
D.asO=new A.d5(B.a4,null,null,D.aO9,null)
D.ayK=new A.md(28,null,null,null,null,null)
D.aAZ=new A.aj(0,0,10,0)
D.aBd=new A.aj(0,5,8,0)
D.aDh=new A.aj(8,7,8,7)
D.aHQ=new A.a1(62848,"MaterialIcons",null,!1)
D.aJq=new A.a1(983528,"MaterialIcons",null,!1)
D.aGl=new A.a1(57648,"MaterialIcons",null,!1)
D.aKx=new A.y(D.aGl,null,null,null,null)
D.aLR=new A.y(B.t0,null,B.bw,null,null)
D.aPa=new A.y(B.mM,18,B.B,null,null)
D.aRV=new A.y(B.X2,null,null,null,null)
D.aT9=new A.y(B.nZ,16,B.bw,null,null)
D.YM=new A.y(B.J8,10,B.B,null,null)
D.aGN=new A.a1(58554,"MaterialIcons",null,!1)
D.aUJ=new A.y(D.aGN,null,null,null,null)
D.aXT=new A.aZ(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.aGz=new A.a1(58044,"MaterialIcons",null,!1)
D.aV4=new A.y(D.aGz,null,null,null,null)
D.aZf=new A.aZ(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aV4,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.aZo=new C.yI(0,"paused")
D.aZp=new C.yI(1,"running")
D.aZq=new C.yI(2,"success")
D.aZr=new C.yI(3,"canceled")
D.aZs=new C.yI(4,"error")
D.bKK=x([D.aZo,D.aZp,D.aZq,D.aZr,D.aZs],A.az("a2<yI>"))
D.cac=new A.bf(-12,"-12\xb0 (Authentic)")
D.ca9=new A.bf(0,"0\xb0 (Straight)")
D.c9S=new A.bf(-20,"-20\xb0 (Tilt)")
D.c9N=new A.bf(12,"+12\xb0 (Right)")
D.bMb=x([D.cac,D.ca9,D.c9S,D.c9N],A.az("a2<+(am,f)>"))
D.bU7=x([B.Of,B.Ej,B.Ek,B.xS,B.Og],A.az("a2<Cx>"))
D.cVh=new C.ZR(1,"left")
D.al6=new C.xs(D.cVh)
D.cVg=new C.ZR(0,"right")
D.al5=new C.xs(D.cVg)
D.bZi=new A.cF([B.op,D.al6,B.oq,D.al5],y.O)
D.cVi=new C.ZR(2,"up")
D.cTa=new C.xs(D.cVi)
D.cVj=new C.ZR(3,"down")
D.cTb=new C.xs(D.cVj)
D.bZA=new A.cF([B.os,D.cTa,B.or,D.cTb,B.op,D.al6,B.oq,D.al5],y.O)
D.aD3=new A.aj(4,0,0,8)
D.cEb=new A.e("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.l0,null,null,null,null,null,null,null,null)
D.c2x=new A.S(D.aD3,D.cEb,null)
D.afK=new C.btM(null)
D.Nw=new C.I4(0,"onlyForDiscrete")
D.agD=new C.I4(1,"onlyForContinuous")
D.agE=new C.I4(2,"always")
D.agF=new C.I4(3,"onDrag")
D.E4=new C.I4(4,"alwaysVisible")
D.agG=new C.I4(5,"never")
D.cfU=new A.cP(null,120,null,null)
D.cg4=new C.bCf(0,"tapAndSlide")
D.cwZ=new A.e("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cgq=new A.bI(D.cwZ,B.V,null,null,null,null,null,null,null,null,null,null,null,B.L,!1,null,null,null,B.z,null)
D.cME=new A.e("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cgU=new A.bI(D.cME,B.V,null,null,null,null,null,null,B.aa,null,null,null,null,B.L,!1,null,null,null,B.z,null)
D.cLY=new A.e("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cie=new A.bI(D.cLY,B.V,null,null,null,null,null,null,null,null,null,null,null,B.L,!1,null,null,null,B.z,null)
D.ctq=new A.e("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.cuh=new A.e("Show Helpline & Email",null,B.iH,null,null,null,null,null,null,null,null)
D.cui=new A.e("Stamp Rotation Angle",null,B.kt,null,null,null,null,null,null,null,null)
D.cv6=new A.e("Renders transparent high-res logo alongside title",null,B.dm,null,null,null,null,null,null,null,null)
D.cvy=new A.e("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.cwk=new A.e("Show Terms & Conditions",null,B.iH,null,null,null,null,null,null,null,null)
D.cxK=new A.e("Presets: ",null,B.oz,null,null,null,null,null,null,null,null)
D.cxP=new A.e("Remove Custom Watermark",null,B.jS,null,null,null,null,null,null,null,null)
D.cyG=new A.e("Background Watermark Logo",null,B.hM,null,null,null,null,null,null,null,null)
D.czf=new A.e("Show Library Logo in Header",null,B.iH,null,null,null,null,null,null,null,null)
D.czq=new A.e("Show Allocated Seat & Hall",null,B.iH,null,null,null,null,null,null,null,null)
D.cA5=new A.e("A4 Full Sheet",null,B.Et,null,null,null,null,null,null,null,null)
D.cAX=new A.e("Watermark Faintness / Opacity",null,B.kt,null,null,null,null,null,null,null,null)
D.clQ=new A.R(!0,B.bw,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cBc=new A.e("Revert to Main Logo",null,D.clQ,null,null,null,null,null,null,null,null)
D.cCI=new A.e("Prints assigned seat number (e.g. Seat #2 (Cozy Hall))",null,B.dm,null,null,null,null,null,null,null,null)
D.cDU=new A.e("Includes non-refundable policy and silent decorum rules",null,B.dm,null,null,null,null,null,null,null,null)
D.cEY=new A.e("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.dS,null,null,null,null,null,null,null,null)
D.cFm=new A.e("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.cHg=new A.e("Includes authorized signature line below the official seal",null,B.dm,null,null,null,null,null,null,null,null)
D.cHW=new A.e("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.cIJ=new A.e("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.ajS=new A.e("Auto-Remove Paper Background",null,B.bV,null,null,null,null,null,null,null,null)
D.cKY=new A.e("Remove Stamp",null,B.OA,null,null,null,null,null,null,null,null)
D.cMl=new A.e("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.oz,null,null,null,null,null,null,null,null)
D.cN4=new A.e("Remove Stamp",null,B.jS,null,null,null,null,null,null,null,null)
D.cNm=new A.e("Watermark Size / Coverage",null,B.kt,null,null,null,null,null,null,null,null)
D.cOd=new A.e("Show Authorized Signatory Line",null,B.iH,null,null,null,null,null,null,null,null)
D.aka=new A.e("Receipt Template",null,null,null,null,null,null,null,null,null,null)
D.cP5=new A.e("Prints official helpline and reception email under title",null,B.dm,null,null,null,null,null,null,null,null)
D.cPk=new A.e("Stamp Size / Scale",null,B.kt,null,null,null,null,null,null,null,null)
D.cRo=A.c3("Tb")
D.cRM=A.c3("a8l")
D.cRU=A.c3("zC")
D.cS9=A.c3("xs")
D.cWR=new C.cIL(0,"material")})();(function staticFields(){$.dcu=A.I(y.N,A.az("Tb"))
$.dNm=A.I(y.N,A.az("a63"))
$.doR=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eaF","dif",()=>new C.b6H(B.d.gc7("")?".":""))})()};
(a=>{a["xHPelqi8NzN2P6G3WqwLkqkQJqs="]=a.current})($__dart_deferred_initializers__);