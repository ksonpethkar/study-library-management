((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,E,C={
e5b(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.dQX("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.dQX("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.d.aP(s,"gs://"))w=B.d.ik(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dwD.aq(v)){t=$.dwD.h(0,v)
t.toString
return t}u=new C.Uw(d,w,t,"plugins.flutter.io/firebase_storage")
$.dwD.j(0,v,u)
return u},
dQX(d){throw A.u(A.e53("no-bucket",d,"firebase_storage",null))},
aab(d,e){A.C(e,$.dud(),!0)
return new C.aaa(e,d)},
bLF(d,e){A.C(e,$.a1s(),!0)
return new C.Aw(e,d)},
Uw:function Uw(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
aaa:function aaa(d,e){this.a=d
this.b=e},
aGl:function aGl(){},
bLI:function bLI(d,e,f){this.a=d
this.b=e
this.c=f},
bLJ:function bLJ(d){this.a=d},
aH3:function aH3(d,e){this.a=d
this.b=e},
Aw:function Aw(d,e){this.a=d
this.b=e},
e7F(d){return new C.Vo(d.a,d.b,d.c,d.d,d.e,d.f)},
a7S:function a7S(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dJO(d,e){var x=A.dyc(e),w=$.dud()
x=new C.aAo(x,d)
$.e1().j(0,x,w)
return x},
aAo:function aAo(d,e){this.a=d
this.b=e},
e7H(d,e,f,g,h){var x,w,v=e.b
v=$.dCN().a7B(new C.Nz(e.gho().a.a,null,v),new C.Hi(v,f,"putData"),g,C.e7F(h),d)
x=$.duf()
w=new C.bqg(v,e)
$.e1().j(0,w,x)
w.b74(d,e,f,v)
return w},
bqr:function bqr(){},
bqu:function bqu(d,e){this.a=d
this.b=e},
bqs:function bqs(){},
bqt:function bqt(){},
bqv:function bqv(d){this.a=d},
bqg:function bqg(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
e7J(d,e,f){var x=$.a1s(),w=new C.O1(d,f,e,f)
$.e1().j(0,w,x)
return w},
O1:function O1(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
dQ0(d,e,f){var x,w,v,u=null
if(d==null)throw A.u(A.mM("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aT(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bd(w)
v=A.E(x.h(d,1))
throw A.u(A.mM(w,x.h(d,2),v,u))}else if(x.gcJ(d)&&x.h(d,0)==null)throw A.u(A.mM("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.dl(d)},
le(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.a9(d)===J.a9(e)&&A.Ns(d,0,y.z).hd(0,new C.dl4(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gH(d)!==e.gH(e))return!1
for(x=d.gf0(),x=x.gad(x);x.F();){w=x.gZ()
u=e.gf0()
u=u.gad(u)
t=w.a
for(;;){if(!u.F()){v=!1
break}s=u.gZ()
if(C.le(t,s.a))if(C.le(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
Ev(d){var x,w,v
if(y.j.b(d))return A.br(J.ew(d,C.epF(),y.X))
if(y.f.b(d)){for(x=d.gf0(),x=x.gad(x),w=0;x.F();){v=x.gZ()
w+=(C.Ev(v.a)*31^C.Ev(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gJ(9221120237041091e3)
if(x&&d===0)return B.j.gJ(0)
return J.aI(d)},
dl4:function dl4(d){this.a=d},
zD:function zD(d,e){this.a=d
this.b=e},
Nz:function Nz(d,e,f){this.a=d
this.b=e
this.c=f},
Hi:function Hi(d,e,f){this.a=d
this.b=e
this.c=f},
Vj:function Vj(d){this.a=d},
a6I:function a6I(d,e){this.a=d
this.b=e},
Vo:function Vo(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a6O:function a6O(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a6J:function a6J(d,e,f){this.a=d
this.b=e
this.c=f},
cx7:function cx7(){},
bfw:function bfw(d){this.b=d},
ear(){return new C.Ij(null)},
Ij:function Ij(d){this.a=d},
ajx:function ajx(d,e,f,g,h){var _=this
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
_.k3=_.k2=_.k1=_.id=_.go=!1
_.d=$
_.c=_.a=null},
cAQ:function cAQ(d){this.a=d},
cAR:function cAR(d){this.a=d},
cAP:function cAP(d,e){this.a=d
this.b=e},
cAW:function cAW(d){this.a=d},
cAT:function cAT(d){this.a=d},
cAU:function cAU(d){this.a=d},
cAV:function cAV(d,e){this.a=d
this.b=e},
cAS:function cAS(d){this.a=d},
cAX:function cAX(d){this.a=d},
cAY:function cAY(d,e){this.a=d
this.b=e},
cAZ:function cAZ(d){this.a=d},
cB4:function cB4(d,e){this.a=d
this.b=e},
cB0:function cB0(d){this.a=d},
cB1:function cB1(d){this.a=d},
cB2:function cB2(d){this.a=d},
cB3:function cB3(d,e){this.a=d
this.b=e},
cB_:function cB_(d){this.a=d},
cB5:function cB5(d,e){this.a=d
this.b=e},
cB6:function cB6(d){this.a=d},
cB7:function cB7(d,e){this.a=d
this.b=e},
cB8:function cB8(d){this.a=d},
cBb:function cBb(d){this.a=d},
cBc:function cBc(d){this.a=d},
cBa:function cBa(d){this.a=d},
cBI:function cBI(d){this.a=d},
cBJ:function cBJ(d){this.a=d},
cBA:function cBA(d){this.a=d},
cBK:function cBK(d){this.a=d},
cBz:function cBz(d,e){this.a=d
this.b=e},
cBV:function cBV(d,e){this.a=d
this.b=e},
cBx:function cBx(d){this.a=d},
cBy:function cBy(d){this.a=d},
cC_:function cC_(d){this.a=d},
cBw:function cBw(d,e){this.a=d
this.b=e},
cBe:function cBe(d,e){this.a=d
this.b=e},
cC0:function cC0(d,e){this.a=d
this.b=e},
cBv:function cBv(d,e){this.a=d
this.b=e},
cC1:function cC1(d){this.a=d},
cBu:function cBu(d,e){this.a=d
this.b=e},
cBd:function cBd(d,e){this.a=d
this.b=e},
cC2:function cC2(d){this.a=d},
cBt:function cBt(d,e){this.a=d
this.b=e},
cC3:function cC3(d,e){this.a=d
this.b=e},
cBp:function cBp(d){this.a=d},
cBq:function cBq(d,e){this.a=d
this.b=e},
cBr:function cBr(d){this.a=d},
cC4:function cC4(d){this.a=d},
cBo:function cBo(d){this.a=d},
cC5:function cC5(d){this.a=d},
cBn:function cBn(d,e){this.a=d
this.b=e},
cBL:function cBL(d,e){this.a=d
this.b=e},
cBm:function cBm(d,e){this.a=d
this.b=e},
cBM:function cBM(d){this.a=d},
cBl:function cBl(d,e){this.a=d
this.b=e},
cBN:function cBN(d){this.a=d},
cBk:function cBk(d,e){this.a=d
this.b=e},
cBO:function cBO(d,e,f){this.a=d
this.b=e
this.c=f},
cBH:function cBH(d){this.a=d},
cBi:function cBi(d,e){this.a=d
this.b=e},
cBj:function cBj(d){this.a=d},
cBP:function cBP(d){this.a=d},
cBG:function cBG(d){this.a=d},
cBQ:function cBQ(d){this.a=d},
cBF:function cBF(d,e){this.a=d
this.b=e},
cBR:function cBR(d){this.a=d},
cBE:function cBE(d,e){this.a=d
this.b=e},
cBS:function cBS(d){this.a=d},
cBD:function cBD(d,e){this.a=d
this.b=e},
cBT:function cBT(d){this.a=d},
cBC:function cBC(d,e){this.a=d
this.b=e},
cBU:function cBU(d){this.a=d},
cBB:function cBB(d,e){this.a=d
this.b=e},
cBW:function cBW(d){this.a=d},
cBs:function cBs(d,e){this.a=d
this.b=e},
cBX:function cBX(d){this.a=d},
cBh:function cBh(d,e){this.a=d
this.b=e},
cBY:function cBY(d){this.a=d},
cBg:function cBg(d){this.a=d},
cBZ:function cBZ(d){this.a=d},
cBf:function cBf(d){this.a=d},
cB9:function cB9(d){this.a=d},
dRn(d,e){if(!y.L.b(d)||!(d instanceof A.qB))A.oA(d,e)
A.oA(new A.nU("firebase_storage",d.b,d.a,null),e)},
emL(d,e,f){var x=A.p6(d,e),w=new A.aS($.b_,f.i("aS<0>"))
w.ne(x)
return w},
hP(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KC(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.N([B.r_,new A.bX("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.nK,new A.bX("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.nL,new A.bX("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.nM,new A.bX("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.nN,new A.bX("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.nO,new A.bX("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.nP,new A.bX("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.p5,new A.bX("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.r6,new A.bX("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xt,new A.bX("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.r0,new A.bX("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.r1,new A.bX("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.r2,new A.bX("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.r3,new A.bX("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.r4,new A.bX("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.r5,new A.bX("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.uc,new A.bX("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xu,new A.bX("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hQ(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KC(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.N([B.r_,new A.bX("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.nK,new A.bX("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.nL,new A.bX("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.nM,new A.bX("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.nN,new A.bX("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.nO,new A.bX("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.nP,new A.bX("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.p5,new A.bX("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.r6,new A.bX("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xt,new A.bX("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.r0,new A.bX("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.r1,new A.bX("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.r2,new A.bX("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.r3,new A.bX("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.r4,new A.bX("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.r5,new A.bX("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.uc,new A.bX("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xu,new A.bX("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
hV(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KC(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.N([B.r_,new A.bX("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.nK,new A.bX("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.nL,new A.bX("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.nM,new A.bX("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.nN,new A.bX("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.nO,new A.bX("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.nP,new A.bX("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xt,new A.bX("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.r0,new A.bX("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.r1,new A.bX("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.r2,new A.bX("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.r3,new A.bX("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.r4,new A.bX("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.r5,new A.bX("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D
J=c[1]
A=c[0]
B=c[2]
E=c[26]
C=a.updateHolder(c[5],C)
D=c[31]
C.Uw.prototype={
q(d,e){if(e==null)return!1
return e instanceof C.Uw&&e.d.a.a===this.d.a.a&&e.e===this.e},
gJ(d){return A.aM(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.doS.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.aaa.prototype={
gdi(){return B.h.gal(this.a.a.a.split("/"))},
bKe(d){var x,w
if(d.e!=null)return d
x=B.h.gal(this.a.a.a.split("/"))
w=$.dum().aoh(x,null)
if(w==null)return d
return new A.XZ(d.a,d.b,d.c,d.d,w,d.f)},
q(d,e){if(e==null)return!1
return e instanceof C.aaa&&e.a.a.a===this.a.a.a&&e.b.q(0,this.b)},
gJ(d){return A.aM(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dpg.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aGl.prototype={
oZ(d,e){return this.bNa(d,e)},
cY(d){return this.oZ(d,null)},
bNa(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$oZ=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHz().oZ(d,e),$async$oZ)
case 3:v=C.bLF(u.b,t.gON())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$oZ,w)},
ey(d,e,f){return this.a.gHz().ey(new C.bLI(this,d,f),e,f)},
br(d,e){return this.ey(d,null,e)},
ju(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$ju=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHz().ju(d),$async$ju)
case 3:v=C.bLF(u.b,t.gON())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$ju,w)},
lD(d,e){return this.a.gHz().br(new C.bLJ(this),y.h).lD(d,e)},
hO(d){return this.lD(d,null)},
$iat:1}
C.aH3.prototype={}
C.Aw.prototype={
q(d,e){var x,w
if(e==null)return!1
if(e instanceof C.Aw){x=e.b
w=this.b
x=C.aab(x,e.a.gO()).q(0,C.aab(w,this.a.gO()))&&x.q(0,w)}else x=!1
return x},
gJ(d){var x=this.b
return A.aM(x,C.aab(x,this.a.gO()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dpo.p(0)+"(ref: "+C.aab(this.b,x.gO()).p(0)+", state: "+x.gbk().p(0)+")"}}
C.a7S.prototype={
aOi(d,e){var x,w=d.a.a+"|"+e,v=$.e7E,u=v.h(0,w)
if(u==null){u=$.b_i()
x=new C.a7S(12e4,6e5,6e5,d,e)
$.e1().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
aqj(d){return C.dJO(this,d)}}
C.aAo.prototype={
gc03(){var x=this.b
return new C.Nz(x.gho().a.a,null,x.b)},
gc04(){var x=this.a.a
return new C.Hi(this.b.b,x,B.h.gal(x.split("/")))},
uY(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$uY=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dCN().a7A(s.gc03(),s.gc04()),$async$uY)
case 7:r=e
v=r
x=1
break
u=2
x=6
break
case 4:u=3
n=t.pop()
q=A.ad(n)
p=A.bm(n)
C.dRn(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$uY,w)},
apK(d,e){var x=$.dJK
$.dJK=x+1
return C.e7H(x,this.b,this.a.a,d,e)}}
C.bqr.prototype={
b74(d,e,f,g){var x=this,w=new C.bqu(x,f).$0()
x.e=A.ib(w,new C.bqs(),new C.bqt(),A.D(w).i("aQ.T"))
x.x=C.e7J(x.w,B.GM,A.N(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gON(){var x=this.x
x===$&&A.b()
return x},
gHz(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHz=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e5(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.emL(t,A.pG(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gal(0).cY(new C.bqv(u))
t=u.d
v=(t==null?u.d=new A.bJ(new A.aS($.b_,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHz,w)}}
C.bqg.prototype={}
C.O1.prototype={
gO(){return C.dJO(this.c,this.d.h(0,"path"))}}
C.zD.prototype={
V(){return"InternalStorageTaskState."+this.b}}
C.Nz.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.Nz)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.le(x.a,e.a)&&C.le(x.b,e.b)&&C.le(x.c,e.c)},
gJ(d){var x=this,w=[A.ab(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Ev(w)}}
C.Hi.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.Hi)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.le(x.a,e.a)&&C.le(x.b,e.b)&&C.le(x.c,e.c)},
gJ(d){var x=this,w=[A.ab(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Ev(w)},
gdi(){return this.c}}
C.Vj.prototype={
q(d,e){if(e==null)return!1
if(!(e instanceof C.Vj)||A.ab(e)!==A.ab(this))return!1
if(this===e)return!0
return C.le(this.a,e.a)},
gJ(d){var x=[A.ab(this)]
B.h.B(x,[this.a])
return C.Ev(x)}}
C.a6I.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a6I)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.le(x.a,e.a)&&C.le(x.b,e.b)},
gJ(d){var x=[A.ab(this)]
B.h.B(x,[this.a,this.b])
return C.Ev(x)}}
C.Vo.prototype={
R2(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.Vo)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.le(x.a,e.a)&&C.le(x.b,e.b)&&C.le(x.c,e.c)&&C.le(x.d,e.d)&&C.le(x.e,e.e)&&C.le(x.f,e.f)},
gJ(d){var x=[A.ab(this)]
B.h.B(x,this.R2())
return C.Ev(x)}}
C.a6O.prototype={
R2(){var x=this
return[x.a,x.b,x.c,x.d]},
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a6O)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.le(x.a,e.a)&&C.le(x.b,e.b)&&C.le(x.c,e.c)&&C.le(x.d,e.d)},
gJ(d){var x=[A.ab(this)]
B.h.B(x,this.R2())
return C.Ev(x)}}
C.a6J.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a6J)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.le(x.a,e.a)&&C.le(x.b,e.b)&&C.le(x.c,e.c)},
gJ(d){var x=this,w=[A.ab(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Ev(w)}}
C.cx7.prototype={
cX(d,e){var x=this
if(A.fp(e)){d.cU(4)
d.Ay(e)}else if(e instanceof C.zD){d.cU(129)
x.cX(d,e.a)}else if(e instanceof C.Nz){d.cU(130)
x.cX(d,[e.a,e.b,e.c])}else if(e instanceof C.Hi){d.cU(131)
x.cX(d,[e.a,e.b,e.c])}else if(e instanceof C.Vj){d.cU(132)
x.cX(d,[e.a])}else if(e instanceof C.a6I){d.cU(133)
x.cX(d,[e.a,e.b])}else if(e instanceof C.Vo){d.cU(134)
x.cX(d,e.R2())}else if(e instanceof C.a6O){d.cU(135)
x.cX(d,e.R2())}else if(e instanceof C.a6J){d.cU(136)
x.cX(d,[e.a,e.b,e.c])}else x.EB(d,e)},
nz(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.cn(p.ex(e))
return x==null?null:D.bXK[x]
case 130:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aT(w)
u=v.h(w,0)
u.toString
A.bd(u)
t=A.E(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.Nz(u,t,A.bd(w))
case 131:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aT(w)
u=v.h(w,0)
u.toString
A.bd(u)
t=v.h(w,1)
t.toString
A.bd(t)
w=v.h(w,2)
w.toString
return new C.Hi(u,t,A.bd(w))
case 132:w=p.ex(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.Vj(w==null?null:w.ia(0,y.T,y.X))
case 133:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aT(w)
u=v.h(w,0)
u.toString
return new C.a6I(A.cy(u),A.E(v.h(w,1)))
case 134:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aT(w)
u=A.E(v.h(w,0))
t=A.E(v.h(w,1))
s=A.E(v.h(w,2))
r=A.E(v.h(w,3))
q=A.E(v.h(w,4))
w=y.n.a(v.h(w,5))
if(w==null)w=null
else{v=y.T
v=w.ia(0,v,v)
w=v}return new C.Vo(u,t,s,r,q,w)
case 135:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aT(w)
u=v.h(w,0)
u.toString
A.cy(u)
t=y.S.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a6O(u,t,s,A.cy(w))
case 136:w=p.ex(e)
w.toString
v=y.W
v.a(w)
u=J.aT(w)
t=u.h(w,0)
t.toString
s=y.w
t=J.iP(v.a(t),s)
r=A.E(u.h(w,1))
w=u.h(w,2)
w.toString
return new C.a6J(t,r,J.iP(v.a(w),s))
default:return p.J1(d,e)}}}
C.bfw.prototype={
a7A(d,e){return this.c17(d,e)},
c17(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a7A=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.ig(t,D.UB,null,y.I).hu([d,e]),$async$a7A)
case 3:s=r.dQ0(q.a(g),t,!1)
s.toString
v=A.bd(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a7A,w)},
a7B(d,e,f,g,h){return this.c18(d,e,f,g,h)},
c18(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a7B=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.ig(t,D.UB,null,y.I).hu([d,e,f,g,h]),$async$a7B)
case 3:s=r.dQ0(q.a(j),t,!1)
s.toString
v=A.bd(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a7B,w)}}
C.Ij.prototype={
ab(){var x=A.N(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.ax()
return new C.ajx(x,new A.ay(new A.b0("REC",B.ap,B.ad),w),new A.ay(B.au,w),new A.ay(new A.b0("Thank you for your payment! \ud83d\udcda",B.ap,B.ad),w),B.kd)}}
C.ajx.prototype={
aw(){this.aH()
this.QY()},
u(){var x=this,w=x.x,v=w.W$=$.ax()
w.a_$=0
w=x.y
w.W$=v
w.a_$=0
w=x.z
w.W$=v
w.a_$=0
x.aA()},
QY(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$QY=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gO()
k=$.aA()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.cw(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h4(B.j8,null,y.z),$async$QY)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.cw(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.dg():o
case 4:if(i.length===0){r.t(new C.cAQ(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.K():l).D("[DEFAULT]")
A.C(n,$.a6(),!0)
x=10
return A.d(A.a2(new A.J(n)).m("libraries").v(i).m("settings").v("receipt_template").Y(),$async$QY)
case 10:q=e
if(q.gaT()&&r.c!=null){l=q.G()
r.aw_(l==null?A.I(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.t(new C.cAR(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$QY,w)},
aw_(d){this.t(new C.cAP(this,d))},
Ki(d,e,f){return this.byS(d,e,f)},
byS(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$Ki=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.S5(f)
if(s!=null){r=s
if(r.gbO()>300||r.gb0()>300){p=r
o=r.gbO()>=r.gb0()?300:null
r=A.EE(p,r.gb0()>r.gbO()?300:null,B.yf,o)}k=new Uint8Array(A.cC(A.aZK(r,9)))
if(J.a9(k)>102400){r=A.EE(r,220,B.yf,220)
k=new Uint8Array(A.cC(A.aZK(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.K():p).D("[DEFAULT]")
A.C(m,$.a6(),!0)
p=C.e5b(new A.J(m))
o=p.c
if(o==null){o=$.dwC
if(o==null){o=$.b_i()
l=new C.a7S(12e4,6e5,6e5,null,"")
$.e1().j(0,l,o)
$.dwC=l
o=l}o=p.c=o.aOi(p.d,p.e)}p=C.aab(p,o.aqj("/"))
o=p.a
q=C.aab(p.b,o.b.aqj(o.a.bNr("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.apK(p,o.bKe(new A.XZ(null,null,null,null,"image/png",null)))
A.C(o,$.duf(),!0)
x=7
return A.d(new C.aH3(o,l),$async$Ki)
case 7:x=8
return A.d(q.a.uY(),$async$Ki)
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
v="data:image/png;base64,"+B.eZ.gk5().bu(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Ki,w)},
Fi(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Fi=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gO()
f=g.E($.aA(),y.T)
if(f==null){g=g.E($.cw(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.dg():i
if(J.a9(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dO(null,new C.cAW(r),g,!1,null,!1,!1,y.g),$async$Fi)
case 3:p=a0
if(p==null){x=1
break}r.t(new C.cAX(r))
$.jQ=!0
u=5
o=new A.H3()
x=8
return A.d(o.VY(80,800,p),$async$Fi)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.kj(),$async$Fi)
case 9:m=a0
l=A.bke(m,220)
x=10
return A.d(r.Ki(q,"stamp",l),$async$Fi)
case 10:k=a0
if(r.c!=null){r.t(new C.cAY(r,k))
g=r.c
g.toString
A.apZ(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ad(e)
g=r.c
if(g!=null)A.Sx(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jQ=!1
$.qp=new A.ac(Date.now(),0,!1)
$.qq=null
A.rw()
if(r.c!=null)r.t(new C.cAZ(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fi,w)},
Fj(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Fj=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gO()
d=e.E($.aA(),y.T)
if(d==null){d=e.E($.cw(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.dg():i
if(J.a9(q)===0){x=1
break}e=e.E($.cw(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dO(null,new C.cB4(r,h),e,!1,null,!1,!1,y.N),$async$Fj)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.d.aP(h,"data:image")||h.length>2000)e.a=r.acx(h,250)
if(r.c!=null){r.t(new C.cB5(e,r))
e=r.c
e.toString
A.apZ(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.jf:B.jR
r.t(new C.cB6(r))
$.jQ=!0
u=5
o=new A.H3()
x=8
return A.d(o.VY(80,800,p),$async$Fj)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.kj(),$async$Fj)
case 9:m=a2
l=A.bke(m,235)
x=10
return A.d(r.Ki(q,"watermark",l),$async$Fj)
case 10:k=a2
if(r.c!=null){r.t(new C.cB7(r,k))
e=r.c
e.toString
A.apZ(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ad(a0)
e=r.c
if(e!=null)A.Sx(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jQ=!1
$.qp=new A.ac(Date.now(),0,!1)
$.qq=null
A.rw()
if(r.c!=null)r.t(new C.cB8(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fj,w)},
acx(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.d.l(d,",")?d.split(",")[1]:d
r=J.v5(x)
r=A.az(r,"\n","")
w=A.az(r,"\r","")
v=B.fF.bu(w)
u=A.S5(v)
if(u==null)return d
t=u
if(t.gbO()>e||t.gb0()>e){r=t
q=t.gbO()>=t.gb0()?e:null
t=A.EE(r,t.gb0()>t.gbO()?e:null,B.yf,q)}s=new Uint8Array(A.cC(A.aZK(t,9)))
if(J.a9(s)>61440){t=A.EE(t,180,B.yf,180)
s=new Uint8Array(A.cC(A.aZK(t,9)))}r=s
r=B.eZ.gk5().bu(r)
return"data:image/png;base64,"+r}catch(p){return d}},
Ky(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4
var $async$Ky=A.j(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:a1=r.gO()
a2=a1.E($.aA(),y.T)
if(a2==null||a2.length===0){i=a1.E($.cw(),y.P).gA()
h=i==null?null:i.a
a2=h==null?A.dg():h}if(a2.length===0){x=1
break}r.t(new C.cBb(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.d.aP(q,"data:image")||q.length>2000){q=r.acx(q,250)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.d.aP(p,"data:image")||p.length>2000){p=r.acx(p,250)
r.as=p}if(p.length>256e3){p=""
r.as=null}}g=B.d.n(r.x.a.a)
o=g.length===0?"REC":g
i=y.N
f=y.z
n=A.cR(r.w,i,f)
J.O(n,"prefix",o)
J.O(n,"resetOnFinancialYear",r.k1)
J.O(n,"customTerms",B.d.n(r.y.a.a))
J.O(n,"footerText",B.d.n(r.z.a.a))
e=p
if(e==null)e=""
J.O(n,"stampUrl",e)
J.O(n,"stampEnabled",r.at)
J.O(n,"stampRotation",r.ax)
J.O(n,"stampScale",r.ay)
e=q
if(e==null)e=""
J.O(n,"watermarkUrl",e)
J.O(n,"watermarkEnabled",r.CW)
J.O(n,"watermarkOpacity",r.cx)
J.O(n,"watermarkScale",r.cy)
J.O(n,"headerFontSize",r.db)
J.O(n,"receiptStyle",r.dx)
J.O(n,"pageSize",r.dy)
J.O(n,"fontFamily",r.fr)
J.O(n,"primaryColor",B.d.bq(B.d.eg(B.j.il(r.fx.T(),16),8,"0"),2).toUpperCase())
m=n
n=$.f
d=(n==null?$.f=$.K():n).D("[DEFAULT]")
A.C(d,$.a6(),!0)
n=A.a2(new A.J(d)).m("libraries").v(a2).m("settings").v("receipt_template")
l=A.cR(m,i,f)
f=$.aO().ac()
J.O(l,"updatedAt",new A.aa(f,f))
f=A.dh(!0)
l=A.dr(l)
l.toString
x=7
return A.d(n.a.be(l,f),$async$Ky)
case 7:u=9
x=12
return A.d(A.ca(),$async$Ky)
case 12:k=a6
x=13
return A.d(k.bj("String","cached_receipt_template_"+a2,B.cc.kt(m,null)),$async$Ky)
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
a1.ca($.a1C())
n=r.c
if(n!=null)n.K(y.q).f.a1(D.cNF)
s.push(6)
x=5
break
case 4:u=3
a4=t.pop()
j=A.ad(a4)
n=r.c
if(n!=null)n.K(y.q).f.a1(A.aR(null,null,null,null,null,B.y,null,A.c("Error saving template: "+A.q(j),null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.t(new C.cBc(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Ky,w)},
Rp(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$Rp=A.j(function(b0,b1){if(b0===1){u.push(b1)
x=v}for(;;)switch(x){case 0:d=t.gO().E($.cw(),y.P).gA()
a0=d==null?A.dxq(4280171146,"Station Road, City Centre","","","",B.OE,"+91 9800000000",new A.ac(Date.now(),0,!1),"",!1,B.F5,B.jT,"","",18,"","+91 9800000000","preview_lib",null,null,"","","","CC","Study Library Center","6 AM - 11 PM","","preview_admin","",null,"",B.Ec,7,"Maintain silence.","999293",10,B.hm,"","en",new A.ac(Date.now(),0,!1),"",!0,24,B.t3,"","Your Peaceful Study Haven","","","","","","","",""):d
a1=a0.dx.length!==0?a0.dx:"CC"
a2=a1+A.bb(new A.ac(Date.now(),0,!1))+"0002"
a3=A.aG3(null,"Main Street, Parli",null,null,null,"City College","Pharmacy",new A.ac(Date.now(),0,!1),null,B.hn,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.ja,null,null,"","XXXX-XXXX-1234",null,null,B.dC,null,!1,a2,null,!1,!1,!1,!1,null,null,null,null,a2,B.cr,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.ae,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a4=A.um(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.ev,3,!1,"PLAN-001",!0,!1,a0.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
a5=t.w
a6=a5.h(0,"Security Deposit")
a7=a6!==!1
a8=B.d.n(t.x.a.a)
a6=(a8.length!==0?a8:"REC")+"-"
n=Date.now()
m=a0.a
l=Date.now()
k=a3.a
j=a4.a
i=a7?1500:1000
h=a7?500:null
g=Date.now()
f=new A.ac(Date.now(),0,!1).dT(2592e9)
s=A.vM(i,null,new A.ac(Date.now(),0,!1),B.hn,null,null,null,null,a6+A.bb(new A.ac(n,0,!1))+"-0001",null,null,!1,!1,m,null,"UPI",null,j,a6+A.bb(new A.ac(l,0,!1))+"-0001",null,null,h,null,B.i2,k,null,null,null,null,new A.ac(g,0,!1),f)
v=3
r=A.cR(a5,y.N,y.X)
J.O(r,"customTerms",B.d.n(t.y.a.a))
J.O(r,"stampUrl",t.as)
J.O(r,"stampEnabled",t.at)
J.O(r,"stampRotation",t.ax)
J.O(r,"stampScale",t.ay)
J.O(r,"watermarkUrl",t.ch)
J.O(r,"watermarkEnabled",t.CW)
J.O(r,"watermarkOpacity",t.cx)
J.O(r,"watermarkScale",t.cy)
J.O(r,"headerFontSize",t.db)
J.O(r,"receiptStyle",t.dx)
J.O(r,"pageSize",t.dy)
J.O(r,"fontFamily",t.fr)
J.O(r,"primaryColor",B.d.bq(B.d.eg(B.j.il(t.fx.T(),16),8,"0"),2).toUpperCase())
J.O(r,"footerText",B.d.n(t.z.a.a))
q=r
x=6
return A.d(new A.CK().aWJ(s,a3,a4,a0,q,"12"),$async$Rp)
case 6:p=b1
x=7
return A.d(A.bxE(!0,B.pL,"Fee_Receipt_Sample.pdf",new C.cBa(p),!1),$async$Rp)
case 7:v=1
x=5
break
case 3:v=2
a9=u.pop()
o=A.ad(a9)
r=t.c
if(r!=null)r.K(y.q).f.a1(A.aR(null,null,null,null,null,B.y,null,A.c("Could not generate preview: "+A.q(o),null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$Rp,w)},
S(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8=this,c9=null,d0="Receipt Template",d1="Seat Number",d2="Signature",d3=A.G(d8),d4=c8.gO(),d5=d4.a0($.cw(),y.P).gA(),d6=d5==null,d7=d6?c9:d5.d
if(d7==null)d7=""
x=c8.ch
x=x!=null&&x.length!==0?x:d7
d4.pu($.a1C(),new C.cBI(c8),y.U)
if(c8.fy){d4=A.aE(d8,B.ac,y.J)
d4=d4==null?c9:d4.ga7u()
return A.cm(A.cH(c9,c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9,1,c9,!0),c9,B.bk,c9,!1,c9,c9)}d4=A.aE(d8,B.ac,y.J)
d4=d4==null?c9:d4.ga7u()
d4=A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9)
w=c8.gbyN()
v=A.aL(c9,c9,c9,B.y3,c9,c9,w,c9,c9,c9,"Preview PDF Receipt",c9)
u=c8.go
t=u?B.iW:B.pk
s=y.p
d4=A.cH(A.a([v,A.aL(c9,c9,c9,t,c9,c9,u?c9:c8.gaGV(),c9,c9,c9,"Save Settings",c9)],s),c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,d4,c9,c9,c9,1,c9,!0)
r=A.G(d8)
q=(d6?c9:B.d.n(d5.b).length!==0)===!0?B.d.n(d5.b):"The Cozy Corner Study Centre"
p=d6?c9:d5.d
if(p==null)p=""
o=(d6?c9:B.d.n(d5.c).length!==0)===!0?B.d.n(d5.c):"Station Road, City Centre"
if(d6)v=c9
else{v=d5.e
v=B.d.n(v).length!==0}if(v===!0){v=d5.e
n=B.d.n(v)}else n="+91 98000 00000"
m=(d6?c9:B.d.n(d5.dy).length!==0)===!0?B.d.n(d5.dy):"Your Peaceful Study Haven"
d6=c8.x
v=B.d.n(d6.a.a)
l=v.length===0?"REC":v.toUpperCase()
v=Date.now()
u=c8.w
t=u.h(0,"Logo")
k=u.h(0,"Org Name")
j=u.h(0,"Address")
i=u.h(0,"Contact")
h=u.h(0,"Tagline")
g=u.h(0,"Receipt #")
f=u.h(0,"Date")
e=u.h(0,"Student Name")
d=u.h(0,d1)
a0=u.h(0,"Plan Name")
a1=u.h(0,"Valid From")
a2=u.h(0,"Payment Method")
a3=u.h(0,"Security Deposit")
a4=a3!==!1
a3=u.h(0,"Next Due Date")
a5=u.h(0,"Terms")
a6=u.h(0,d2)
a7=a6!==!1
a6=c8.z
a8=B.d.n(a6.a.a)
if(a8.length!==0)a9=A.az(a8,"{libraryName}",q)
else a9="Thank you for choosing "+q
b0=c8.fx.uh()<0.45?B.B:B.cY
b1=c8.fx.k(0.08)
b2=c8.fx.k(0.35)
a8=A.i(16)
b3=A.X(B.MB,c8.fx,c9,c9,c9,18)
b4=r.ok.x
w=A.r(A.a([b3,B.D,A.H(A.c("Live Instant Receipt Preview (A4)",c9,1,B.U,c9,c9,b4==null?c9:b4.b1(B.w),c9,c9,c9),1,c9),A.dT(B.a1p,D.dfH,w,A.e9(c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,B.ag))],s),B.k,B.f,B.i,0,c9,c9)
b3=A.i(12)
b4=A.a1(B.bJ,1)
b5=y.V
b6=A.a([new A.b4(0,B.ah,B.Y.k(0.05),B.el,10)],b5)
b7=A.i(12)
b8=A.a([],s)
if(c8.CW&&x.length!==0){b9=B.l.a6(c8.cx,0.02,0.35)
c0=B.l.a6(c8.cy,0.4,1.05)
b8.push(A.mi(0,A.aF(A.mL(A.Az(B.a2,c8.aFt(x,150),c0,c9,c9,!0),b9),c9,c9)))}b9=A.a([],s)
if(t!==!1){t=A.i(8)
c0=A.a1(b2,1)
c1=p.length!==0?A.iU(A.i(7),c8.aFu(p,B.dp,36),B.bZ):A.X(B.Cd,c8.fx,c9,c9,c9,20)
B.h.B(b9,A.a([A.t(c9,c1,B.m,c9,c9,new A.v(b1,c9,c0,t,c9,c9,B.p),c9,36,c9,c9,c9,c9,c9,36),B.ak],s))}t=A.a([],s)
if(k!==!1)t.push(A.c(q.toUpperCase(),c9,1,B.U,c9,c9,c8.oI(c8.fx,B.l.a6(c8.db*0.56,11,16),B.b9),c9,c9,c9))
if(h===!0)t.push(A.c(m,c9,c9,c9,c9,c9,c8.byL(B.bD,8.5,B.fY),c9,c9,c9))
if(j!==!1)t.push(A.c(o,c9,1,B.U,c9,c9,c8.Kg(B.aD,8.5),c9,c9,c9))
if(i!==!1)t.push(A.c("Helpline: "+n,c9,c9,c9,c9,c9,c8.oI(B.bD,8.5,B.X),c9,c9,c9))
b9.push(A.H(A.y(t,B.x,c9,B.f,B.i,0,B.o),1,c9))
t=A.i(12)
k=A.a1(b2,1)
b9.push(A.y(A.a([A.t(c9,A.c("\u2022 PAYMENT CONFIRMED",c9,c9,c9,c9,c9,c8.oI(c8.fx,7.5,B.w),c9,c9,c9),B.m,c9,c9,new A.v(b1,c9,k,t,c9,c9,B.p),c9,c9,c9,c9,B.tW,c9,c9,c9),B.aN,A.c("ORIGINAL STUDENT COPY",c9,c9,c9,c9,c9,c8.oI(B.dR,6.5,B.w),c9,c9,c9)],s),B.f2,c9,B.f,B.i,0,B.o))
b9=A.r(b9,B.x,B.f,B.i,0,c9,c9)
t=A.ro(b2,c9,14,c9,c9)
k=A.i(6)
j=A.a1(b2,1)
i=A.a([A.c("RECEIPT INFO",c9,c9,c9,c9,c9,c8.oI(c8.fx,7,B.w),c9,c9,c9),B.dd],s)
if(g!==!1)i.push(A.c("No: "+(l+"-"+A.bb(new A.ac(v,0,!1))+"-0001"),c9,c9,c9,c9,c9,c8.oI(B.bM,8,B.w),c9,c9,c9))
if(f!==!1)i.push(A.c("Date: 28 Nov 2026",c9,c9,c9,c9,c9,c8.Kg(B.bM,8),c9,c9,c9))
if(a2!==!1)i.push(A.c("Mode: UPI",c9,c9,c9,c9,c9,c8.oI(c8.fx,8,B.w),c9,c9,c9))
v=A.H(A.t(c9,A.y(i,B.x,c9,B.f,B.i,0,B.o),B.m,c9,c9,new A.v(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,B.tX,c9,c9,c9),1,c9)
k=A.i(6)
j=A.a1(b2,1)
i=A.a([A.c("STUDENT & DESK",c9,c9,c9,c9,c9,c8.oI(c8.fx,7,B.w),c9,c9,c9),B.dd],s)
if(e!==!1)i.push(A.c("Ashish Wagesh Chaudhari",c9,c9,c9,c9,c9,c8.oI(B.bM,8,B.w),c9,c9,c9))
if(d!==!1)i.push(A.c("Seat #12",c9,c9,c9,c9,c9,c8.oI(c8.fx,8,B.w),c9,c9,c9))
v=A.r(A.a([v,B.D,A.H(A.t(c9,A.y(i,B.x,c9,B.f,B.i,0,B.o),B.m,c9,c9,new A.v(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,B.tX,c9,c9,c9),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
k=A.i(6)
j=A.a1(B.bJ,1)
i=c8.fx
i=A.t(c9,A.r(A.a([A.H(A.c("PLAN / SERVICE",c9,c9,c9,c9,c9,c8.oI(b0,7,B.w),c9,c9,c9),1,c9),A.c("AMOUNT",c9,c9,c9,c9,c9,c8.oI(b0,7,B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.m,i,c9,c9,c9,c9,c9,c9,B.tY,c9,c9,c9)
h=a0!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
h=A.a([A.c(h,c9,c9,c9,c9,c9,c8.oI(B.bM,9.5,B.w),c9,c9,c9)],s)
if(a1!==!1)h.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",c9,c9,c9,c9,c9,c8.Kg(B.bD,8),c9,c9,c9))
if(a4)h.push(A.c("+ Security Deposit: \u20b9500",c9,c9,c9,c9,c9,c8.Kg(B.bD,8),c9,c9,c9))
if(a3===!0)h.push(A.c("Next Due: 01 Jan 2027",c9,c9,c9,c9,c9,c8.oI(c8.fx,8,B.X),c9,c9,c9))
h=A.H(A.y(h,B.x,c9,B.f,B.i,0,B.o),1,c9)
g=c8.fx
f=A.i(6)
e=a4?"\u20b91,500":"\u20b91,000"
k=A.t(c9,A.y(A.a([i,new A.Q(B.XV,A.r(A.a([h,A.t(c9,A.c(e,c9,c9,c9,c9,c9,c8.oI(b0,10.5,B.b9),c9,c9,c9),B.m,c9,c9,new A.v(g,c9,c9,f,c9,c9,B.p),c9,c9,c9,c9,B.cW,c9,c9,c9)],s),B.k,B.az,B.i,0,c9,c9),c9)],s),B.k,c9,B.f,B.i,0,B.o),B.bZ,c9,c9,new A.v(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,c9,c9,c9,c9)
j=A.a([],s)
if(a5!==!1){i=B.d.n(c8.y.a.a)
i=i.length!==0?i:"\u2022 Fees once paid are non-refundable."
j.push(A.c(i,c9,2,B.U,c9,c9,c8.Kg(B.bD,7.8),c9,c9,c9))}j.push(B.aN)
j.push(A.c(a9,c9,1,B.U,c9,c9,c8.oI(c8.fx,8,B.X),c9,c9,c9))
j=A.a([A.H(A.y(j,B.x,c9,B.f,B.i,0,B.o),1,c9)],s)
if(c8.at||a7){i=A.a([],s)
if(c8.at){h=c8.as
h=h!=null&&h.length!==0}else h=!1
if(h){h=c8.ax
g=B.l.a6(c8.ay*0.55,0.35,0.9)
f=c8.as
f.toString
i.push(A.Js(h*3.14159/180,A.Az(B.a2,c8.aFt(f,42),g,c9,c9,!0)))}if(a7)B.h.B(i,A.a([B.ao,A.y(A.a([A.t(c9,c9,B.m,B.dR,c9,c9,c9,1,c9,c9,c9,c9,c9,56),B.aN,A.c("Authorized",c9,c9,c9,c9,c9,c8.Kg(B.bD,7.5),c9,c9,c9)],s),B.k,c9,B.f,B.i,0,B.o)],s))
B.h.B(j,A.a([B.D,A.r(i,B.k,B.f,B.C,0,c9,c9)],s))}b8.push(new A.Q(B.bK,A.y(A.a([b9,t,v,B.M,k,B.M,A.r(j,B.f2,B.az,B.i,0,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),c9))
w=A.bW(new A.Q(B.bK,A.y(A.a([w,B.af,A.t(c9,A.iU(b7,new A.cO(B.bY,c9,B.bd,B.y,b8,c9),B.bZ),B.m,c9,c9,new A.v(B.B,c9,b4,b3,b6,c9,B.p),c9,c9,c9,c9,c9,c9,c9,1/0)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.ar(a8,new A.aK(b2,1.4,B.V,-1)))
v=A.i(16)
t=d3.ax
k=t.to
j=k==null
if(j){i=t.C
if(i==null)i=t.k3}else i=k
i=i.k(0.6)
h=t.d
g=h==null
f=g?t.b:h
e=A.i(10)
d=t.e
a0=d==null
f=A.t(c9,A.X(D.aTP,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.v(f,c9,c9,e,c9,c9,B.p),c9,c9,c9,c9,B.aS,c9,c9,c9)
e=d3.ok
a1=e.w
a2=a1==null
a3=A.c("Layout & Branding Identity",c9,1,B.U,c9,c9,a2?c9:a1.b1(B.w),c9,c9,c9)
a5=e.Q
a8=a5==null
if(a8)b3=c9
else{b3=t.ry
if(b3==null){b3=t.C
if(b3==null)b3=t.k3}b3=a5.bo(b3)}b3=A.r(A.a([f,B.a4,A.H(A.y(A.a([a3,A.c("Receipt architecture, paper standard and brand accent",c9,2,B.U,c9,c9,b3,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
a3=t.RG
f=a3==null
b4=(f?t.k2:a3).k(0.4)
b6=A.i(12)
if(j){b7=t.C
if(b7==null)b7=t.k3}else b7=k
b7=A.a1(b7.k(0.7),1)
b8=g?t.b:h
b9=A.i(10)
b8=A.t(c9,A.X(B.d0,a0?t.c:d,c9,c9,c9,22),B.m,c9,c9,new A.v(b8,c9,c9,b9,c9,c9,B.p),c9,c9,c9,c9,B.cg,c9,c9,c9)
e=e.x
b9=e==null
c0=A.H(A.c("Modern Business Standard",c9,1,B.U,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9),1,c9)
c1=B.W.k(0.15)
c2=A.i(10)
c2=A.r(A.a([c0,B.D,A.t(c9,D.d6G,B.m,c9,c9,new A.v(c1,c9,A.a1(B.W.k(0.35),1),c2,c9,c9,B.p),c9,c9,c9,c9,B.fW,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
if(a8)c0=c9
else{c0=t.rx
c0=a5.p8(c0==null?t.k3:c0,1.35)}b6=A.t(c9,A.r(A.a([b8,B.a4,A.H(A.y(A.a([c2,B.aF,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",c9,c9,c9,c9,c9,c0,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9),B.m,c9,c9,new A.v(b4,c9,b7,b6,c9,c9,B.p),c9,c9,c9,c9,B.bK,c9,c9,c9)
b4=A.c("Receipt Number Prefix & Series",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9)
b7=B.d.n(d6.a.a)
if(b7.length===0)b7="REC"
d6=A.bF(c9,B.ae,!1,c9,!0,B.y,c9,A.bH(),d6,c9,c9,c9,c9,c9,2,A.c7(c9,B.T,c9,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,"Sample: "+A.dyD(1,b7,c8.k1?A.bAu(new A.ac(Date.now(),0,!1)):B.j.p(A.bb(new A.ac(Date.now(),0,!1))))+" (GST 16-char compliant)",c9,c9,c9,c9,"e.g. REC, INV, CC",c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,!0,!1,c9,B.uE,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9),B.G,!0,c9,!0,c9,!1,c9,B.as,c9,c9,c9,c9,c9,c9,6,c9,1,c9,c9,!1,"\u2022",c9,new C.cBJ(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.aa,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.N,c9,B.ol,c9,c9,c9,c9)
b7=c8.k1?"Resets sequence to 0001 each Apr 1 ("+A.bAu(new A.ac(Date.now(),0,!1))+")":"Uses calendar year ("+A.bb(new A.ac(Date.now(),0,!1))+")"
b8=t.rx
b7=A.mm(c9,B.a9,c9,new C.cBK(c8),c9,A.c(b7,c9,c9,c9,c9,c9,A.z(c9,c9,b8==null?t.k3:b8,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),D.dcm,c8.k1)
b8=c8.id
c0=b8?c9:new C.cBV(c8,d8)
c1=b8?B.le:D.aYg
c0=A.bZ(c1,A.c(b8?"Syncing Counter...":"Repair Legacy Names & Sync Counter",c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)
b8=A.c("Receipt Brand Accent Color",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9)
c1=A.Y(new A.V(A.a([B.lq,B.kd,B.ff,B.bF,B.fS,B.qA,B.W3,B.J5],y.O),new C.cC_(c8),y.E),y.l)
c1.push(B.av)
c2=f?t.k2:a3
c3=A.i(20)
if(j){c4=t.C
if(c4==null)c4=t.k3}else c4=k
c4=A.a1(c4,1)
c5=c8.fx
c1.push(A.fi(c9,A.t(c9,A.r(A.a([A.X(B.xG,c5,c9,c9,c9,16),B.ao,A.c("#"+B.d.bq(B.d.eg(B.j.il(c5.T(),16),8,"0"),2).toUpperCase(),c9,c9,c9,c9,c9,B.c9,c9,c9,c9)],s),B.k,B.f,B.C,0,c9,c9),B.m,c9,c9,new A.v(c2,c9,c4,c3,c9,c9,B.p),c9,c9,c9,c9,B.cz,c9,c9,c9),B.G,!1,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,new C.cC0(c8,d8),c9,c9,c9,c9,c9,c9,!1,B.ch))
c1=A.bO(A.r(c1,B.k,B.f,B.i,0,c9,c9),c9,B.G,c9,c9,c9,c9,B.ai)
c2=A.c("Receipt Typography & Font",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9)
c3=B.ajt.gf0()
i=A.bW(new A.Q(B.eF,A.y(A.a([b3,B.f8,b6,B.Q,b4,B.M,d6,b7,new A.eQ(B.cV,c9,c9,c0,c9),B.Q,b8,B.M,c1,B.Q,c2,B.M,A.bL(B.R,c3.f1(c3,new C.cC1(c8),y.Q).dF(0),B.aX,B.R,8,8)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.ar(v,new A.aK(i,1,B.V,-1)))
v=A.i(16)
if(j){d6=t.C
if(d6==null)d6=t.k3}else d6=k
d6=d6.k(0.6)
b3=g?t.b:h
b4=A.i(10)
b3=A.t(c9,A.X(B.jd,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.v(b3,c9,c9,b4,c9,c9,B.p),c9,c9,c9,c9,B.aS,c9,c9,c9)
b4=A.c("Official Stamp & Watermark",c9,c9,c9,c9,c9,a2?c9:a1.b1(B.w),c9,c9,c9)
if(a8)b6=c9
else{b6=t.ry
if(b6==null){b6=t.C
if(b6==null)b6=t.k3}b6=a5.bo(b6)}b6=A.r(A.a([A.r(A.a([b3,B.a4,A.H(A.y(A.a([b4,A.c("Anti-counterfeiting security and authentication",c9,c9,B.U,c9,c9,b6,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9),A.DA(c9,c9,c9,c9,!1,B.G,c9,c9,c9,c9,c9,c9,new C.cC2(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.at)],s),B.k,B.az,B.i,0,c9,c9)
b3=c8.k2?c9:c8.gaFd()
b4=A.i(10)
b7=c8.as
b8=A.a1(b7!=null&&b7.length!==0?t.b.k(0.5):B.bJ,1.5)
c0=A.i(10)
c1=A.a([],s)
b7=c8.as
if(b7!=null&&b7.length!==0){b7=A.i(9)
c2=B.l.a6(c8.ay,0.6,1.6)
c3=c8.ax
c4=c8.as
c4.toString
c1.push(A.iU(b7,A.Az(B.a2,A.Js(c3*3.14159/180,A.Ck(c4,B.k7,c9,c9)),c2,c9,c9,!0),B.bZ))}else c1.push(D.aCm)
b7=t.b
c1.push(A.ec(4,A.t(c9,D.a0H,B.m,c9,c9,new A.v(b7,c9,c9,c9,c9,c9,B.at),c9,c9,c9,c9,B.ik,c9,c9,c9),c9,c9,c9,4,c9,c9))
b3=A.kP(A.bf(!1,b4,!0,A.t(c9,new A.cO(B.a2,c9,B.bd,B.y,c1,c9),B.m,c9,c9,new A.v(B.hf,c9,b8,c0,c9,c9,B.p),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b3,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or change stamp image",c9,c9,c9,c9,c9,c9)
b4=c8.k2
b8=b4?c9:c8.gaFd()
b4=b4?B.k1:D.b0v
c0=c8.as
b4=A.a([A.bZ(b4,A.c(c0!=null&&c0.length!==0?"Change Stamp":"Upload Official Stamp",c9,c9,c9,c9,c9,c9,c9,c9,c9),b8,c9)],s)
b8=c8.as
if(b8!=null&&b8.length!==0)B.h.B(b4,A.a([B.aF,A.bL(B.R,A.a([A.dT(E.N9,D.atk,c8.k2?c9:new C.cC3(c8,d8),c9),A.dT(B.a_O,D.di3,new C.cC4(c8),c9)],s),B.aX,B.R,4,8)],s))
b4.push(B.aN)
b8=c8.as
b4.push(A.c(b8!=null&&b8.length!==0?"Stamp will appear rotated "+B.l.M(c8.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",c9,c9,c9,c9,c9,B.kE,c9,c9,c9))
b3=A.a([b6,B.ab,A.r(A.a([b3,B.dE,A.H(A.y(b4,B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9)],s)
if(c8.at){b4=g?b7:h
b6=A.i(6)
b8=B.l.M(c8.ax)
b4=A.r(A.a([D.d0s,B.cl,A.t(c9,A.c(""+b8+"\xb0",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.v(b4,c9,c9,b6,c9,c9,B.p),c9,c9,c9,c9,B.fX,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a6(c8.ax,-45,45)
b6=A.aFi(90,""+B.l.M(c8.ax)+"\xb0",45,-45,new C.cC5(c8),b6)
b8=A.a([D.d4d,B.av],s)
for(c6=0;c6<4;++c6){c7=D.bZX[c6]
b8.push(new A.Q(B.mz,A.eY(c9,c9,c9,A.c(c7.b,c9,c9,c9,c9,c9,B.c4,c9,c9,c9),c9,c9,new C.cBL(c8,c7),c9,Math.abs(c8.ax-c7.a)<1,c9,c9,B.ag),c9))}b8=A.bO(A.r(b8,B.k,B.f,B.i,0,c9,c9),c9,B.G,c9,c9,c9,c9,B.ai)
c0=g?b7:h
c1=A.i(6)
c2=B.l.M(c8.ay*100)
c0=A.r(A.a([D.dmM,B.cl,A.t(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.v(c0,c9,c9,c1,c9,c9,B.p),c9,c9,c9,c9,B.fX,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a6(c8.ay,0.6,1.6)
B.h.B(b3,A.a([B.ab,b4,b6,b8,B.af,c0,A.aFi(10,""+B.l.M(c8.ay*100)+"%",1.6,0.6,new C.cBM(c8),c1)],s))}b3.push(D.aIp)
b3.push(A.r(A.a([A.r(A.a([A.X(B.a_1,b7,c9,c9,c9,18),B.D,D.d5a],s),B.k,B.f,B.i,0,c9,c9),A.DA(c9,c9,c9,c9,!1,B.G,c9,c9,c9,c9,c9,c9,new C.cBN(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.CW)],s),B.k,B.az,B.i,0,c9,c9))
b3.push(B.aF)
b3.push(D.dbQ)
if(c8.CW){b4=c8.k3?c9:c8.gaFe()
b6=A.i(10)
b8=x.length!==0
c0=A.a1(b8?b7.k(0.5):B.bJ,1.5)
c1=A.i(10)
c2=A.a([],s)
if(b8){c3=A.i(9)
c4=B.l.a6(c8.cx*4,0.25,1)
c2.push(A.iU(c3,A.mL(A.Ck(x,B.k7,c9,c9),c4),B.bZ))}else c2.push(D.aBW)
c2.push(A.ec(4,A.t(c9,D.a0H,B.m,c9,c9,new A.v(b7,c9,c9,c9,c9,c9,B.at),c9,c9,c9,c9,B.ik,c9,c9,c9),c9,c9,c9,4,c9,c9))
b4=A.kP(A.bf(!1,b6,!0,A.t(c9,new A.cO(B.a2,c9,B.bd,B.y,c2,c9),B.m,c9,c9,new A.v(B.hf,c9,c0,c1,c9,c9,B.p),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b4,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or select watermark logo",c9,c9,c9,c9,c9,c9)
b6=c8.k3
c0=b6?c9:c8.gaFe()
b6=b6?B.k1:B.y5
c1=c8.ch
if(c1!=null&&c1.length!==0)c1="Change Watermark Logo"
else c1=d7.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c0=A.a([A.bZ(b6,A.c(c1,c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)],s)
if(b8){b6=A.a([],s)
if(B.d.aP(x,"data:"))b6.push(A.dT(E.N9,D.atk,c8.k3?c9:new C.cBO(c8,x,d8),c9))
b8=c8.ch
if(b8!=null&&b8.length!==0)b6.push(A.dT(D.aUz,D.d8_,new C.cBP(c8),c9))
B.h.B(c0,A.a([B.aF,A.bL(B.R,b6,B.aX,B.R,4,8)],s))}c0.push(B.aN)
b6=c8.ch
b8=b6!=null
if(b8&&b6.length!==0)c1="Custom watermark logo active"
else c1=d7.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(b8&&b6.length!==0)b6=A.G(d8).ax.a===B.aw?B.hT:B.c5
else if(d7.length!==0)b6=A.G(d8).ax.a===B.aw?B.tA:B.kP
else b6=A.G(d8).ax.a===B.aw?B.oM:B.fT
c0.push(A.c(c1,c9,c9,c9,c9,c9,A.z(c9,c9,b6,c9,c9,c9,c9,c9,c9,c9,c9,11,c9,c9,B.aZ,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9))
c0=A.r(A.a([b4,B.dE,A.H(A.y(c0,B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
b4=g?b7:h
b6=A.i(6)
b8=B.l.M(c8.cx*100)
b4=A.r(A.a([D.d7H,B.cl,A.t(c9,A.c(""+b8+"%",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.v(b4,c9,c9,b6,c9,c9,B.p),c9,c9,c9,c9,B.fX,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a6(c8.cx,0.02,0.3)
b6=A.aFi(28,""+B.l.M(c8.cx*100)+"%",0.3,0.02,new C.cBQ(c8),b6)
b8=g?b7:h
c1=A.i(6)
c2=B.l.M(c8.cy*100)
b8=A.r(A.a([D.dkH,B.cl,A.t(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.v(b8,c9,c9,c1,c9,c9,B.p),c9,c9,c9,c9,B.fX,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a6(c8.cy,0.4,1)
B.h.B(b3,A.a([B.ab,c0,B.ab,b4,b6,D.cyK,b8,A.aFi(12,""+B.l.M(c8.cy*100)+"%",1,0.4,new C.cBR(c8),c1)],s))}d6=A.bW(new A.Q(B.eF,A.y(b3,B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.ar(v,new A.aK(d6,1,B.V,-1)))
v=A.i(16)
if(j){k=t.C
if(k==null)k=t.k3}k=k.k(0.6)
j=g?b7:h
h=A.i(10)
j=A.t(c9,A.X(D.aS6,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.v(j,c9,c9,h,c9,c9,B.p),c9,c9,c9,c9,B.aS,c9,c9,c9)
h=A.c("Receipt Details & Policies",c9,c9,c9,c9,c9,a2?c9:a1.b1(B.w),c9,c9,c9)
if(a8)g=c9
else{g=t.ry
if(g==null){g=t.C
if(g==null)g=t.k3}g=a5.bo(g)}g=A.r(A.a([j,B.a4,A.H(A.y(A.a([h,A.c("Display toggles, student code of conduct and footer",c9,c9,B.U,c9,c9,g,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
h=u.h(0,d1)
j=A.f9(B.a9,!0,new C.cBS(c8),c9,D.d9z,D.d5W,h!==!1)
h=u.h(0,"Terms")
h=A.f9(B.a9,!0,new C.cBT(c8),c9,D.daH,D.d2B,h!==!1)
d=u.h(0,d2)
d=A.f9(B.a9,!0,new C.cBU(c8),c9,D.de9,D.dlB,d!==!1)
a0=u.h(0,"Logo")
a0=A.f9(B.a9,!0,new C.cBW(c8),c9,D.d1m,D.d5L,a0!==!1)
u=u.h(0,"Contact")
u=A.f9(B.a9,!0,new C.cBX(c8),c9,D.dmy,D.d0r,u!==!1)
a1=A.c("Custom Terms & Policies (Optional)",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9)
a2=A.bF(c9,B.ae,!1,c9,!0,B.y,c9,A.bH(),c8.y,c9,c9,c9,c9,c9,2,D.b7E,B.G,!0,c9,!0,c9,!1,c9,B.as,c9,c9,c9,c9,c9,c9,c9,c9,4,c9,c9,!1,"\u2022",c9,new C.cBY(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.aa,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.N,c9,B.P,c9,c9,c9,c9)
v=A.bW(new A.Q(B.eF,A.y(A.a([g,B.ab,j,h,d,a0,u,B.eD,a1,B.aF,D.djD,B.M,a2,B.Q,A.c("Receipt Footer Note",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9),B.M,A.c1(c9,!1,c9,a6,D.b8p,c9,!1,c9,c9,c9,c9,c9,c9,2,c9,!1,new C.cBZ(c8),c9,c9,c9,!1,c9,c9,B.N,c9,B.P,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.ar(v,new A.aK(k,1,B.V,-1)))
u=(f?t.k2:a3).k(0.35)
t=A.i(12)
b7=A.X(B.dv,b7,c9,c9,c9,20)
d6=A.aF(new A.cF(B.oH,A.fE(A.a([w,B.Q,i,B.Q,d6,B.Q,v,B.Q,A.bW(new A.Q(B.aC,A.y(A.a([A.r(A.a([b7,B.D,A.c("Where Branding Elements Are Used",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.af,c8.YX("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),c8.YX("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),c8.YX("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),c8.YX("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,u,c9,c9,c9,new A.ar(t,B.F)),D.cMH],s),c9,c9,B.aC,c9,c9,!1),c9),c9,c9)
w=A.G(d8)
b5=A.a([new A.b4(0,B.ah,B.Y.k(0.08),B.vm,8)],b5)
v=c8.go?c9:c8.gaGV()
u=A.b2(c9,c9,c9,B.k0,c9,new A.ar(A.i(12),B.F),c9,c9,c9)
t=c8.go
s=t?B.iW:B.uC
return A.cm(d4,c9,d6,A.ef(!0,A.t(c9,A.bq(s,A.c(t?"Saving Template...":"Save Template Settings",c9,c9,c9,c9,c9,B.dM,c9,c9,c9),v,u),B.m,c9,c9,new A.v(w.at,c9,c9,c9,b5,c9,B.p),c9,c9,c9,c9,B.nA,c9,c9,c9),!0,!1,B.a9,!0,!0),!1,c9,c9)},
a1b(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.z(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.eq0().$1$textStyle(v)
case"poppins":return A.EI().$1$textStyle(v)
case"roboto_mono":return C.eq1().$1$textStyle(v)
default:return C.eq_().$1$textStyle(v)}},
oI(d,e,f){return this.a1b(d,null,e,null,f)},
byL(d,e,f){return this.a1b(d,null,e,f,null)},
Kg(d,e){return this.a1b(d,null,e,null,null)},
byM(d,e,f){return this.a1b(null,d,e,null,f)},
aFu(d,e,f){var x=null,w=A.f2(d,x,x)
if(w==null)return A.bk(x,f,f)
return A.nd(B.a2,x,x,new C.cB9(f),B.dV,e,x,f,w,x,x,!1,B.dY,f)},
aFt(d,e){return this.aFu(d,B.k7,e)},
YX(d,e){var x,w=null,v=this.c
v.toString
v=A.t(w,w,B.m,w,w,new A.v(A.G(v).ax.b,w,w,w,w,w,B.at),w,6,w,D.aL9,w,w,w,6)
x=this.c
x.toString
x=A.G(x)
return new A.Q(B.hV,A.r(A.a([v,A.H(A.aE4(w,w,w,B.h4,w,w,!0,w,A.h1(A.a([A.h1(w,w,w,w,w,w,w,w,w,B.bS,d+": "),A.h1(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.N,w,w,B.ci,B.d6),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["at<~>()","S({background:uj?,backgroundColor:U?,color:U?,decoration:y4?,decorationColor:U?,decorationStyle:Jm?,decorationThickness:al?,fontFeatures:T<C6>?,fontSize:al?,fontStyle:GP?,fontWeight:nc?,foreground:uj?,height:al?,letterSpacing:al?,locale:lm?,shadows:T<o5>?,textBaseline:vX?,textStyle:S?,wordSpacing:al?})","Aw(nu)","L(a0?)"])
C.bLI.prototype={
$1(d){var x=this.a
return this.b.$1(C.bLF(x.b,x.a.gON()))},
$S(){return this.c.i("0/(nu)")}}
C.bLJ.prototype={
$1(d){var x=this.a
return C.bLF(x.b,x.a.gON())},
$S:z+2}
C.bqu.prototype={
$0(){var $async$$0=A.j(function(b0,b1){switch(b0){case 2:s=v
x=s.pop()
break
case 1:t.push(b1)
x=u}for(;;)switch(x){case 0:a4=r.a
a5=null
a8=A
a9="plugins.flutter.io/firebase_storage/taskEvent/"
x=3
return A.cr(a4.f,$async$$0,w)
case 3:a6=new a8.x4(a9+b1,B.eK).a7v()
u=5
g=new A.lA(A.hH(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cr(g.F(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.gZ()
p=D.chn[J.o(q,"taskState")]
if(p===B.Re){a4.c=!0
o=A.d1(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.zv}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.nU("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.N(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a1s()
a0=new C.O1(d,a0,p,a0)
a2=$.e1()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.as(A.b9("Future already completed"))
f.jK(A.p6(m,null))}x=12
break}if(p===B.zv){a4.c=!0
a0=A.d1(J.o(q,"snapshot"),f,e)
a1=$.a1s()
j=new C.O1(d,a0,p,a0)
a0=$.e1()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.GN||p===B.GM||p===B.Rd){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.zv}else a0=!1
x=a0?14:15
break
case 14:k=A.d1(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a1s()
a3=new C.O1(d,a0,p,a0)
a0=$.e1()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cr(A.iN(j),$async$$0,w)
case 16:case 15:if(p===B.GN){a4.c=!0
f=a4.d
if(f!=null){e=a4.x
e===$&&A.b()
a4=f.a
if((a4.a&30)!==0)A.as(A.b9("Future already completed"))
a4.ou(e)}x=12
break}x=11
break
case 12:s.push(10)
x=9
break
case 8:s=[5]
case 9:u=5
x=17
return A.cr(g.aF(),$async$$0,w)
case 17:x=s.pop()
break
case 10:u=2
x=7
break
case 5:u=4
a7=t.pop()
i=A.ad(a7)
h=A.bm(a7)
C.dRn(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cr(null,0,w)
case 2:return A.cr(t.at(-1),1,w)}})
var x=0,w=A.tl($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.tn(w)},
$S:1899}
C.bqs.prototype={
$1(d){return d.iK()},
$S:607}
C.bqt.prototype={
$1(d){return d.aF()},
$S:607}
C.bqv.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e5(x,y.i)},
$S:1901}
C.dl4.prototype={
$1(d){return C.le(d.b,J.o(this.a,d.a))},
$S:210}
C.cAQ.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cAR.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cAP.prototype={
$0(){var x,w,v,u,t,s,r,q=null,p=this.a,o=this.b,n=A.E(o.h(0,"prefix"))
if(n==null)n="REC"
p.x.sai(n)
p.k1=J.p(o.h(0,"resetOnFinancialYear"),!0)
n=A.E(o.h(0,"customTerms"))
if(n==null)n=""
p.y.sai(n)
n=A.E(o.h(0,"footerText"))
if(n==null)n="Thank you for your payment! \ud83d\udcda"
p.z.sai(n)
p.as=A.E(o.h(0,"stampUrl"))
n=A.bg(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.aW(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.aW(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.E(o.h(0,"watermarkUrl"))
n=A.bg(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.aW(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a6(n==null?0.08:n,0.02,0.4)
n=A.aW(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a6(n==null?0.88:n,0.1,0.98)
n=A.aW(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.E(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.E(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dy1(A.E(o.h(0,"fontFamily")))
x=A.E(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d2("FF"+x,q,16)
p.fx=A.bu(B.l.a5(w,24)&255,B.l.a5(w,16)&255,B.l.a5(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.e2(n,n.r,n.e,A.D(n).i("e2<1>"));s.F();){r=s.d
if(o.aq(r))n.j(0,r,A.ip(o.h(0,r)))}p.Q=!1},
$S:0}
C.cAW.prototype={
$1(d){var x=null,w=A.a([A.c2(!1,x,x,x,!0,x,x,x,!0,x,x,D.aXL,x,x,x,x,new C.cAT(d),!1,x,x,x,x,x,x,x,x,D.dcf,x,x,x),A.c2(!1,x,x,x,!0,x,x,x,!0,x,x,D.b5L,x,x,x,x,new C.cAU(d),!1,x,x,x,x,x,x,x,x,B.H3,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c2(!1,x,x,x,!0,x,x,x,!0,x,x,D.aYf,x,x,x,x,new C.cAV(v,d),!1,x,x,x,x,x,x,x,x,D.dkm,x,x,x))
return A.ef(!0,A.bL(B.R,w,B.aX,B.R,0,0),!0,!1,B.a9,!0,!0)},
$S:40}
C.cAT.prototype={
$0(){A.a4(this.a,!1).P(B.jf)
return null},
$S:0}
C.cAU.prototype={
$0(){A.a4(this.a,!1).P(B.jR)
return null},
$S:0}
C.cAV.prototype={
$0(){A.a4(this.b,!1).P(null)
var x=this.a
x.t(new C.cAS(x))},
$S:0}
C.cAS.prototype={
$0(){return this.a.as=null},
$S:0}
C.cAX.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cAY.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cAZ.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cB4.prototype={
$1(d){var x,w=null,v=A.a([A.c2(!1,w,w,w,!0,w,w,w,!0,w,w,B.CC,w,w,w,w,new C.cB0(d),!1,w,w,w,w,w,w,w,w,B.RH,w,w,w),A.c2(!1,w,w,w,!0,w,w,w,!0,w,w,B.y_,w,w,w,w,new C.cB1(d),!1,w,w,w,w,w,w,w,w,D.d_B,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c2(!1,w,w,w,!0,w,w,w,!0,w,w,D.b5p,w,w,w,w,new C.cB2(d),!1,w,w,w,w,w,D.deQ,w,w,D.d1O,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c2(!1,w,w,w,!0,w,w,w,!0,w,w,B.pl,w,w,w,w,new C.cB3(u,d),!1,w,w,w,w,w,w,w,w,D.d4j,w,w,w))
return A.ef(!0,A.bL(B.R,v,B.aX,B.R,0,0),!0,!1,B.a9,!0,!0)},
$S:40}
C.cB0.prototype={
$0(){A.a4(this.a,!1).P("gallery")
return null},
$S:0}
C.cB1.prototype={
$0(){A.a4(this.a,!1).P("camera")
return null},
$S:0}
C.cB2.prototype={
$0(){A.a4(this.a,!1).P("use_library_logo")
return null},
$S:0}
C.cB3.prototype={
$0(){A.a4(this.b,!1).P(null)
var x=this.a
x.t(new C.cB_(x))},
$S:0}
C.cB_.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cB5.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cB6.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cB7.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cB8.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cBb.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cBc.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cBa.prototype={
$1(d){return this.aVU(d)},
aVU(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:245}
C.cBI.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.aw_(x)},
$S:1902}
C.cBJ.prototype={
$1(d){var x=this.a
return x.t(new C.cBA(x))},
$S:7}
C.cBA.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cBK.prototype={
$1(d){var x=this.a
return x.t(new C.cBz(x,d))},
$S:2}
C.cBz.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cBV.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k,j
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:m=s.a
l=m.gO().E($.aA(),y.T)
k=l==null?A.dg():l
m.t(new C.cBx(m))
v=3
p=$.f
o=(p==null?$.f=$.K():p).D("[DEFAULT]")
A.C(o,$.a6(),!0)
p=A.a2(new A.J(o))
x=6
return A.d(new A.no(p).Du(k),$async$$0)
case 6:r=e
p=s.b
if(p.e!=null)p.K(y.q).f.a1(A.aR(null,null,null,B.W,B.a6,B.y,null,A.c("Synced counter to #"+B.d.eg(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
j=u.pop()
q=A.ad(j)
p=s.b
if(p.e!=null)p.K(y.q).f.a1(A.aR(null,null,null,null,null,B.y,null,A.c("Repair failed: "+A.q(q),null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(m.c!=null)m.t(new C.cBy(m))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cBx.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cBy.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cC_.prototype={
$1(d){var x=null,w=this.a,v=A.a1(w.fx.q(0,d)?B.B:B.an,3),u=w.fx.q(0,d)?A.a([new A.b4(1,B.ah,d.k(0.5),B.a0,8)],y.V):x,t=w.fx.q(0,d)?D.aWW:x
return A.fi(x,A.k1(t,x,B.bm,new A.v(d,x,v,x,u,x,B.at),B.jE,x,36,D.aKT,x,36),B.G,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cBw(w,d),x,x,x,x,x,x,!1,B.ch)},
$S:1903}
C.cBw.prototype={
$0(){var x=this.a
return x.t(new C.cBe(x,this.b))},
$S:0}
C.cBe.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cC0.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b3w(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.t(new C.cBv(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cBv.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cC1.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.eY(x,x,x,A.c(d.b,x,x,x,x,x,w.byM(v,12,u?B.w:B.aZ),x,x,x),x,x,new C.cBu(w,d),x,u,x,x,x)},
$S:1904}
C.cBu.prototype={
$1(d){var x=this.a
x.t(new C.cBd(x,this.b))},
$S:2}
C.cBd.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cC2.prototype={
$1(d){var x=this.a
return x.t(new C.cBt(x,d))},
$S:2}
C.cBt.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cC3.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q,p
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:p=u.a
p.t(new C.cBp(p))
try{r=p.as
r.toString
t=A.dx7(r,225)
p.t(new C.cBq(p,t))
if(p.c!=null)u.b.K(y.q).f.a1(D.cNd)}catch(o){s=A.ad(o)
if(p.c!=null)u.b.K(y.q).f.a1(A.aR(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))}finally{if(p.c!=null)p.t(new C.cBr(p))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cBp.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cBq.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cBr.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cC4.prototype={
$0(){var x=this.a
return x.t(new C.cBo(x))},
$S:0}
C.cBo.prototype={
$0(){return this.a.as=null},
$S:0}
C.cC5.prototype={
$1(d){var x=this.a
return x.t(new C.cBn(x,d))},
$S:77}
C.cBn.prototype={
$0(){return this.a.ax=A.yx(B.l.N(this.b,1))},
$S:0}
C.cBL.prototype={
$1(d){var x=this.a
return x.t(new C.cBm(x,this.b))},
$S:2}
C.cBm.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cBM.prototype={
$1(d){var x=this.a
return x.t(new C.cBl(x,d))},
$S:77}
C.cBl.prototype={
$0(){return this.a.ay=A.yx(B.l.N(this.b,2))},
$S:0}
C.cBN.prototype={
$1(d){var x=this.a
return x.t(new C.cBk(x,d))},
$S:2}
C.cBk.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cBO.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.t(new C.cBH(q))
try{t=A.dx7(u.b,225)
q.t(new C.cBi(q,t))
if(q.c!=null)u.c.K(y.q).f.a1(D.cPa)}catch(p){s=A.ad(p)
if(q.c!=null)u.c.K(y.q).f.a1(A.aR(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))}finally{if(q.c!=null)q.t(new C.cBj(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cBH.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cBi.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cBj.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cBP.prototype={
$0(){var x=this.a
return x.t(new C.cBG(x))},
$S:0}
C.cBG.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cBQ.prototype={
$1(d){var x=this.a
return x.t(new C.cBF(x,d))},
$S:77}
C.cBF.prototype={
$0(){return this.a.cx=A.yx(B.l.N(this.b,2))},
$S:0}
C.cBR.prototype={
$1(d){var x=this.a
return x.t(new C.cBE(x,d))},
$S:77}
C.cBE.prototype={
$0(){return this.a.cy=A.yx(B.l.N(this.b,2))},
$S:0}
C.cBS.prototype={
$1(d){var x=this.a
return x.t(new C.cBD(x,d))},
$S:2}
C.cBD.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cBT.prototype={
$1(d){var x=this.a
return x.t(new C.cBC(x,d))},
$S:2}
C.cBC.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cBU.prototype={
$1(d){var x=this.a
return x.t(new C.cBB(x,d))},
$S:2}
C.cBB.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cBW.prototype={
$1(d){var x=this.a
return x.t(new C.cBs(x,d))},
$S:2}
C.cBs.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cBX.prototype={
$1(d){var x=this.a
return x.t(new C.cBh(x,d))},
$S:2}
C.cBh.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cBY.prototype={
$1(d){var x=this.a
return x.t(new C.cBg(x))},
$S:7}
C.cBg.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cBZ.prototype={
$1(d){var x=this.a
return x.t(new C.cBf(x))},
$S:7}
C.cBf.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cB9.prototype={
$3(d,e,f){var x=this.a
return A.bk(null,x,x)},
$S:1905};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"epF","Ev",3)
var u
w(u=C.ajx.prototype,"gaFd","Fi",0)
w(u,"gaFe","Fj",0)
w(u,"gaGV","Ky",0)
w(u,"gbyN","Rp",0)
v(C,"eq_",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hP",function(){var t=null
return C.hP(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hP(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hP(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hP(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hP(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hP(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hP(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hP(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hP(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hP(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hP(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hP(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hP(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hP(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hP(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hP(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hP(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hP(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"eq0",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hQ",function(){var t=null
return C.hQ(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hQ(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hQ(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hQ(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hQ(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hQ(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hQ(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hQ(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hQ(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hQ(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hQ(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hQ(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hQ(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hQ(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hQ(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hQ(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hQ(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hQ(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"eq1",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hV",function(){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hV(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Uw,A.avk)
w(A.a0,[C.aaa,C.aGl,C.Aw,C.Nz,C.Hi,C.Vj,C.a6I,C.Vo,C.a6O,C.a6J,C.bfw])
w(A.n4,[C.bLI,C.bLJ,C.bqs,C.bqt,C.bqv,C.dl4,C.cAW,C.cB4,C.cBa,C.cBJ,C.cBK,C.cC_,C.cC1,C.cBu,C.cC2,C.cC5,C.cBL,C.cBM,C.cBN,C.cBQ,C.cBR,C.cBS,C.cBT,C.cBU,C.cBW,C.cBX,C.cBY,C.cBZ,C.cB9])
x(C.aH3,C.aGl)
x(C.a7S,A.avn)
x(C.aAo,A.xN)
x(C.bqr,A.aGm)
w(A.q9,[C.bqu,C.cAQ,C.cAR,C.cAP,C.cAT,C.cAU,C.cAV,C.cAS,C.cAX,C.cAY,C.cAZ,C.cB0,C.cB1,C.cB2,C.cB3,C.cB_,C.cB5,C.cB6,C.cB7,C.cB8,C.cBb,C.cBc,C.cBA,C.cBz,C.cBV,C.cBx,C.cBy,C.cBw,C.cBe,C.cC0,C.cBv,C.cBd,C.cBt,C.cC3,C.cBp,C.cBq,C.cBr,C.cC4,C.cBo,C.cBn,C.cBm,C.cBl,C.cBk,C.cBO,C.cBH,C.cBi,C.cBj,C.cBP,C.cBG,C.cBF,C.cBE,C.cBD,C.cBC,C.cBB,C.cBs,C.cBh,C.cBg,C.cBf])
x(C.bqg,C.bqr)
x(C.O1,A.nu)
x(C.zD,A.E3)
x(C.cx7,A.Yj)
x(C.Ij,A.qb)
x(C.ajx,A.pc)
x(C.cBI,A.qa)})()
A.yq(b.typeUniverse,JSON.parse('{"aGl":{"at":["Aw"]},"aH3":{"at":["Aw"]},"aAo":{"xN":[]},"O1":{"nu":[]},"Ij":{"ak":[],"w":[]},"ajx":{"ap":["Ij"]}}'))
var y=(function rtii(){var x=A.aB
return{J:x("n0"),P:x("cD<hE?>"),U:x("cD<ae<e,@>?>"),I:x("ig<a0?>"),Q:x("q6"),L:x("cj"),r:x("bX"),D:x("l2"),g:x("Np"),Y:x("zD"),V:x("a7<b4>"),O:x("a7<U>"),R:x("a7<me>"),p:x("a7<w>"),j:x("T<@>"),W:x("T<a0?>"),f:x("ae<@,@>"),E:x("V<U,w>"),K:x("a0"),N:x("e"),h:x("Aw"),i:x("nu"),F:x("ek"),l:x("w"),M:x("bJ<nu>"),u:x("aS<nu>"),q:x("r3"),y:x("lA<@>"),v:x("a8"),z:x("@"),S:x("Vj?"),w:x("Hi?"),A:x("T<a0?>?"),n:x("ae<a0?,a0?>?"),X:x("a0?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.UB=new C.cx7()
D.aZi=new A.A(B.xZ,36,B.aO,null,null,null)
D.aBW=new A.df(B.a2,null,null,D.aZi,null)
D.b_Y=new A.A(B.ZC,36,B.aO,null,null,null)
D.aCm=new A.df(B.a2,null,null,D.b_Y,null)
D.aIp=new A.m6(28,null,null,null,null,null)
D.aKT=new A.ai(0,0,10,0)
D.aL9=new A.ai(0,5,8,0)
D.aS6=new A.a3(62848,"MaterialIcons",null,!1)
D.aTP=new A.a3(983528,"MaterialIcons",null,!1)
D.aUz=new A.A(B.pg,16,B.bv,null,null,null)
D.aWW=new A.A(B.nR,18,B.B,null,null,null)
D.aQy=new A.a3(57648,"MaterialIcons",null,!1)
D.aXL=new A.A(D.aQy,null,null,null,null,null)
D.aYf=new A.A(B.LL,null,B.a5,null,null,null)
D.aYg=new A.A(B.uj,18,null,null,null,null)
D.a0H=new A.A(B.LM,10,B.B,null,null,null)
D.b0v=new A.A(B.a_m,null,null,null,null,null)
D.b5p=new A.A(B.uo,null,B.bv,null,null,null)
D.aR_=new A.a3(58554,"MaterialIcons",null,!1)
D.b5L=new A.A(D.aR_,null,null,null,null,null)
D.b7E=new A.aV(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.aQM=new A.a3(58044,"MaterialIcons",null,!1)
D.aWR=new A.A(D.aQM,null,null,null,null,null)
D.b8p=new A.aV(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aWR,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.b9w=new C.zD(0,"paused")
D.b9x=new C.zD(1,"running")
D.b9y=new C.zD(2,"success")
D.b9z=new C.zD(3,"canceled")
D.b9A=new C.zD(4,"error")
D.bXK=x([D.b9w,D.b9x,D.b9y,D.b9z,D.b9A],A.aB("a7<zD>"))
D.cGx=new A.bh(-12,"-12\xb0 (Authentic)")
D.cGu=new A.bh(0,"0\xb0 (Straight)")
D.cG9=new A.bh(-20,"-20\xb0 (Tilt)")
D.cFZ=new A.bh(12,"+12\xb0 (Right)")
D.bZX=x([D.cGx,D.cGu,D.cG9,D.cFZ],A.aB("a7<+(al,e)>"))
D.chn=x([B.Rd,B.GM,B.GN,B.zv,B.Re],A.aB("a7<DD>"))
D.aN_=new A.ai(4,0,0,8)
D.daY=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.kE,null,null,null,null,null,null,null,null)
D.cyK=new A.Q(D.aN_,D.daY,null)
D.cMH=new A.cS(null,120,null,null)
D.d3j=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cNd=new A.bK(D.d3j,B.W,null,null,null,null,null,null,null,null,null,null,null,B.K,!1,null,null,null,B.y,null)
D.djX=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cNF=new A.bK(D.djX,B.W,null,null,null,null,null,null,B.a6,null,null,null,null,B.K,!1,null,null,null,B.y,null)
D.djd=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cPa=new A.bK(D.djd,B.W,null,null,null,null,null,null,null,null,null,null,null,B.K,!1,null,null,null,B.y,null)
D.d_B=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d0r=new A.h("Show Helpline & Email",null,B.i5,null,null,null,null,null,null,null,null)
D.d0s=new A.h("Stamp Rotation Angle",null,B.iw,null,null,null,null,null,null,null,null)
D.d1m=new A.h("Renders transparent high-res logo alongside title",null,B.cS,null,null,null,null,null,null,null,null)
D.d1O=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d2B=new A.h("Show Terms & Conditions",null,B.i5,null,null,null,null,null,null,null,null)
D.d4d=new A.h("Presets: ",null,B.q2,null,null,null,null,null,null,null,null)
D.d4j=new A.h("Remove Custom Watermark",null,B.jr,null,null,null,null,null,null,null,null)
D.d5a=new A.h("Background Watermark Logo",null,B.h6,null,null,null,null,null,null,null,null)
D.d5L=new A.h("Show Library Logo in Header",null,B.i5,null,null,null,null,null,null,null,null)
D.d5W=new A.h("Show Allocated Seat & Hall",null,B.i5,null,null,null,null,null,null,null,null)
D.d6G=new A.h("A4 Full Sheet",null,B.GX,null,null,null,null,null,null,null,null)
D.d7H=new A.h("Watermark Faintness / Opacity",null,B.iw,null,null,null,null,null,null,null,null)
D.cSN=new A.S(!0,B.bv,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.d8_=new A.h("Revert to Main Logo",null,D.cSN,null,null,null,null,null,null,null,null)
D.d9z=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cS,null,null,null,null,null,null,null,null)
D.daH=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cS,null,null,null,null,null,null,null,null)
D.dbQ=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.e9,null,null,null,null,null,null,null,null)
D.dcf=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.dcm=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.i5,null,null,null,null,null,null,null,null)
D.de9=new A.h("Includes authorized signature line below the official seal",null,B.cS,null,null,null,null,null,null,null,null)
D.deQ=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dfH=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.atk=new A.h("Auto-Remove Paper Background",null,B.bL,null,null,null,null,null,null,null,null)
D.di3=new A.h("Remove Stamp",null,B.RC,null,null,null,null,null,null,null,null)
D.djD=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.q2,null,null,null,null,null,null,null,null)
D.dkm=new A.h("Remove Stamp",null,B.jr,null,null,null,null,null,null,null,null)
D.dkH=new A.h("Watermark Size / Coverage",null,B.iw,null,null,null,null,null,null,null,null)
D.dlB=new A.h("Show Authorized Signatory Line",null,B.i5,null,null,null,null,null,null,null,null)
D.dmy=new A.h("Prints official helpline and reception email under title",null,B.cS,null,null,null,null,null,null,null,null)
D.dmM=new A.h("Stamp Size / Scale",null,B.iw,null,null,null,null,null,null,null,null)
D.doS=A.ce("Uw")
D.dpg=A.ce("aaa")
D.dpo=A.ce("Aw")})();(function staticFields(){$.dwD=A.I(y.N,A.aB("Uw"))
$.e7E=A.I(y.N,A.aB("a7S"))
$.dJK=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"ex9","dCN",()=>new C.bfw(B.d.gcJ("")?".":""))})()};
(a=>{a["WKzZfKuZq8b4ELMn4eYDOls1VtI="]=a.current})($__dart_deferred_initializers__);