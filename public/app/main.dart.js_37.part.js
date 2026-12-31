((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
ejA(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.e45("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.e45("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.c.aH(s,"gs://"))w=B.c.hS(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dKh.aq(v)){t=$.dKh.h(0,v)
t.toString
return t}u=new C.VW(d,w,t,"plugins.flutter.io/firebase_storage")
$.dKh.j(0,v,u)
return u},
e45(d){throw A.w(A.ejq("no-bucket",d,"firebase_storage",null))},
abJ(d,e){A.C(e,$.dHQ(),!0)
return new C.abI(e,d)},
bPA(d,e){A.C(e,$.a2Z(),!0)
return new C.B7(e,d)},
VW:function VW(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
abI:function abI(d,e){this.a=d
this.b=e},
aIl:function aIl(){},
bPD:function bPD(d,e,f){this.a=d
this.b=e
this.c=f},
bPE:function bPE(d){this.a=d},
aJ9:function aJ9(d,e){this.a=d
this.b=e},
B7:function B7(d,e){this.a=d
this.b=e},
emd(d){return new C.WL(d.a,d.b,d.c,d.d,d.e,d.f)},
a9t:function a9t(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dXM(d,e){var x=A.dLS(e),w=$.dHQ()
x=new C.aCi(x,d)
$.dT().j(0,x,w)
return x},
aCi:function aCi(d,e){this.a=d
this.b=e},
emf(d,e,f,g,h){var x,w,v=e.b
v=$.dQB().a8X(new C.OT(e.ghB().a.a,null,v),new C.I5(v,f,"putData"),g,C.emd(h),d)
x=$.dHS()
w=new C.btw(v,e)
$.dT().j(0,w,x)
w.bal(d,e,f,v)
return w},
btH:function btH(){},
btK:function btK(d,e){this.a=d
this.b=e},
btI:function btI(){},
btJ:function btJ(){},
btL:function btL(d){this.a=d},
btw:function btw(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
emh(d,e,f){var x=$.a2Z(),w=new C.Po(d,f,e,f)
$.dT().j(0,w,x)
return w},
Po:function Po(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
e39(d,e,f){var x,w,v,u=null
if(d==null)throw A.w(A.lW("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aR(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bj(w)
v=A.Q(x.h(d,1))
throw A.w(A.lW(w,x.h(d,2),v,u))}else if(x.gc9(d)&&x.h(d,0)==null)throw A.w(A.lW("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.dd(d)},
lO(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.a6(d)===J.a6(e)&&A.HU(d,0,y.z).hf(0,new C.dxC(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gH(d)!==e.gH(e))return!1
for(x=d.geQ(),x=x.gae(x);x.G();){w=x.ga1()
u=e.geQ()
u=u.gae(u)
t=w.a
for(;;){if(!u.G()){v=!1
break}s=u.ga1()
if(C.lO(t,s.a))if(C.lO(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
Fh(d){var x,w,v
if(y.j.b(d))return A.bw(J.eN(d,C.eFv(),y.X))
if(y.f.b(d)){for(x=d.geQ(),x=x.gae(x),w=0;x.G();){v=x.ga1()
w+=(C.Fh(v.a)*31^C.Fh(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gK(9221120237041091e3)
if(x&&d===0)return B.j.gK(0)
return J.aO(d)},
dxC:function dxC(d){this.a=d},
Ab:function Ab(d,e){this.a=d
this.b=e},
OT:function OT(d,e,f){this.a=d
this.b=e
this.c=f},
I5:function I5(d,e,f){this.a=d
this.b=e
this.c=f},
WG:function WG(d){this.a=d},
a8j:function a8j(d,e){this.a=d
this.b=e},
WL:function WL(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a8p:function a8p(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a8k:function a8k(d,e,f){this.a=d
this.b=e
this.c=f},
cFX:function cFX(){},
biB:function biB(d){this.b=d},
ep6(){return new C.Jb(null)},
Jb:function Jb(d){this.a=d},
alb:function alb(d,e,f,g,h){var _=this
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
_.k4=_.k3=_.k2=_.k1=_.id=_.go=!1
_.d=$
_.c=_.a=null},
cKi:function cKi(d){this.a=d},
cKj:function cKj(d){this.a=d},
cKh:function cKh(d,e){this.a=d
this.b=e},
cKo:function cKo(d){this.a=d},
cKl:function cKl(d){this.a=d},
cKm:function cKm(d){this.a=d},
cKn:function cKn(d,e){this.a=d
this.b=e},
cKk:function cKk(d){this.a=d},
cKp:function cKp(d){this.a=d},
cKq:function cKq(d,e){this.a=d
this.b=e},
cKr:function cKr(d){this.a=d},
cKx:function cKx(d,e){this.a=d
this.b=e},
cKt:function cKt(d){this.a=d},
cKu:function cKu(d){this.a=d},
cKv:function cKv(d){this.a=d},
cKw:function cKw(d,e){this.a=d
this.b=e},
cKs:function cKs(d){this.a=d},
cKy:function cKy(d,e){this.a=d
this.b=e},
cKz:function cKz(d){this.a=d},
cKA:function cKA(d,e){this.a=d
this.b=e},
cKB:function cKB(d){this.a=d},
cKE:function cKE(d){this.a=d},
cKF:function cKF(d){this.a=d},
cKD:function cKD(d){this.a=d},
cLc:function cLc(d){this.a=d},
cLd:function cLd(d){this.a=d},
cLy:function cLy(d){this.a=d},
cLx:function cLx(d,e){this.a=d
this.b=e},
cKI:function cKI(d){this.a=d},
cLe:function cLe(d){this.a=d},
cL4:function cL4(d){this.a=d},
cLp:function cLp(d){this.a=d},
cL3:function cL3(d,e){this.a=d
this.b=e},
cLA:function cLA(d,e){this.a=d
this.b=e},
cLz:function cLz(d){this.a=d},
cL2:function cL2(d,e){this.a=d
this.b=e},
cLB:function cLB(d,e){this.a=d
this.b=e},
cL0:function cL0(d){this.a=d},
cL1:function cL1(d){this.a=d},
cLC:function cLC(d){this.a=d},
cL_:function cL_(d,e){this.a=d
this.b=e},
cKH:function cKH(d,e){this.a=d
this.b=e},
cLD:function cLD(d,e){this.a=d
this.b=e},
cKZ:function cKZ(d,e){this.a=d
this.b=e},
cLE:function cLE(d){this.a=d},
cKY:function cKY(d,e){this.a=d
this.b=e},
cKG:function cKG(d,e){this.a=d
this.b=e},
cLF:function cLF(d){this.a=d},
cKX:function cKX(d,e){this.a=d
this.b=e},
cLf:function cLf(d,e){this.a=d
this.b=e},
cKT:function cKT(d){this.a=d},
cKU:function cKU(d,e){this.a=d
this.b=e},
cKW:function cKW(d){this.a=d},
cLg:function cLg(d){this.a=d},
cKS:function cKS(d){this.a=d},
cLh:function cLh(d){this.a=d},
cKR:function cKR(d,e){this.a=d
this.b=e},
cLi:function cLi(d,e){this.a=d
this.b=e},
cKQ:function cKQ(d,e){this.a=d
this.b=e},
cLj:function cLj(d){this.a=d},
cKP:function cKP(d,e){this.a=d
this.b=e},
cLk:function cLk(d){this.a=d},
cKO:function cKO(d,e){this.a=d
this.b=e},
cLl:function cLl(d,e,f){this.a=d
this.b=e
this.c=f},
cKL:function cKL(d){this.a=d},
cKM:function cKM(d,e){this.a=d
this.b=e},
cKN:function cKN(d){this.a=d},
cLm:function cLm(d){this.a=d},
cLb:function cLb(d){this.a=d},
cLn:function cLn(d){this.a=d},
cLa:function cLa(d,e){this.a=d
this.b=e},
cLo:function cLo(d){this.a=d},
cL9:function cL9(d,e){this.a=d
this.b=e},
cLq:function cLq(d){this.a=d},
cL8:function cL8(d,e){this.a=d
this.b=e},
cLr:function cLr(d){this.a=d},
cL7:function cL7(d,e){this.a=d
this.b=e},
cLs:function cLs(d){this.a=d},
cL6:function cL6(d,e){this.a=d
this.b=e},
cLt:function cLt(d){this.a=d},
cL5:function cL5(d,e){this.a=d
this.b=e},
cLu:function cLu(d){this.a=d},
cKV:function cKV(d,e){this.a=d
this.b=e},
cLv:function cLv(d){this.a=d},
cKK:function cKK(d){this.a=d},
cLw:function cLw(d){this.a=d},
cKJ:function cKJ(d){this.a=d},
cKC:function cKC(d){this.a=d},
e4y(d,e){if(!y.L.b(d)||!(d instanceof A.r_))A.oZ(d,e)
A.oZ(new A.og("firebase_storage",d.b,d.a,null),e)},
eCA(d,e,f){var x=A.pA(d,e),w=new A.aV($.b4,f.i("aV<0>"))
w.nm(x)
return w},
hC(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LH(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.L([B.rw,new A.c2("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.of,new A.c2("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.og,new A.c2("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.oh,new A.c2("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.oi,new A.c2("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.oj,new A.c2("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.ok,new A.c2("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.pt,new A.c2("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.rD,new A.c2("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xZ,new A.c2("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.rx,new A.c2("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.ry,new A.c2("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.rz,new A.c2("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.rA,new A.c2("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.rB,new A.c2("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.rC,new A.c2("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.uF,new A.c2("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.y_,new A.c2("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hD(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LH(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.L([B.rw,new A.c2("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.of,new A.c2("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.og,new A.c2("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.oh,new A.c2("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.oi,new A.c2("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.oj,new A.c2("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.ok,new A.c2("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.pt,new A.c2("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.rD,new A.c2("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xZ,new A.c2("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.rx,new A.c2("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.ry,new A.c2("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.rz,new A.c2("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.rA,new A.c2("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.rB,new A.c2("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.rC,new A.c2("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.uF,new A.c2("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.y_,new A.c2("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
hI(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LH(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.L([B.rw,new A.c2("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.of,new A.c2("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.og,new A.c2("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.oh,new A.c2("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.oi,new A.c2("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.oj,new A.c2("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.ok,new A.c2("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xZ,new A.c2("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.rx,new A.c2("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.ry,new A.c2("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.rz,new A.c2("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.rA,new A.c2("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.rB,new A.c2("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.rC,new A.c2("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[13],C)
D=c[82]
E=c[71]
C.VW.prototype={
t(d,e){if(e==null)return!1
return e instanceof C.VW&&e.d.a.a===this.d.a.a&&e.e===this.e},
gK(d){return A.aP(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dw6.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.abI.prototype={
gdi(){return B.h.gam(this.a.a.a.split("/"))},
bOw(d){var x,w
if(d.e!=null)return d
x=B.h.gam(this.a.a.a.split("/"))
w=$.dHZ().aqI(x,null)
if(w==null)return d
return new A.Zv(d.a,d.b,d.c,d.d,w,d.f)},
t(d,e){if(e==null)return!1
return e instanceof C.abI&&e.a.a.a===this.a.a.a&&e.b.t(0,this.b)},
gK(d){return A.aP(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dwv.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aIl.prototype={
p6(d,e){return this.bRu(d,e)},
cl(d){return this.p6(d,null)},
bRu(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$p6=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHV().p6(d,e),$async$p6)
case 3:v=C.bPA(u.b,t.gPw())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$p6,w)},
eG(d,e,f){return this.a.gHV().eG(new C.bPD(this,d,f),e,f)},
bv(d,e){return this.eG(d,null,e)},
ja(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$ja=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHV().ja(d),$async$ja)
case 3:v=C.bPA(u.b,t.gPw())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$ja,w)},
fR(d,e){return this.a.gHV().bv(new C.bPE(this),y.h).fR(d,e)},
eH(d){return this.fR(d,null)},
$iaq:1}
C.aJ9.prototype={}
C.B7.prototype={
t(d,e){var x,w
if(e==null)return!1
if(e instanceof C.B7){x=e.b
w=this.b
x=C.abJ(x,e.a.gL()).t(0,C.abJ(w,this.a.gL()))&&x.t(0,w)}else x=!1
return x},
gK(d){var x=this.b
return A.aP(x,C.abJ(x,this.a.gL()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dwD.p(0)+"(ref: "+C.abJ(this.b,x.gL()).p(0)+", state: "+x.gbn().p(0)+")"}}
C.a9t.prototype={
aRg(d,e){var x,w=d.a.a+"|"+e,v=$.emc,u=v.h(0,w)
if(u==null){u=$.b1E()
x=new C.a9t(12e4,6e5,6e5,d,e)
$.dT().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
at7(d){return C.dXM(this,d)}}
C.aCi.prototype={
gc4n(){var x=this.b
return new C.OT(x.ghB().a.a,null,x.b)},
gc4o(){var x=this.a.a
return new C.I5(this.b.b,x,B.h.gam(x.split("/")))},
v3(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$v3=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dQB().a8W(s.gc4n(),s.gc4o()),$async$v3)
case 7:r=e
v=r
x=1
break
u=2
x=6
break
case 4:u=3
n=t.pop()
q=A.ae(n)
p=A.bp(n)
C.e4y(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$v3,w)},
ast(d,e){var x=$.dXI
$.dXI=x+1
return C.emf(x,this.b,this.a.a,d,e)}}
C.btH.prototype={
bal(d,e,f,g){var x=this,w=new C.btK(x,f).$0()
x.e=A.io(w,new C.btI(),new C.btJ(),A.K(w).i("aS.T"))
x.x=C.emh(x.w,B.Ht,A.L(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gPw(){var x=this.x
x===$&&A.b()
return x},
gHV(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHV=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e6(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.eCA(t,A.pm(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gam(0).cl(new C.btL(u))
t=u.d
v=(t==null?u.d=new A.bQ(new A.aV($.b4,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHV,w)}}
C.btw.prototype={}
C.Po.prototype={
gL(){return C.dXM(this.c,this.d.h(0,"path"))}}
C.Ab.prototype={
X(){return"InternalStorageTaskState."+this.b}}
C.OT.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.OT)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Fh(w)}}
C.I5.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.I5)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Fh(w)},
gdi(){return this.c}}
C.WG.prototype={
t(d,e){if(e==null)return!1
if(!(e instanceof C.WG)||A.ag(e)!==A.ag(this))return!1
if(this===e)return!0
return C.lO(this.a,e.a)},
gK(d){var x=[A.ag(this)]
B.h.B(x,[this.a])
return C.Fh(x)}}
C.a8j.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8j)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)},
gK(d){var x=[A.ag(this)]
B.h.B(x,[this.a,this.b])
return C.Fh(x)}}
C.WL.prototype={
S3(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.WL)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)&&C.lO(x.d,e.d)&&C.lO(x.e,e.e)&&C.lO(x.f,e.f)},
gK(d){var x=[A.ag(this)]
B.h.B(x,this.S3())
return C.Fh(x)}}
C.a8p.prototype={
S3(){var x=this
return[x.a,x.b,x.c,x.d]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8p)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)&&C.lO(x.d,e.d)},
gK(d){var x=[A.ag(this)]
B.h.B(x,this.S3())
return C.Fh(x)}}
C.a8k.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8k)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Fh(w)}}
C.cFX.prototype={
cU(d,e){var x=this
if(A.fq(e)){d.cS(4)
d.yi(e)}else if(e instanceof C.Ab){d.cS(129)
x.cU(d,e.a)}else if(e instanceof C.OT){d.cS(130)
x.cU(d,[e.a,e.b,e.c])}else if(e instanceof C.I5){d.cS(131)
x.cU(d,[e.a,e.b,e.c])}else if(e instanceof C.WG){d.cS(132)
x.cU(d,[e.a])}else if(e instanceof C.a8j){d.cS(133)
x.cU(d,[e.a,e.b])}else if(e instanceof C.WL){d.cS(134)
x.cU(d,e.S3())}else if(e instanceof C.a8p){d.cS(135)
x.cU(d,e.S3())}else if(e instanceof C.a8k){d.cS(136)
x.cU(d,[e.a,e.b,e.c])}else x.Bf(d,e)},
ne(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.cz(p.es(e))
return x==null?null:D.c0k[x]
case 130:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=v.h(w,0)
u.toString
A.bj(u)
t=A.Q(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.OT(u,t,A.bj(w))
case 131:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=v.h(w,0)
u.toString
A.bj(u)
t=v.h(w,1)
t.toString
A.bj(t)
w=v.h(w,2)
w.toString
return new C.I5(u,t,A.bj(w))
case 132:w=p.es(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.WG(w==null?null:w.hU(0,y.T,y.X))
case 133:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=v.h(w,0)
u.toString
return new C.a8j(A.cy(u),A.Q(v.h(w,1)))
case 134:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=A.Q(v.h(w,0))
t=A.Q(v.h(w,1))
s=A.Q(v.h(w,2))
r=A.Q(v.h(w,3))
q=A.Q(v.h(w,4))
w=y.n.a(v.h(w,5))
if(w==null)w=null
else{v=y.T
v=w.hU(0,v,v)
w=v}return new C.WL(u,t,s,r,q,w)
case 135:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=v.h(w,0)
u.toString
A.cy(u)
t=y.S.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a8p(u,t,s,A.cy(w))
case 136:w=p.es(e)
w.toString
v=y.W
v.a(w)
u=J.aR(w)
t=u.h(w,0)
t.toString
s=y.x
t=J.jq(v.a(t),s)
r=A.Q(u.h(w,1))
w=u.h(w,2)
w.toString
return new C.a8k(t,r,J.jq(v.a(w),s))
default:return p.EK(d,e)}}}
C.biB.prototype={
a8W(d,e){return this.c5q(d,e)},
c5q(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8W=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.i9(t,D.Vr,null,y.I).hj([d,e]),$async$a8W)
case 3:s=r.e39(q.a(g),t,!1)
s.toString
v=A.bj(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8W,w)},
a8X(d,e,f,g,h){return this.c5r(d,e,f,g,h)},
c5r(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8X=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.i9(t,D.Vr,null,y.I).hj([d,e,f,g,h]),$async$a8X)
case 3:s=r.e39(q.a(j),t,!1)
s.toString
v=A.bj(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8X,w)}}
C.Jb.prototype={
aa(){var x=A.L(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.aA()
return new C.alb(x,new A.az(new A.aW("REC",B.ak,B.ag),w),new A.az(B.aw,w),new A.az(new A.aW("Thank you for your payment! \ud83d\udcda",B.ak,B.ag),w),B.kx)}}
C.alb.prototype={
au(){this.aF()
this.Kv()},
v(){var x=this,w=x.x,v=w.V$=$.aA()
w.a_$=0
w=x.y
w.V$=v
w.a_$=0
w=x.z
w.V$=v
w.a_$=0
x.aA()},
Kv(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$Kv=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gL()
k=$.aD()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.c4(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h4(B.kC,null,y.z),$async$Kv)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.c4(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.dc():o
case 4:if(i.length===0){r.q(new C.cKi(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.H():l).C("[DEFAULT]")
A.C(n,$.a3(),!0)
x=10
return A.d(A.a0(new A.G(n)).n("libraries").u(i).n("settings").u("receipt_template").U(),$async$Kv)
case 10:q=e
if(q.gaM()&&r.c!=null){l=q.F()
r.ayT(l==null?A.J(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.q(new C.cKj(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kv,w)},
ayT(d){this.q(new C.cKh(this,d))},
KO(d,e,f){return this.bCS(d,e,f)},
bCS(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$KO=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.Ty(f)
if(s!=null){r=s
if(r.gbT()>300||r.gb7()>300){p=r
o=r.gbT()>=r.gb7()?300:null
r=A.Fo(p,r.gb7()>r.gbT()?300:null,B.yP,o)}k=new Uint8Array(A.cG(A.b12(r,9)))
if(J.a6(k)>102400){r=A.Fo(r,220,B.yP,220)
k=new Uint8Array(A.cG(A.b12(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.H():p).C("[DEFAULT]")
A.C(m,$.a3(),!0)
p=C.ejA(new A.G(m))
o=p.c
if(o==null){o=$.dKg
if(o==null){o=$.b1E()
l=new C.a9t(12e4,6e5,6e5,null,"")
$.dT().j(0,l,o)
$.dKg=l
o=l}o=p.c=o.aRg(p.d,p.e)}p=C.abJ(p,o.at7("/"))
o=p.a
q=C.abJ(p.b,o.b.at7(o.a.bRL("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.ast(p,o.bOw(new A.Zv(null,null,null,null,"image/png",null)))
A.C(o,$.dHS(),!0)
x=7
return A.d(new C.aJ9(o,l),$async$KO)
case 7:x=8
return A.d(q.a.v3(),$async$KO)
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
v="data:image/png;base64,"+B.f_.gjS().bx(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KO,w)},
Fx(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Fx=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gL()
f=g.E($.aD(),y.T)
if(f==null){g=g.E($.c4(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.dc():i
if(J.a6(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dJ(null,new C.cKo(r),g,!1,null,null,!0,!1,y.g),$async$Fx)
case 3:p=a0
if(p==null){x=1
break}r.q(new C.cKp(r))
$.j7=!0
u=5
o=new A.HS()
x=8
return A.d(o.X2(80,800,p),$async$Fx)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ko(),$async$Fx)
case 9:m=a0
l=A.bnp(m,220)
x=10
return A.d(r.KO(q,"stamp",l),$async$Fx)
case 10:k=a0
if(r.c!=null){r.q(new C.cKq(r,k))
g=r.c
g.toString
A.b3A(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ae(e)
g=r.c
if(g!=null)A.Mo(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.j7=!1
$.mi=null
A.t7()
if(r.c!=null)r.q(new C.cKr(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fx,w)},
Fy(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Fy=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gL()
d=e.E($.aD(),y.T)
if(d==null){d=e.E($.c4(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.dc():i
if(J.a6(q)===0){x=1
break}e=e.E($.c4(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dJ(null,new C.cKx(r,h),e,!1,null,null,!0,!1,y.N),$async$Fy)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.c.aH(h,"data:image")||h.length>2000)e.a=r.aeb(h,250)
if(r.c!=null){r.q(new C.cKy(e,r))
e=r.c
e.toString
A.b3A(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.jD:B.k6
r.q(new C.cKz(r))
$.j7=!0
u=5
o=new A.HS()
x=8
return A.d(o.X2(80,800,p),$async$Fy)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ko(),$async$Fy)
case 9:m=a2
l=A.bnp(m,235)
x=10
return A.d(r.KO(q,"watermark",l),$async$Fy)
case 10:k=a2
if(r.c!=null){r.q(new C.cKA(r,k))
e=r.c
e.toString
A.b3A(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ae(a0)
e=r.c
if(e!=null)A.Mo(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.j7=!1
$.mi=null
A.t7()
if(r.c!=null)r.q(new C.cKB(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fy,w)},
aeb(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.c.m(d,",")?d.split(",")[1]:d
r=J.vG(x)
r=A.aB(r,"\n","")
w=A.aB(r,"\r","")
v=B.h0.bx(w)
u=A.Ty(v)
if(u==null)return d
t=u
if(t.gbT()>e||t.gb7()>e){r=t
q=t.gbT()>=t.gb7()?e:null
t=A.Fo(r,t.gb7()>t.gbT()?e:null,B.yP,q)}s=new Uint8Array(A.cG(A.b12(t,9)))
if(J.a6(s)>61440){t=A.Fo(t,180,B.yP,180)
s=new Uint8Array(A.cG(A.b12(t,9)))}r=s
r=B.f_.gjS().bx(r)
return"data:image/png;base64,"+r}catch(p){return d}},
L4(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3
var $async$L4=A.j(function(a4,a5){if(a4===1){t.push(a5)
x=u}for(;;)switch(x){case 0:a0=r.gL()
a1=a0.E($.aD(),y.T)
if(a1==null||a1.length===0){j=a0.E($.c4(),y.P).gA()
i=j==null?null:j.a
a1=i==null?A.dc():i}if(a1.length===0){x=1
break}r.q(new C.cKE(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.c.aH(q,"data:image")||q.length>2000){q=r.aeb(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.c.aH(p,"data:image")||p.length>2000){p=r.aeb(p,512)
r.as=p}if(p.length>256e3){p=""
r.as=null}}h=B.c.l(r.x.a.a)
o=h.length===0?"REC":h
j=y.N
g=y.z
n=A.cJ(r.w,j,g)
J.E(n,"prefix",o)
J.E(n,"resetOnFinancialYear",r.k1)
J.E(n,"customTerms",B.c.l(r.y.a.a))
J.E(n,"footerText",B.c.l(r.z.a.a))
f=p
if(f==null)f=""
J.E(n,"stampUrl",f)
J.E(n,"stampEnabled",r.at)
J.E(n,"stampRotation",r.ax)
J.E(n,"stampScale",r.ay)
f=q
if(f==null)f=""
J.E(n,"watermarkUrl",f)
J.E(n,"watermarkEnabled",r.CW)
J.E(n,"watermarkOpacity",r.cx)
J.E(n,"watermarkScale",r.cy)
J.E(n,"headerFontSize",r.db)
J.E(n,"receiptStyle",r.dx)
J.E(n,"pageSize",r.dy)
J.E(n,"fontFamily",r.fr)
J.E(n,"primaryColor",B.c.bs(B.c.dT(B.j.iu(r.fx.S(),16),8,"0"),2).toUpperCase())
m=n
n=$.f
e=(n==null?$.f=$.H():n).C("[DEFAULT]")
A.C(e,$.a3(),!0)
n=A.a0(new A.G(e)).n("libraries").u(a1).n("settings").u("receipt_template")
l=A.cJ(m,j,g)
g=$.aH().a9()
J.E(l,"updatedAt",new A.aa(g,g))
g=A.cS(!0)
l=A.db(l)
l.toString
x=7
return A.d(n.a.b8(l,g),$async$L4)
case 7:u=9
x=12
return A.d(A.bT(),$async$L4)
case 12:k=a5
x=13
return A.d(k.aZ("String","cached_receipt_template_"+a1,B.bE.iS(m,null)),$async$L4)
case 13:u=4
x=11
break
case 9:u=8
a2=t.pop()
x=11
break
case 8:x=4
break
case 11:r.Q=!1
a0.bV($.a39())
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cSJ)
s.push(6)
x=5
break
case 4:u=3
a3=t.pop()
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cS6)
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.q(new C.cKF(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$L4,w)},
So(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8
var $async$So=A.j(function(a9,b0){if(a9===1){u.push(b0)
x=v}for(;;)switch(x){case 0:e=t.gL().E($.c4(),y.P).gA()
d=e==null?A.dL4(4280171146,"Station Road, City Centre","","","",B.zh,"","+91 9800000000",new A.af(Date.now(),0,!1),"",!1,B.akK,B.ze,"soft_hard",B.k8,null,"",3,"",18,"","+91 9800000000","preview_lib",!1,"",null,null,null,null,"","","",1,0,0,0,"CC","Study Library Center",null,72,"6 AM - 11 PM","","preview_admin","",null,null,null,"",B.EP,7,"Maintain silence.","founder","999293",10,"",B.hI,"active","","en",null,new A.af(Date.now(),0,!1),"",!0,24,B.tC,"",80,"Your Peaceful Study Haven","","","","","","","",B.Q6,"","",""):e
a0=d.dy.length!==0?d.dy:"CC"
a1=a0+A.b1(new A.af(Date.now(),0,!1))+"0002"
a2=A.aI0(null,"Main Street, Parli",null,null,!1,null,"",null,null,"City College","Pharmacy",new A.af(Date.now(),0,!1),null,B.eS,null,null,null,null,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.jz,null,null,"","XXXX-XXXX-1234",null,null,B.dO,null,!1,a1,null,!1,!1,!1,!1,null,null,null,null,a1,B.c8,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.ad,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a3=A.v3(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.eG,3,!1,"PLAN-001",!0,!1,d.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
a4=t.w
a5=a4.h(0,"Security Deposit")
a6=a5!==!1
a7=B.c.l(t.x.a.a)
a5=(a7.length!==0?a7:"REC")+"-"
o=Date.now()
n=d.a
m=Date.now()
l=a2.a
k=a3.a
j=a6?1500:1000
i=a6?500:null
h=Date.now()
g=new A.af(Date.now(),0,!1).cW(2592e9)
s=A.wn(j,null,new A.af(Date.now(),0,!1),B.eS,null,null,null,null,a5+A.b1(new A.af(o,0,!1))+"-0001",null,null,!1,!1,n,null,"UPI",null,k,a5+A.b1(new A.af(m,0,!1))+"-0001",null,null,i,null,B.ir,l,null,null,null,null,new A.af(h,0,!1),g)
v=3
r=A.cJ(a4,y.N,y.X)
J.E(r,"customTerms",B.c.l(t.y.a.a))
J.E(r,"stampUrl",t.as)
J.E(r,"stampEnabled",t.at)
J.E(r,"stampRotation",t.ax)
J.E(r,"stampScale",t.ay)
J.E(r,"watermarkUrl",t.ch)
J.E(r,"watermarkEnabled",t.CW)
J.E(r,"watermarkOpacity",t.cx)
J.E(r,"watermarkScale",t.cy)
J.E(r,"headerFontSize",t.db)
J.E(r,"receiptStyle",t.dx)
J.E(r,"pageSize",t.dy)
J.E(r,"fontFamily",t.fr)
J.E(r,"primaryColor",B.c.bs(B.c.dT(B.j.iu(t.fx.S(),16),8,"0"),2).toUpperCase())
J.E(r,"footerText",B.c.l(t.z.a.a))
q=r
x=6
return A.d(new A.Dx().aZO(s,a2,a3,d,q,"12"),$async$So)
case 6:p=b0
x=7
return A.d(A.bAM(!0,B.oF,"Fee_Receipt_Sample.pdf",new C.cKD(p),!1),$async$So)
case 7:v=1
x=5
break
case 3:v=2
a8=u.pop()
r=t.c
if(r!=null)r.J(y.q).f.a0(D.cSj)
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$So,w)},
R(d9){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3=this,d4=null,d5="Receipt Template",d6="Seat Number",d7="Signature",d8=d3.gL()
d8.l3($.aD(),new C.cLc(d3),y.T)
x=A.D(d9)
w=d8.W($.c4(),y.P).gA()
v=w==null
u=v?d4:w.d
if(u==null)u=""
t=d3.ch
t=t!=null&&t.length!==0?t:u
d8.l3($.a39(),new C.cLd(d3),y.U)
if(d3.fy){d8=A.as(d9,B.Q,y.J)
d8=d8==null?d4:d8.ga8R()
return A.ct(A.de(d4,d4,d4,!0,!0,d4,d4,1,d4,d4,d4,!1,d4,!1,d4,d4,d4,d4,!0,d4,d4,d4,d4,d4,A.c(d8==null?d5:d8,d4,d4,d4,d4,d4,d4,d4,d4,d4),d4,d4,d4,1,d4,!0),d4,B.bm,d4,!1,d4,d4)}d8=A.as(d9,B.Q,y.J)
s=d8==null?d4:d8.ga8R()
if(s==null)s=d5
r=A.D(d9)
q=(v?d4:B.c.l(w.b).length!==0)===!0?B.c.l(w.b):"Study Centre"
p=v?d4:w.d
if(p==null)p=""
o=(v?d4:B.c.l(w.c).length!==0)===!0?B.c.l(w.c):"Station Road, City Centre"
if(v)d8=d4
else{d8=w.e
d8=B.c.l(d8).length!==0}if(d8===!0){d8=w.e
n=B.c.l(d8)}else n="+91 98000 00000"
m=(v?d4:B.c.l(w.fr).length!==0)===!0?B.c.l(w.fr):"Your Peaceful Study Haven"
d8=d3.x
v=B.c.l(d8.a.a)
l=v.length===0?"REC":v.toUpperCase()
v=Date.now()
k=d3.w
j=k.h(0,"Logo")
i=k.h(0,"Org Name")
h=k.h(0,"Address")
g=k.h(0,"Contact")
f=k.h(0,"Tagline")
e=k.h(0,"Receipt #")
d=k.h(0,"Date")
a0=k.h(0,"Student Name")
a1=k.h(0,d6)
a2=k.h(0,"Plan Name")
a3=k.h(0,"Valid From")
a4=k.h(0,"Payment Method")
a5=k.h(0,"Security Deposit")
a6=a5!==!1
a5=k.h(0,"Next Due Date")
a7=k.h(0,"Terms")
a8=k.h(0,d7)
a9=a8!==!1
a8=d3.z
b0=B.c.l(a8.a.a)
if(b0.length!==0)b1=A.aB(b0,"{libraryName}",q)
else b1="Thank you for choosing "+q
b2=d3.fx.p9()<0.45?B.B:B.cT
b3=d3.fx.k(0.08)
b4=d3.fx.k(0.35)
b0=A.i(16)
b5=A.V(B.Ne,d3.fx,d4,d4,d4,18)
b6=r.ok.x
b7=y.p
b6=A.q(A.a([b5,B.D,A.F(A.c("Live Instant Receipt Preview (A4)",d4,1,B.R,d4,d4,b6==null?d4:b6.aV(B.w),d4,d4,d4),1,d4),A.dM(B.a2l,D.dmI,d3.gaIw(),A.e4(d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,B.ab))],b7),B.k,B.f,B.i,0,d4,d4)
b5=A.i(12)
b8=A.Z(B.bQ,1)
b9=y.V
c0=A.a([new A.b8(0,B.an,B.Z.k(0.05),B.eU,10)],b9)
c1=A.i(12)
c2=A.a([],b7)
if(d3.CW&&t.length!==0){c3=B.l.a4(d3.cx,0.02,0.35)
c4=B.l.a4(d3.cy,0.4,1.05)
c2.push(A.mS(0,A.aF(A.kC(A.Ex(B.a1,d3.aIu(t,150),c4,d4,d4,!0),c3),d4,d4)))}c3=A.a([],b7)
if(j!==!1){j=A.i(8)
c4=A.Z(b4,1)
c5=p.length!==0?A.iE(A.i(7),d3.aIv(p,B.ds,36),B.bV):A.V(B.uT,d3.fx,d4,d4,d4,20)
B.h.B(c3,A.a([A.r(d4,c5,B.m,d4,d4,new A.u(b3,d4,c4,j,d4,d4,B.p),d4,36,d4,d4,d4,d4,d4,36),B.aj],b7))}j=A.a([],b7)
if(i!==!1)j.push(A.c(q.toUpperCase(),d4,1,B.R,d4,d4,d3.oN(d3.fx,B.l.a4(d3.db*0.56,11,16),B.bb),d4,d4,d4))
if(f===!0)j.push(A.c(m,d4,d4,d4,d4,d4,d3.bCM(B.bM,8.5,B.hn),d4,d4,d4))
if(h!==!1)j.push(A.c(o,d4,1,B.R,d4,d4,d3.KM(B.aE,8.5),d4,d4,d4))
if(g!==!1)j.push(A.c("Helpline: "+n,d4,d4,d4,d4,d4,d3.oN(B.bM,8.5,B.V),d4,d4,d4))
c3.push(A.F(A.y(j,B.x,d4,B.f,B.i,0,B.n),1,d4))
j=A.i(12)
i=A.Z(b4,1)
c3.push(A.y(A.a([A.r(d4,A.c("\u2022 PAYMENT CONFIRMED",d4,d4,d4,d4,d4,d3.oN(d3.fx,7.5,B.w),d4,d4,d4),B.m,d4,d4,new A.u(b3,d4,i,j,d4,d4,B.p),d4,d4,d4,d4,B.uo,d4,d4,d4),B.aH,A.c("ORIGINAL STUDENT COPY",d4,d4,d4,d4,d4,d3.oN(B.eg,6.5,B.w),d4,d4,d4)],b7),B.f3,d4,B.f,B.i,0,B.n))
c3=A.q(c3,B.x,B.f,B.i,0,d4,d4)
j=A.qH(b4,d4,14,d4,d4)
i=A.i(6)
h=A.Z(b4,1)
g=A.a([A.c("RECEIPT INFO",d4,d4,d4,d4,d4,d3.oN(d3.fx,7,B.w),d4,d4,d4),B.d6],b7)
if(e!==!1)g.push(A.c("No: "+(l+"-"+A.b1(new A.af(v,0,!1))+"-0001"),d4,d4,d4,d4,d4,d3.oN(B.bY,8,B.w),d4,d4,d4))
if(d!==!1)g.push(A.c("Date: 28 Nov 2026",d4,d4,d4,d4,d4,d3.KM(B.bY,8),d4,d4,d4))
if(a4!==!1)g.push(A.c("Mode: UPI",d4,d4,d4,d4,d4,d3.oN(d3.fx,8,B.w),d4,d4,d4))
v=A.F(A.r(d4,A.y(g,B.x,d4,B.f,B.i,0,B.n),B.m,d4,d4,new A.u(d4,d4,h,i,d4,d4,B.p),d4,d4,d4,d4,B.up,d4,d4,d4),1,d4)
i=A.i(6)
h=A.Z(b4,1)
g=A.a([A.c("STUDENT & DESK",d4,d4,d4,d4,d4,d3.oN(d3.fx,7,B.w),d4,d4,d4),B.d6],b7)
if(a0!==!1)g.push(A.c("Ashish Wagesh Chaudhari",d4,d4,d4,d4,d4,d3.oN(B.bY,8,B.w),d4,d4,d4))
if(a1!==!1)g.push(A.c("Seat #12",d4,d4,d4,d4,d4,d3.oN(d3.fx,8,B.w),d4,d4,d4))
v=A.q(A.a([v,B.D,A.F(A.r(d4,A.y(g,B.x,d4,B.f,B.i,0,B.n),B.m,d4,d4,new A.u(d4,d4,h,i,d4,d4,B.p),d4,d4,d4,d4,B.up,d4,d4,d4),1,d4)],b7),B.x,B.f,B.i,0,d4,d4)
i=A.i(6)
h=A.Z(B.bQ,1)
g=d3.fx
g=A.r(d4,A.q(A.a([A.F(A.c("PLAN / SERVICE",d4,d4,d4,d4,d4,d3.oN(b2,7,B.w),d4,d4,d4),1,d4),A.c("AMOUNT",d4,d4,d4,d4,d4,d3.oN(b2,7,B.w),d4,d4,d4)],b7),B.k,B.f,B.i,0,d4,d4),B.m,g,d4,d4,d4,d4,d4,d4,B.uq,d4,d4,d4)
f=a2!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
f=A.a([A.c(f,d4,d4,d4,d4,d4,d3.oN(B.bY,9.5,B.w),d4,d4,d4)],b7)
if(a3!==!1)f.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",d4,d4,d4,d4,d4,d3.KM(B.bM,8),d4,d4,d4))
if(a6)f.push(A.c("+ Security Deposit: \u20b9500",d4,d4,d4,d4,d4,d3.KM(B.bM,8),d4,d4,d4))
if(a5===!0)f.push(A.c("Next Due: 01 Jan 2027",d4,d4,d4,d4,d4,d3.oN(d3.fx,8,B.V),d4,d4,d4))
f=A.F(A.y(f,B.x,d4,B.f,B.i,0,B.n),1,d4)
e=d3.fx
d=A.i(6)
a0=a6?"\u20b91,500":"\u20b91,000"
i=A.r(d4,A.y(A.a([g,new A.P(B.YJ,A.q(A.a([f,A.r(d4,A.c(a0,d4,d4,d4,d4,d4,d3.oN(b2,10.5,B.bb),d4,d4,d4),B.m,d4,d4,new A.u(e,d4,d4,d,d4,d4,B.p),d4,d4,d4,d4,B.da,d4,d4,d4)],b7),B.k,B.aF,B.i,0,d4,d4),d4)],b7),B.k,d4,B.f,B.i,0,B.n),B.bV,d4,d4,new A.u(d4,d4,h,i,d4,d4,B.p),d4,d4,d4,d4,d4,d4,d4,d4)
h=A.a([],b7)
if(a7!==!1){g=B.c.l(d3.y.a.a)
g=g.length!==0?g:"\u2022 Fees once paid are non-refundable."
h.push(A.c(g,d4,2,B.R,d4,d4,d3.KM(B.bM,7.8),d4,d4,d4))}h.push(B.aH)
h.push(A.c(b1,d4,1,B.R,d4,d4,d3.oN(d3.fx,8,B.V),d4,d4,d4))
h=A.a([A.F(A.y(h,B.x,d4,B.f,B.i,0,B.n),1,d4)],b7)
if(d3.at||a9){g=A.a([],b7)
if(d3.at){f=d3.as
f=f!=null&&f.length!==0}else f=!1
if(f){f=a9?10:0
e=d3.ax
d=B.l.a4(d3.ay*0.8,0.45,1.15)
a0=d3.as
a0.toString
g.push(new A.P(new A.ai(0,0,0,f),A.Kr(e*3.14159/180,A.Ex(B.a1,d3.aIu(a0,44),d,d4,d4,!0)),d4))}if(a9)g.push(A.y(A.a([A.r(d4,d4,B.m,B.aE,d4,d4,d4,1,d4,d4,d4,d4,d4,72),B.aH,A.c("Authorized",d4,d4,d4,d4,d4,d3.KM(B.et,7.5),d4,d4,d4)],b7),B.k,d4,B.f,B.C,0,B.n))
B.h.B(h,A.a([B.D,new A.cD(B.hv,d4,B.bg,B.y,g,d4)],b7))}c2.push(new A.P(B.bu,A.y(A.a([c3,j,v,B.M,i,B.M,A.q(h,B.f3,B.aF,B.i,0,d4,d4)],b7),B.x,d4,B.f,B.i,0,B.n),d4))
v=A.bI(new A.P(B.bu,A.y(A.a([b6,B.aa,A.r(d4,A.iE(c1,new A.cD(B.bN,d4,B.bg,B.y,c2,d4),B.bV),B.m,d4,d4,new A.u(B.B,d4,b8,b5,c0,d4,B.p),d4,d4,d4,d4,d4,d4,d4,1/0)],b7),B.x,d4,B.f,B.i,0,B.n),d4),d4,d4,0,d4,d4,new A.ap(b0,new A.aI(b4,1.4,B.X,-1)))
j=A.i(16)
i=x.ax
h=i.to
g=h==null
if(g){f=i.D
if(f==null)f=i.k3}else f=h
f=f.k(0.6)
e=i.d
d=e==null
a0=d?i.b:e
a1=A.i(10)
a2=i.e
a3=a2==null
a0=A.r(d4,A.V(D.aW5,a3?i.c:a2,d4,d4,d4,20),B.m,d4,d4,new A.u(a0,d4,d4,a1,d4,d4,B.p),d4,d4,d4,d4,B.aU,d4,d4,d4)
a1=x.ok
a4=a1.w
a5=a4==null
a7=A.c("Layout & Branding Identity",d4,1,B.R,d4,d4,a5?d4:a4.aV(B.w),d4,d4,d4)
b0=a1.Q
b5=b0==null
if(b5)b6=d4
else{b6=i.ry
if(b6==null){b6=i.D
if(b6==null)b6=i.k3}b6=b0.bk(b6)}b6=A.q(A.a([a0,B.a7,A.F(A.y(A.a([a7,A.c("Receipt architecture, paper standard and brand accent",d4,2,B.R,d4,d4,b6,d4,d4,d4)],b7),B.x,d4,B.f,B.i,0,B.n),1,d4)],b7),B.k,B.f,B.i,0,d4,d4)
a7=i.RG
a0=a7==null
b8=(a0?i.k2:a7).k(0.4)
c0=A.i(12)
if(g){c1=i.D
if(c1==null)c1=i.k3}else c1=h
c1=A.Z(c1.k(0.7),1)
c2=d?i.b:e
c3=A.i(10)
c2=A.r(d4,A.V(B.d_,a3?i.c:a2,d4,d4,d4,22),B.m,d4,d4,new A.u(c2,d4,d4,c3,d4,d4,B.p),d4,d4,d4,d4,B.c5,d4,d4,d4)
a1=a1.x
c3=a1==null
c4=A.F(A.c("Modern Business Standard",d4,1,B.R,d4,d4,c3?d4:a1.aV(B.w),d4,d4,d4),1,d4)
c5=B.Y.k(0.15)
c6=A.i(10)
c6=A.q(A.a([c4,B.D,A.r(d4,D.dd5,B.m,d4,d4,new A.u(c5,d4,A.Z(B.Y.k(0.35),1),c6,d4,d4,B.p),d4,d4,d4,d4,B.fm,d4,d4,d4)],b7),B.k,B.f,B.i,0,d4,d4)
if(b5)c4=d4
else{c4=i.rx
c4=b0.pc(c4==null?i.k3:c4,1.35)}c0=A.r(d4,A.q(A.a([c2,B.a7,A.F(A.y(A.a([c6,B.aG,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",d4,d4,d4,d4,d4,c4,d4,d4,d4)],b7),B.x,d4,B.f,B.i,0,B.n),1,d4)],b7),B.x,B.f,B.i,0,d4,d4),B.m,d4,d4,new A.u(b8,d4,c1,c0,d4,d4,B.p),d4,d4,d4,d4,B.bu,d4,d4,d4)
b8=A.c("Receipt Number Prefix & Series",d4,d4,d4,d4,d4,c3?d4:a1.aV(B.w),d4,d4,d4)
c1=B.c.l(d8.a.a)
if(c1.length===0)c1="REC"
d8=A.bn(d4,B.ad,!1,d4,!0,B.y,d4,A.bq(),d8,d4,d4,d4,d4,d4,2,A.c3(d4,B.T,d4,d4,d4,d4,d4,d4,!0,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,"Sample: "+A.dMi(1,c1,d3.k1?A.bDR(new A.af(Date.now(),0,!1)):B.j.p(A.b1(new A.af(Date.now(),0,!1))))+" (GST 16-char compliant)",d4,d4,d4,d4,"e.g. REC, INV, CC",d4,d4,d4,d4,d4,d4,d4,d4,d4,!0,!0,!1,d4,B.v4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4),B.F,!0,d4,!0,d4,!1,d4,B.al,d4,d4,d4,d4,d4,d4,6,d4,1,d4,d4,!1,"\u2022",d4,new C.cLe(d3),d4,d4,d4,!1,d4,d4,!1,d4,!0,d4,B.a5,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,!0,B.O,d4,B.lB,d4,d4,d4,d4)
c1=d3.k1?"Resets sequence to 0001 each Apr 1 ("+A.bDR(new A.af(Date.now(),0,!1))+")":"Uses calendar year ("+A.b1(new A.af(Date.now(),0,!1))+")"
c2=i.rx
c1=A.kn(d4,B.ac,d4,new C.cLp(d3),d4,A.c(c1,d4,d4,d4,d4,d4,A.z(d4,d4,c2==null?i.k3:c2,d4,d4,d4,d4,d4,d4,d4,d4,12,d4,d4,d4,d4,d4,!0,d4,d4,d4,d4,d4,d4,d4,d4),d4,d4,d4),D.dj8,d3.k1)
c2=A.kn(d4,B.ac,d4,new C.cLz(d3),d4,new A.cv(new C.cLA(d3,x),d4),D.dbO,d3.k2)
c4=d3.id
c5=c4?d4:new C.cLB(d3,d9)
c6=c4?B.l_:D.b_P
c5=A.bV(c6,A.c(c4?"Syncing Counter...":"Repair Legacy Names & Sync Counter",d4,d4,d4,d4,d4,d4,d4,d4,d4),c5,d4)
c4=A.c("Receipt Brand Accent Color",d4,d4,d4,d4,d4,c3?d4:a1.aV(B.w),d4,d4,d4)
c6=A.X(new A.T(A.a([B.r8,B.kx,B.f1,B.bH,B.fO,B.r1,B.WT,B.Bd],y.O),new C.cLC(d3),y.E),y.l)
c6.push(B.ay)
c7=a0?i.k2:a7
c8=A.i(20)
if(g){c9=i.D
if(c9==null)c9=i.k3}else c9=h
c9=A.Z(c9,1)
d0=d3.fx
c6.push(A.fo(d4,A.r(d4,A.q(A.a([A.V(B.ye,d0,d4,d4,d4,16),B.ao,A.c("#"+B.c.bs(B.c.dT(B.j.iu(d0.S(),16),8,"0"),2).toUpperCase(),d4,d4,d4,d4,d4,B.c7,d4,d4,d4)],b7),B.k,B.f,B.C,0,d4,d4),B.m,d4,d4,new A.u(c7,d4,c9,c8,d4,d4,B.p),d4,d4,d4,d4,B.cr,d4,d4,d4),B.F,!1,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,new C.cLD(d3,d9),d4,d4,d4,d4,d4,d4,!1,B.cn))
c6=A.bP(A.q(c6,B.k,B.f,B.i,0,d4,d4),d4,B.F,d4,d4,d4,d4,B.am)
c7=A.c("Receipt Typography & Font",d4,d4,d4,d4,d4,c3?d4:a1.aV(B.w),d4,d4,d4)
c8=B.akC.geQ()
f=A.bI(new A.P(B.eQ,A.y(A.a([b6,B.ep,c0,B.S,b8,B.M,d8,c1,c2,new A.e0(B.cw,d4,d4,c5,d4),B.S,c4,B.M,c6,B.S,c7,B.M,A.bo(B.N,c8.f3(c8,new C.cLE(d3),y.Q).dY(0),B.aJ,B.N,8,8)],b7),B.x,d4,B.f,B.i,0,B.n),d4),d4,d4,0,d4,d4,new A.ap(j,new A.aI(f,1,B.X,-1)))
j=A.i(16)
if(g){d8=i.D
if(d8==null)d8=i.k3}else d8=h
d8=d8.k(0.6)
b6=d?i.b:e
b8=A.i(10)
b6=A.r(d4,A.V(B.im,a3?i.c:a2,d4,d4,d4,20),B.m,d4,d4,new A.u(b6,d4,d4,b8,d4,d4,B.p),d4,d4,d4,d4,B.aU,d4,d4,d4)
b8=A.c("Official Stamp & Watermark",d4,d4,d4,d4,d4,a5?d4:a4.aV(B.w),d4,d4,d4)
if(b5)c0=d4
else{c0=i.ry
if(c0==null){c0=i.D
if(c0==null)c0=i.k3}c0=b0.bk(c0)}c0=A.q(A.a([A.q(A.a([b6,B.a7,A.F(A.y(A.a([b8,A.c("Anti-counterfeiting security and authentication",d4,d4,B.R,d4,d4,c0,d4,d4,d4)],b7),B.x,d4,B.f,B.i,0,B.n),1,d4)],b7),B.k,B.f,B.i,0,d4,d4),A.Em(d4,d4,d4,d4,!1,B.F,d4,d4,d4,d4,d4,d4,new C.cLF(d3),d4,d4,d4,d4,d4,d4,d4,d4,d3.at)],b7),B.k,B.aF,B.i,0,d4,d4)
b6=d3.k3?d4:d3.gaIe()
b8=A.i(10)
c1=d3.as
c2=A.Z(c1!=null&&c1.length!==0?i.b.k(0.5):B.bQ,1.5)
c4=A.i(10)
c5=A.a([],b7)
c1=d3.as
if(c1!=null&&c1.length!==0){c1=B.l.a4(d3.ay*0.85,0.55,1.15)
c6=d3.ax
c7=d3.as
c7.toString
c5.push(new A.P(B.fA,A.Ex(B.a1,A.Kr(c6*3.14159/180,A.D4(c7,B.jR,d4,d4)),c1,d4,d4,!0),d4))}else c5.push(D.aDW)
c1=i.b
c5.push(A.dP(4,A.r(d4,D.a1F,B.m,d4,d4,new A.u(c1,d4,d4,d4,d4,d4,B.ax),d4,d4,d4,d4,B.ii,d4,d4,d4),d4,d4,d4,4,d4,d4))
b6=A.l4(A.bc(!1,b8,!0,A.r(d4,new A.cD(B.a1,d4,B.bg,B.y,c5,d4),B.m,d4,d4,new A.u(B.hz,d4,c2,c4,d4,d4,B.p),d4,80,d4,d4,d4,d4,d4,80),d4,!0,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,b6,d4,d4,d4,d4,d4,d4,d4),d4,d4,"Click to upload or change stamp image",d4,d4,d4,d4,d4,d4)
b8=d3.k3
c2=b8?d4:d3.gaIe()
b8=b8?B.kZ:D.b3k
c4=d3.as
b8=A.a([A.bV(b8,A.c(c4!=null&&c4.length!==0?"Change Stamp":"Upload Official Stamp",d4,d4,d4,d4,d4,d4,d4,d4,d4),c2,d4)],b7)
c2=d3.as
if(c2!=null&&c2.length!==0)B.h.B(b8,A.a([B.aG,A.bo(B.N,A.a([A.dM(E.NQ,D.auJ,d3.k3?d4:new C.cLf(d3,d9),d4),A.dM(B.a0K,D.dp6,new C.cLg(d3),d4)],b7),B.aJ,B.N,4,8)],b7))
b8.push(B.aH)
c2=d3.as
b8.push(A.c(c2!=null&&c2.length!==0?"Stamp will appear rotated "+B.l.N(d3.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",d4,d4,d4,d4,d4,B.l2,d4,d4,d4))
b6=A.a([c0,B.ae,A.q(A.a([b6,B.dA,A.F(A.y(b8,B.x,d4,B.f,B.i,0,B.n),1,d4)],b7),B.x,B.f,B.i,0,d4,d4)],b7)
if(d3.at){b8=d?c1:e
c0=A.i(6)
c2=B.l.N(d3.ax)
b8=A.q(A.a([D.d6t,B.cs,A.r(d4,A.c(""+c2+"\xb0",d4,d4,d4,d4,d4,A.z(d4,d4,a3?i.c:a2,d4,d4,d4,d4,d4,d4,d4,d4,12,d4,d4,B.w,d4,d4,!0,d4,d4,d4,d4,d4,d4,d4,d4),d4,d4,d4),B.m,d4,d4,new A.u(b8,d4,d4,c0,d4,d4,B.p),d4,d4,d4,d4,B.fn,d4,d4,d4)],b7),B.k,B.f,B.i,0,d4,d4)
c0=B.l.a4(d3.ax,-45,45)
c0=A.AW(90,""+B.l.N(d3.ax)+"\xb0",45,-45,new C.cLh(d3),c0)
c2=A.a([D.dau,B.ay],b7)
for(d1=0;d1<4;++d1){d2=D.c2B[d1]
c2.push(new A.P(B.n9,A.ee(d4,d4,d4,A.c(d2.b,d4,d4,d4,d4,d4,B.c9,d4,d4,d4),d4,d4,new C.cLi(d3,d2),d4,Math.abs(d3.ax-d2.a)<1,d4,d4,B.ab),d4))}c2=A.bP(A.q(c2,B.k,B.f,B.i,0,d4,d4),d4,B.F,d4,d4,d4,d4,B.am)
c4=d?c1:e
c5=A.i(6)
c6=B.l.N(d3.ay*100)
c4=A.q(A.a([D.du_,B.cs,A.r(d4,A.c(""+c6+"%",d4,d4,d4,d4,d4,A.z(d4,d4,a3?i.c:a2,d4,d4,d4,d4,d4,d4,d4,d4,12,d4,d4,B.w,d4,d4,!0,d4,d4,d4,d4,d4,d4,d4,d4),d4,d4,d4),B.m,d4,d4,new A.u(c4,d4,d4,c5,d4,d4,B.p),d4,d4,d4,d4,B.fn,d4,d4,d4)],b7),B.k,B.f,B.i,0,d4,d4)
c5=B.l.a4(d3.ay,0.6,1.6)
B.h.B(b6,A.a([B.ae,b8,c0,c2,B.aa,c4,A.AW(10,""+B.l.N(d3.ay*100)+"%",1.6,0.6,new C.cLj(d3),c5)],b7))}b6.push(D.aK5)
b6.push(A.q(A.a([A.q(A.a([A.V(B.a_Z,c1,d4,d4,d4,18),B.D,D.dbt],b7),B.k,B.f,B.i,0,d4,d4),A.Em(d4,d4,d4,d4,!1,B.F,d4,d4,d4,d4,d4,d4,new C.cLk(d3),d4,d4,d4,d4,d4,d4,d4,d4,d3.CW)],b7),B.k,B.aF,B.i,0,d4,d4))
b6.push(B.aG)
b6.push(D.diA)
if(d3.CW){b8=d3.k4?d4:d3.gaIf()
c0=A.i(10)
c2=t.length!==0
c4=A.Z(c2?c1.k(0.5):B.bQ,1.5)
c5=A.i(10)
c6=A.a([],b7)
if(c2){c7=A.i(9)
c8=B.l.a4(d3.cx*4,0.25,1)
c6.push(A.iE(c7,A.kC(A.D4(t,B.jR,d4,d4),c8),B.bV))}else c6.push(D.aDq)
c6.push(A.dP(4,A.r(d4,D.a1F,B.m,d4,d4,new A.u(c1,d4,d4,d4,d4,d4,B.ax),d4,d4,d4,d4,B.ii,d4,d4,d4),d4,d4,d4,4,d4,d4))
b8=A.l4(A.bc(!1,c0,!0,A.r(d4,new A.cD(B.a1,d4,B.bg,B.y,c6,d4),B.m,d4,d4,new A.u(B.hz,d4,c4,c5,d4,d4,B.p),d4,80,d4,d4,d4,d4,d4,80),d4,!0,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,b8,d4,d4,d4,d4,d4,d4,d4),d4,d4,"Click to upload or select watermark logo",d4,d4,d4,d4,d4,d4)
c0=d3.k4
c4=c0?d4:d3.gaIf()
c0=c0?B.kZ:B.yE
c5=d3.ch
if(c5!=null&&c5.length!==0)c5="Change Watermark Logo"
else c5=u.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c4=A.a([A.bV(c0,A.c(c5,d4,d4,d4,d4,d4,d4,d4,d4,d4),c4,d4)],b7)
if(c2){c0=A.a([],b7)
if(B.c.aH(t,"data:"))c0.push(A.dM(E.NQ,D.auJ,d3.k4?d4:new C.cLl(d3,t,d9),d4))
c2=d3.ch
if(c2!=null&&c2.length!==0)c0.push(A.dM(D.aWS,D.dey,new C.cLm(d3),d4))
B.h.B(c4,A.a([B.aG,A.bo(B.N,c0,B.aJ,B.N,4,8)],b7))}c4.push(B.aH)
c0=d3.ch
c2=c0!=null
if(c2&&c0.length!==0)c5="Custom watermark logo active"
else c5=u.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(c2&&c0.length!==0)c0=A.D(d9).ax.a===B.ar?B.hV:B.bW
else if(u.length!==0)c0=A.D(d9).ax.a===B.ar?B.u2:B.lb
else c0=A.D(d9).ax.a===B.ar?B.nX:B.fi
c4.push(A.c(c5,d4,d4,d4,d4,d4,A.z(d4,d4,c0,d4,d4,d4,d4,d4,d4,d4,d4,11,d4,d4,B.b2,d4,d4,!0,d4,d4,d4,d4,d4,d4,d4,d4),d4,d4,d4))
c4=A.q(A.a([b8,B.dA,A.F(A.y(c4,B.x,d4,B.f,B.i,0,B.n),1,d4)],b7),B.x,B.f,B.i,0,d4,d4)
b8=d?c1:e
c0=A.i(6)
c2=B.l.N(d3.cx*100)
b8=A.q(A.a([D.dec,B.cs,A.r(d4,A.c(""+c2+"%",d4,d4,d4,d4,d4,A.z(d4,d4,a3?i.c:a2,d4,d4,d4,d4,d4,d4,d4,d4,12,d4,d4,B.w,d4,d4,!0,d4,d4,d4,d4,d4,d4,d4,d4),d4,d4,d4),B.m,d4,d4,new A.u(b8,d4,d4,c0,d4,d4,B.p),d4,d4,d4,d4,B.fn,d4,d4,d4)],b7),B.k,B.f,B.i,0,d4,d4)
c0=B.l.a4(d3.cx,0.02,0.3)
c0=A.AW(28,""+B.l.N(d3.cx*100)+"%",0.3,0.02,new C.cLn(d3),c0)
c2=d?c1:e
c5=A.i(6)
c6=B.l.N(d3.cy*100)
c2=A.q(A.a([D.drS,B.cs,A.r(d4,A.c(""+c6+"%",d4,d4,d4,d4,d4,A.z(d4,d4,a3?i.c:a2,d4,d4,d4,d4,d4,d4,d4,d4,12,d4,d4,B.w,d4,d4,!0,d4,d4,d4,d4,d4,d4,d4,d4),d4,d4,d4),B.m,d4,d4,new A.u(c2,d4,d4,c5,d4,d4,B.p),d4,d4,d4,d4,B.fn,d4,d4,d4)],b7),B.k,B.f,B.i,0,d4,d4)
c5=B.l.a4(d3.cy,0.4,1)
B.h.B(b6,A.a([B.ae,c4,B.ae,b8,c0,D.cD9,c2,A.AW(12,""+B.l.N(d3.cy*100)+"%",1,0.4,new C.cLo(d3),c5)],b7))}d8=A.bI(new A.P(B.eQ,A.y(b6,B.x,d4,B.f,B.i,0,B.n),d4),d4,d4,0,d4,d4,new A.ap(j,new A.aI(d8,1,B.X,-1)))
j=A.i(16)
if(g){h=i.D
if(h==null)h=i.k3}h=h.k(0.6)
g=d?c1:e
e=A.i(10)
g=A.r(d4,A.V(D.aUm,a3?i.c:a2,d4,d4,d4,20),B.m,d4,d4,new A.u(g,d4,d4,e,d4,d4,B.p),d4,d4,d4,d4,B.aU,d4,d4,d4)
e=A.c("Receipt Details & Policies",d4,d4,d4,d4,d4,a5?d4:a4.aV(B.w),d4,d4,d4)
if(b5)d=d4
else{d=i.ry
if(d==null){d=i.D
if(d==null)d=i.k3}d=b0.bk(d)}d=A.q(A.a([g,B.a7,A.F(A.y(A.a([e,A.c("Display toggles, student code of conduct and footer",d4,d4,B.R,d4,d4,d,d4,d4,d4)],b7),B.x,d4,B.f,B.i,0,B.n),1,d4)],b7),B.k,B.f,B.i,0,d4,d4)
e=k.h(0,d6)
g=A.fg(B.ac,!0,new C.cLq(d3),d4,D.dg8,D.dch,e!==!1)
e=k.h(0,"Terms")
e=A.fg(B.ac,!0,new C.cLr(d3),d4,D.dhl,D.d8Q,e!==!1)
a2=k.h(0,d7)
a2=A.fg(B.ac,!0,new C.cLs(d3),d4,D.dl3,D.dsN,a2!==!1)
a3=k.h(0,"Logo")
a3=A.fg(B.ac,!0,new C.cLt(d3),d4,D.d7u,D.dc7,a3!==!1)
k=k.h(0,"Contact")
k=A.fg(B.ac,!0,new C.cLu(d3),d4,D.dtM,D.d6s,k!==!1)
a4=A.c("Custom Terms & Policies (Optional)",d4,d4,d4,d4,d4,c3?d4:a1.aV(B.w),d4,d4,d4)
a5=A.bn(d4,B.ad,!1,d4,!0,B.y,d4,A.bq(),d3.y,d4,d4,d4,d4,d4,2,D.baZ,B.F,!0,d4,!0,d4,!1,d4,B.al,d4,d4,d4,d4,d4,d4,d4,d4,4,d4,d4,!1,"\u2022",d4,new C.cLv(d3),d4,d4,d4,!1,d4,d4,!1,d4,!0,d4,B.a5,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,d4,!0,B.O,d4,B.P,d4,d4,d4,d4)
k=A.bI(new A.P(B.eQ,A.y(A.a([d,B.ae,g,e,a2,a3,k,B.f6,a4,B.aG,D.dqP,B.M,a5,B.S,A.c("Receipt Footer Note",d4,d4,d4,d4,d4,c3?d4:a1.aV(B.w),d4,d4,d4),B.M,A.c9(d4,!1,d4,a8,D.bbO,d4,!1,d4,d4,d4,d4,d4,d4,2,d4,!1,new C.cLw(d3),d4,d4,d4,!1,d4,d4,B.O,d4,B.P,d4,d4)],b7),B.x,d4,B.f,B.i,0,B.n),d4),d4,d4,0,d4,d4,new A.ap(j,new A.aI(h,1,B.X,-1)))
j=(a0?i.k2:a7).k(0.35)
i=A.i(12)
c1=A.V(B.dl,c1,d4,d4,d4,20)
d8=A.Pw(A.aF(new A.ch(B.lG,A.fj(A.a([v,B.S,f,B.S,d8,B.S,k,B.S,A.bI(new A.P(B.az,A.y(A.a([A.q(A.a([c1,B.D,A.c("Where Branding Elements Are Used",d4,d4,d4,d4,d4,c3?d4:a1.aV(B.w),d4,d4,d4)],b7),B.k,B.f,B.i,0,d4,d4),B.aa,d3.a_3("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),d3.a_3("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),d3.a_3("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),d3.a_3("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],b7),B.x,d4,B.f,B.i,0,B.n),d4),d4,j,d4,d4,d4,new A.ap(i,B.G)),B.hs],b7),d4,B.fV,B.az,d4,d4,!1),d4),d4,d4),new C.cLx(d3,s))
v=A.D(d9)
b9=A.a([new A.b8(0,B.an,B.Z.k(0.08),B.vM,8)],b9)
k=d3.go?d4:d3.gbGy()
j=A.aX(d4,d4,d4,B.ki,d4,new A.ap(A.i(12),B.G),d4,d4,d4,d4)
i=d3.go
h=i?B.jg:B.v2
return A.e3(!1,A.ct(d4,d4,d8,A.e8(!0,A.r(d4,A.bi(h,A.c(i?"Saving Template...":"Save Template Settings",d4,d4,d4,d4,d4,B.e_,d4,d4,d4),k,j),B.m,d4,d4,new A.u(v.at,d4,d4,d4,b9,d4,B.p),d4,d4,d4,d4,B.lX,d4,d4,d4),!0,!1,B.ac,!0,!0),!1,d4,d4),new C.cLy(d9),y.K)},
a2z(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.z(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.eFS().$1$textStyle(v)
case"poppins":return A.Fs().$1$textStyle(v)
case"roboto_mono":return C.eFT().$1$textStyle(v)
default:return C.eFR().$1$textStyle(v)}},
oN(d,e,f){return this.a2z(d,null,e,null,f)},
bCM(d,e,f){return this.a2z(d,null,e,f,null)},
KM(d,e){return this.a2z(d,null,e,null,null)},
bCN(d,e,f){return this.a2z(null,d,e,null,f)},
aIv(d,e,f){var x=null,w=A.f4(d,x,x)
if(w==null)return A.bh(x,f,f)
return A.mM(B.a1,x,x,new C.cKC(f),B.dW,e,x,f,w,x,x,!1,B.dX,f)},
aIu(d,e){return this.aIv(d,B.jR,e)},
a_3(d,e){var x,w=null,v=this.c
v.toString
v=A.r(w,w,B.m,w,w,new A.u(A.D(v).ax.b,w,w,w,w,w,B.ax),w,6,w,D.aMX,w,w,w,6)
x=this.c
x.toString
x=A.D(x)
return new A.P(B.ig,A.q(A.a([v,A.F(A.aG_(w,w,w,B.fY,w,w,!0,w,A.hn(A.a([A.hn(w,w,w,w,w,w,w,w,w,B.bK,d+": "),A.hn(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.O,w,w,B.cq,B.d8),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["aq<~>()","S({background:v0?,backgroundColor:W?,color:W?,decoration:yE?,decorationColor:W?,decorationStyle:Kk?,decorationThickness:ao?,fontFeatures:R<CP>?,fontSize:ao?,fontStyle:HA?,fontWeight:nC?,foreground:v0?,height:ao?,letterSpacing:ao?,locale:kX?,shadows:R<ou>?,textBaseline:wA?,textStyle:S?,wordSpacing:ao?})","B7(nT)","M(a1?)"])
C.bPD.prototype={
$1(d){var x=this.a
return this.b.$1(C.bPA(x.b,x.a.gPw()))},
$S(){return this.c.i("0/(nT)")}}
C.bPE.prototype={
$1(d){var x=this.a
return C.bPA(x.b,x.a.gPw())},
$S:z+2}
C.btK.prototype={
$0(){var $async$$0=A.j(function(b0,b1){switch(b0){case 2:s=v
x=s.pop()
break
case 1:t.push(b1)
x=u}for(;;)switch(x){case 0:a4=r.a
a5=null
a8=A
a9="plugins.flutter.io/firebase_storage/taskEvent/"
x=3
return A.cf(a4.f,$async$$0,w)
case 3:a6=new a8.xE(a9+b1,B.eX).a8S()
u=5
g=new A.m4(A.hg(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cf(g.G(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.ga1()
p=D.clh[J.o(q,"taskState")]
if(p===B.S_){a4.c=!0
o=A.cP(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.Ac}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.og("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.L(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a2Z()
a0=new C.Po(d,a0,p,a0)
a2=$.dT()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.au(A.bb("Future already completed"))
f.jO(A.pA(m,null))}x=12
break}if(p===B.Ac){a4.c=!0
a0=A.cP(J.o(q,"snapshot"),f,e)
a1=$.a2Z()
j=new C.Po(d,a0,p,a0)
a0=$.dT()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.Hu||p===B.Ht||p===B.RZ){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.Ac}else a0=!1
x=a0?14:15
break
case 14:k=A.cP(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a2Z()
a3=new C.Po(d,a0,p,a0)
a0=$.dT()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cf(A.i5(j),$async$$0,w)
case 16:case 15:if(p===B.Hu){a4.c=!0
f=a4.d
if(f!=null){e=a4.x
e===$&&A.b()
a4=f.a
if((a4.a&30)!==0)A.au(A.bb("Future already completed"))
a4.oA(e)}x=12
break}x=11
break
case 12:s.push(10)
x=9
break
case 8:s=[5]
case 9:u=5
x=17
return A.cf(g.aJ(),$async$$0,w)
case 17:x=s.pop()
break
case 10:u=2
x=7
break
case 5:u=4
a7=t.pop()
i=A.ae(a7)
h=A.bp(a7)
C.e4y(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cf(null,0,w)
case 2:return A.cf(t.at(-1),1,w)}})
var x=0,w=A.rz($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.rA(w)},
$S:1940}
C.btI.prototype={
$1(d){return d.iV()},
$S:628}
C.btJ.prototype={
$1(d){return d.aJ()},
$S:628}
C.btL.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e6(x,y.i)},
$S:1942}
C.dxC.prototype={
$1(d){return C.lO(d.b,J.o(this.a,d.a))},
$S:185}
C.cKi.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cKj.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cKh.prototype={
$0(){var x,w,v,u,t,s,r,q=null,p=this.a,o=this.b,n=A.Q(o.h(0,"prefix"))
if(n==null)n="REC"
p.x.saj(n)
p.k1=J.p(o.h(0,"resetOnFinancialYear"),!0)
n=A.Q(o.h(0,"customTerms"))
if(n==null)n=""
p.y.saj(n)
n=A.Q(o.h(0,"footerText"))
if(n==null)n="Thank you for your payment! \ud83d\udcda"
p.z.saj(n)
p.as=A.Q(o.h(0,"stampUrl"))
n=A.bf(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.b2(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.b2(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.Q(o.h(0,"watermarkUrl"))
n=A.bf(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.b2(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a4(n==null?0.08:n,0.02,0.4)
n=A.b2(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a4(n==null?0.88:n,0.1,0.98)
n=A.b2(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.Q(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.Q(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dLF(A.Q(o.h(0,"fontFamily")))
x=A.Q(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d7("FF"+x,q,16)
p.fx=A.bE(B.l.a7(w,24)&255,B.l.a7(w,16)&255,B.l.a7(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.ef(n,n.r,n.e,A.K(n).i("ef<1>"));s.G();){r=s.d
if(o.aq(r))n.j(0,r,A.iL(o.h(0,r)))}p.Q=!1},
$S:0}
C.cKo.prototype={
$1(d){var x=null,w=A.a([A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_h,x,x,x,x,new C.cKl(d),!1,x,x,x,x,x,x,x,x,D.dj1,x,x,x),A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b8X,x,x,x,x,new C.cKm(d),!1,x,x,x,x,x,x,x,x,B.HK,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_O,x,x,x,x,new C.cKn(v,d),!1,x,x,x,x,x,x,x,x,D.drz,x,x,x))
return A.e8(!0,A.bo(B.N,w,B.aJ,B.N,0,0),!0,!1,B.ac,!0,!0)},
$S:42}
C.cKl.prototype={
$0(){A.a4(this.a,!1).M(B.jD)
return null},
$S:0}
C.cKm.prototype={
$0(){A.a4(this.a,!1).M(B.k6)
return null},
$S:0}
C.cKn.prototype={
$0(){A.a4(this.b,!1).M(null)
var x=this.a
x.q(new C.cKk(x))},
$S:0}
C.cKk.prototype={
$0(){return this.a.as=null},
$S:0}
C.cKp.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cKq.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cKr.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cKx.prototype={
$1(d){var x,w=null,v=A.a([A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.Dj,w,w,w,w,new C.cKt(d),!1,w,w,w,w,w,w,w,w,B.Su,w,w,w),A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.yv,w,w,w,w,new C.cKu(d),!1,w,w,w,w,w,w,w,w,D.d5v,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,D.b8x,w,w,w,w,new C.cKv(d),!1,w,w,w,w,w,D.dlM,w,w,D.d7Y,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.pL,w,w,w,w,new C.cKw(u,d),!1,w,w,w,w,w,w,w,w,D.daA,w,w,w))
return A.e8(!0,A.bo(B.N,v,B.aJ,B.N,0,0),!0,!1,B.ac,!0,!0)},
$S:42}
C.cKt.prototype={
$0(){A.a4(this.a,!1).M("gallery")
return null},
$S:0}
C.cKu.prototype={
$0(){A.a4(this.a,!1).M("camera")
return null},
$S:0}
C.cKv.prototype={
$0(){A.a4(this.a,!1).M("use_library_logo")
return null},
$S:0}
C.cKw.prototype={
$0(){A.a4(this.b,!1).M(null)
var x=this.a
x.q(new C.cKs(x))},
$S:0}
C.cKs.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cKy.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cKz.prototype={
$0(){return this.a.k4=!0},
$S:0}
C.cKA.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cKB.prototype={
$0(){return this.a.k4=!1},
$S:0}
C.cKE.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cKF.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cKD.prototype={
$1(d){return this.aYU(d)},
aYU(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:233}
C.cLc.prototype={
$2(d,e){if(d!=e&&e!=null&&e.length!==0)this.a.Kv()},
$S:87}
C.cLd.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.ayT(x)},
$S:1943}
C.cLy.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a8(x).c
w===$&&A.b()
if(w.bX())A.a8(x).M(null)
else A.a8(x).aI("/admin/more",null)},
$S:12}
C.cLx.prototype={
$2(d,e){var x=null,w=A.D(d),v=A.D(d).ax,u=v.bD
v=u==null?v.b:u
u=y.p
return A.a([A.K5(A.a([A.aJ(x,x,x,B.yz,x,x,this.a.gaIw(),x,x,x,"Preview PDF Receipt",x)],u),!0,w.ax.k2,x,x,100,new A.ff(new C.cKI(this.b),x),x,!0,v,x)],u)},
$S:127}
C.cKI.prototype={
$2(d,e){var x,w,v,u,t=null,s=A.aE(d,t,y.w).w.r.b,r=56+s
A.at(1/0,e.a,e.b)
x=B.l.a4((A.at(1/0,e.c,e.d)-r)/B.l.a4(100+s-r,1,1/0),0,1)
w=A.D(d)
v=A.a([],y.p)
if(x<0.35){u=w.ok.w
u=u==null?t:u.aV(B.w)
v.push(A.dP(0,new A.e0(B.cw,t,t,A.c(this.a,t,1,B.R,t,t,u,t,t,t),t),56,t,56,56,t,t))}u=w.ok.f
u=u==null?t:u.Mn(22,B.w,1.15)
v.push(A.dP(12,A.kC(A.c(this.a,t,2,B.R,t,t,u,t,t,t),x),t,t,16,16,t,t))
return new A.cD(B.bN,t,B.oM,B.y,v,t)},
$S:141}
C.cLe.prototype={
$1(d){var x=this.a
return x.q(new C.cL4(x))},
$S:9}
C.cL4.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cLp.prototype={
$1(d){var x=this.a
return x.q(new C.cL3(x,d))},
$S:2}
C.cL3.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cLA.prototype={
$1(d){var x,w,v=null,u=this.a,t=A.aF0(1000,18,"",u.k2,"999293")
if(u.k2){u=t.a
x=u[6]
x=x==null?v:B.l.P(x,0)
w=u[0]
w=w==null?v:B.l.P(w,0)
u=u[5]
u=u==null?v:B.l.P(u,0)
u="\u20b91,000 sample: Taxable \u20b9"+A.t(x)+" + CGST \u20b9"+A.t(w)+" + SGST \u20b9"+A.t(u)}else u="Non-GST mode: flat \u20b91,000 total receipt preview"
x=this.b.ax
w=x.rx
return A.c(u,v,v,v,v,v,A.z(v,v,w==null?x.k3:w,v,v,v,v,v,v,v,v,12,v,v,v,v,v,!0,v,v,v,v,v,v,v,v),v,v,v)},
$S:142}
C.cLz.prototype={
$1(d){var x=this.a
return x.q(new C.cL2(x,d))},
$S:2}
C.cL2.prototype={
$0(){return this.a.k2=this.b},
$S:0}
C.cLB.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:n=s.a
m=n.gL().E($.aD(),y.T)
l=m==null?A.dc():m
n.q(new C.cL0(n))
v=3
q=$.f
p=(q==null?$.f=$.H():q).C("[DEFAULT]")
A.C(p,$.a3(),!0)
q=A.a0(new A.G(p))
x=6
return A.d(new A.nN(q).DD(l),$async$$0)
case 6:r=e
q=s.b
if(q.e!=null)q.J(y.q).f.a0(A.aN(null,null,null,B.Y,B.a9,B.y,null,A.c("Synced counter to #"+B.c.dT(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
k=u.pop()
q=s.b
if(q.e!=null)q.J(y.q).f.a0(D.cTH)
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(n.c!=null)n.q(new C.cL1(n))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cL0.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cL1.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cLC.prototype={
$1(d){var x=null,w=this.a,v=A.Z(w.fx.t(0,d)?B.B:B.aq,3),u=w.fx.t(0,d)?A.a([new A.b8(1,B.an,d.k(0.5),B.a3,8)],y.V):x,t=w.fx.t(0,d)?D.aZn:x
return A.fo(x,A.kv(t,x,B.bw,new A.u(d,x,v,x,u,x,B.ax),B.jW,x,36,D.aMF,x,36),B.F,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cL_(w,d),x,x,x,x,x,x,!1,B.cn)},
$S:1944}
C.cL_.prototype={
$0(){var x=this.a
return x.q(new C.cKH(x,this.b))},
$S:0}
C.cKH.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cLD.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b6a(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.q(new C.cKZ(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cKZ.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cLE.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.ee(x,x,x,A.c(d.b,x,x,x,x,x,w.bCN(v,12,u?B.w:B.b2),x,x,x),x,x,new C.cKY(w,d),x,u,x,x,x)},
$S:1945}
C.cKY.prototype={
$1(d){var x=this.a
x.q(new C.cKG(x,this.b))},
$S:2}
C.cKG.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cLF.prototype={
$1(d){var x=this.a
return x.q(new C.cKX(x,d))},
$S:2}
C.cKX.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cLf.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.q(new C.cKT(q))
try{s=q.as
s.toString
t=A.dKM(s,225)
q.q(new C.cKU(q,t))
if(q.c!=null)u.b.J(y.q).f.a0(D.cS7)}catch(p){if(q.c!=null)u.b.J(y.q).f.a0(D.asf)}finally{if(q.c!=null)q.q(new C.cKW(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cKT.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cKU.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cKW.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cLg.prototype={
$0(){var x=this.a
return x.q(new C.cKS(x))},
$S:0}
C.cKS.prototype={
$0(){return this.a.as=null},
$S:0}
C.cLh.prototype={
$1(d){var x=this.a
return x.q(new C.cKR(x,d))},
$S:50}
C.cKR.prototype={
$0(){return this.a.ax=A.z5(B.l.P(this.b,1))},
$S:0}
C.cLi.prototype={
$1(d){var x=this.a
return x.q(new C.cKQ(x,this.b))},
$S:2}
C.cKQ.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cLj.prototype={
$1(d){var x=this.a
return x.q(new C.cKP(x,d))},
$S:50}
C.cKP.prototype={
$0(){return this.a.ay=A.z5(B.l.P(this.b,2))},
$S:0}
C.cLk.prototype={
$1(d){var x=this.a
return x.q(new C.cKO(x,d))},
$S:2}
C.cKO.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cLl.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:r=u.a
r.q(new C.cKL(r))
try{t=A.dKM(u.b,225)
r.q(new C.cKM(r,t))
if(r.c!=null)u.c.J(y.q).f.a0(D.cUr)}catch(q){if(r.c!=null)u.c.J(y.q).f.a0(D.asf)}finally{if(r.c!=null)r.q(new C.cKN(r))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cKL.prototype={
$0(){return this.a.k4=!0},
$S:0}
C.cKM.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cKN.prototype={
$0(){return this.a.k4=!1},
$S:0}
C.cLm.prototype={
$0(){var x=this.a
return x.q(new C.cLb(x))},
$S:0}
C.cLb.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cLn.prototype={
$1(d){var x=this.a
return x.q(new C.cLa(x,d))},
$S:50}
C.cLa.prototype={
$0(){return this.a.cx=A.z5(B.l.P(this.b,2))},
$S:0}
C.cLo.prototype={
$1(d){var x=this.a
return x.q(new C.cL9(x,d))},
$S:50}
C.cL9.prototype={
$0(){return this.a.cy=A.z5(B.l.P(this.b,2))},
$S:0}
C.cLq.prototype={
$1(d){var x=this.a
return x.q(new C.cL8(x,d))},
$S:2}
C.cL8.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cLr.prototype={
$1(d){var x=this.a
return x.q(new C.cL7(x,d))},
$S:2}
C.cL7.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cLs.prototype={
$1(d){var x=this.a
return x.q(new C.cL6(x,d))},
$S:2}
C.cL6.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cLt.prototype={
$1(d){var x=this.a
return x.q(new C.cL5(x,d))},
$S:2}
C.cL5.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cLu.prototype={
$1(d){var x=this.a
return x.q(new C.cKV(x,d))},
$S:2}
C.cKV.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cLv.prototype={
$1(d){var x=this.a
return x.q(new C.cKK(x))},
$S:9}
C.cKK.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cLw.prototype={
$1(d){var x=this.a
return x.q(new C.cKJ(x))},
$S:9}
C.cKJ.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cKC.prototype={
$3(d,e,f){var x=this.a
return A.bh(null,x,x)},
$S:1946};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"eFv","Fh",3)
var u
w(u=C.alb.prototype,"gaIe","Fx",0)
w(u,"gaIf","Fy",0)
w(u,"gbGy","L4",0)
w(u,"gaIw","So",0)
v(C,"eFR",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hC",function(){var t=null
return C.hC(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hC(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hC(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hC(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hC(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hC(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hC(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hC(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hC(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hC(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hC(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hC(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hC(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hC(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,t,t,e,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hC(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hC(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hC(t,t,t,d,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hC(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hC(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"eFS",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hD",function(){var t=null
return C.hD(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hD(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hD(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hD(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hD(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hD(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hD(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hD(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hD(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hD(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hD(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hD(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hD(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hD(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,t,t,e,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hD(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hD(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hD(t,t,t,d,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hD(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hD(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"eFT",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hI",function(){var t=null
return C.hI(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hI(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hI(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hI(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hI(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hI(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hI(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hI(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hI(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hI(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hI(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hI(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hI(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hI(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,t,t,e,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hI(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hI(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hI(t,t,t,d,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hI(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hI(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.VW,A.ax7)
w(A.a1,[C.abI,C.aIl,C.B7,C.OT,C.I5,C.WG,C.a8j,C.WL,C.a8p,C.a8k,C.biB])
w(A.it,[C.bPD,C.bPE,C.btI,C.btJ,C.btL,C.dxC,C.cKo,C.cKx,C.cKD,C.cLe,C.cLp,C.cLA,C.cLz,C.cLC,C.cLE,C.cKY,C.cLF,C.cLh,C.cLi,C.cLj,C.cLk,C.cLn,C.cLo,C.cLq,C.cLr,C.cLs,C.cLt,C.cLu,C.cLv,C.cLw,C.cKC])
x(C.aJ9,C.aIl)
x(C.a9t,A.axa)
x(C.aCi,A.ym)
x(C.btH,A.aIm)
w(A.jt,[C.btK,C.cKi,C.cKj,C.cKh,C.cKl,C.cKm,C.cKn,C.cKk,C.cKp,C.cKq,C.cKr,C.cKt,C.cKu,C.cKv,C.cKw,C.cKs,C.cKy,C.cKz,C.cKA,C.cKB,C.cKE,C.cKF,C.cL4,C.cL3,C.cL2,C.cLB,C.cL0,C.cL1,C.cL_,C.cKH,C.cLD,C.cKZ,C.cKG,C.cKX,C.cLf,C.cKT,C.cKU,C.cKW,C.cLg,C.cKS,C.cKR,C.cKQ,C.cKP,C.cKO,C.cLl,C.cKL,C.cKM,C.cKN,C.cLm,C.cLb,C.cLa,C.cL9,C.cL8,C.cL7,C.cL6,C.cL5,C.cKV,C.cKK,C.cKJ])
x(C.btw,C.btH)
x(C.Po,A.nT)
x(C.Ab,A.yU)
x(C.cFX,A.ZO)
x(C.Jb,A.jV)
x(C.alb,A.jK)
w(A.ju,[C.cLc,C.cLd,C.cLy,C.cLx,C.cKI])})()
A.k8(b.typeUniverse,JSON.parse('{"aIl":{"aq":["B7"]},"aJ9":{"aq":["B7"]},"aCi":{"ym":[]},"Po":{"nT":[]},"Jb":{"aj":[],"v":[]},"alb":{"an":["Jb"]}}'))
var y=(function rtii(){var x=A.av
return{J:x("i7"),P:x("bS<ej?>"),U:x("bS<a9<e,@>?>"),I:x("i9<a1?>"),Q:x("oc"),L:x("cu"),r:x("c2"),D:x("lz"),g:x("OI"),Y:x("Ab"),V:x("a5<b8>"),O:x("a5<W>"),R:x("a5<mN>"),p:x("a5<v>"),j:x("R<@>"),W:x("R<a1?>"),f:x("a9<@,@>"),E:x("T<W,v>"),w:x("kg"),K:x("a1"),N:x("e"),h:x("B7"),i:x("nT"),F:x("ew"),l:x("v"),M:x("bQ<nT>"),u:x("aV<nT>"),q:x("kG"),y:x("m4<@>"),v:x("ab"),z:x("@"),S:x("WG?"),x:x("I5?"),A:x("R<a1?>?"),n:x("a9<a1?,a1?>?"),X:x("a1?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.Vr=new C.cFX()
D.b0W=new A.A(B.yu,36,B.aQ,null,null,null)
D.aDq=new A.di(B.a1,null,null,D.b0W,null)
D.b2I=new A.A(B.a_t,36,B.aQ,null,null,null)
D.aDW=new A.di(B.a1,null,null,D.b2I,null)
D.aK5=new A.kS(28,null,null,null,null,null)
D.aMF=new A.ai(0,0,10,0)
D.aMX=new A.ai(0,5,8,0)
D.aUm=new A.a7(62848,"MaterialIcons",null,!1)
D.aW5=new A.a7(983528,"MaterialIcons",null,!1)
D.aWS=new A.A(B.nm,16,B.bp,null,null,null)
D.aZn=new A.A(B.om,18,B.B,null,null,null)
D.aSP=new A.a7(57648,"MaterialIcons",null,!1)
D.b_h=new A.A(D.aSP,null,null,null,null,null)
D.b_O=new A.A(B.Mq,null,B.a0,null,null,null)
D.b_P=new A.A(B.uM,18,null,null,null,null)
D.a1F=new A.A(B.Mr,10,B.B,null,null,null)
D.b3k=new A.A(B.a0j,null,null,null,null,null)
D.b8x=new A.A(B.y9,null,B.bp,null,null,null)
D.aTd=new A.a7(58554,"MaterialIcons",null,!1)
D.b8X=new A.A(D.aTd,null,null,null,null,null)
D.baZ=new A.aU(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.aT2=new A.a7(58044,"MaterialIcons",null,!1)
D.aZh=new A.A(D.aT2,null,null,null,null,null)
D.bbO=new A.aU(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aZh,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.bd2=new C.Ab(0,"paused")
D.bd3=new C.Ab(1,"running")
D.bd4=new C.Ab(2,"success")
D.bd5=new C.Ab(3,"canceled")
D.bd6=new C.Ab(4,"error")
D.c0k=x([D.bd2,D.bd3,D.bd4,D.bd5,D.bd6],A.av("a5<Ab>"))
D.cL9=new A.bg(-12,"-12\xb0 (Authentic)")
D.cL6=new A.bg(0,"0\xb0 (Straight)")
D.cKK=new A.bg(-20,"-20\xb0 (Tilt)")
D.cKx=new A.bg(12,"+12\xb0 (Right)")
D.c2B=x([D.cL9,D.cL6,D.cKK,D.cKx],A.av("a5<+(ao,e)>"))
D.clh=x([B.RZ,B.Ht,B.Hu,B.Ac,B.S_],A.av("a5<Eo>"))
D.aOV=new A.ai(4,0,0,8)
D.dhB=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.l2,null,null,null,null,null,null,null,null)
D.cD9=new A.P(D.aOV,D.dhB,null)
D.dsn=new A.h("Could not save template right now. Please check your connection and try again.",null,null,null,null,null,null,null,null,null,null)
D.cS6=new A.bt(D.dsn,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d9y=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cS7=new A.bt(D.d9y,B.Y,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d6b=new A.h("Could not generate receipt preview right now. Please try again.",null,null,null,null,null,null,null,null,null,null)
D.cSj=new A.bt(D.d6b,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dr5=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cSJ=new A.bt(D.dr5,B.Y,null,null,null,null,null,null,B.a9,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dpt=new A.h("Could not repair template settings right now. Please try again.",null,null,null,null,null,null,null,null,null,null)
D.cTH=new A.bt(D.dpt,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d8L=new A.h("Could not remove image background right now. Please try a different image.",null,null,null,null,null,null,null,null,null,null)
D.asf=new A.bt(D.d8L,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dqn=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cUr=new A.bt(D.dqn,B.Y,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d5v=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d6s=new A.h("Show Helpline & Email",null,B.fZ,null,null,null,null,null,null,null,null)
D.d6t=new A.h("Stamp Rotation Angle",null,B.hN,null,null,null,null,null,null,null,null)
D.d7u=new A.h("Renders transparent high-res logo alongside title",null,B.cA,null,null,null,null,null,null,null,null)
D.d7Y=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d8Q=new A.h("Show Terms & Conditions",null,B.fZ,null,null,null,null,null,null,null,null)
D.dau=new A.h("Presets: ",null,B.qu,null,null,null,null,null,null,null,null)
D.daA=new A.h("Remove Custom Watermark",null,B.jM,null,null,null,null,null,null,null,null)
D.dbt=new A.h("Background Watermark Logo",null,B.fL,null,null,null,null,null,null,null,null)
D.dbO=new A.h("Preview GST Tax Breakdown (18%)",null,B.fZ,null,null,null,null,null,null,null,null)
D.dc7=new A.h("Show Library Logo in Header",null,B.fZ,null,null,null,null,null,null,null,null)
D.dch=new A.h("Show Allocated Seat & Hall",null,B.fZ,null,null,null,null,null,null,null,null)
D.dd5=new A.h("A4 Full Sheet",null,B.HE,null,null,null,null,null,null,null,null)
D.dec=new A.h("Watermark Faintness / Opacity",null,B.hN,null,null,null,null,null,null,null,null)
D.cYg=new A.S(!0,B.bp,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.dey=new A.h("Revert to Main Logo",null,D.cYg,null,null,null,null,null,null,null,null)
D.dg8=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cA,null,null,null,null,null,null,null,null)
D.dhl=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cA,null,null,null,null,null,null,null,null)
D.diA=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.eb,null,null,null,null,null,null,null,null)
D.dj1=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.dj8=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.fZ,null,null,null,null,null,null,null,null)
D.dl3=new A.h("Includes authorized signature line below the official seal",null,B.cA,null,null,null,null,null,null,null,null)
D.dlM=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dmI=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.auJ=new A.h("Auto-Remove Paper Background",null,B.bt,null,null,null,null,null,null,null,null)
D.dp6=new A.h("Remove Stamp",null,B.HJ,null,null,null,null,null,null,null,null)
D.dqP=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.qu,null,null,null,null,null,null,null,null)
D.drz=new A.h("Remove Stamp",null,B.jM,null,null,null,null,null,null,null,null)
D.drS=new A.h("Watermark Size / Coverage",null,B.hN,null,null,null,null,null,null,null,null)
D.dsN=new A.h("Show Authorized Signatory Line",null,B.fZ,null,null,null,null,null,null,null,null)
D.dtM=new A.h("Prints official helpline and reception email under title",null,B.cA,null,null,null,null,null,null,null,null)
D.du_=new A.h("Stamp Size / Scale",null,B.hN,null,null,null,null,null,null,null,null)
D.dw6=A.cm("VW")
D.dwv=A.cm("abI")
D.dwD=A.cm("B7")})();(function staticFields(){$.dKh=A.J(y.N,A.av("VW"))
$.emc=A.J(y.N,A.av("a9t"))
$.dXI=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eN3","dQB",()=>new C.biB(B.c.gc9("")?".":""))})()};
(a=>{a["uRXUCMXsDg3lYRAZ9XWTDowxdW0="]=a.current})($__dart_deferred_initializers__);