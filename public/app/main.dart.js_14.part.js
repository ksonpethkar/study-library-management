((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
ed1(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.dYz("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.dYz("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.c.aM(s,"gs://"))w=B.c.hS(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dEb.ao(v)){t=$.dEb.h(0,v)
t.toString
return t}u=new C.Vc(d,w,t,"plugins.flutter.io/firebase_storage")
$.dEb.j(0,v,u)
return u},
dYz(d){throw A.w(A.ecU("no-bucket",d,"firebase_storage",null))},
ab5(d,e){A.C(e,$.dBN(),!0)
return new C.ab4(e,d)},
bOj(d,e){A.C(e,$.a2f(),!0)
return new C.B2(e,d)},
Vc:function Vc(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
ab4:function ab4(d,e){this.a=d
this.b=e},
aHI:function aHI(){},
bOm:function bOm(d,e,f){this.a=d
this.b=e
this.c=f},
bOn:function bOn(d){this.a=d},
aIs:function aIs(d,e){this.a=d
this.b=e},
B2:function B2(d,e){this.a=d
this.b=e},
efA(d){return new C.W3(d.a,d.b,d.c,d.d,d.e,d.f)},
a8K:function a8K(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dRt(d,e){var x=A.dFM(e),w=$.dBN()
x=new C.aBC(x,d)
$.e0().j(0,x,w)
return x},
aBC:function aBC(d,e){this.a=d
this.b=e},
efC(d,e,f,g,h){var x,w,v=e.b
v=$.dKq().a8b(new C.O9(e.ghu().a.a,null,v),new C.HO(v,f,"putData"),g,C.efA(h),d)
x=$.dBP()
w=new C.bsm(v,e)
$.e0().j(0,w,x)
w.b7F(d,e,f,v)
return w},
bsx:function bsx(){},
bsA:function bsA(d,e){this.a=d
this.b=e},
bsy:function bsy(){},
bsz:function bsz(){},
bsB:function bsB(d){this.a=d},
bsm:function bsm(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
efE(d,e,f){var x=$.a2f(),w=new C.OE(d,f,e,f)
$.e0().j(0,w,x)
return w},
OE:function OE(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
dXD(d,e,f){var x,w,v,u=null
if(d==null)throw A.w(A.mY("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aS(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bh(w)
v=A.Q(x.h(d,1))
throw A.w(A.mY(w,x.h(d,2),v,u))}else if(x.gce(d)&&x.h(d,0)==null)throw A.w(A.mY("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.dm(d)},
ls(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.a7(d)===J.a7(e)&&A.O2(d,0,y.z).hg(0,new C.drY(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gH(d)!==e.gH(e))return!1
for(x=d.geX(),x=x.gae(x);x.F();){w=x.ga1()
u=e.geX()
u=u.gae(u)
t=w.a
for(;;){if(!u.F()){v=!1
break}s=u.ga1()
if(C.ls(t,s.a))if(C.ls(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
F1(d){var x,w,v
if(y.j.b(d))return A.bu(J.eN(d,C.exB(),y.X))
if(y.f.b(d)){for(x=d.geX(),x=x.gae(x),w=0;x.F();){v=x.ga1()
w+=(C.F1(v.a)*31^C.F1(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gJ(9221120237041091e3)
if(x&&d===0)return B.j.gJ(0)
return J.aL(d)},
drY:function drY(d){this.a=d},
A6:function A6(d,e){this.a=d
this.b=e},
O9:function O9(d,e,f){this.a=d
this.b=e
this.c=f},
HO:function HO(d,e,f){this.a=d
this.b=e
this.c=f},
VZ:function VZ(d){this.a=d},
a7A:function a7A(d,e){this.a=d
this.b=e},
W3:function W3(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a7G:function a7G(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a7B:function a7B(d,e,f){this.a=d
this.b=e
this.c=f},
cBW:function cBW(){},
bht:function bht(d){this.b=d},
eil(){return new C.IM(null)},
IM:function IM(d){this.a=d},
akv:function akv(d,e,f,g,h){var _=this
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
cHe:function cHe(d){this.a=d},
cHf:function cHf(d){this.a=d},
cHd:function cHd(d,e){this.a=d
this.b=e},
cHk:function cHk(d){this.a=d},
cHh:function cHh(d){this.a=d},
cHi:function cHi(d){this.a=d},
cHj:function cHj(d,e){this.a=d
this.b=e},
cHg:function cHg(d){this.a=d},
cHl:function cHl(d){this.a=d},
cHm:function cHm(d,e){this.a=d
this.b=e},
cHn:function cHn(d){this.a=d},
cHt:function cHt(d,e){this.a=d
this.b=e},
cHp:function cHp(d){this.a=d},
cHq:function cHq(d){this.a=d},
cHr:function cHr(d){this.a=d},
cHs:function cHs(d,e){this.a=d
this.b=e},
cHo:function cHo(d){this.a=d},
cHu:function cHu(d,e){this.a=d
this.b=e},
cHv:function cHv(d){this.a=d},
cHw:function cHw(d,e){this.a=d
this.b=e},
cHx:function cHx(d){this.a=d},
cHA:function cHA(d){this.a=d},
cHB:function cHB(d){this.a=d},
cHz:function cHz(d){this.a=d},
cI6:function cI6(d){this.a=d},
cI7:function cI7(d){this.a=d},
cI8:function cI8(d){this.a=d},
cHZ:function cHZ(d){this.a=d},
cIj:function cIj(d){this.a=d},
cHY:function cHY(d,e){this.a=d
this.b=e},
cIp:function cIp(d,e){this.a=d
this.b=e},
cHW:function cHW(d){this.a=d},
cHX:function cHX(d){this.a=d},
cIq:function cIq(d){this.a=d},
cHV:function cHV(d,e){this.a=d
this.b=e},
cHD:function cHD(d,e){this.a=d
this.b=e},
cIr:function cIr(d,e){this.a=d
this.b=e},
cHU:function cHU(d,e){this.a=d
this.b=e},
cIs:function cIs(d){this.a=d},
cHT:function cHT(d,e){this.a=d
this.b=e},
cHC:function cHC(d,e){this.a=d
this.b=e},
cIt:function cIt(d){this.a=d},
cHS:function cHS(d,e){this.a=d
this.b=e},
cIu:function cIu(d,e){this.a=d
this.b=e},
cHO:function cHO(d){this.a=d},
cHP:function cHP(d,e){this.a=d
this.b=e},
cHQ:function cHQ(d){this.a=d},
cIv:function cIv(d){this.a=d},
cHN:function cHN(d){this.a=d},
cI9:function cI9(d){this.a=d},
cHM:function cHM(d,e){this.a=d
this.b=e},
cIa:function cIa(d,e){this.a=d
this.b=e},
cHL:function cHL(d,e){this.a=d
this.b=e},
cIb:function cIb(d){this.a=d},
cHK:function cHK(d,e){this.a=d
this.b=e},
cIc:function cIc(d){this.a=d},
cHJ:function cHJ(d,e){this.a=d
this.b=e},
cId:function cId(d,e,f){this.a=d
this.b=e
this.c=f},
cI5:function cI5(d){this.a=d},
cHH:function cHH(d,e){this.a=d
this.b=e},
cHI:function cHI(d){this.a=d},
cIe:function cIe(d){this.a=d},
cI4:function cI4(d){this.a=d},
cIf:function cIf(d){this.a=d},
cI3:function cI3(d,e){this.a=d
this.b=e},
cIg:function cIg(d){this.a=d},
cI2:function cI2(d,e){this.a=d
this.b=e},
cIh:function cIh(d){this.a=d},
cI1:function cI1(d,e){this.a=d
this.b=e},
cIi:function cIi(d){this.a=d},
cI0:function cI0(d,e){this.a=d
this.b=e},
cIk:function cIk(d){this.a=d},
cI_:function cI_(d,e){this.a=d
this.b=e},
cIl:function cIl(d){this.a=d},
cHR:function cHR(d,e){this.a=d
this.b=e},
cIm:function cIm(d){this.a=d},
cHG:function cHG(d,e){this.a=d
this.b=e},
cIn:function cIn(d){this.a=d},
cHF:function cHF(d){this.a=d},
cIo:function cIo(d){this.a=d},
cHE:function cHE(d){this.a=d},
cHy:function cHy(d){this.a=d},
dZ_(d,e){if(!y.L.b(d)||!(d instanceof A.qQ))A.oQ(d,e)
A.oQ(new A.o8("firebase_storage",d.b,d.a,null),e)},
euH(d,e,f){var x=A.po(d,e),w=new A.aU($.b2,f.i("aU<0>"))
w.nk(x)
return w},
i_(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.L4(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.J([B.rk,new A.bY("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.o0,new A.bY("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.o1,new A.bY("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.o2,new A.bY("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.o3,new A.bY("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.o4,new A.bY("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.o5,new A.bY("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.pm,new A.bY("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.rr,new A.bY("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xO,new A.bY("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.rl,new A.bY("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.rm,new A.bY("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.rn,new A.bY("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.ro,new A.bY("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.rp,new A.bY("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.rq,new A.bY("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.uu,new A.bY("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xP,new A.bY("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
i0(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.L4(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.J([B.rk,new A.bY("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.o0,new A.bY("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.o1,new A.bY("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.o2,new A.bY("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.o3,new A.bY("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.o4,new A.bY("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.o5,new A.bY("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.pm,new A.bY("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.rr,new A.bY("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xO,new A.bY("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.rl,new A.bY("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.rm,new A.bY("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.rn,new A.bY("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.ro,new A.bY("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.rp,new A.bY("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.rq,new A.bY("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.uu,new A.bY("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xP,new A.bY("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
i5(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.L4(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.J([B.rk,new A.bY("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.o0,new A.bY("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.o1,new A.bY("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.o2,new A.bY("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.o3,new A.bY("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.o4,new A.bY("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.o5,new A.bY("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xO,new A.bY("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.rl,new A.bY("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.rm,new A.bY("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.rn,new A.bY("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.ro,new A.bY("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.rp,new A.bY("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.rq,new A.bY("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[5],C)
D=c[29]
E=c[26]
C.Vc.prototype={
t(d,e){if(e==null)return!1
return e instanceof C.Vc&&e.d.a.a===this.d.a.a&&e.e===this.e},
gJ(d){return A.aO(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dvw.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.ab4.prototype={
gdi(){return B.h.gak(this.a.a.a.split("/"))},
bLj(d){var x,w
if(d.e!=null)return d
x=B.h.gak(this.a.a.a.split("/"))
w=$.dBW().aoG(x,null)
if(w==null)return d
return new A.YL(d.a,d.b,d.c,d.d,w,d.f)},
t(d,e){if(e==null)return!1
return e instanceof C.ab4&&e.a.a.a===this.a.a.a&&e.b.t(0,this.b)},
gJ(d){return A.aO(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dvV.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aHI.prototype={
p5(d,e){return this.bOh(d,e)},
cS(d){return this.p5(d,null)},
bOh(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$p5=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHM().p5(d,e),$async$p5)
case 3:v=C.bOj(u.b,t.gPe())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$p5,w)},
ey(d,e,f){return this.a.gHM().ey(new C.bOm(this,d,f),e,f)},
br(d,e){return this.ey(d,null,e)},
jt(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$jt=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHM().jt(d),$async$jt)
case 3:v=C.bOj(u.b,t.gPe())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$jt,w)},
lI(d,e){return this.a.gHM().br(new C.bOn(this),y.h).lI(d,e)},
hs(d){return this.lI(d,null)},
$iar:1}
C.aIs.prototype={}
C.B2.prototype={
t(d,e){var x,w
if(e==null)return!1
if(e instanceof C.B2){x=e.b
w=this.b
x=C.ab5(x,e.a.gM()).t(0,C.ab5(w,this.a.gM()))&&x.t(0,w)}else x=!1
return x},
gJ(d){var x=this.b
return A.aO(x,C.ab5(x,this.a.gM()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dw2.p(0)+"(ref: "+C.ab5(this.b,x.gM()).p(0)+", state: "+x.gbl().p(0)+")"}}
C.a8K.prototype={
aOF(d,e){var x,w=d.a.a+"|"+e,v=$.efz,u=v.h(0,w)
if(u==null){u=$.b0R()
x=new C.a8K(12e4,6e5,6e5,d,e)
$.e0().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
aqG(d){return C.dRt(this,d)}}
C.aBC.prototype={
gc1f(){var x=this.b
return new C.O9(x.ghu().a.a,null,x.b)},
gc1g(){var x=this.a.a
return new C.HO(this.b.b,x,B.h.gak(x.split("/")))},
v1(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$v1=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dKq().a8a(s.gc1f(),s.gc1g()),$async$v1)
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
C.dZ_(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$v1,w)},
aq6(d,e){var x=$.dRp
$.dRp=x+1
return C.efC(x,this.b,this.a.a,d,e)}}
C.bsx.prototype={
b7F(d,e,f,g){var x=this,w=new C.bsA(x,f).$0()
x.e=A.hT(w,new C.bsy(),new C.bsz(),A.E(w).i("aP.T"))
x.x=C.efE(x.w,B.Hd,A.J(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gPe(){var x=this.x
x===$&&A.b()
return x},
gHM(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHM=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e7(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.euH(t,A.pZ(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gak(0).cS(new C.bsB(u))
t=u.d
v=(t==null?u.d=new A.bN(new A.aU($.b2,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHM,w)}}
C.bsm.prototype={}
C.OE.prototype={
gM(){return C.dRt(this.c,this.d.h(0,"path"))}}
C.A6.prototype={
X(){return"InternalStorageTaskState."+this.b}}
C.O9.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.O9)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)&&C.ls(x.c,e.c)},
gJ(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F1(w)}}
C.HO.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.HO)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)&&C.ls(x.c,e.c)},
gJ(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F1(w)},
gdi(){return this.c}}
C.VZ.prototype={
t(d,e){if(e==null)return!1
if(!(e instanceof C.VZ)||A.ag(e)!==A.ag(this))return!1
if(this===e)return!0
return C.ls(this.a,e.a)},
gJ(d){var x=[A.ag(this)]
B.h.B(x,[this.a])
return C.F1(x)}}
C.a7A.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7A)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)},
gJ(d){var x=[A.ag(this)]
B.h.B(x,[this.a,this.b])
return C.F1(x)}}
C.W3.prototype={
Ry(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.W3)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)&&C.ls(x.c,e.c)&&C.ls(x.d,e.d)&&C.ls(x.e,e.e)&&C.ls(x.f,e.f)},
gJ(d){var x=[A.ag(this)]
B.h.B(x,this.Ry())
return C.F1(x)}}
C.a7G.prototype={
Ry(){var x=this
return[x.a,x.b,x.c,x.d]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7G)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)&&C.ls(x.c,e.c)&&C.ls(x.d,e.d)},
gJ(d){var x=[A.ag(this)]
B.h.B(x,this.Ry())
return C.F1(x)}}
C.a7B.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7B)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)&&C.ls(x.c,e.c)},
gJ(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F1(w)}}
C.cBW.prototype={
d2(d,e){var x=this
if(A.fZ(e)){d.cX(4)
d.AC(e)}else if(e instanceof C.A6){d.cX(129)
x.d2(d,e.a)}else if(e instanceof C.O9){d.cX(130)
x.d2(d,[e.a,e.b,e.c])}else if(e instanceof C.HO){d.cX(131)
x.d2(d,[e.a,e.b,e.c])}else if(e instanceof C.VZ){d.cX(132)
x.d2(d,[e.a])}else if(e instanceof C.a7A){d.cX(133)
x.d2(d,[e.a,e.b])}else if(e instanceof C.W3){d.cX(134)
x.d2(d,e.Ry())}else if(e instanceof C.a7G){d.cX(135)
x.d2(d,e.Ry())}else if(e instanceof C.a7B){d.cX(136)
x.d2(d,[e.a,e.b,e.c])}else x.EL(d,e)},
nE(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.d1(p.ex(e))
return x==null?null:D.c00[x]
case 130:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bh(u)
t=A.Q(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.O9(u,t,A.bh(w))
case 131:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bh(u)
t=v.h(w,1)
t.toString
A.bh(t)
w=v.h(w,2)
w.toString
return new C.HO(u,t,A.bh(w))
case 132:w=p.ex(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.VZ(w==null?null:w.ih(0,y.T,y.X))
case 133:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
return new C.a7A(A.cF(u),A.Q(v.h(w,1)))
case 134:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=A.Q(v.h(w,0))
t=A.Q(v.h(w,1))
s=A.Q(v.h(w,2))
r=A.Q(v.h(w,3))
q=A.Q(v.h(w,4))
w=y.n.a(v.h(w,5))
if(w==null)w=null
else{v=y.T
v=w.ih(0,v,v)
w=v}return new C.W3(u,t,s,r,q,w)
case 135:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.cF(u)
t=y.S.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a7G(u,t,s,A.cF(w))
case 136:w=p.ex(e)
w.toString
v=y.W
v.a(w)
u=J.aS(w)
t=u.h(w,0)
t.toString
s=y.w
t=J.j0(v.a(t),s)
r=A.Q(u.h(w,1))
w=u.h(w,2)
w.toString
return new C.a7B(t,r,J.j0(v.a(w),s))
default:return p.Jd(d,e)}}}
C.bht.prototype={
a8a(d,e){return this.c2j(d,e)},
c2j(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8a=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.iq(t,D.Vj,null,y.I).hA([d,e]),$async$a8a)
case 3:s=r.dXD(q.a(g),t,!1)
s.toString
v=A.bh(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8a,w)},
a8b(d,e,f,g,h){return this.c2k(d,e,f,g,h)},
c2k(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8b=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.iq(t,D.Vj,null,y.I).hA([d,e,f,g,h]),$async$a8b)
case 3:s=r.dXD(q.a(j),t,!1)
s.toString
v=A.bh(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8b,w)}}
C.IM.prototype={
a9(){var x=A.J(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.ay()
return new C.akv(x,new A.ax(new A.aZ("REC",B.an,B.af),w),new A.ax(B.at,w),new A.ax(new A.aZ("Thank you for your payment! \ud83d\udcda",B.an,B.af),w),B.kp)}}
C.akv.prototype={
av(){this.aG()
this.Kj()},
u(){var x=this,w=x.x,v=w.U$=$.ay()
w.a_$=0
w=x.y
w.U$=v
w.a_$=0
w=x.z
w.U$=v
w.a_$=0
x.aA()},
Kj(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$Kj=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gM()
k=$.aA()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.ca(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h0(B.kt,null,y.z),$async$Kj)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.ca(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.de():o
case 4:if(i.length===0){r.q(new C.cHe(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.H():l).D("[DEFAULT]")
A.C(n,$.a5(),!0)
x=10
return A.d(A.a0(new A.G(n)).n("libraries").v(i).n("settings").v("receipt_template").W(),$async$Kj)
case 10:q=e
if(q.gaO()&&r.c!=null){l=q.G()
r.awj(l==null?A.K(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.q(new C.cHf(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kj,w)},
awj(d){this.q(new C.cHd(this,d))},
KC(d,e,f){return this.bzL(d,e,f)},
bzL(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$KC=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.SM(f)
if(s!=null){r=s
if(r.gbQ()>300||r.gb3()>300){p=r
o=r.gbQ()>=r.gb3()?300:null
r=A.Fa(p,r.gb3()>r.gbQ()?300:null,B.yA,o)}k=new Uint8Array(A.cG(A.b0i(r,9)))
if(J.a7(k)>102400){r=A.Fa(r,220,B.yA,220)
k=new Uint8Array(A.cG(A.b0i(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.H():p).D("[DEFAULT]")
A.C(m,$.a5(),!0)
p=C.ed1(new A.G(m))
o=p.c
if(o==null){o=$.dEa
if(o==null){o=$.b0R()
l=new C.a8K(12e4,6e5,6e5,null,"")
$.e0().j(0,l,o)
$.dEa=l
o=l}o=p.c=o.aOF(p.d,p.e)}p=C.ab5(p,o.aqG("/"))
o=p.a
q=C.ab5(p.b,o.b.aqG(o.a.bOy("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.aq6(p,o.bLj(new A.YL(null,null,null,null,"image/png",null)))
A.C(o,$.dBP(),!0)
x=7
return A.d(new C.aIs(o,l),$async$KC)
case 7:x=8
return A.d(q.a.v1(),$async$KC)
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
v="data:image/png;base64,"+B.eS.gjM().bw(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KC,w)},
Fv(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Fv=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gM()
f=g.E($.aA(),y.T)
if(f==null){g=g.E($.ca(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.de():i
if(J.a7(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dG(null,new C.cHk(r),g,!1,null,!0,!1,y.g),$async$Fv)
case 3:p=a0
if(p==null){x=1
break}r.q(new C.cHl(r))
$.jZ=!0
u=5
o=new A.HA()
x=8
return A.d(o.Ws(80,800,p),$async$Fv)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.km(),$async$Fv)
case 9:m=a0
l=A.bmg(m,220)
x=10
return A.d(r.KC(q,"stamp",l),$async$Fv)
case 10:k=a0
if(r.c!=null){r.q(new C.cHm(r,k))
g=r.c
g.toString
A.b2K(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ad(e)
g=r.c
if(g!=null)A.Tb(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jZ=!1
$.oX=new A.ae(Date.now(),0,!1)
$.qF=null
A.rV()
if(r.c!=null)r.q(new C.cHn(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fv,w)},
Fw(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Fw=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gM()
d=e.E($.aA(),y.T)
if(d==null){d=e.E($.ca(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.de():i
if(J.a7(q)===0){x=1
break}e=e.E($.ca(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dG(null,new C.cHt(r,h),e,!1,null,!0,!1,y.N),$async$Fw)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.c.aM(h,"data:image")||h.length>2000)e.a=r.ad3(h,250)
if(r.c!=null){r.q(new C.cHu(e,r))
e=r.c
e.toString
A.b2K(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.jn:B.k_
r.q(new C.cHv(r))
$.jZ=!0
u=5
o=new A.HA()
x=8
return A.d(o.Ws(80,800,p),$async$Fw)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.km(),$async$Fw)
case 9:m=a2
l=A.bmg(m,235)
x=10
return A.d(r.KC(q,"watermark",l),$async$Fw)
case 10:k=a2
if(r.c!=null){r.q(new C.cHw(r,k))
e=r.c
e.toString
A.b2K(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ad(a0)
e=r.c
if(e!=null)A.Tb(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jZ=!1
$.oX=new A.ae(Date.now(),0,!1)
$.qF=null
A.rV()
if(r.c!=null)r.q(new C.cHx(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fw,w)},
ad3(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.c.m(d,",")?d.split(",")[1]:d
r=J.vB(x)
r=A.az(r,"\n","")
w=A.az(r,"\r","")
v=B.fN.bw(w)
u=A.SM(v)
if(u==null)return d
t=u
if(t.gbQ()>e||t.gb3()>e){r=t
q=t.gbQ()>=t.gb3()?e:null
t=A.Fa(r,t.gb3()>t.gbQ()?e:null,B.yA,q)}s=new Uint8Array(A.cG(A.b0i(t,9)))
if(J.a7(s)>61440){t=A.Fa(t,180,B.yA,180)
s=new Uint8Array(A.cG(A.b0i(t,9)))}r=s
r=B.eS.gjM().bw(r)
return"data:image/png;base64,"+r}catch(p){return d}},
KS(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4
var $async$KS=A.j(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:a1=r.gM()
a2=a1.E($.aA(),y.T)
if(a2==null||a2.length===0){i=a1.E($.ca(),y.P).gA()
h=i==null?null:i.a
a2=h==null?A.de():h}if(a2.length===0){x=1
break}r.q(new C.cHA(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.c.aM(q,"data:image")||q.length>2000){q=r.ad3(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.c.aM(p,"data:image")||p.length>2000){p=r.ad3(p,512)
r.as=p}if(p.length>256e3){p=""
r.as=null}}g=B.c.l(r.x.a.a)
o=g.length===0?"REC":g
i=y.N
f=y.z
n=A.cO(r.w,i,f)
J.N(n,"prefix",o)
J.N(n,"resetOnFinancialYear",r.k1)
J.N(n,"customTerms",B.c.l(r.y.a.a))
J.N(n,"footerText",B.c.l(r.z.a.a))
e=p
if(e==null)e=""
J.N(n,"stampUrl",e)
J.N(n,"stampEnabled",r.at)
J.N(n,"stampRotation",r.ax)
J.N(n,"stampScale",r.ay)
e=q
if(e==null)e=""
J.N(n,"watermarkUrl",e)
J.N(n,"watermarkEnabled",r.CW)
J.N(n,"watermarkOpacity",r.cx)
J.N(n,"watermarkScale",r.cy)
J.N(n,"headerFontSize",r.db)
J.N(n,"receiptStyle",r.dx)
J.N(n,"pageSize",r.dy)
J.N(n,"fontFamily",r.fr)
J.N(n,"primaryColor",B.c.bo(B.c.ej(B.j.iq(r.fx.T(),16),8,"0"),2).toUpperCase())
m=n
n=$.f
d=(n==null?$.f=$.H():n).D("[DEFAULT]")
A.C(d,$.a5(),!0)
n=A.a0(new A.G(d)).n("libraries").v(a2).n("settings").v("receipt_template")
l=A.cO(m,i,f)
f=$.aG().a8()
J.N(l,"updatedAt",new A.ab(f,f))
f=A.d0(!0)
l=A.dh(l)
l.toString
x=7
return A.d(n.a.b7(l,f),$async$KS)
case 7:u=9
x=12
return A.d(A.c0(),$async$KS)
case 12:k=a6
x=13
return A.d(k.b9("String","cached_receipt_template_"+a2,B.c0.jL(m,null)),$async$KS)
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
a1.bV($.a2r())
n=r.c
if(n!=null)n.K(y.q).f.a0(D.cS6)
s.push(6)
x=5
break
case 4:u=3
a4=t.pop()
j=A.ad(a4)
n=r.c
if(n!=null)n.K(y.q).f.a0(A.aM(null,null,null,null,null,B.y,null,A.c("Error saving template: "+A.q(j),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.q(new C.cHB(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KS,w)},
RV(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$RV=A.j(function(b0,b1){if(b0===1){u.push(b1)
x=v}for(;;)switch(x){case 0:d=t.gM().E($.ca(),y.P).gA()
a0=d==null?A.dEZ(4280171146,"Station Road, City Centre","","","",B.z_,"","+91 9800000000",new A.ae(Date.now(),0,!1),"",!1,B.akI,B.Ft,"soft_hard",B.k2,null,"","",18,"","+91 9800000000","preview_lib","",null,null,null,"","","",1,0,0,0,"CC","Study Library Center",null,72,"6 AM - 11 PM","","preview_admin","",null,null,null,"",B.EA,7,"Maintain silence.","founder","999293",10,"",B.hy,"active","","en",null,new A.ae(Date.now(),0,!1),"",!0,24,B.tq,"",80,"Your Peaceful Study Haven","","","","","","","",B.PW,"","",""):d
a1=a0.dx.length!==0?a0.dx:"CC"
a2=a1+A.bb(new A.ae(Date.now(),0,!1))+"0002"
a3=A.aHn(null,"Main Street, Parli",null,null,null,"City College","Pharmacy",new A.ae(Date.now(),0,!1),null,B.fG,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.ji,null,null,"","XXXX-XXXX-1234",null,null,B.dL,null,!1,a2,null,!1,!1,!1,!1,null,null,null,null,a2,B.cu,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.a7,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a4=A.uR(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.eA,3,!1,"PLAN-001",!0,!1,a0.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
a5=t.w
a6=a5.h(0,"Security Deposit")
a7=a6!==!1
a8=B.c.l(t.x.a.a)
a6=(a8.length!==0?a8:"REC")+"-"
n=Date.now()
m=a0.a
l=Date.now()
k=a3.a
j=a4.a
i=a7?1500:1000
h=a7?500:null
g=Date.now()
f=new A.ae(Date.now(),0,!1).dk(2592e9)
s=A.wi(i,null,new A.ae(Date.now(),0,!1),B.fG,null,null,null,null,a6+A.bb(new A.ae(n,0,!1))+"-0001",null,null,!1,!1,m,null,"UPI",null,j,a6+A.bb(new A.ae(l,0,!1))+"-0001",null,null,h,null,B.ii,k,null,null,null,null,new A.ae(g,0,!1),f)
v=3
r=A.cO(a5,y.N,y.X)
J.N(r,"customTerms",B.c.l(t.y.a.a))
J.N(r,"stampUrl",t.as)
J.N(r,"stampEnabled",t.at)
J.N(r,"stampRotation",t.ax)
J.N(r,"stampScale",t.ay)
J.N(r,"watermarkUrl",t.ch)
J.N(r,"watermarkEnabled",t.CW)
J.N(r,"watermarkOpacity",t.cx)
J.N(r,"watermarkScale",t.cy)
J.N(r,"headerFontSize",t.db)
J.N(r,"receiptStyle",t.dx)
J.N(r,"pageSize",t.dy)
J.N(r,"fontFamily",t.fr)
J.N(r,"primaryColor",B.c.bo(B.c.ej(B.j.iq(t.fx.T(),16),8,"0"),2).toUpperCase())
J.N(r,"footerText",B.c.l(t.z.a.a))
q=r
x=6
return A.d(new A.Dh().aXf(s,a3,a4,a0,q,"12"),$async$RV)
case 6:p=b1
x=7
return A.d(A.bzO(!0,B.nj,"Fee_Receipt_Sample.pdf",new C.cHz(p),!1),$async$RV)
case 7:v=1
x=5
break
case 3:v=2
a9=u.pop()
o=A.ad(a9)
r=t.c
if(r!=null)r.K(y.q).f.a0(A.aM(null,null,null,null,null,B.y,null,A.c("Could not generate preview: "+A.q(o),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$RV,w)},
R(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2=this,d3=null,d4="Receipt Template",d5="Seat Number",d6="Signature",d7=d2.gM()
d7.kV($.aA(),new C.cI6(d2),y.T)
x=A.F(d8)
w=d7.Z($.ca(),y.P).gA()
v=w==null
u=v?d3:w.d
if(u==null)u=""
t=d2.ch
t=t!=null&&t.length!==0?t:u
d7.kV($.a2r(),new C.cI7(d2),y.U)
if(d2.fy){d7=A.aK(d8,B.ah,y.J)
d7=d7==null?d3:d7.ga84()
return A.cm(A.cR(d3,d3,d3,!0,!0,d3,d3,1,d3,d3,d3,!1,d3,!1,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,A.c(d7==null?d4:d7,d3,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3,1,d3,!0),d3,B.bm,d3,!1,d3,d3)}d7=A.aK(d8,B.ah,y.J)
d7=d7==null?d3:d7.ga84()
d7=A.c(d7==null?d4:d7,d3,d3,d3,d3,d3,d3,d3,d3,d3)
s=d2.gbzG()
r=A.aN(d3,d3,d3,B.yl,d3,d3,s,d3,d3,d3,"Preview PDF Receipt",d3)
q=d2.go
p=q?B.iG:B.ok
o=y.p
d7=A.cR(A.a([r,A.aN(d3,d3,d3,p,d3,d3,q?d3:d2.gaHj(),d3,d3,d3,"Save Settings",d3)],o),d3,d3,!0,!0,d3,d3,1,d3,d3,d3,!1,d3,!1,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d7,d3,d3,d3,1,d3,!0)
n=A.F(d8)
m=(v?d3:B.c.l(w.b).length!==0)===!0?B.c.l(w.b):"Study Centre"
l=v?d3:w.d
if(l==null)l=""
k=(v?d3:B.c.l(w.c).length!==0)===!0?B.c.l(w.c):"Station Road, City Centre"
if(v)r=d3
else{r=w.e
r=B.c.l(r).length!==0}if(r===!0){r=w.e
j=B.c.l(r)}else j="+91 98000 00000"
i=(v?d3:B.c.l(w.dy).length!==0)===!0?B.c.l(w.dy):"Your Peaceful Study Haven"
v=d2.x
r=B.c.l(v.a.a)
h=r.length===0?"REC":r.toUpperCase()
r=Date.now()
q=d2.w
p=q.h(0,"Logo")
g=q.h(0,"Org Name")
f=q.h(0,"Address")
e=q.h(0,"Contact")
d=q.h(0,"Tagline")
a0=q.h(0,"Receipt #")
a1=q.h(0,"Date")
a2=q.h(0,"Student Name")
a3=q.h(0,d5)
a4=q.h(0,"Plan Name")
a5=q.h(0,"Valid From")
a6=q.h(0,"Payment Method")
a7=q.h(0,"Security Deposit")
a8=a7!==!1
a7=q.h(0,"Next Due Date")
a9=q.h(0,"Terms")
b0=q.h(0,d6)
b1=b0!==!1
b0=d2.z
b2=B.c.l(b0.a.a)
if(b2.length!==0)b3=A.az(b2,"{libraryName}",m)
else b3="Thank you for choosing "+m
b4=d2.fx.ul()<0.45?B.B:B.cG
b5=d2.fx.k(0.08)
b6=d2.fx.k(0.35)
b2=A.i(16)
b7=A.X(B.N5,d2.fx,d3,d3,d3,18)
b8=n.ok.x
s=A.r(A.a([b7,B.D,A.D(A.c("Live Instant Receipt Preview (A4)",d3,1,B.T,d3,d3,b8==null?d3:b8.b_(B.w),d3,d3,d3),1,d3),A.dI(B.a2p,D.dlY,s,A.dU(d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,B.ae))],o),B.k,B.f,B.i,0,d3,d3)
b7=A.i(12)
b8=A.a1(B.bM,1)
b9=y.V
c0=A.a([new A.b6(0,B.al,B.Y.k(0.05),B.eE,10)],b9)
c1=A.i(12)
c2=A.a([],o)
if(d2.CW&&t.length!==0){c3=B.l.a5(d2.cx,0.02,0.35)
c4=B.l.a5(d2.cy,0.4,1.05)
c2.push(A.mx(0,A.aF(A.nx(A.Eg(B.a1,d2.aFR(t,150),c4,d3,d3,!0),c3),d3,d3)))}c3=A.a([],o)
if(p!==!1){p=A.i(8)
c4=A.a1(b6,1)
c5=l.length!==0?A.iF(A.i(7),d2.aFS(l,B.dh,36),B.bZ):A.X(B.CB,d2.fx,d3,d3,d3,20)
B.h.B(c3,A.a([A.t(d3,c5,B.m,d3,d3,new A.u(b5,d3,c4,p,d3,d3,B.p),d3,36,d3,d3,d3,d3,d3,36),B.ak],o))}p=A.a([],o)
if(g!==!1)p.push(A.c(m.toUpperCase(),d3,1,B.T,d3,d3,d2.oM(d2.fx,B.l.a5(d2.db*0.56,11,16),B.b9),d3,d3,d3))
if(d===!0)p.push(A.c(i,d3,d3,d3,d3,d3,d2.bzE(B.bA,8.5,B.he),d3,d3,d3))
if(f!==!1)p.push(A.c(k,d3,1,B.T,d3,d3,d2.KA(B.aC,8.5),d3,d3,d3))
if(e!==!1)p.push(A.c("Helpline: "+j,d3,d3,d3,d3,d3,d2.oM(B.bA,8.5,B.W),d3,d3,d3))
c3.push(A.D(A.y(p,B.x,d3,B.f,B.i,0,B.n),1,d3))
p=A.i(12)
g=A.a1(b6,1)
c3.push(A.y(A.a([A.t(d3,A.c("\u2022 PAYMENT CONFIRMED",d3,d3,d3,d3,d3,d2.oM(d2.fx,7.5,B.w),d3,d3,d3),B.m,d3,d3,new A.u(b5,d3,g,p,d3,d3,B.p),d3,d3,d3,d3,B.ud,d3,d3,d3),B.aN,A.c("ORIGINAL STUDENT COPY",d3,d3,d3,d3,d3,d2.oM(B.ea,6.5,B.w),d3,d3,d3)],o),B.fb,d3,B.f,B.i,0,B.n))
c3=A.r(c3,B.x,B.f,B.i,0,d3,d3)
p=A.qu(b6,d3,14,d3,d3)
g=A.i(6)
f=A.a1(b6,1)
e=A.a([A.c("RECEIPT INFO",d3,d3,d3,d3,d3,d2.oM(d2.fx,7,B.w),d3,d3,d3),B.da],o)
if(a0!==!1)e.push(A.c("No: "+(h+"-"+A.bb(new A.ae(r,0,!1))+"-0001"),d3,d3,d3,d3,d3,d2.oM(B.bP,8,B.w),d3,d3,d3))
if(a1!==!1)e.push(A.c("Date: 28 Nov 2026",d3,d3,d3,d3,d3,d2.KA(B.bP,8),d3,d3,d3))
if(a6!==!1)e.push(A.c("Mode: UPI",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.w),d3,d3,d3))
r=A.D(A.t(d3,A.y(e,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,f,g,d3,d3,B.p),d3,d3,d3,d3,B.ue,d3,d3,d3),1,d3)
g=A.i(6)
f=A.a1(b6,1)
e=A.a([A.c("STUDENT & DESK",d3,d3,d3,d3,d3,d2.oM(d2.fx,7,B.w),d3,d3,d3),B.da],o)
if(a2!==!1)e.push(A.c("Ashish Wagesh Chaudhari",d3,d3,d3,d3,d3,d2.oM(B.bP,8,B.w),d3,d3,d3))
if(a3!==!1)e.push(A.c("Seat #12",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.w),d3,d3,d3))
r=A.r(A.a([r,B.D,A.D(A.t(d3,A.y(e,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,f,g,d3,d3,B.p),d3,d3,d3,d3,B.ue,d3,d3,d3),1,d3)],o),B.x,B.f,B.i,0,d3,d3)
g=A.i(6)
f=A.a1(B.bM,1)
e=d2.fx
e=A.t(d3,A.r(A.a([A.D(A.c("PLAN / SERVICE",d3,d3,d3,d3,d3,d2.oM(b4,7,B.w),d3,d3,d3),1,d3),A.c("AMOUNT",d3,d3,d3,d3,d3,d2.oM(b4,7,B.w),d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3),B.m,e,d3,d3,d3,d3,d3,d3,B.uf,d3,d3,d3)
d=a4!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
d=A.a([A.c(d,d3,d3,d3,d3,d3,d2.oM(B.bP,9.5,B.w),d3,d3,d3)],o)
if(a5!==!1)d.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",d3,d3,d3,d3,d3,d2.KA(B.bA,8),d3,d3,d3))
if(a8)d.push(A.c("+ Security Deposit: \u20b9500",d3,d3,d3,d3,d3,d2.KA(B.bA,8),d3,d3,d3))
if(a7===!0)d.push(A.c("Next Due: 01 Jan 2027",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.W),d3,d3,d3))
d=A.D(A.y(d,B.x,d3,B.f,B.i,0,B.n),1,d3)
a0=d2.fx
a1=A.i(6)
a2=a8?"\u20b91,500":"\u20b91,000"
g=A.t(d3,A.y(A.a([e,new A.P(B.YG,A.r(A.a([d,A.t(d3,A.c(a2,d3,d3,d3,d3,d3,d2.oM(b4,10.5,B.b9),d3,d3,d3),B.m,d3,d3,new A.u(a0,d3,d3,a1,d3,d3,B.p),d3,d3,d3,d3,B.cV,d3,d3,d3)],o),B.k,B.aD,B.i,0,d3,d3),d3)],o),B.k,d3,B.f,B.i,0,B.n),B.bZ,d3,d3,new A.u(d3,d3,f,g,d3,d3,B.p),d3,d3,d3,d3,d3,d3,d3,d3)
f=A.a([],o)
if(a9!==!1){e=B.c.l(d2.y.a.a)
e=e.length!==0?e:"\u2022 Fees once paid are non-refundable."
f.push(A.c(e,d3,2,B.T,d3,d3,d2.KA(B.bA,7.8),d3,d3,d3))}f.push(B.aN)
f.push(A.c(b3,d3,1,B.T,d3,d3,d2.oM(d2.fx,8,B.W),d3,d3,d3))
f=A.a([A.D(A.y(f,B.x,d3,B.f,B.i,0,B.n),1,d3)],o)
if(d2.at||b1){e=A.a([],o)
if(d2.at){d=d2.as
d=d!=null&&d.length!==0}else d=!1
if(d){d=b1?10:0
a0=d2.ax
a1=B.l.a5(d2.ay*0.8,0.45,1.15)
a2=d2.as
a2.toString
e.push(new A.P(new A.ai(0,0,0,d),A.JU(a0*3.14159/180,A.Eg(B.a1,d2.aFR(a2,44),a1,d3,d3,!0)),d3))}if(b1)e.push(A.y(A.a([A.t(d3,d3,B.m,B.aC,d3,d3,d3,1,d3,d3,d3,d3,d3,72),B.aN,A.c("Authorized",d3,d3,d3,d3,d3,d2.KA(B.eo,7.5),d3,d3,d3)],o),B.k,d3,B.f,B.C,0,B.n))
B.h.B(f,A.a([B.D,new A.cQ(B.jb,d3,B.bg,B.y,e,d3)],o))}c2.push(new A.P(B.bB,A.y(A.a([c3,p,r,B.O,g,B.O,A.r(f,B.fb,B.aD,B.i,0,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),d3))
s=A.bK(new A.P(B.bB,A.y(A.a([s,B.a8,A.t(d3,A.iF(c1,new A.cQ(B.c3,d3,B.bg,B.y,c2,d3),B.bZ),B.m,d3,d3,new A.u(B.B,d3,b8,b7,c0,d3,B.p),d3,d3,d3,d3,d3,d3,d3,1/0)],o),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.an(b2,new A.aI(b6,1.4,B.V,-1)))
r=A.i(16)
p=x.ax
g=p.to
f=g==null
if(f){e=p.C
if(e==null)e=p.k3}else e=g
e=e.k(0.6)
d=p.d
a0=d==null
a1=a0?p.b:d
a2=A.i(10)
a3=p.e
a4=a3==null
a1=A.t(d3,A.X(D.aVW,a4?p.c:a3,d3,d3,d3,20),B.m,d3,d3,new A.u(a1,d3,d3,a2,d3,d3,B.p),d3,d3,d3,d3,B.aR,d3,d3,d3)
a2=x.ok
a5=a2.w
a6=a5==null
a7=A.c("Layout & Branding Identity",d3,1,B.T,d3,d3,a6?d3:a5.b_(B.w),d3,d3,d3)
a9=a2.Q
b2=a9==null
if(b2)b7=d3
else{b7=p.ry
if(b7==null){b7=p.C
if(b7==null)b7=p.k3}b7=a9.bm(b7)}b7=A.r(A.a([a1,B.a6,A.D(A.y(A.a([a7,A.c("Receipt architecture, paper standard and brand accent",d3,2,B.T,d3,d3,b7,d3,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.k,B.f,B.i,0,d3,d3)
a7=p.RG
a1=a7==null
b8=(a1?p.k2:a7).k(0.4)
c0=A.i(12)
if(f){c1=p.C
if(c1==null)c1=p.k3}else c1=g
c1=A.a1(c1.k(0.7),1)
c2=a0?p.b:d
c3=A.i(10)
c2=A.t(d3,A.X(B.d1,a4?p.c:a3,d3,d3,d3,22),B.m,d3,d3,new A.u(c2,d3,d3,c3,d3,d3,B.p),d3,d3,d3,d3,B.cg,d3,d3,d3)
a2=a2.x
c3=a2==null
c4=A.D(A.c("Modern Business Standard",d3,1,B.T,d3,d3,c3?d3:a2.b_(B.w),d3,d3,d3),1,d3)
c5=B.X.k(0.15)
c6=A.i(10)
c6=A.r(A.a([c4,B.D,A.t(d3,D.dch,B.m,d3,d3,new A.u(c5,d3,A.a1(B.X.k(0.35),1),c6,d3,d3,B.p),d3,d3,d3,d3,B.fD,d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3)
if(b2)c4=d3
else{c4=p.rx
c4=a9.pb(c4==null?p.k3:c4,1.35)}c0=A.t(d3,A.r(A.a([c2,B.a6,A.D(A.y(A.a([c6,B.aE,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",d3,d3,d3,d3,d3,c4,d3,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.x,B.f,B.i,0,d3,d3),B.m,d3,d3,new A.u(b8,d3,c1,c0,d3,d3,B.p),d3,d3,d3,d3,B.bB,d3,d3,d3)
b8=A.c("Receipt Number Prefix & Series",d3,d3,d3,d3,d3,c3?d3:a2.b_(B.w),d3,d3,d3)
c1=B.c.l(v.a.a)
if(c1.length===0)c1="REC"
v=A.bo(d3,B.a7,!1,d3,!0,B.y,d3,A.bq(),v,d3,d3,d3,d3,d3,2,A.c9(d3,B.S,d3,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,"Sample: "+A.dGc(1,c1,d2.k1?A.bCR(new A.ae(Date.now(),0,!1)):B.j.p(A.bb(new A.ae(Date.now(),0,!1))))+" (GST 16-char compliant)",d3,d3,d3,d3,"e.g. REC, INV, CC",d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,!0,!1,d3,B.uU,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3),B.F,!0,d3,!0,d3,!1,d3,B.ao,d3,d3,d3,d3,d3,d3,6,d3,1,d3,d3,!1,"\u2022",d3,new C.cI8(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a5,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.M,d3,B.kO,d3,d3,d3,d3)
c1=d2.k1?"Resets sequence to 0001 each Apr 1 ("+A.bCR(new A.ae(Date.now(),0,!1))+")":"Uses calendar year ("+A.bb(new A.ae(Date.now(),0,!1))+")"
c2=p.rx
c1=A.kY(d3,B.aa,d3,new C.cIj(d2),d3,A.c(c1,d3,d3,d3,d3,d3,A.A(d3,d3,c2==null?p.k3:c2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),D.dil,d2.k1)
c2=d2.id
c4=c2?d3:new C.cIp(d2,d8)
c5=c2?B.kM:D.b_E
c4=A.bL(c5,A.c(c2?"Syncing Counter...":"Repair Legacy Names & Sync Counter",d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)
c2=A.c("Receipt Brand Accent Color",d3,d3,d3,d3,d3,c3?d3:a2.b_(B.w),d3,d3,d3)
c5=A.V(new A.U(A.a([B.lE,B.kp,B.fm,B.bG,B.ha,B.qU,B.WL,B.JG],y.O),new C.cIq(d2),y.E),y.l)
c5.push(B.ax)
c6=a1?p.k2:a7
c7=A.i(20)
if(f){c8=p.C
if(c8==null)c8=p.k3}else c8=g
c8=A.a1(c8,1)
c9=d2.fx
c5.push(A.fm(d3,A.t(d3,A.r(A.a([A.X(B.y1,c9,d3,d3,d3,16),B.aq,A.c("#"+B.c.bo(B.c.ej(B.j.iq(c9.T(),16),8,"0"),2).toUpperCase(),d3,d3,d3,d3,d3,B.ca,d3,d3,d3)],o),B.k,B.f,B.C,0,d3,d3),B.m,d3,d3,new A.u(c6,d3,c8,c7,d3,d3,B.p),d3,d3,d3,d3,B.cC,d3,d3,d3),B.F,!1,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,new C.cIr(d2,d8),d3,d3,d3,d3,d3,d3,!1,B.cm))
c5=A.bP(A.r(c5,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.aj)
c6=A.c("Receipt Typography & Font",d3,d3,d3,d3,d3,c3?d3:a2.b_(B.w),d3,d3,d3)
c7=B.akz.geX()
e=A.bK(new A.P(B.e1,A.y(A.a([b7,B.eH,c0,B.Q,b8,B.O,v,c1,new A.eO(B.cR,d3,d3,c4,d3),B.Q,c2,B.O,c5,B.Q,c6,B.O,A.bp(B.N,c7.eZ(c7,new C.cIs(d2),y.Q).e_(0),B.aK,B.N,8,8)],o),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.an(r,new A.aI(e,1,B.V,-1)))
r=A.i(16)
if(f){v=p.C
if(v==null)v=p.k3}else v=g
v=v.k(0.6)
b7=a0?p.b:d
b8=A.i(10)
b7=A.t(d3,A.X(B.id,a4?p.c:a3,d3,d3,d3,20),B.m,d3,d3,new A.u(b7,d3,d3,b8,d3,d3,B.p),d3,d3,d3,d3,B.aR,d3,d3,d3)
b8=A.c("Official Stamp & Watermark",d3,d3,d3,d3,d3,a6?d3:a5.b_(B.w),d3,d3,d3)
if(b2)c0=d3
else{c0=p.ry
if(c0==null){c0=p.C
if(c0==null)c0=p.k3}c0=a9.bm(c0)}c0=A.r(A.a([A.r(A.a([b7,B.a6,A.D(A.y(A.a([b8,A.c("Anti-counterfeiting security and authentication",d3,d3,B.T,d3,d3,c0,d3,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.k,B.f,B.i,0,d3,d3),A.E6(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cIt(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.at)],o),B.k,B.aD,B.i,0,d3,d3)
b7=d2.k2?d3:d2.gaFB()
b8=A.i(10)
c1=d2.as
c2=A.a1(c1!=null&&c1.length!==0?p.b.k(0.5):B.bM,1.5)
c4=A.i(10)
c5=A.a([],o)
c1=d2.as
if(c1!=null&&c1.length!==0){c1=B.l.a5(d2.ay*0.85,0.55,1.15)
c6=d2.ax
c7=d2.as
c7.toString
c5.push(new A.P(B.fp,A.Eg(B.a1,A.JU(c6*3.14159/180,A.CS(c7,B.kj,d3,d3)),c1,d3,d3,!0),d3))}else c5.push(D.aE0)
c1=p.b
c5.push(A.ef(4,A.t(d3,D.a1G,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.av),d3,d3,d3,d3,B.ia,d3,d3,d3),d3,d3,d3,4,d3,d3))
b7=A.ln(A.bd(!1,b8,!0,A.t(d3,new A.cQ(B.a1,d3,B.bg,B.y,c5,d3),B.m,d3,d3,new A.u(B.hs,d3,c2,c4,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b7,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or change stamp image",d3,d3,d3,d3,d3,d3)
b8=d2.k2
c2=b8?d3:d2.gaFB()
b8=b8?B.kc:D.b34
c4=d2.as
b8=A.a([A.bL(b8,A.c(c4!=null&&c4.length!==0?"Change Stamp":"Upload Official Stamp",d3,d3,d3,d3,d3,d3,d3,d3,d3),c2,d3)],o)
c2=d2.as
if(c2!=null&&c2.length!==0)B.h.B(b8,A.a([B.aE,A.bp(B.N,A.a([A.dI(E.NG,D.auI,d2.k2?d3:new C.cIu(d2,d8),d3),A.dI(B.a0K,D.dom,new C.cIv(d2),d3)],o),B.aK,B.N,4,8)],o))
b8.push(B.aN)
c2=d2.as
b8.push(A.c(c2!=null&&c2.length!==0?"Stamp will appear rotated "+B.l.L(d2.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",d3,d3,d3,d3,d3,B.kP,d3,d3,d3))
b7=A.a([c0,B.ab,A.r(A.a([b7,B.dN,A.D(A.y(b8,B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.x,B.f,B.i,0,d3,d3)],o)
if(d2.at){b8=a0?c1:d
c0=A.i(6)
c2=B.l.L(d2.ax)
b8=A.r(A.a([D.d5B,B.cn,A.t(d3,A.c(""+c2+"\xb0",d3,d3,d3,d3,d3,A.A(d3,d3,a4?p.c:a3,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fY,d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a5(d2.ax,-45,45)
c0=A.r4(90,""+B.l.L(d2.ax)+"\xb0",45,-45,new C.cI9(d2),c0)
c2=A.a([D.d9C,B.ax],o)
for(d0=0;d0<4;++d0){d1=D.c2e[d0]
c2.push(new A.P(B.mM,A.ed(d3,d3,d3,A.c(d1.b,d3,d3,d3,d3,d3,B.c8,d3,d3,d3),d3,d3,new C.cIa(d2,d1),d3,Math.abs(d2.ax-d1.a)<1,d3,d3,B.ae),d3))}c2=A.bP(A.r(c2,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.aj)
c4=a0?c1:d
c5=A.i(6)
c6=B.l.L(d2.ay*100)
c4=A.r(A.a([D.dtn,B.cn,A.t(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.A(d3,d3,a4?p.c:a3,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c4,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fY,d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a5(d2.ay,0.6,1.6)
B.h.B(b7,A.a([B.ab,b8,c0,c2,B.a8,c4,A.r4(10,""+B.l.L(d2.ay*100)+"%",1.6,0.6,new C.cIb(d2),c5)],o))}b7.push(D.aKc)
b7.push(A.r(A.a([A.r(A.a([A.X(B.a_W,c1,d3,d3,d3,18),B.D,D.daD],o),B.k,B.f,B.i,0,d3,d3),A.E6(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cIc(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.CW)],o),B.k,B.aD,B.i,0,d3,d3))
b7.push(B.aE)
b7.push(D.dhP)
if(d2.CW){b8=d2.k3?d3:d2.gaFC()
c0=A.i(10)
c2=t.length!==0
c4=A.a1(c2?c1.k(0.5):B.bM,1.5)
c5=A.i(10)
c6=A.a([],o)
if(c2){c7=A.i(9)
c8=B.l.a5(d2.cx*4,0.25,1)
c6.push(A.iF(c7,A.nx(A.CS(t,B.kj,d3,d3),c8),B.bZ))}else c6.push(D.aDx)
c6.push(A.ef(4,A.t(d3,D.a1G,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.av),d3,d3,d3,d3,B.ia,d3,d3,d3),d3,d3,d3,4,d3,d3))
b8=A.ln(A.bd(!1,c0,!0,A.t(d3,new A.cQ(B.a1,d3,B.bg,B.y,c6,d3),B.m,d3,d3,new A.u(B.hs,d3,c4,c5,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b8,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or select watermark logo",d3,d3,d3,d3,d3,d3)
c0=d2.k3
c4=c0?d3:d2.gaFC()
c0=c0?B.kc:B.yp
c5=d2.ch
if(c5!=null&&c5.length!==0)c5="Change Watermark Logo"
else c5=u.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c4=A.a([A.bL(c0,A.c(c5,d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)],o)
if(c2){c0=A.a([],o)
if(B.c.aM(t,"data:"))c0.push(A.dI(E.NG,D.auI,d2.k3?d3:new C.cId(d2,t,d8),d3))
c2=d2.ch
if(c2!=null&&c2.length!==0)c0.push(A.dI(D.aWH,D.ddK,new C.cIe(d2),d3))
B.h.B(c4,A.a([B.aE,A.bp(B.N,c0,B.aK,B.N,4,8)],o))}c4.push(B.aN)
c0=d2.ch
c2=c0!=null
if(c2&&c0.length!==0)c5="Custom watermark logo active"
else c5=u.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(c2&&c0.length!==0)c0=A.F(d8).ax.a===B.ay?B.hJ:B.bY
else if(u.length!==0)c0=A.F(d8).ax.a===B.ay?B.tT:B.l0
else c0=A.F(d8).ax.a===B.ay?B.nF:B.fR
c4.push(A.c(c5,d3,d3,d3,d3,d3,A.A(d3,d3,c0,d3,d3,d3,d3,d3,d3,d3,d3,11,d3,d3,B.b_,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3))
c4=A.r(A.a([b8,B.dN,A.D(A.y(c4,B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.x,B.f,B.i,0,d3,d3)
b8=a0?c1:d
c0=A.i(6)
c2=B.l.L(d2.cx*100)
b8=A.r(A.a([D.ddq,B.cn,A.t(d3,A.c(""+c2+"%",d3,d3,d3,d3,d3,A.A(d3,d3,a4?p.c:a3,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fY,d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a5(d2.cx,0.02,0.3)
c0=A.r4(28,""+B.l.L(d2.cx*100)+"%",0.3,0.02,new C.cIf(d2),c0)
c2=a0?c1:d
c5=A.i(6)
c6=B.l.L(d2.cy*100)
c2=A.r(A.a([D.drd,B.cn,A.t(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.A(d3,d3,a4?p.c:a3,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c2,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fY,d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a5(d2.cy,0.4,1)
B.h.B(b7,A.a([B.ab,c4,B.ab,b8,c0,D.cCv,c2,A.r4(12,""+B.l.L(d2.cy*100)+"%",1,0.4,new C.cIg(d2),c5)],o))}v=A.bK(new A.P(B.e1,A.y(b7,B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.an(r,new A.aI(v,1,B.V,-1)))
r=A.i(16)
if(f){g=p.C
if(g==null)g=p.k3}g=g.k(0.6)
f=a0?c1:d
d=A.i(10)
f=A.t(d3,A.X(D.aUd,a4?p.c:a3,d3,d3,d3,20),B.m,d3,d3,new A.u(f,d3,d3,d,d3,d3,B.p),d3,d3,d3,d3,B.aR,d3,d3,d3)
d=A.c("Receipt Details & Policies",d3,d3,d3,d3,d3,a6?d3:a5.b_(B.w),d3,d3,d3)
if(b2)a0=d3
else{a0=p.ry
if(a0==null){a0=p.C
if(a0==null)a0=p.k3}a0=a9.bm(a0)}a0=A.r(A.a([f,B.a6,A.D(A.y(A.a([d,A.c("Display toggles, student code of conduct and footer",d3,d3,B.T,d3,d3,a0,d3,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.k,B.f,B.i,0,d3,d3)
d=q.h(0,d5)
f=A.fl(B.aa,!0,new C.cIh(d2),d3,D.dfn,D.dbq,d!==!1)
d=q.h(0,"Terms")
d=A.fl(B.aa,!0,new C.cIi(d2),d3,D.dgA,D.d7V,d!==!1)
a3=q.h(0,d6)
a3=A.fl(B.aa,!0,new C.cIk(d2),d3,D.dki,D.ds9,a3!==!1)
a4=q.h(0,"Logo")
a4=A.fl(B.aa,!0,new C.cIl(d2),d3,D.d6B,D.dbf,a4!==!1)
q=q.h(0,"Contact")
q=A.fl(B.aa,!0,new C.cIm(d2),d3,D.dt9,D.d5A,q!==!1)
a5=A.c("Custom Terms & Policies (Optional)",d3,d3,d3,d3,d3,c3?d3:a2.b_(B.w),d3,d3,d3)
a6=A.bo(d3,B.a7,!1,d3,!0,B.y,d3,A.bq(),d2.y,d3,d3,d3,d3,d3,2,D.baG,B.F,!0,d3,!0,d3,!1,d3,B.ao,d3,d3,d3,d3,d3,d3,d3,d3,4,d3,d3,!1,"\u2022",d3,new C.cIn(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a5,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.M,d3,B.P,d3,d3,d3,d3)
r=A.bK(new A.P(B.e1,A.y(A.a([a0,B.ab,f,d,a3,a4,q,B.ez,a5,B.aE,D.dq5,B.O,a6,B.Q,A.c("Receipt Footer Note",d3,d3,d3,d3,d3,c3?d3:a2.b_(B.w),d3,d3,d3),B.O,A.c5(d3,!1,d3,b0,D.bbv,d3,!1,d3,d3,d3,d3,d3,d3,2,d3,!1,new C.cIo(d2),d3,d3,d3,!1,d3,d3,B.M,d3,B.P,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.an(r,new A.aI(g,1,B.V,-1)))
q=(a1?p.k2:a7).k(0.35)
p=A.i(12)
c1=A.X(B.dx,c1,d3,d3,d3,20)
v=A.aF(new A.cq(B.oW,A.fd(A.a([s,B.Q,e,B.Q,v,B.Q,r,B.Q,A.bK(new A.P(B.aw,A.y(A.a([A.r(A.a([c1,B.D,A.c("Where Branding Elements Are Used",d3,d3,d3,d3,d3,c3?d3:a2.b_(B.w),d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3),B.a8,d2.Zt("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),d2.Zt("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),d2.Zt("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),d2.Zt("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],o),B.x,d3,B.f,B.i,0,B.n),d3),d3,q,d3,d3,d3,new A.an(p,B.G)),D.cR2],o),d3,d3,B.aw,d3,d3,!1),d3),d3,d3)
s=A.F(d8)
b9=A.a([new A.b6(0,B.al,B.Y.k(0.08),B.q2,8)],b9)
r=d2.go?d3:d2.gaHj()
q=A.aY(d3,d3,d3,B.ka,d3,new A.an(A.i(12),B.G),d3,d3,d3)
p=d2.go
o=p?B.iG:B.uT
return A.cm(d7,d3,v,A.eg(!0,A.t(d3,A.bf(o,A.c(p?"Saving Template...":"Save Template Settings",d3,d3,d3,d3,d3,B.dI,d3,d3,d3),r,q),B.m,d3,d3,new A.u(s.at,d3,d3,d3,b9,d3,B.p),d3,d3,d3,d3,B.nR,d3,d3,d3),!0,!1,B.aa,!0,!0),!1,d3,d3)},
a1K(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.A(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.exX().$1$textStyle(v)
case"poppins":return A.Fe().$1$textStyle(v)
case"roboto_mono":return C.exY().$1$textStyle(v)
default:return C.exW().$1$textStyle(v)}},
oM(d,e,f){return this.a1K(d,null,e,null,f)},
bzE(d,e,f){return this.a1K(d,null,e,f,null)},
KA(d,e){return this.a1K(d,null,e,null,null)},
bzF(d,e,f){return this.a1K(null,d,e,null,f)},
aFS(d,e,f){var x=null,w=A.f4(d,x,x)
if(w==null)return A.bg(x,f,f)
return A.mS(B.a1,x,x,new C.cHy(f),B.dT,e,x,f,w,x,x,!1,B.dU,f)},
aFR(d,e){return this.aFS(d,B.kj,e)},
Zt(d,e){var x,w=null,v=this.c
v.toString
v=A.t(w,w,B.m,w,w,new A.u(A.F(v).ax.b,w,w,w,w,w,B.av),w,6,w,D.aN4,w,w,w,6)
x=this.c
x.toString
x=A.F(x)
return new A.P(B.i7,A.r(A.a([v,A.D(A.aFl(w,w,w,B.h4,w,w,!0,w,A.hb(A.a([A.hb(w,w,w,w,w,w,w,w,w,B.bO,d+": "),A.hb(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.M,w,w,B.co,B.d6),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["ar<~>()","R({background:uO?,backgroundColor:W?,color:W?,decoration:yv?,decorationColor:W?,decorationStyle:JO?,decorationThickness:aq?,fontFeatures:S<CE>?,fontSize:aq?,fontStyle:Hk?,fontWeight:nn?,foreground:uO?,height:aq?,letterSpacing:aq?,locale:lh?,shadows:S<ok>?,textBaseline:wv?,textStyle:R?,wordSpacing:aq?})","B2(nH)","L(a3?)"])
C.bOm.prototype={
$1(d){var x=this.a
return this.b.$1(C.bOj(x.b,x.a.gPe()))},
$S(){return this.c.i("0/(nH)")}}
C.bOn.prototype={
$1(d){var x=this.a
return C.bOj(x.b,x.a.gPe())},
$S:z+2}
C.bsA.prototype={
$0(){var $async$$0=A.j(function(b0,b1){switch(b0){case 2:s=v
x=s.pop()
break
case 1:t.push(b1)
x=u}for(;;)switch(x){case 0:a4=r.a
a5=null
a8=A
a9="plugins.flutter.io/firebase_storage/taskEvent/"
x=3
return A.cs(a4.f,$async$$0,w)
case 3:a6=new a8.xw(a9+b1,B.eP).a85()
u=5
g=new A.lL(A.hy(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cs(g.F(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.ga1()
p=D.ckT[J.o(q,"taskState")]
if(p===B.RO){a4.c=!0
o=A.cJ(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.zT}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.o8("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.J(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a2f()
a0=new C.OE(d,a0,p,a0)
a2=$.e0()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.at(A.b8("Future already completed"))
f.jJ(A.po(m,null))}x=12
break}if(p===B.zT){a4.c=!0
a0=A.cJ(J.o(q,"snapshot"),f,e)
a1=$.a2f()
j=new C.OE(d,a0,p,a0)
a0=$.e0()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.He||p===B.Hd||p===B.RN){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.zT}else a0=!1
x=a0?14:15
break
case 14:k=A.cJ(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a2f()
a3=new C.OE(d,a0,p,a0)
a0=$.e0()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cs(A.iO(j),$async$$0,w)
case 16:case 15:if(p===B.He){a4.c=!0
f=a4.d
if(f!=null){e=a4.x
e===$&&A.b()
a4=f.a
if((a4.a&30)!==0)A.at(A.b8("Future already completed"))
a4.oy(e)}x=12
break}x=11
break
case 12:s.push(10)
x=9
break
case 8:s=[5]
case 9:u=5
x=17
return A.cs(g.aI(),$async$$0,w)
case 17:x=s.pop()
break
case 10:u=2
x=7
break
case 5:u=4
a7=t.pop()
i=A.ad(a7)
h=A.bm(a7)
C.dZ_(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cs(null,0,w)
case 2:return A.cs(t.at(-1),1,w)}})
var x=0,w=A.tJ($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.tL(w)},
$S:1945}
C.bsy.prototype={
$1(d){return d.iP()},
$S:439}
C.bsz.prototype={
$1(d){return d.aI()},
$S:439}
C.bsB.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e7(x,y.i)},
$S:1947}
C.drY.prototype={
$1(d){return C.ls(d.b,J.o(this.a,d.a))},
$S:213}
C.cHe.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cHf.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cHd.prototype={
$0(){var x,w,v,u,t,s,r,q=null,p=this.a,o=this.b,n=A.Q(o.h(0,"prefix"))
if(n==null)n="REC"
p.x.sai(n)
p.k1=J.p(o.h(0,"resetOnFinancialYear"),!0)
n=A.Q(o.h(0,"customTerms"))
if(n==null)n=""
p.y.sai(n)
n=A.Q(o.h(0,"footerText"))
if(n==null)n="Thank you for your payment! \ud83d\udcda"
p.z.sai(n)
p.as=A.Q(o.h(0,"stampUrl"))
n=A.bB(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.b0(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.b0(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.Q(o.h(0,"watermarkUrl"))
n=A.bB(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.b0(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a5(n==null?0.08:n,0.02,0.4)
n=A.b0(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a5(n==null?0.88:n,0.1,0.98)
n=A.b0(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.Q(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.Q(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dFB(A.Q(o.h(0,"fontFamily")))
x=A.Q(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d7("FF"+x,q,16)
p.fx=A.bA(B.l.a7(w,24)&255,B.l.a7(w,16)&255,B.l.a7(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.e4(n,n.r,n.e,A.E(n).i("e4<1>"));s.F();){r=s.d
if(o.ao(r))n.j(0,r,A.iB(o.h(0,r)))}p.Q=!1},
$S:0}
C.cHk.prototype={
$1(d){var x=null,w=A.a([A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_6,x,x,x,x,new C.cHh(d),!1,x,x,x,x,x,x,x,x,D.dif,x,x,x),A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.b8E,x,x,x,x,new C.cHi(d),!1,x,x,x,x,x,x,x,x,B.Hz,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_D,x,x,x,x,new C.cHj(v,d),!1,x,x,x,x,x,x,x,x,D.dqT,x,x,x))
return A.eg(!0,A.bp(B.N,w,B.aK,B.N,0,0),!0,!1,B.aa,!0,!0)},
$S:40}
C.cHh.prototype={
$0(){A.a4(this.a,!1).O(B.jn)
return null},
$S:0}
C.cHi.prototype={
$0(){A.a4(this.a,!1).O(B.k_)
return null},
$S:0}
C.cHj.prototype={
$0(){A.a4(this.b,!1).O(null)
var x=this.a
x.q(new C.cHg(x))},
$S:0}
C.cHg.prototype={
$0(){return this.a.as=null},
$S:0}
C.cHl.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cHm.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cHn.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cHt.prototype={
$1(d){var x,w=null,v=A.a([A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.D2,w,w,w,w,new C.cHp(d),!1,w,w,w,w,w,w,w,w,B.Sk,w,w,w),A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.yi,w,w,w,w,new C.cHq(d),!1,w,w,w,w,w,w,w,w,D.d4F,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,D.b8g,w,w,w,w,new C.cHr(d),!1,w,w,w,w,w,D.dl3,w,w,D.d74,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.pE,w,w,w,w,new C.cHs(u,d),!1,w,w,w,w,w,w,w,w,D.d9I,w,w,w))
return A.eg(!0,A.bp(B.N,v,B.aK,B.N,0,0),!0,!1,B.aa,!0,!0)},
$S:40}
C.cHp.prototype={
$0(){A.a4(this.a,!1).O("gallery")
return null},
$S:0}
C.cHq.prototype={
$0(){A.a4(this.a,!1).O("camera")
return null},
$S:0}
C.cHr.prototype={
$0(){A.a4(this.a,!1).O("use_library_logo")
return null},
$S:0}
C.cHs.prototype={
$0(){A.a4(this.b,!1).O(null)
var x=this.a
x.q(new C.cHo(x))},
$S:0}
C.cHo.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cHu.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cHv.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cHw.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cHx.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cHA.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cHB.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cHz.prototype={
$1(d){return this.aWm(d)},
aWm(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:228}
C.cI6.prototype={
$2(d,e){if(d!=e&&e!=null&&e.length!==0)this.a.Kj()},
$S:85}
C.cI7.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.awj(x)},
$S:1948}
C.cI8.prototype={
$1(d){var x=this.a
return x.q(new C.cHZ(x))},
$S:7}
C.cHZ.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cIj.prototype={
$1(d){var x=this.a
return x.q(new C.cHY(x,d))},
$S:2}
C.cHY.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cIp.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k,j
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:m=s.a
l=m.gM().E($.aA(),y.T)
k=l==null?A.de():l
m.q(new C.cHW(m))
v=3
p=$.f
o=(p==null?$.f=$.H():p).D("[DEFAULT]")
A.C(o,$.a5(),!0)
p=A.a0(new A.G(o))
x=6
return A.d(new A.nA(p).DD(k),$async$$0)
case 6:r=e
p=s.b
if(p.e!=null)p.K(y.q).f.a0(A.aM(null,null,null,B.X,B.a9,B.y,null,A.c("Synced counter to #"+B.c.ej(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
j=u.pop()
q=A.ad(j)
p=s.b
if(p.e!=null)p.K(y.q).f.a0(A.aM(null,null,null,null,null,B.y,null,A.c("Repair failed: "+A.q(q),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(m.c!=null)m.q(new C.cHX(m))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cHW.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cHX.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cIq.prototype={
$1(d){var x=null,w=this.a,v=A.a1(w.fx.t(0,d)?B.B:B.ap,3),u=w.fx.t(0,d)?A.a([new A.b6(1,B.al,d.k(0.5),B.a0,8)],y.V):x,t=w.fx.t(0,d)?D.aZd:x
return A.fm(x,A.kv(t,x,B.bx,new A.u(d,x,v,x,u,x,B.av),B.jL,x,36,D.aMO,x,36),B.F,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cHV(w,d),x,x,x,x,x,x,!1,B.cm)},
$S:1949}
C.cHV.prototype={
$0(){var x=this.a
return x.q(new C.cHD(x,this.b))},
$S:0}
C.cHD.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cIr.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b5c(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.q(new C.cHU(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cHU.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cIs.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.ed(x,x,x,A.c(d.b,x,x,x,x,x,w.bzF(v,12,u?B.w:B.b_),x,x,x),x,x,new C.cHT(w,d),x,u,x,x,x)},
$S:1950}
C.cHT.prototype={
$1(d){var x=this.a
x.q(new C.cHC(x,this.b))},
$S:2}
C.cHC.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cIt.prototype={
$1(d){var x=this.a
return x.q(new C.cHS(x,d))},
$S:2}
C.cHS.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cIu.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q,p
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:p=u.a
p.q(new C.cHO(p))
try{r=p.as
r.toString
t=A.dEF(r,225)
p.q(new C.cHP(p,t))
if(p.c!=null)u.b.K(y.q).f.a0(D.cRB)}catch(o){s=A.ad(o)
if(p.c!=null)u.b.K(y.q).f.a0(A.aM(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}finally{if(p.c!=null)p.q(new C.cHQ(p))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cHO.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cHP.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cHQ.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cIv.prototype={
$0(){var x=this.a
return x.q(new C.cHN(x))},
$S:0}
C.cHN.prototype={
$0(){return this.a.as=null},
$S:0}
C.cI9.prototype={
$1(d){var x=this.a
return x.q(new C.cHM(x,d))},
$S:39}
C.cHM.prototype={
$0(){return this.a.ax=A.yX(B.l.P(this.b,1))},
$S:0}
C.cIa.prototype={
$1(d){var x=this.a
return x.q(new C.cHL(x,this.b))},
$S:2}
C.cHL.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cIb.prototype={
$1(d){var x=this.a
return x.q(new C.cHK(x,d))},
$S:39}
C.cHK.prototype={
$0(){return this.a.ay=A.yX(B.l.P(this.b,2))},
$S:0}
C.cIc.prototype={
$1(d){var x=this.a
return x.q(new C.cHJ(x,d))},
$S:2}
C.cHJ.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cId.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.q(new C.cI5(q))
try{t=A.dEF(u.b,225)
q.q(new C.cHH(q,t))
if(q.c!=null)u.c.K(y.q).f.a0(D.cTG)}catch(p){s=A.ad(p)
if(q.c!=null)u.c.K(y.q).f.a0(A.aM(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}finally{if(q.c!=null)q.q(new C.cHI(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cI5.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cHH.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cHI.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cIe.prototype={
$0(){var x=this.a
return x.q(new C.cI4(x))},
$S:0}
C.cI4.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cIf.prototype={
$1(d){var x=this.a
return x.q(new C.cI3(x,d))},
$S:39}
C.cI3.prototype={
$0(){return this.a.cx=A.yX(B.l.P(this.b,2))},
$S:0}
C.cIg.prototype={
$1(d){var x=this.a
return x.q(new C.cI2(x,d))},
$S:39}
C.cI2.prototype={
$0(){return this.a.cy=A.yX(B.l.P(this.b,2))},
$S:0}
C.cIh.prototype={
$1(d){var x=this.a
return x.q(new C.cI1(x,d))},
$S:2}
C.cI1.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cIi.prototype={
$1(d){var x=this.a
return x.q(new C.cI0(x,d))},
$S:2}
C.cI0.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cIk.prototype={
$1(d){var x=this.a
return x.q(new C.cI_(x,d))},
$S:2}
C.cI_.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cIl.prototype={
$1(d){var x=this.a
return x.q(new C.cHR(x,d))},
$S:2}
C.cHR.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cIm.prototype={
$1(d){var x=this.a
return x.q(new C.cHG(x,d))},
$S:2}
C.cHG.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cIn.prototype={
$1(d){var x=this.a
return x.q(new C.cHF(x))},
$S:7}
C.cHF.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cIo.prototype={
$1(d){var x=this.a
return x.q(new C.cHE(x))},
$S:7}
C.cHE.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cHy.prototype={
$3(d,e,f){var x=this.a
return A.bg(null,x,x)},
$S:1951};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"exB","F1",3)
var u
w(u=C.akv.prototype,"gaFB","Fv",0)
w(u,"gaFC","Fw",0)
w(u,"gaHj","KS",0)
w(u,"gbzG","RV",0)
v(C,"exW",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["i_",function(){var t=null
return C.i_(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.i_(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.i_(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.i_(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i_(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i_(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.i_(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.i_(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i_(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i_(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.i_(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i_(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i_(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i_(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.i_(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.i_(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i_(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.i_(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"exX",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["i0",function(){var t=null
return C.i0(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.i0(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.i0(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.i0(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i0(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i0(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.i0(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.i0(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i0(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i0(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.i0(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i0(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i0(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i0(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.i0(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.i0(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i0(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.i0(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"exY",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["i5",function(){var t=null
return C.i5(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.i5(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.i5(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.i5(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i5(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i5(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.i5(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.i5(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i5(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i5(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.i5(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i5(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i5(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i5(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.i5(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.i5(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i5(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.i5(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Vc,A.aww)
w(A.a3,[C.ab4,C.aHI,C.B2,C.O9,C.HO,C.VZ,C.a7A,C.W3,C.a7G,C.a7B,C.bht])
w(A.o3,[C.bOm,C.bOn,C.bsy,C.bsz,C.bsB,C.drY,C.cHk,C.cHt,C.cHz,C.cI8,C.cIj,C.cIq,C.cIs,C.cHT,C.cIt,C.cI9,C.cIa,C.cIb,C.cIc,C.cIf,C.cIg,C.cIh,C.cIi,C.cIk,C.cIl,C.cIm,C.cIn,C.cIo,C.cHy])
x(C.aIs,C.aHI)
x(C.a8K,A.awz)
x(C.aBC,A.yd)
x(C.bsx,A.aHJ)
w(A.rG,[C.bsA,C.cHe,C.cHf,C.cHd,C.cHh,C.cHi,C.cHj,C.cHg,C.cHl,C.cHm,C.cHn,C.cHp,C.cHq,C.cHr,C.cHs,C.cHo,C.cHu,C.cHv,C.cHw,C.cHx,C.cHA,C.cHB,C.cHZ,C.cHY,C.cIp,C.cHW,C.cHX,C.cHV,C.cHD,C.cIr,C.cHU,C.cHC,C.cHS,C.cIu,C.cHO,C.cHP,C.cHQ,C.cIv,C.cHN,C.cHM,C.cHL,C.cHK,C.cHJ,C.cId,C.cI5,C.cHH,C.cHI,C.cIe,C.cI4,C.cI3,C.cI2,C.cI1,C.cI0,C.cI_,C.cHR,C.cHG,C.cHF,C.cHE])
x(C.bsm,C.bsx)
x(C.OE,A.nH)
x(C.A6,A.EA)
x(C.cBW,A.Z5)
x(C.IM,A.rI)
x(C.akv,A.qq)
w(A.rH,[C.cI6,C.cI7])})()
A.Bx(b.typeUniverse,JSON.parse('{"aHI":{"ar":["B2"]},"aIs":{"ar":["B2"]},"aBC":{"yd":[]},"OE":{"nH":[]},"IM":{"ak":[],"v":[]},"akv":{"am":["IM"]}}'))
var y=(function rtii(){var x=A.aD
return{J:x("oA"),P:x("cu<f8?>"),U:x("cu<a6<e,@>?>"),I:x("iq<a3?>"),Q:x("qn"),L:x("co"),r:x("bY"),D:x("ld"),g:x("NZ"),Y:x("A6"),V:x("a9<b6>"),O:x("a9<W>"),R:x("a9<ms>"),p:x("a9<v>"),j:x("S<@>"),W:x("S<a3?>"),f:x("a6<@,@>"),E:x("U<W,v>"),K:x("a3"),N:x("e"),h:x("B2"),i:x("nH"),F:x("eo"),l:x("v"),M:x("bN<nH>"),u:x("aU<nH>"),q:x("rk"),y:x("lL<@>"),v:x("a8"),z:x("@"),S:x("VZ?"),w:x("HO?"),A:x("S<a3?>?"),n:x("a6<a3?,a3?>?"),X:x("a3?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.Vj=new C.cBW()
D.b0K=new A.z(B.yh,36,B.aQ,null,null,null)
D.aDx=new A.dd(B.a1,null,null,D.b0K,null)
D.b2t=new A.z(B.a_v,36,B.aQ,null,null,null)
D.aE0=new A.dd(B.a1,null,null,D.b2t,null)
D.aKc=new A.mk(28,null,null,null,null,null)
D.aMO=new A.ai(0,0,10,0)
D.aN4=new A.ai(0,5,8,0)
D.aUd=new A.a2(62848,"MaterialIcons",null,!1)
D.aVW=new A.a2(983528,"MaterialIcons",null,!1)
D.aWH=new A.z(B.py,16,B.bt,null,null,null)
D.aZd=new A.z(B.o7,18,B.B,null,null,null)
D.aSH=new A.a2(57648,"MaterialIcons",null,!1)
D.b_6=new A.z(D.aSH,null,null,null,null,null)
D.b_D=new A.z(B.Ml,null,B.a4,null,null,null)
D.b_E=new A.z(B.uC,18,null,null,null,null)
D.a1G=new A.z(B.Mm,10,B.B,null,null,null)
D.b34=new A.z(B.a0i,null,null,null,null,null)
D.b8g=new A.z(B.uF,null,B.bt,null,null,null)
D.aT6=new A.a2(58554,"MaterialIcons",null,!1)
D.b8E=new A.z(D.aT6,null,null,null,null,null)
D.baG=new A.aT(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.aSV=new A.a2(58044,"MaterialIcons",null,!1)
D.aZ7=new A.z(D.aSV,null,null,null,null,null)
D.bbv=new A.aT(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aZ7,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.bcJ=new C.A6(0,"paused")
D.bcK=new C.A6(1,"running")
D.bcL=new C.A6(2,"success")
D.bcM=new C.A6(3,"canceled")
D.bcN=new C.A6(4,"error")
D.c00=x([D.bcJ,D.bcK,D.bcL,D.bcM,D.bcN],A.aD("a9<A6>"))
D.cKp=new A.bj(-12,"-12\xb0 (Authentic)")
D.cKm=new A.bj(0,"0\xb0 (Straight)")
D.cK1=new A.bj(-20,"-20\xb0 (Tilt)")
D.cJR=new A.bj(12,"+12\xb0 (Right)")
D.c2e=x([D.cKp,D.cKm,D.cK1,D.cJR],A.aD("a9<+(aq,e)>"))
D.ckT=x([B.RN,B.Hd,B.He,B.zT,B.RO],A.aD("a9<E8>"))
D.aP_=new A.ai(4,0,0,8)
D.dgR=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.kP,null,null,null,null,null,null,null,null)
D.cCv=new A.P(D.aP_,D.dgR,null)
D.cR2=new A.cD(null,120,null,null)
D.d8E=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cRB=new A.bD(D.d8E,B.X,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dqq=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cS6=new A.bD(D.dqq,B.X,null,null,null,null,null,null,B.a9,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dpC=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cTG=new A.bD(D.dpC,B.X,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d4F=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d5A=new A.h("Show Helpline & Email",null,B.hW,null,null,null,null,null,null,null,null)
D.d5B=new A.h("Stamp Rotation Angle",null,B.hY,null,null,null,null,null,null,null,null)
D.d6B=new A.h("Renders transparent high-res logo alongside title",null,B.cY,null,null,null,null,null,null,null,null)
D.d74=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d7V=new A.h("Show Terms & Conditions",null,B.hW,null,null,null,null,null,null,null,null)
D.d9C=new A.h("Presets: ",null,B.qo,null,null,null,null,null,null,null,null)
D.d9I=new A.h("Remove Custom Watermark",null,B.jx,null,null,null,null,null,null,null,null)
D.daD=new A.h("Background Watermark Logo",null,B.fL,null,null,null,null,null,null,null,null)
D.dbf=new A.h("Show Library Logo in Header",null,B.hW,null,null,null,null,null,null,null,null)
D.dbq=new A.h("Show Allocated Seat & Hall",null,B.hW,null,null,null,null,null,null,null,null)
D.dch=new A.h("A4 Full Sheet",null,B.Hp,null,null,null,null,null,null,null,null)
D.ddq=new A.h("Watermark Faintness / Opacity",null,B.hY,null,null,null,null,null,null,null,null)
D.cXv=new A.R(!0,B.bt,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.ddK=new A.h("Revert to Main Logo",null,D.cXv,null,null,null,null,null,null,null,null)
D.dfn=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cY,null,null,null,null,null,null,null,null)
D.dgA=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cY,null,null,null,null,null,null,null,null)
D.dhP=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.ej,null,null,null,null,null,null,null,null)
D.dif=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.dil=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.hW,null,null,null,null,null,null,null,null)
D.dki=new A.h("Includes authorized signature line below the official seal",null,B.cY,null,null,null,null,null,null,null,null)
D.dl3=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dlY=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.auI=new A.h("Auto-Remove Paper Background",null,B.bF,null,null,null,null,null,null,null,null)
D.dom=new A.h("Remove Stamp",null,B.Hx,null,null,null,null,null,null,null,null)
D.dq5=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.qo,null,null,null,null,null,null,null,null)
D.dqT=new A.h("Remove Stamp",null,B.jx,null,null,null,null,null,null,null,null)
D.drd=new A.h("Watermark Size / Coverage",null,B.hY,null,null,null,null,null,null,null,null)
D.ds9=new A.h("Show Authorized Signatory Line",null,B.hW,null,null,null,null,null,null,null,null)
D.dt9=new A.h("Prints official helpline and reception email under title",null,B.cY,null,null,null,null,null,null,null,null)
D.dtn=new A.h("Stamp Size / Scale",null,B.hY,null,null,null,null,null,null,null,null)
D.dvw=A.cf("Vc")
D.dvV=A.cf("ab4")
D.dw2=A.cf("B2")})();(function staticFields(){$.dEb=A.K(y.N,A.aD("Vc"))
$.efz=A.K(y.N,A.aD("a8K"))
$.dRp=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eF5","dKq",()=>new C.bht(B.c.gce("")?".":""))})()};
(a=>{a["w1r1itqo2LlR/OTub39dzn606DA="]=a.current})($__dart_deferred_initializers__);