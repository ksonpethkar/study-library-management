((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
ecY(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.dYy("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.dYy("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.c.aL(s,"gs://"))w=B.c.hZ(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dE8.ap(v)){t=$.dE8.h(0,v)
t.toString
return t}u=new C.Ve(d,w,t,"plugins.flutter.io/firebase_storage")
$.dE8.j(0,v,u)
return u},
dYy(d){throw A.w(A.ecQ("no-bucket",d,"firebase_storage",null))},
ab5(d,e){A.C(e,$.dBK(),!0)
return new C.ab4(e,d)},
bOm(d,e){A.C(e,$.a2j(),!0)
return new C.B0(e,d)},
Ve:function Ve(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
ab4:function ab4(d,e){this.a=d
this.b=e},
aHH:function aHH(){},
bOp:function bOp(d,e,f){this.a=d
this.b=e
this.c=f},
bOq:function bOq(d){this.a=d},
aIq:function aIq(d,e){this.a=d
this.b=e},
B0:function B0(d,e){this.a=d
this.b=e},
efw(d){return new C.W4(d.a,d.b,d.c,d.d,d.e,d.f)},
a8M:function a8M(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dRs(d,e){var x=A.dFI(e),w=$.dBK()
x=new C.aBD(x,d)
$.e1().j(0,x,w)
return x},
aBD:function aBD(d,e){this.a=d
this.b=e},
efy(d,e,f,g,h){var x,w,v=e.b
v=$.dKq().a8b(new C.O8(e.ghu().a.a,null,v),new C.HN(v,f,"putData"),g,C.efw(h),d)
x=$.dBM()
w=new C.bsm(v,e)
$.e1().j(0,w,x)
w.b7A(d,e,f,v)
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
efA(d,e,f){var x=$.a2j(),w=new C.OE(d,f,e,f)
$.e1().j(0,w,x)
return w},
OE:function OE(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
dXC(d,e,f){var x,w,v,u=null
if(d==null)throw A.w(A.n_("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aS(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bi(w)
v=A.Q(x.h(d,1))
throw A.w(A.n_(w,x.h(d,2),v,u))}else if(x.gck(d)&&x.h(d,0)==null)throw A.w(A.n_("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.dn(d)},
ls(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.ab(d)===J.ab(e)&&A.O1(d,0,y.z).hi(0,new C.drZ(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gH(d)!==e.gH(e))return!1
for(x=d.geY(),x=x.gaf(x);x.F();){w=x.ga1()
u=e.geY()
u=u.gaf(u)
t=w.a
for(;;){if(!u.F()){v=!1
break}s=u.ga1()
if(C.ls(t,s.a))if(C.ls(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
F0(d){var x,w,v
if(y.j.b(d))return A.bu(J.eU(d,C.exE(),y.X))
if(y.f.b(d)){for(x=d.geY(),x=x.gaf(x),w=0;x.F();){v=x.ga1()
w+=(C.F0(v.a)*31^C.F0(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gJ(9221120237041091e3)
if(x&&d===0)return B.j.gJ(0)
return J.aM(d)},
drZ:function drZ(d){this.a=d},
A6:function A6(d,e){this.a=d
this.b=e},
O8:function O8(d,e,f){this.a=d
this.b=e
this.c=f},
HN:function HN(d,e,f){this.a=d
this.b=e
this.c=f},
W_:function W_(d){this.a=d},
a7C:function a7C(d,e){this.a=d
this.b=e},
W4:function W4(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a7I:function a7I(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a7D:function a7D(d,e,f){this.a=d
this.b=e
this.c=f},
cBU:function cBU(){},
bhr:function bhr(d){this.b=d},
eik(){return new C.IM(null)},
IM:function IM(d){this.a=d},
aky:function aky(d,e,f,g,h){var _=this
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
cH2:function cH2(d){this.a=d},
cH3:function cH3(d){this.a=d},
cH1:function cH1(d,e){this.a=d
this.b=e},
cH8:function cH8(d){this.a=d},
cH5:function cH5(d){this.a=d},
cH6:function cH6(d){this.a=d},
cH7:function cH7(d,e){this.a=d
this.b=e},
cH4:function cH4(d){this.a=d},
cH9:function cH9(d){this.a=d},
cHa:function cHa(d,e){this.a=d
this.b=e},
cHb:function cHb(d){this.a=d},
cHh:function cHh(d,e){this.a=d
this.b=e},
cHd:function cHd(d){this.a=d},
cHe:function cHe(d){this.a=d},
cHf:function cHf(d){this.a=d},
cHg:function cHg(d,e){this.a=d
this.b=e},
cHc:function cHc(d){this.a=d},
cHi:function cHi(d,e){this.a=d
this.b=e},
cHj:function cHj(d){this.a=d},
cHk:function cHk(d,e){this.a=d
this.b=e},
cHl:function cHl(d){this.a=d},
cHo:function cHo(d){this.a=d},
cHp:function cHp(d){this.a=d},
cHn:function cHn(d){this.a=d},
cHV:function cHV(d){this.a=d},
cHW:function cHW(d){this.a=d},
cHN:function cHN(d){this.a=d},
cHX:function cHX(d){this.a=d},
cHM:function cHM(d,e){this.a=d
this.b=e},
cI7:function cI7(d,e){this.a=d
this.b=e},
cHK:function cHK(d){this.a=d},
cHL:function cHL(d){this.a=d},
cIc:function cIc(d){this.a=d},
cHJ:function cHJ(d,e){this.a=d
this.b=e},
cHr:function cHr(d,e){this.a=d
this.b=e},
cId:function cId(d,e){this.a=d
this.b=e},
cHI:function cHI(d,e){this.a=d
this.b=e},
cIe:function cIe(d){this.a=d},
cHH:function cHH(d,e){this.a=d
this.b=e},
cHq:function cHq(d,e){this.a=d
this.b=e},
cIf:function cIf(d){this.a=d},
cHG:function cHG(d,e){this.a=d
this.b=e},
cIg:function cIg(d,e){this.a=d
this.b=e},
cHC:function cHC(d){this.a=d},
cHD:function cHD(d,e){this.a=d
this.b=e},
cHE:function cHE(d){this.a=d},
cIh:function cIh(d){this.a=d},
cHB:function cHB(d){this.a=d},
cIi:function cIi(d){this.a=d},
cHA:function cHA(d,e){this.a=d
this.b=e},
cHY:function cHY(d,e){this.a=d
this.b=e},
cHz:function cHz(d,e){this.a=d
this.b=e},
cHZ:function cHZ(d){this.a=d},
cHy:function cHy(d,e){this.a=d
this.b=e},
cI_:function cI_(d){this.a=d},
cHx:function cHx(d,e){this.a=d
this.b=e},
cI0:function cI0(d,e,f){this.a=d
this.b=e
this.c=f},
cHU:function cHU(d){this.a=d},
cHv:function cHv(d,e){this.a=d
this.b=e},
cHw:function cHw(d){this.a=d},
cI1:function cI1(d){this.a=d},
cHT:function cHT(d){this.a=d},
cI2:function cI2(d){this.a=d},
cHS:function cHS(d,e){this.a=d
this.b=e},
cI3:function cI3(d){this.a=d},
cHR:function cHR(d,e){this.a=d
this.b=e},
cI4:function cI4(d){this.a=d},
cHQ:function cHQ(d,e){this.a=d
this.b=e},
cI5:function cI5(d){this.a=d},
cHP:function cHP(d,e){this.a=d
this.b=e},
cI6:function cI6(d){this.a=d},
cHO:function cHO(d,e){this.a=d
this.b=e},
cI8:function cI8(d){this.a=d},
cHF:function cHF(d,e){this.a=d
this.b=e},
cI9:function cI9(d){this.a=d},
cHu:function cHu(d,e){this.a=d
this.b=e},
cIa:function cIa(d){this.a=d},
cHt:function cHt(d){this.a=d},
cIb:function cIb(d){this.a=d},
cHs:function cHs(d){this.a=d},
cHm:function cHm(d){this.a=d},
dYY(d,e){if(!y.L.b(d)||!(d instanceof A.qR))A.oQ(d,e)
A.oQ(new A.o7("firebase_storage",d.b,d.a,null),e)},
euK(d,e,f){var x=A.pn(d,e),w=new A.aU($.b1,f.i("aU<0>"))
w.nj(x)
return w},
hX(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.L3(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.I([B.rj,new A.bY("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.nY,new A.bY("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.nZ,new A.bY("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.o_,new A.bY("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.o0,new A.bY("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.o1,new A.bY("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.o2,new A.bY("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.pl,new A.bY("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.rq,new A.bY("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xI,new A.bY("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.rk,new A.bY("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.rl,new A.bY("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.rm,new A.bY("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.rn,new A.bY("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.ro,new A.bY("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.rp,new A.bY("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.ur,new A.bY("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xJ,new A.bY("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hY(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.L3(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.I([B.rj,new A.bY("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.nY,new A.bY("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.nZ,new A.bY("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.o_,new A.bY("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.o0,new A.bY("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.o1,new A.bY("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.o2,new A.bY("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.pl,new A.bY("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.rq,new A.bY("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xI,new A.bY("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.rk,new A.bY("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.rl,new A.bY("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.rm,new A.bY("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.rn,new A.bY("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.ro,new A.bY("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.rp,new A.bY("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.ur,new A.bY("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xJ,new A.bY("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
i2(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.L3(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.I([B.rj,new A.bY("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.nY,new A.bY("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.nZ,new A.bY("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.o_,new A.bY("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.o0,new A.bY("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.o1,new A.bY("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.o2,new A.bY("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xI,new A.bY("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.rk,new A.bY("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.rl,new A.bY("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.rm,new A.bY("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.rn,new A.bY("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.ro,new A.bY("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.rp,new A.bY("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[5],C)
D=c[29]
E=c[26]
C.Ve.prototype={
t(d,e){if(e==null)return!1
return e instanceof C.Ve&&e.d.a.a===this.d.a.a&&e.e===this.e},
gJ(d){return A.aO(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dvM.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.ab4.prototype={
gdh(){return B.h.gak(this.a.a.a.split("/"))},
bLj(d){var x,w
if(d.e!=null)return d
x=B.h.gak(this.a.a.a.split("/"))
w=$.dBS().aoG(x,null)
if(w==null)return d
return new A.YP(d.a,d.b,d.c,d.d,w,d.f)},
t(d,e){if(e==null)return!1
return e instanceof C.ab4&&e.a.a.a===this.a.a.a&&e.b.t(0,this.b)},
gJ(d){return A.aO(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dwa.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aHH.prototype={
p8(d,e){return this.bOh(d,e)},
cV(d){return this.p8(d,null)},
bOh(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$p8=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHM().p8(d,e),$async$p8)
case 3:v=C.bOm(u.b,t.gP6())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$p8,w)},
es(d,e,f){return this.a.gHM().es(new C.bOp(this,d,f),e,f)},
bs(d,e){return this.es(d,null,e)},
jt(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$jt=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHM().jt(d),$async$jt)
case 3:v=C.bOm(u.b,t.gP6())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$jt,w)},
lI(d,e){return this.a.gHM().bs(new C.bOq(this),y.h).lI(d,e)},
hJ(d){return this.lI(d,null)},
$ias:1}
C.aIq.prototype={}
C.B0.prototype={
t(d,e){var x,w
if(e==null)return!1
if(e instanceof C.B0){x=e.b
w=this.b
x=C.ab5(x,e.a.gN()).t(0,C.ab5(w,this.a.gN()))&&x.t(0,w)}else x=!1
return x},
gJ(d){var x=this.b
return A.aO(x,C.ab5(x,this.a.gN()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dwi.p(0)+"(ref: "+C.ab5(this.b,x.gN()).p(0)+", state: "+x.gbl().p(0)+")"}}
C.a8M.prototype={
aOF(d,e){var x,w=d.a.a+"|"+e,v=$.efv,u=v.h(0,w)
if(u==null){u=$.b0R()
x=new C.a8M(12e4,6e5,6e5,d,e)
$.e1().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
aqH(d){return C.dRs(this,d)}}
C.aBD.prototype={
gc1h(){var x=this.b
return new C.O8(x.ghu().a.a,null,x.b)},
gc1i(){var x=this.a.a
return new C.HN(this.b.b,x,B.h.gak(x.split("/")))},
v3(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$v3=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dKq().a8a(s.gc1h(),s.gc1i()),$async$v3)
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
p=A.bp(n)
C.dYY(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$v3,w)},
aq7(d,e){var x=$.dRo
$.dRo=x+1
return C.efy(x,this.b,this.a.a,d,e)}}
C.bsx.prototype={
b7A(d,e,f,g){var x=this,w=new C.bsA(x,f).$0()
x.e=A.i6(w,new C.bsy(),new C.bsz(),A.E(w).i("aR.T"))
x.x=C.efA(x.w,B.H6,A.I(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gP6(){var x=this.x
x===$&&A.b()
return x},
gHM(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHM=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e2(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.euK(t,A.q_(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gak(0).cV(new C.bsB(u))
t=u.d
v=(t==null?u.d=new A.bM(new A.aU($.b1,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHM,w)}}
C.bsm.prototype={}
C.OE.prototype={
gN(){return C.dRs(this.c,this.d.h(0,"path"))}}
C.A6.prototype={
X(){return"InternalStorageTaskState."+this.b}}
C.O8.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.O8)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)&&C.ls(x.c,e.c)},
gJ(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F0(w)}}
C.HN.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.HN)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)&&C.ls(x.c,e.c)},
gJ(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F0(w)},
gdh(){return this.c}}
C.W_.prototype={
t(d,e){if(e==null)return!1
if(!(e instanceof C.W_)||A.af(e)!==A.af(this))return!1
if(this===e)return!0
return C.ls(this.a,e.a)},
gJ(d){var x=[A.af(this)]
B.h.B(x,[this.a])
return C.F0(x)}}
C.a7C.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7C)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)},
gJ(d){var x=[A.af(this)]
B.h.B(x,[this.a,this.b])
return C.F0(x)}}
C.W4.prototype={
Rw(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.W4)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)&&C.ls(x.c,e.c)&&C.ls(x.d,e.d)&&C.ls(x.e,e.e)&&C.ls(x.f,e.f)},
gJ(d){var x=[A.af(this)]
B.h.B(x,this.Rw())
return C.F0(x)}}
C.a7I.prototype={
Rw(){var x=this
return[x.a,x.b,x.c,x.d]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7I)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)&&C.ls(x.c,e.c)&&C.ls(x.d,e.d)},
gJ(d){var x=[A.af(this)]
B.h.B(x,this.Rw())
return C.F0(x)}}
C.a7D.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7D)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ls(x.a,e.a)&&C.ls(x.b,e.b)&&C.ls(x.c,e.c)},
gJ(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F0(w)}}
C.cBU.prototype={
d0(d,e){var x=this
if(A.h_(e)){d.cX(4)
d.AE(e)}else if(e instanceof C.A6){d.cX(129)
x.d0(d,e.a)}else if(e instanceof C.O8){d.cX(130)
x.d0(d,[e.a,e.b,e.c])}else if(e instanceof C.HN){d.cX(131)
x.d0(d,[e.a,e.b,e.c])}else if(e instanceof C.W_){d.cX(132)
x.d0(d,[e.a])}else if(e instanceof C.a7C){d.cX(133)
x.d0(d,[e.a,e.b])}else if(e instanceof C.W4){d.cX(134)
x.d0(d,e.Rw())}else if(e instanceof C.a7I){d.cX(135)
x.d0(d,e.Rw())}else if(e instanceof C.a7D){d.cX(136)
x.d0(d,[e.a,e.b,e.c])}else x.EL(d,e)},
nG(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.d3(p.eE(e))
return x==null?null:D.c0c[x]
case 130:w=p.eE(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bi(u)
t=A.Q(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.O8(u,t,A.bi(w))
case 131:w=p.eE(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bi(u)
t=v.h(w,1)
t.toString
A.bi(t)
w=v.h(w,2)
w.toString
return new C.HN(u,t,A.bi(w))
case 132:w=p.eE(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.W_(w==null?null:w.ie(0,y.T,y.X))
case 133:w=p.eE(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
return new C.a7C(A.cE(u),A.Q(v.h(w,1)))
case 134:w=p.eE(e)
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
v=w.ie(0,v,v)
w=v}return new C.W4(u,t,s,r,q,w)
case 135:w=p.eE(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.cE(u)
t=y.S.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a7I(u,t,s,A.cE(w))
case 136:w=p.eE(e)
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
return new C.a7D(t,r,J.j0(v.a(w),s))
default:return p.Jc(d,e)}}}
C.bhr.prototype={
a8a(d,e){return this.c2m(d,e)},
c2m(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8a=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.iq(t,D.Vt,null,y.I).hA([d,e]),$async$a8a)
case 3:s=r.dXC(q.a(g),t,!1)
s.toString
v=A.bi(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8a,w)},
a8b(d,e,f,g,h){return this.c2n(d,e,f,g,h)},
c2n(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8b=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.iq(t,D.Vt,null,y.I).hA([d,e,f,g,h]),$async$a8b)
case 3:s=r.dXC(q.a(j),t,!1)
s.toString
v=A.bi(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8b,w)}}
C.IM.prototype={
ab(){var x=A.I(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.ay()
return new C.aky(x,new A.ax(new A.aX("REC",B.al,B.ad),w),new A.ax(B.at,w),new A.ax(new A.aX("Thank you for your payment! \ud83d\udcda",B.al,B.ad),w),B.kp)}}
C.aky.prototype={
av(){this.aF()
this.Rq()},
u(){var x=this,w=x.x,v=w.U$=$.ay()
w.Z$=0
w=x.y
w.U$=v
w.Z$=0
w=x.z
w.U$=v
w.Z$=0
x.az()},
Rq(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$Rq=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gN()
k=$.aA()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.cg(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h5(B.jM,null,y.z),$async$Rq)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.cg(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.dh():o
case 4:if(i.length===0){r.q(new C.cH2(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.G():l).D("[DEFAULT]")
A.C(n,$.a5(),!0)
x=10
return A.d(A.a0(new A.F(n)).n("libraries").v(i).n("settings").v("receipt_template").W(),$async$Rq)
case 10:q=e
if(q.gaU()&&r.c!=null){l=q.G()
r.awm(l==null?A.K(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.q(new C.cH3(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Rq,w)},
awm(d){this.q(new C.cH1(this,d))},
Kw(d,e,f){return this.bzJ(d,e,f)},
bzJ(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$Kw=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.SP(f)
if(s!=null){r=s
if(r.gbP()>300||r.gb1()>300){p=r
o=r.gbP()>=r.gb1()?300:null
r=A.F9(p,r.gb1()>r.gbP()?300:null,B.yv,o)}k=new Uint8Array(A.cJ(A.b0h(r,9)))
if(J.ab(k)>102400){r=A.F9(r,220,B.yv,220)
k=new Uint8Array(A.cJ(A.b0h(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.G():p).D("[DEFAULT]")
A.C(m,$.a5(),!0)
p=C.ecY(new A.F(m))
o=p.c
if(o==null){o=$.dE7
if(o==null){o=$.b0R()
l=new C.a8M(12e4,6e5,6e5,null,"")
$.e1().j(0,l,o)
$.dE7=l
o=l}o=p.c=o.aOF(p.d,p.e)}p=C.ab5(p,o.aqH("/"))
o=p.a
q=C.ab5(p.b,o.b.aqH(o.a.bOy("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.aq7(p,o.bLj(new A.YP(null,null,null,null,"image/png",null)))
A.C(o,$.dBM(),!0)
x=7
return A.d(new C.aIq(o,l),$async$Kw)
case 7:x=8
return A.d(q.a.v3(),$async$Kw)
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
v="data:image/png;base64,"+B.eS.gjM().bx(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kw,w)},
Ft(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Ft=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gN()
f=g.E($.aA(),y.T)
if(f==null){g=g.E($.cg(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.dh():i
if(J.ab(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dF(null,new C.cH8(r),g,!1,null,!1,!1,y.g),$async$Ft)
case 3:p=a0
if(p==null){x=1
break}r.q(new C.cH9(r))
$.jY=!0
u=5
o=new A.Hy()
x=8
return A.d(o.Wt(80,800,p),$async$Ft)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.km(),$async$Ft)
case 9:m=a0
l=A.bme(m,220)
x=10
return A.d(r.Kw(q,"stamp",l),$async$Ft)
case 10:k=a0
if(r.c!=null){r.q(new C.cHa(r,k))
g=r.c
g.toString
A.b2N(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ad(e)
g=r.c
if(g!=null)A.Tf(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jY=!1
$.qE=new A.ae(Date.now(),0,!1)
$.qF=null
A.rR()
if(r.c!=null)r.q(new C.cHb(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Ft,w)},
Fu(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Fu=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gN()
d=e.E($.aA(),y.T)
if(d==null){d=e.E($.cg(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.dh():i
if(J.ab(q)===0){x=1
break}e=e.E($.cg(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dF(null,new C.cHh(r,h),e,!1,null,!1,!1,y.N),$async$Fu)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.c.aL(h,"data:image")||h.length>2000)e.a=r.ad2(h,250)
if(r.c!=null){r.q(new C.cHi(e,r))
e=r.c
e.toString
A.b2N(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.jm:B.k_
r.q(new C.cHj(r))
$.jY=!0
u=5
o=new A.Hy()
x=8
return A.d(o.Wt(80,800,p),$async$Fu)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.km(),$async$Fu)
case 9:m=a2
l=A.bme(m,235)
x=10
return A.d(r.Kw(q,"watermark",l),$async$Fu)
case 10:k=a2
if(r.c!=null){r.q(new C.cHk(r,k))
e=r.c
e.toString
A.b2N(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ad(a0)
e=r.c
if(e!=null)A.Tf(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jY=!1
$.qE=new A.ae(Date.now(),0,!1)
$.qF=null
A.rR()
if(r.c!=null)r.q(new C.cHl(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fu,w)},
ad2(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.c.l(d,",")?d.split(",")[1]:d
r=J.vE(x)
r=A.az(r,"\n","")
w=A.az(r,"\r","")
v=B.fQ.bx(w)
u=A.SP(v)
if(u==null)return d
t=u
if(t.gbP()>e||t.gb1()>e){r=t
q=t.gbP()>=t.gb1()?e:null
t=A.F9(r,t.gb1()>t.gbP()?e:null,B.yv,q)}s=new Uint8Array(A.cJ(A.b0h(t,9)))
if(J.ab(s)>61440){t=A.F9(t,180,B.yv,180)
s=new Uint8Array(A.cJ(A.b0h(t,9)))}r=s
r=B.eS.gjM().bx(r)
return"data:image/png;base64,"+r}catch(p){return d}},
KO(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4
var $async$KO=A.j(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:a1=r.gN()
a2=a1.E($.aA(),y.T)
if(a2==null||a2.length===0){i=a1.E($.cg(),y.P).gA()
h=i==null?null:i.a
a2=h==null?A.dh():h}if(a2.length===0){x=1
break}r.q(new C.cHo(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.c.aL(q,"data:image")||q.length>2000){q=r.ad2(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.c.aL(p,"data:image")||p.length>2000){p=r.ad2(p,512)
r.as=p}if(p.length>256e3){p=""
r.as=null}}g=B.c.m(r.x.a.a)
o=g.length===0?"REC":g
i=y.N
f=y.z
n=A.cP(r.w,i,f)
J.N(n,"prefix",o)
J.N(n,"resetOnFinancialYear",r.k1)
J.N(n,"customTerms",B.c.m(r.y.a.a))
J.N(n,"footerText",B.c.m(r.z.a.a))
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
J.N(n,"primaryColor",B.c.bp(B.c.ek(B.j.io(r.fx.T(),16),8,"0"),2).toUpperCase())
m=n
n=$.f
d=(n==null?$.f=$.G():n).D("[DEFAULT]")
A.C(d,$.a5(),!0)
n=A.a0(new A.F(d)).n("libraries").v(a2).n("settings").v("receipt_template")
l=A.cP(m,i,f)
f=$.aG().a8()
J.N(l,"updatedAt",new A.a7(f,f))
f=A.de(!0)
l=A.dm(l)
l.toString
x=7
return A.d(n.a.bb(l,f),$async$KO)
case 7:u=9
x=12
return A.d(A.c9(),$async$KO)
case 12:k=a6
x=13
return A.d(k.bg("String","cached_receipt_template_"+a2,B.c4.k5(m,null)),$async$KO)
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
a1.bY($.a2t())
n=r.c
if(n!=null)n.K(y.q).f.a0(D.cSx)
s.push(6)
x=5
break
case 4:u=3
a4=t.pop()
j=A.ad(a4)
n=r.c
if(n!=null)n.K(y.q).f.a0(A.aI(null,null,null,null,null,B.y,null,A.c("Error saving template: "+A.q(j),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.q(new C.cHp(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KO,w)},
RT(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$RT=A.j(function(b0,b1){if(b0===1){u.push(b1)
x=v}for(;;)switch(x){case 0:d=t.gN().E($.cg(),y.P).gA()
a0=d==null?A.dEV(4280171146,"Station Road, City Centre","","","",B.yX,"+91 9800000000",new A.ae(Date.now(),0,!1),"",!1,B.akZ,B.Fl,B.k2,null,"","",18,"","+91 9800000000","preview_lib","",null,null,null,"","","",1,0,0,0,"CC","Study Library Center",null,"6 AM - 11 PM","","preview_admin","",null,null,null,"",B.Es,7,"Maintain silence.","founder","999293",10,"",B.hy,"active","","en",null,new A.ae(Date.now(),0,!1),"",!0,24,B.tn,"","Your Peaceful Study Haven","","","","","","","",B.Q1,"","",""):d
a1=a0.dx.length!==0?a0.dx:"CC"
a2=a1+A.bc(new A.ae(Date.now(),0,!1))+"0002"
a3=A.aHm(null,"Main Street, Parli",null,null,null,"City College","Pharmacy",new A.ae(Date.now(),0,!1),null,B.fK,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.jg,null,null,"","XXXX-XXXX-1234",null,null,B.dM,null,!1,a2,null,!1,!1,!1,!1,null,null,null,null,a2,B.ct,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.a7,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a4=A.uS(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.eC,3,!1,"PLAN-001",!0,!1,a0.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
a5=t.w
a6=a5.h(0,"Security Deposit")
a7=a6!==!1
a8=B.c.m(t.x.a.a)
a6=(a8.length!==0?a8:"REC")+"-"
n=Date.now()
m=a0.a
l=Date.now()
k=a3.a
j=a4.a
i=a7?1500:1000
h=a7?500:null
g=Date.now()
f=new A.ae(Date.now(),0,!1).dd(2592e9)
s=A.wm(i,null,new A.ae(Date.now(),0,!1),B.fK,null,null,null,null,a6+A.bc(new A.ae(n,0,!1))+"-0001",null,null,!1,!1,m,null,"UPI",null,j,a6+A.bc(new A.ae(l,0,!1))+"-0001",null,null,h,null,B.ih,k,null,null,null,null,new A.ae(g,0,!1),f)
v=3
r=A.cP(a5,y.N,y.X)
J.N(r,"customTerms",B.c.m(t.y.a.a))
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
J.N(r,"primaryColor",B.c.bp(B.c.ek(B.j.io(t.fx.T(),16),8,"0"),2).toUpperCase())
J.N(r,"footerText",B.c.m(t.z.a.a))
q=r
x=6
return A.d(new A.Dh().aX9(s,a3,a4,a0,q,"12"),$async$RT)
case 6:p=b1
x=7
return A.d(A.bzQ(!0,B.nh,"Fee_Receipt_Sample.pdf",new C.cHn(p),!1),$async$RT)
case 7:v=1
x=5
break
case 3:v=2
a9=u.pop()
o=A.ad(a9)
r=t.c
if(r!=null)r.K(y.q).f.a0(A.aI(null,null,null,null,null,B.y,null,A.c("Could not generate preview: "+A.q(o),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$RT,w)},
R(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8=this,c9=null,d0="Receipt Template",d1="Seat Number",d2="Signature",d3=A.J(d8),d4=c8.gN(),d5=d4.a_($.cg(),y.P).gA(),d6=d5==null,d7=d6?c9:d5.d
if(d7==null)d7=""
x=c8.ch
x=x!=null&&x.length!==0?x:d7
d4.ny($.a2t(),new C.cHV(c8),y.U)
if(c8.fy){d4=A.aL(d8,B.ah,y.J)
d4=d4==null?c9:d4.ga84()
return A.cj(A.cO(c9,c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9,1,c9,!0),c9,B.bj,c9,!1,c9,c9)}d4=A.aL(d8,B.ah,y.J)
d4=d4==null?c9:d4.ga84()
d4=A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9)
w=c8.gbzE()
v=A.aN(c9,c9,c9,B.yg,c9,c9,w,c9,c9,c9,"Preview PDF Receipt",c9)
u=c8.go
t=u?B.iG:B.of
s=y.p
d4=A.cO(A.a([v,A.aN(c9,c9,c9,t,c9,c9,u?c9:c8.gaHk(),c9,c9,c9,"Save Settings",c9)],s),c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,d4,c9,c9,c9,1,c9,!0)
r=A.J(d8)
q=(d6?c9:B.c.m(d5.b).length!==0)===!0?B.c.m(d5.b):"The Cozy Corner Study Centre"
p=d6?c9:d5.d
if(p==null)p=""
o=(d6?c9:B.c.m(d5.c).length!==0)===!0?B.c.m(d5.c):"Station Road, City Centre"
if(d6)v=c9
else{v=d5.e
v=B.c.m(v).length!==0}if(v===!0){v=d5.e
n=B.c.m(v)}else n="+91 98000 00000"
m=(d6?c9:B.c.m(d5.dy).length!==0)===!0?B.c.m(d5.dy):"Your Peaceful Study Haven"
d6=c8.x
v=B.c.m(d6.a.a)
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
a8=B.c.m(a6.a.a)
if(a8.length!==0)a9=A.az(a8,"{libraryName}",q)
else a9="Thank you for choosing "+q
b0=c8.fx.um()<0.45?B.B:B.cG
b1=c8.fx.k(0.08)
b2=c8.fx.k(0.35)
a8=A.i(16)
b3=A.Y(B.N8,c8.fx,c9,c9,c9,18)
b4=r.ok.x
w=A.r(A.a([b3,B.D,A.D(A.c("Live Instant Receipt Preview (A4)",c9,1,B.U,c9,c9,b4==null?c9:b4.aY(B.w),c9,c9,c9),1,c9),A.dO(B.a2C,D.dmk,w,A.dX(c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,B.af))],s),B.k,B.f,B.i,0,c9,c9)
b3=A.i(12)
b4=A.a1(B.bO,1)
b5=y.V
b6=A.a([new A.b6(0,B.aj,B.Y.k(0.05),B.eF,10)],b5)
b7=A.i(12)
b8=A.a([],s)
if(c8.CW&&x.length!==0){b9=B.l.a5(c8.cx,0.02,0.35)
c0=B.l.a5(c8.cy,0.4,1.05)
b8.push(A.mw(0,A.aF(A.mZ(A.B3(B.a1,c8.aFT(x,150),c0,c9,c9,!0),b9),c9,c9)))}b9=A.a([],s)
if(t!==!1){t=A.i(8)
c0=A.a1(b2,1)
c1=p.length!==0?A.iU(A.i(7),c8.aFU(p,B.di,36),B.c0):A.Y(B.Cu,c8.fx,c9,c9,c9,20)
B.h.B(b9,A.a([A.t(c9,c1,B.m,c9,c9,new A.u(b1,c9,c0,t,c9,c9,B.p),c9,36,c9,c9,c9,c9,c9,36),B.ai],s))}t=A.a([],s)
if(k!==!1)t.push(A.c(q.toUpperCase(),c9,1,B.U,c9,c9,c8.oO(c8.fx,B.l.a5(c8.db*0.56,11,16),B.ba),c9,c9,c9))
if(h===!0)t.push(A.c(m,c9,c9,c9,c9,c9,c8.bzC(B.bA,8.5,B.he),c9,c9,c9))
if(j!==!1)t.push(A.c(o,c9,1,B.U,c9,c9,c8.Ku(B.aC,8.5),c9,c9,c9))
if(i!==!1)t.push(A.c("Helpline: "+n,c9,c9,c9,c9,c9,c8.oO(B.bA,8.5,B.W),c9,c9,c9))
b9.push(A.D(A.y(t,B.x,c9,B.f,B.i,0,B.n),1,c9))
t=A.i(12)
k=A.a1(b2,1)
b9.push(A.y(A.a([A.t(c9,A.c("\u2022 PAYMENT CONFIRMED",c9,c9,c9,c9,c9,c8.oO(c8.fx,7.5,B.w),c9,c9,c9),B.m,c9,c9,new A.u(b1,c9,k,t,c9,c9,B.p),c9,c9,c9,c9,B.ua,c9,c9,c9),B.aM,A.c("ORIGINAL STUDENT COPY",c9,c9,c9,c9,c9,c8.oO(B.ed,6.5,B.w),c9,c9,c9)],s),B.fc,c9,B.f,B.i,0,B.n))
b9=A.r(b9,B.x,B.f,B.i,0,c9,c9)
t=A.qu(b2,c9,14,c9,c9)
k=A.i(6)
j=A.a1(b2,1)
i=A.a([A.c("RECEIPT INFO",c9,c9,c9,c9,c9,c8.oO(c8.fx,7,B.w),c9,c9,c9),B.da],s)
if(g!==!1)i.push(A.c("No: "+(l+"-"+A.bc(new A.ae(v,0,!1))+"-0001"),c9,c9,c9,c9,c9,c8.oO(B.bP,8,B.w),c9,c9,c9))
if(f!==!1)i.push(A.c("Date: 28 Nov 2026",c9,c9,c9,c9,c9,c8.Ku(B.bP,8),c9,c9,c9))
if(a2!==!1)i.push(A.c("Mode: UPI",c9,c9,c9,c9,c9,c8.oO(c8.fx,8,B.w),c9,c9,c9))
v=A.D(A.t(c9,A.y(i,B.x,c9,B.f,B.i,0,B.n),B.m,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,B.ub,c9,c9,c9),1,c9)
k=A.i(6)
j=A.a1(b2,1)
i=A.a([A.c("STUDENT & DESK",c9,c9,c9,c9,c9,c8.oO(c8.fx,7,B.w),c9,c9,c9),B.da],s)
if(e!==!1)i.push(A.c("Ashish Wagesh Chaudhari",c9,c9,c9,c9,c9,c8.oO(B.bP,8,B.w),c9,c9,c9))
if(d!==!1)i.push(A.c("Seat #12",c9,c9,c9,c9,c9,c8.oO(c8.fx,8,B.w),c9,c9,c9))
v=A.r(A.a([v,B.D,A.D(A.t(c9,A.y(i,B.x,c9,B.f,B.i,0,B.n),B.m,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,B.ub,c9,c9,c9),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
k=A.i(6)
j=A.a1(B.bO,1)
i=c8.fx
i=A.t(c9,A.r(A.a([A.D(A.c("PLAN / SERVICE",c9,c9,c9,c9,c9,c8.oO(b0,7,B.w),c9,c9,c9),1,c9),A.c("AMOUNT",c9,c9,c9,c9,c9,c8.oO(b0,7,B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.m,i,c9,c9,c9,c9,c9,c9,B.uc,c9,c9,c9)
h=a0!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
h=A.a([A.c(h,c9,c9,c9,c9,c9,c8.oO(B.bP,9.5,B.w),c9,c9,c9)],s)
if(a1!==!1)h.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",c9,c9,c9,c9,c9,c8.Ku(B.bA,8),c9,c9,c9))
if(a4)h.push(A.c("+ Security Deposit: \u20b9500",c9,c9,c9,c9,c9,c8.Ku(B.bA,8),c9,c9,c9))
if(a3===!0)h.push(A.c("Next Due: 01 Jan 2027",c9,c9,c9,c9,c9,c8.oO(c8.fx,8,B.W),c9,c9,c9))
h=A.D(A.y(h,B.x,c9,B.f,B.i,0,B.n),1,c9)
g=c8.fx
f=A.i(6)
e=a4?"\u20b91,500":"\u20b91,000"
k=A.t(c9,A.y(A.a([i,new A.P(B.YR,A.r(A.a([h,A.t(c9,A.c(e,c9,c9,c9,c9,c9,c8.oO(b0,10.5,B.ba),c9,c9,c9),B.m,c9,c9,new A.u(g,c9,c9,f,c9,c9,B.p),c9,c9,c9,c9,B.d_,c9,c9,c9)],s),B.k,B.az,B.i,0,c9,c9),c9)],s),B.k,c9,B.f,B.i,0,B.n),B.c0,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,c9,c9,c9,c9)
j=A.a([],s)
if(a5!==!1){i=B.c.m(c8.y.a.a)
i=i.length!==0?i:"\u2022 Fees once paid are non-refundable."
j.push(A.c(i,c9,2,B.U,c9,c9,c8.Ku(B.bA,7.8),c9,c9,c9))}j.push(B.aM)
j.push(A.c(a9,c9,1,B.U,c9,c9,c8.oO(c8.fx,8,B.W),c9,c9,c9))
j=A.a([A.D(A.y(j,B.x,c9,B.f,B.i,0,B.n),1,c9)],s)
if(c8.at||a7){i=A.a([],s)
if(c8.at){h=c8.as
h=h!=null&&h.length!==0}else h=!1
if(h){h=a7?10:0
g=c8.ax
f=B.l.a5(c8.ay*0.8,0.45,1.15)
e=c8.as
e.toString
i.push(new A.P(new A.ai(0,0,0,h),A.JU(g*3.14159/180,A.B3(B.a1,c8.aFT(e,44),f,c9,c9,!0)),c9))}if(a7)i.push(A.y(A.a([A.t(c9,c9,B.m,B.aC,c9,c9,c9,1,c9,c9,c9,c9,c9,72),B.aM,A.c("Authorized",c9,c9,c9,c9,c9,c8.Ku(B.ep,7.5),c9,c9,c9)],s),B.k,c9,B.f,B.C,0,B.n))
B.h.B(j,A.a([B.D,new A.cR(B.j9,c9,B.bf,B.y,i,c9)],s))}b8.push(new A.P(B.bx,A.y(A.a([b9,t,v,B.M,k,B.M,A.r(j,B.fc,B.az,B.i,0,c9,c9)],s),B.x,c9,B.f,B.i,0,B.n),c9))
w=A.bJ(new A.P(B.bx,A.y(A.a([w,B.a8,A.t(c9,A.iU(b7,new A.cR(B.c2,c9,B.bf,B.y,b8,c9),B.c0),B.m,c9,c9,new A.u(B.B,c9,b4,b3,b6,c9,B.p),c9,c9,c9,c9,c9,c9,c9,1/0)],s),B.x,c9,B.f,B.i,0,B.n),c9),c9,c9,0,c9,c9,new A.aq(a8,new A.aJ(b2,1.4,B.V,-1)))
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
f=A.t(c9,A.Y(D.aW8,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(f,c9,c9,e,c9,c9,B.p),c9,c9,c9,c9,B.aR,c9,c9,c9)
e=d3.ok
a1=e.w
a2=a1==null
a3=A.c("Layout & Branding Identity",c9,1,B.U,c9,c9,a2?c9:a1.aY(B.w),c9,c9,c9)
a5=e.Q
a8=a5==null
if(a8)b3=c9
else{b3=t.ry
if(b3==null){b3=t.C
if(b3==null)b3=t.k3}b3=a5.bn(b3)}b3=A.r(A.a([f,B.a6,A.D(A.y(A.a([a3,A.c("Receipt architecture, paper standard and brand accent",c9,2,B.U,c9,c9,b3,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.n),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
a3=t.RG
f=a3==null
b4=(f?t.k2:a3).k(0.4)
b6=A.i(12)
if(j){b7=t.C
if(b7==null)b7=t.k3}else b7=k
b7=A.a1(b7.k(0.7),1)
b8=g?t.b:h
b9=A.i(10)
b8=A.t(c9,A.Y(B.d0,a0?t.c:d,c9,c9,c9,22),B.m,c9,c9,new A.u(b8,c9,c9,b9,c9,c9,B.p),c9,c9,c9,c9,B.cg,c9,c9,c9)
e=e.x
b9=e==null
c0=A.D(A.c("Modern Business Standard",c9,1,B.U,c9,c9,b9?c9:e.aY(B.w),c9,c9,c9),1,c9)
c1=B.X.k(0.15)
c2=A.i(10)
c2=A.r(A.a([c0,B.D,A.t(c9,D.dcF,B.m,c9,c9,new A.u(c1,c9,A.a1(B.X.k(0.35),1),c2,c9,c9,B.p),c9,c9,c9,c9,B.fG,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
if(a8)c0=c9
else{c0=t.rx
c0=a5.pe(c0==null?t.k3:c0,1.35)}b6=A.t(c9,A.r(A.a([b8,B.a6,A.D(A.y(A.a([c2,B.aE,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",c9,c9,c9,c9,c9,c0,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.n),1,c9)],s),B.x,B.f,B.i,0,c9,c9),B.m,c9,c9,new A.u(b4,c9,b7,b6,c9,c9,B.p),c9,c9,c9,c9,B.bx,c9,c9,c9)
b4=A.c("Receipt Number Prefix & Series",c9,c9,c9,c9,c9,b9?c9:e.aY(B.w),c9,c9,c9)
b7=B.c.m(d6.a.a)
if(b7.length===0)b7="REC"
d6=A.bl(c9,B.a7,!1,c9,!0,B.y,c9,A.bn(),d6,c9,c9,c9,c9,c9,2,A.c4(c9,B.S,c9,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,"Sample: "+A.dG8(1,b7,c8.k1?A.bCT(new A.ae(Date.now(),0,!1)):B.j.p(A.bc(new A.ae(Date.now(),0,!1))))+" (GST 16-char compliant)",c9,c9,c9,c9,"e.g. REC, INV, CC",c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,!0,!1,c9,B.uQ,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9),B.F,!0,c9,!0,c9,!1,c9,B.am,c9,c9,c9,c9,c9,c9,6,c9,1,c9,c9,!1,"\u2022",c9,new C.cHW(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.a4,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.N,c9,B.kO,c9,c9,c9,c9)
b7=c8.k1?"Resets sequence to 0001 each Apr 1 ("+A.bCT(new A.ae(Date.now(),0,!1))+")":"Uses calendar year ("+A.bc(new A.ae(Date.now(),0,!1))+")"
b8=t.rx
b7=A.kl(c9,B.a9,c9,new C.cHX(c8),c9,A.c(b7,c9,c9,c9,c9,c9,A.A(c9,c9,b8==null?t.k3:b8,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),D.diI,c8.k1)
b8=c8.id
c0=b8?c9:new C.cI7(c8,d8)
c1=b8?B.kM:D.b_T
c0=A.bK(c1,A.c(b8?"Syncing Counter...":"Repair Legacy Names & Sync Counter",c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)
b8=A.c("Receipt Brand Accent Color",c9,c9,c9,c9,c9,b9?c9:e.aY(B.w),c9,c9,c9)
c1=A.V(new A.T(A.a([B.lB,B.kp,B.fm,B.bG,B.hb,B.qW,B.WV,B.JB],y.O),new C.cIc(c8),y.E),y.l)
c1.push(B.ax)
c2=f?t.k2:a3
c3=A.i(20)
if(j){c4=t.C
if(c4==null)c4=t.k3}else c4=k
c4=A.a1(c4,1)
c5=c8.fx
c1.push(A.fp(c9,A.t(c9,A.r(A.a([A.Y(B.xW,c5,c9,c9,c9,16),B.aq,A.c("#"+B.c.bp(B.c.ek(B.j.io(c5.T(),16),8,"0"),2).toUpperCase(),c9,c9,c9,c9,c9,B.cd,c9,c9,c9)],s),B.k,B.f,B.C,0,c9,c9),B.m,c9,c9,new A.u(c2,c9,c4,c3,c9,c9,B.p),c9,c9,c9,c9,B.cB,c9,c9,c9),B.F,!1,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,new C.cId(c8,d8),c9,c9,c9,c9,c9,c9,!1,B.cm))
c1=A.bO(A.r(c1,B.k,B.f,B.i,0,c9,c9),c9,B.F,c9,c9,c9,c9,B.ak)
c2=A.c("Receipt Typography & Font",c9,c9,c9,c9,c9,b9?c9:e.aY(B.w),c9,c9,c9)
c3=B.akQ.geY()
i=A.bJ(new A.P(B.e4,A.y(A.a([b3,B.eO,b6,B.Q,b4,B.M,d6,b7,new A.eV(B.cS,c9,c9,c0,c9),B.Q,b8,B.M,c1,B.Q,c2,B.M,A.bo(B.O,c3.f_(c3,new C.cIe(c8),y.Q).e_(0),B.aI,B.O,8,8)],s),B.x,c9,B.f,B.i,0,B.n),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aJ(i,1,B.V,-1)))
v=A.i(16)
if(j){d6=t.C
if(d6==null)d6=t.k3}else d6=k
d6=d6.k(0.6)
b3=g?t.b:h
b4=A.i(10)
b3=A.t(c9,A.Y(B.id,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(b3,c9,c9,b4,c9,c9,B.p),c9,c9,c9,c9,B.aR,c9,c9,c9)
b4=A.c("Official Stamp & Watermark",c9,c9,c9,c9,c9,a2?c9:a1.aY(B.w),c9,c9,c9)
if(a8)b6=c9
else{b6=t.ry
if(b6==null){b6=t.C
if(b6==null)b6=t.k3}b6=a5.bn(b6)}b6=A.r(A.a([A.r(A.a([b3,B.a6,A.D(A.y(A.a([b4,A.c("Anti-counterfeiting security and authentication",c9,c9,B.U,c9,c9,b6,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.n),1,c9)],s),B.k,B.f,B.i,0,c9,c9),A.E6(c9,c9,c9,c9,!1,B.F,c9,c9,c9,c9,c9,c9,new C.cIf(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.at)],s),B.k,B.az,B.i,0,c9,c9)
b3=c8.k2?c9:c8.gaFD()
b4=A.i(10)
b7=c8.as
b8=A.a1(b7!=null&&b7.length!==0?t.b.k(0.5):B.bO,1.5)
c0=A.i(10)
c1=A.a([],s)
b7=c8.as
if(b7!=null&&b7.length!==0){b7=B.l.a5(c8.ay*0.85,0.55,1.15)
c2=c8.ax
c3=c8.as
c3.toString
c1.push(new A.P(B.fq,A.B3(B.a1,A.JU(c2*3.14159/180,A.CR(c3,B.kj,c9,c9)),b7,c9,c9,!0),c9))}else c1.push(D.aEh)
b7=t.b
c1.push(A.ei(4,A.t(c9,D.a1U,B.m,c9,c9,new A.u(b7,c9,c9,c9,c9,c9,B.av),c9,c9,c9,c9,B.iu,c9,c9,c9),c9,c9,c9,4,c9,c9))
b3=A.ln(A.bg(!1,b4,!0,A.t(c9,new A.cR(B.a1,c9,B.bf,B.y,c1,c9),B.m,c9,c9,new A.u(B.hs,c9,b8,c0,c9,c9,B.p),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b3,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or change stamp image",c9,c9,c9,c9,c9,c9)
b4=c8.k2
b8=b4?c9:c8.gaFD()
b4=b4?B.kc:D.b3f
c0=c8.as
b4=A.a([A.bK(b4,A.c(c0!=null&&c0.length!==0?"Change Stamp":"Upload Official Stamp",c9,c9,c9,c9,c9,c9,c9,c9,c9),b8,c9)],s)
b8=c8.as
if(b8!=null&&b8.length!==0)B.h.B(b4,A.a([B.aE,A.bo(B.O,A.a([A.dO(E.NJ,D.auZ,c8.k2?c9:new C.cIg(c8,d8),c9),A.dO(B.a0W,D.doI,new C.cIh(c8),c9)],s),B.aI,B.O,4,8)],s))
b4.push(B.aM)
b8=c8.as
b4.push(A.c(b8!=null&&b8.length!==0?"Stamp will appear rotated "+B.l.L(c8.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",c9,c9,c9,c9,c9,B.kP,c9,c9,c9))
b3=A.a([b6,B.ab,A.r(A.a([b3,B.dP,A.D(A.y(b4,B.x,c9,B.f,B.i,0,B.n),1,c9)],s),B.x,B.f,B.i,0,c9,c9)],s)
if(c8.at){b4=g?b7:h
b6=A.i(6)
b8=B.l.L(c8.ax)
b4=A.r(A.a([D.d60,B.cn,A.t(c9,A.c(""+b8+"\xb0",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b4,c9,c9,b6,c9,c9,B.p),c9,c9,c9,c9,B.fY,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a5(c8.ax,-45,45)
b6=A.tg(90,""+B.l.L(c8.ax)+"\xb0",45,-45,new C.cIi(c8),b6)
b8=A.a([D.da1,B.ax],s)
for(c6=0;c6<4;++c6){c7=D.c2q[c6]
b8.push(new A.P(B.mK,A.eb(c9,c9,c9,A.c(c7.b,c9,c9,c9,c9,c9,B.c8,c9,c9,c9),c9,c9,new C.cHY(c8,c7),c9,Math.abs(c8.ax-c7.a)<1,c9,c9,B.af),c9))}b8=A.bO(A.r(b8,B.k,B.f,B.i,0,c9,c9),c9,B.F,c9,c9,c9,c9,B.ak)
c0=g?b7:h
c1=A.i(6)
c2=B.l.L(c8.ay*100)
c0=A.r(A.a([D.dtE,B.cn,A.t(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(c0,c9,c9,c1,c9,c9,B.p),c9,c9,c9,c9,B.fY,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a5(c8.ay,0.6,1.6)
B.h.B(b3,A.a([B.ab,b4,b6,b8,B.a8,c0,A.tg(10,""+B.l.L(c8.ay*100)+"%",1.6,0.6,new C.cHZ(c8),c1)],s))}b3.push(D.aKp)
b3.push(A.r(A.a([A.r(A.a([A.Y(B.a05,b7,c9,c9,c9,18),B.D,D.db3],s),B.k,B.f,B.i,0,c9,c9),A.E6(c9,c9,c9,c9,!1,B.F,c9,c9,c9,c9,c9,c9,new C.cI_(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.CW)],s),B.k,B.az,B.i,0,c9,c9))
b3.push(B.aE)
b3.push(D.dia)
if(c8.CW){b4=c8.k3?c9:c8.gaFE()
b6=A.i(10)
b8=x.length!==0
c0=A.a1(b8?b7.k(0.5):B.bO,1.5)
c1=A.i(10)
c2=A.a([],s)
if(b8){c3=A.i(9)
c4=B.l.a5(c8.cx*4,0.25,1)
c2.push(A.iU(c3,A.mZ(A.CR(x,B.kj,c9,c9),c4),B.c0))}else c2.push(D.aDO)
c2.push(A.ei(4,A.t(c9,D.a1U,B.m,c9,c9,new A.u(b7,c9,c9,c9,c9,c9,B.av),c9,c9,c9,c9,B.iu,c9,c9,c9),c9,c9,c9,4,c9,c9))
b4=A.ln(A.bg(!1,b6,!0,A.t(c9,new A.cR(B.a1,c9,B.bf,B.y,c2,c9),B.m,c9,c9,new A.u(B.hs,c9,c0,c1,c9,c9,B.p),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b4,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or select watermark logo",c9,c9,c9,c9,c9,c9)
b6=c8.k3
c0=b6?c9:c8.gaFE()
b6=b6?B.kc:B.yk
c1=c8.ch
if(c1!=null&&c1.length!==0)c1="Change Watermark Logo"
else c1=d7.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c0=A.a([A.bK(b6,A.c(c1,c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)],s)
if(b8){b6=A.a([],s)
if(B.c.aL(x,"data:"))b6.push(A.dO(E.NJ,D.auZ,c8.k3?c9:new C.cI0(c8,x,d8),c9))
b8=c8.ch
if(b8!=null&&b8.length!==0)b6.push(A.dO(D.aWY,D.de6,new C.cI1(c8),c9))
B.h.B(c0,A.a([B.aE,A.bo(B.O,b6,B.aI,B.O,4,8)],s))}c0.push(B.aM)
b6=c8.ch
b8=b6!=null
if(b8&&b6.length!==0)c1="Custom watermark logo active"
else c1=d7.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(b8&&b6.length!==0)b6=A.J(d8).ax.a===B.ay?B.i5:B.bM
else if(d7.length!==0)b6=A.J(d8).ax.a===B.ay?B.tQ:B.l0
else b6=A.J(d8).ax.a===B.ay?B.oY:B.f9
c0.push(A.c(c1,c9,c9,c9,c9,c9,A.A(c9,c9,b6,c9,c9,c9,c9,c9,c9,c9,c9,11,c9,c9,B.aZ,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9))
c0=A.r(A.a([b4,B.dP,A.D(A.y(c0,B.x,c9,B.f,B.i,0,B.n),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
b4=g?b7:h
b6=A.i(6)
b8=B.l.L(c8.cx*100)
b4=A.r(A.a([D.ddM,B.cn,A.t(c9,A.c(""+b8+"%",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b4,c9,c9,b6,c9,c9,B.p),c9,c9,c9,c9,B.fY,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a5(c8.cx,0.02,0.3)
b6=A.tg(28,""+B.l.L(c8.cx*100)+"%",0.3,0.02,new C.cI2(c8),b6)
b8=g?b7:h
c1=A.i(6)
c2=B.l.L(c8.cy*100)
b8=A.r(A.a([D.drx,B.cn,A.t(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b8,c9,c9,c1,c9,c9,B.p),c9,c9,c9,c9,B.fY,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a5(c8.cy,0.4,1)
B.h.B(b3,A.a([B.ab,c0,B.ab,b4,b6,D.cCy,b8,A.tg(12,""+B.l.L(c8.cy*100)+"%",1,0.4,new C.cI3(c8),c1)],s))}d6=A.bJ(new A.P(B.e4,A.y(b3,B.x,c9,B.f,B.i,0,B.n),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aJ(d6,1,B.V,-1)))
v=A.i(16)
if(j){k=t.C
if(k==null)k=t.k3}k=k.k(0.6)
j=g?b7:h
h=A.i(10)
j=A.t(c9,A.Y(D.aUq,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(j,c9,c9,h,c9,c9,B.p),c9,c9,c9,c9,B.aR,c9,c9,c9)
h=A.c("Receipt Details & Policies",c9,c9,c9,c9,c9,a2?c9:a1.aY(B.w),c9,c9,c9)
if(a8)g=c9
else{g=t.ry
if(g==null){g=t.C
if(g==null)g=t.k3}g=a5.bn(g)}g=A.r(A.a([j,B.a6,A.D(A.y(A.a([h,A.c("Display toggles, student code of conduct and footer",c9,c9,B.U,c9,c9,g,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.n),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
h=u.h(0,d1)
j=A.fm(B.a9,!0,new C.cI4(c8),c9,D.dfJ,D.dbQ,h!==!1)
h=u.h(0,"Terms")
h=A.fm(B.a9,!0,new C.cI5(c8),c9,D.dgX,D.d8i,h!==!1)
d=u.h(0,d2)
d=A.fm(B.a9,!0,new C.cI6(c8),c9,D.dkF,D.dss,d!==!1)
a0=u.h(0,"Logo")
a0=A.fm(B.a9,!0,new C.cI8(c8),c9,D.d6Z,D.dbF,a0!==!1)
u=u.h(0,"Contact")
u=A.fm(B.a9,!0,new C.cI9(c8),c9,D.dtq,D.d6_,u!==!1)
a1=A.c("Custom Terms & Policies (Optional)",c9,c9,c9,c9,c9,b9?c9:e.aY(B.w),c9,c9,c9)
a2=A.bl(c9,B.a7,!1,c9,!0,B.y,c9,A.bn(),c8.y,c9,c9,c9,c9,c9,2,D.baS,B.F,!0,c9,!0,c9,!1,c9,B.am,c9,c9,c9,c9,c9,c9,c9,c9,4,c9,c9,!1,"\u2022",c9,new C.cIa(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.a4,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.N,c9,B.P,c9,c9,c9,c9)
v=A.bJ(new A.P(B.e4,A.y(A.a([g,B.ab,j,h,d,a0,u,B.eB,a1,B.aE,D.dqq,B.M,a2,B.Q,A.c("Receipt Footer Note",c9,c9,c9,c9,c9,b9?c9:e.aY(B.w),c9,c9,c9),B.M,A.c3(c9,!1,c9,a6,D.bbG,c9,!1,c9,c9,c9,c9,c9,c9,2,c9,!1,new C.cIb(c8),c9,c9,c9,!1,c9,c9,B.N,c9,B.P,c9,c9)],s),B.x,c9,B.f,B.i,0,B.n),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aJ(k,1,B.V,-1)))
u=(f?t.k2:a3).k(0.35)
t=A.i(12)
b7=A.Y(B.dy,b7,c9,c9,c9,20)
d6=A.aF(new A.cv(B.oS,A.f7(A.a([w,B.Q,i,B.Q,d6,B.Q,v,B.Q,A.bJ(new A.P(B.aw,A.y(A.a([A.r(A.a([b7,B.D,A.c("Where Branding Elements Are Used",c9,c9,c9,c9,c9,b9?c9:e.aY(B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.a8,c8.Zu("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),c8.Zu("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),c8.Zu("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),c8.Zu("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],s),B.x,c9,B.f,B.i,0,B.n),c9),c9,u,c9,c9,c9,new A.aq(t,B.G)),D.cRw],s),c9,c9,B.aw,c9,c9,!1),c9),c9,c9)
w=A.J(d8)
b5=A.a([new A.b6(0,B.aj,B.Y.k(0.08),B.q3,8)],b5)
v=c8.go?c9:c8.gaHk()
u=A.b_(c9,c9,c9,B.ka,c9,new A.aq(A.i(12),B.G),c9,c9,c9)
t=c8.go
s=t?B.iG:B.uP
return A.cj(d4,c9,d6,A.ef(!0,A.t(c9,A.bf(s,A.c(t?"Saving Template...":"Save Template Settings",c9,c9,c9,c9,c9,B.dX,c9,c9,c9),v,u),B.m,c9,c9,new A.u(w.at,c9,c9,c9,b5,c9,B.p),c9,c9,c9,c9,B.nO,c9,c9,c9),!0,!1,B.a9,!0,!0),!1,c9,c9)},
a1K(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.A(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.ey_().$1$textStyle(v)
case"poppins":return A.Fd().$1$textStyle(v)
case"roboto_mono":return C.ey0().$1$textStyle(v)
default:return C.exZ().$1$textStyle(v)}},
oO(d,e,f){return this.a1K(d,null,e,null,f)},
bzC(d,e,f){return this.a1K(d,null,e,f,null)},
Ku(d,e){return this.a1K(d,null,e,null,null)},
bzD(d,e,f){return this.a1K(null,d,e,null,f)},
aFU(d,e,f){var x=null,w=A.f6(d,x,x)
if(w==null)return A.bh(x,f,f)
return A.mS(B.a1,x,x,new C.cHm(f),B.dL,e,x,f,w,x,x,!1,B.dN,f)},
aFT(d,e){return this.aFU(d,B.kj,e)},
Zu(d,e){var x,w=null,v=this.c
v.toString
v=A.t(w,w,B.m,w,w,new A.u(A.J(v).ax.b,w,w,w,w,w,B.av),w,6,w,D.aNf,w,w,w,6)
x=this.c
x.toString
x=A.J(x)
return new A.P(B.hM,A.r(A.a([v,A.D(A.aFk(w,w,w,B.h3,w,w,!0,w,A.ha(A.a([A.ha(w,w,w,w,w,w,w,w,w,B.bE,d+": "),A.ha(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.N,w,w,B.co,B.d6),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["as<~>()","R({background:uP?,backgroundColor:W?,color:W?,decoration:yy?,decorationColor:W?,decorationStyle:JO?,decorationThickness:ao?,fontFeatures:U<CE>?,fontSize:ao?,fontStyle:Hj?,fontWeight:no?,foreground:uP?,height:ao?,letterSpacing:ao?,locale:lB?,shadows:U<ok>?,textBaseline:wx?,textStyle:R?,wordSpacing:ao?})","B0(nG)","L(a4?)"])
C.bOp.prototype={
$1(d){var x=this.a
return this.b.$1(C.bOm(x.b,x.a.gP6()))},
$S(){return this.c.i("0/(nG)")}}
C.bOq.prototype={
$1(d){var x=this.a
return C.bOm(x.b,x.a.gP6())},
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
case 3:a6=new a8.xz(a9+b1,B.eP).a85()
u=5
g=new A.lM(A.hH(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cs(g.F(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.ga1()
p=D.cl0[J.o(q,"taskState")]
if(p===B.RZ){a4.c=!0
o=A.cF(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.zQ}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.o7("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.I(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a2j()
a0=new C.OE(d,a0,p,a0)
a2=$.e1()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.at(A.b9("Future already completed"))
f.jK(A.pn(m,null))}x=12
break}if(p===B.zQ){a4.c=!0
a0=A.cF(J.o(q,"snapshot"),f,e)
a1=$.a2j()
j=new C.OE(d,a0,p,a0)
a0=$.e1()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.H7||p===B.H6||p===B.RY){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.zQ}else a0=!1
x=a0?14:15
break
case 14:k=A.cF(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a2j()
a3=new C.OE(d,a0,p,a0)
a0=$.e1()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cs(A.iO(j),$async$$0,w)
case 16:case 15:if(p===B.H7){a4.c=!0
f=a4.d
if(f!=null){e=a4.x
e===$&&A.b()
a4=f.a
if((a4.a&30)!==0)A.at(A.b9("Future already completed"))
a4.oA(e)}x=12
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
h=A.bp(a7)
C.dYY(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cs(null,0,w)
case 2:return A.cs(t.at(-1),1,w)}})
var x=0,w=A.tJ($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.tL(w)},
$S:1958}
C.bsy.prototype={
$1(d){return d.iN()},
$S:631}
C.bsz.prototype={
$1(d){return d.aI()},
$S:631}
C.bsB.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e2(x,y.i)},
$S:1960}
C.drZ.prototype={
$1(d){return C.ls(d.b,J.o(this.a,d.a))},
$S:217}
C.cH2.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cH3.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cH1.prototype={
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
n=A.bC(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.b2(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.b2(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.Q(o.h(0,"watermarkUrl"))
n=A.bC(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.b2(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a5(n==null?0.08:n,0.02,0.4)
n=A.b2(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a5(n==null?0.88:n,0.1,0.98)
n=A.b2(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.Q(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.Q(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dFx(A.Q(o.h(0,"fontFamily")))
x=A.Q(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d6("FF"+x,q,16)
p.fx=A.bz(B.l.a7(w,24)&255,B.l.a7(w,16)&255,B.l.a7(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.e6(n,n.r,n.e,A.E(n).i("e6<1>"));s.F();){r=s.d
if(o.ap(r))n.j(0,r,A.iz(o.h(0,r)))}p.Q=!1},
$S:0}
C.cH8.prototype={
$1(d){var x=null,w=A.a([A.bZ(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_l,x,x,x,x,new C.cH5(d),!1,x,x,x,x,x,x,x,x,D.diB,x,x,x),A.bZ(!1,x,x,x,!0,x,x,x,!0,x,x,D.b8O,x,x,x,x,new C.cH6(d),!1,x,x,x,x,x,x,x,x,B.Hs,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.bZ(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_S,x,x,x,x,new C.cH7(v,d),!1,x,x,x,x,x,x,x,x,D.drc,x,x,x))
return A.ef(!0,A.bo(B.O,w,B.aI,B.O,0,0),!0,!1,B.a9,!0,!0)},
$S:40}
C.cH5.prototype={
$0(){A.a3(this.a,!1).P(B.jm)
return null},
$S:0}
C.cH6.prototype={
$0(){A.a3(this.a,!1).P(B.k_)
return null},
$S:0}
C.cH7.prototype={
$0(){A.a3(this.b,!1).P(null)
var x=this.a
x.q(new C.cH4(x))},
$S:0}
C.cH4.prototype={
$0(){return this.a.as=null},
$S:0}
C.cH9.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cHa.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cHb.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cHh.prototype={
$1(d){var x,w=null,v=A.a([A.bZ(!1,w,w,w,!0,w,w,w,!0,w,w,B.CU,w,w,w,w,new C.cHd(d),!1,w,w,w,w,w,w,w,w,B.Sv,w,w,w),A.bZ(!1,w,w,w,!0,w,w,w,!0,w,w,B.yc,w,w,w,w,new C.cHe(d),!1,w,w,w,w,w,w,w,w,D.d54,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.bZ(!1,w,w,w,!0,w,w,w,!0,w,w,D.b8r,w,w,w,w,new C.cHf(d),!1,w,w,w,w,w,D.dlp,w,w,D.d7s,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.bZ(!1,w,w,w,!0,w,w,w,!0,w,w,B.og,w,w,w,w,new C.cHg(u,d),!1,w,w,w,w,w,w,w,w,D.da7,w,w,w))
return A.ef(!0,A.bo(B.O,v,B.aI,B.O,0,0),!0,!1,B.a9,!0,!0)},
$S:40}
C.cHd.prototype={
$0(){A.a3(this.a,!1).P("gallery")
return null},
$S:0}
C.cHe.prototype={
$0(){A.a3(this.a,!1).P("camera")
return null},
$S:0}
C.cHf.prototype={
$0(){A.a3(this.a,!1).P("use_library_logo")
return null},
$S:0}
C.cHg.prototype={
$0(){A.a3(this.b,!1).P(null)
var x=this.a
x.q(new C.cHc(x))},
$S:0}
C.cHc.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cHi.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cHj.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cHk.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cHl.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cHo.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cHp.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cHn.prototype={
$1(d){return this.aWj(d)},
aWj(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:248}
C.cHV.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.awm(x)},
$S:1961}
C.cHW.prototype={
$1(d){var x=this.a
return x.q(new C.cHN(x))},
$S:7}
C.cHN.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cHX.prototype={
$1(d){var x=this.a
return x.q(new C.cHM(x,d))},
$S:2}
C.cHM.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cI7.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k,j
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:m=s.a
l=m.gN().E($.aA(),y.T)
k=l==null?A.dh():l
m.q(new C.cHK(m))
v=3
p=$.f
o=(p==null?$.f=$.G():p).D("[DEFAULT]")
A.C(o,$.a5(),!0)
p=A.a0(new A.F(o))
x=6
return A.d(new A.nz(p).DD(k),$async$$0)
case 6:r=e
p=s.b
if(p.e!=null)p.K(y.q).f.a0(A.aI(null,null,null,B.X,B.aa,B.y,null,A.c("Synced counter to #"+B.c.ek(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
j=u.pop()
q=A.ad(j)
p=s.b
if(p.e!=null)p.K(y.q).f.a0(A.aI(null,null,null,null,null,B.y,null,A.c("Repair failed: "+A.q(q),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(m.c!=null)m.q(new C.cHL(m))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cHK.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cHL.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cIc.prototype={
$1(d){var x=null,w=this.a,v=A.a1(w.fx.t(0,d)?B.B:B.ap,3),u=w.fx.t(0,d)?A.a([new A.b6(1,B.aj,d.k(0.5),B.a0,8)],y.V):x,t=w.fx.t(0,d)?D.aZt:x
return A.fp(x,A.kv(t,x,B.bw,new A.u(d,x,v,x,u,x,B.av),B.jL,x,36,D.aMZ,x,36),B.F,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cHJ(w,d),x,x,x,x,x,x,!1,B.cm)},
$S:1962}
C.cHJ.prototype={
$0(){var x=this.a
return x.q(new C.cHr(x,this.b))},
$S:0}
C.cHr.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cId.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b5d(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.q(new C.cHI(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cHI.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cIe.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.eb(x,x,x,A.c(d.b,x,x,x,x,x,w.bzD(v,12,u?B.w:B.aZ),x,x,x),x,x,new C.cHH(w,d),x,u,x,x,x)},
$S:1963}
C.cHH.prototype={
$1(d){var x=this.a
x.q(new C.cHq(x,this.b))},
$S:2}
C.cHq.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cIf.prototype={
$1(d){var x=this.a
return x.q(new C.cHG(x,d))},
$S:2}
C.cHG.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cIg.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q,p
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:p=u.a
p.q(new C.cHC(p))
try{r=p.as
r.toString
t=A.dEC(r,225)
p.q(new C.cHD(p,t))
if(p.c!=null)u.b.K(y.q).f.a0(D.cS4)}catch(o){s=A.ad(o)
if(p.c!=null)u.b.K(y.q).f.a0(A.aI(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}finally{if(p.c!=null)p.q(new C.cHE(p))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cHC.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cHD.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cHE.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cIh.prototype={
$0(){var x=this.a
return x.q(new C.cHB(x))},
$S:0}
C.cHB.prototype={
$0(){return this.a.as=null},
$S:0}
C.cIi.prototype={
$1(d){var x=this.a
return x.q(new C.cHA(x,d))},
$S:43}
C.cHA.prototype={
$0(){return this.a.ax=A.z_(B.l.O(this.b,1))},
$S:0}
C.cHY.prototype={
$1(d){var x=this.a
return x.q(new C.cHz(x,this.b))},
$S:2}
C.cHz.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cHZ.prototype={
$1(d){var x=this.a
return x.q(new C.cHy(x,d))},
$S:43}
C.cHy.prototype={
$0(){return this.a.ay=A.z_(B.l.O(this.b,2))},
$S:0}
C.cI_.prototype={
$1(d){var x=this.a
return x.q(new C.cHx(x,d))},
$S:2}
C.cHx.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cI0.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.q(new C.cHU(q))
try{t=A.dEC(u.b,225)
q.q(new C.cHv(q,t))
if(q.c!=null)u.c.K(y.q).f.a0(D.cU4)}catch(p){s=A.ad(p)
if(q.c!=null)u.c.K(y.q).f.a0(A.aI(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}finally{if(q.c!=null)q.q(new C.cHw(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cHU.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cHv.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cHw.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cI1.prototype={
$0(){var x=this.a
return x.q(new C.cHT(x))},
$S:0}
C.cHT.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cI2.prototype={
$1(d){var x=this.a
return x.q(new C.cHS(x,d))},
$S:43}
C.cHS.prototype={
$0(){return this.a.cx=A.z_(B.l.O(this.b,2))},
$S:0}
C.cI3.prototype={
$1(d){var x=this.a
return x.q(new C.cHR(x,d))},
$S:43}
C.cHR.prototype={
$0(){return this.a.cy=A.z_(B.l.O(this.b,2))},
$S:0}
C.cI4.prototype={
$1(d){var x=this.a
return x.q(new C.cHQ(x,d))},
$S:2}
C.cHQ.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cI5.prototype={
$1(d){var x=this.a
return x.q(new C.cHP(x,d))},
$S:2}
C.cHP.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cI6.prototype={
$1(d){var x=this.a
return x.q(new C.cHO(x,d))},
$S:2}
C.cHO.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cI8.prototype={
$1(d){var x=this.a
return x.q(new C.cHF(x,d))},
$S:2}
C.cHF.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cI9.prototype={
$1(d){var x=this.a
return x.q(new C.cHu(x,d))},
$S:2}
C.cHu.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cIa.prototype={
$1(d){var x=this.a
return x.q(new C.cHt(x))},
$S:7}
C.cHt.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cIb.prototype={
$1(d){var x=this.a
return x.q(new C.cHs(x))},
$S:7}
C.cHs.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cHm.prototype={
$3(d,e,f){var x=this.a
return A.bh(null,x,x)},
$S:494};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"exE","F0",3)
var u
w(u=C.aky.prototype,"gaFD","Ft",0)
w(u,"gaFE","Fu",0)
w(u,"gaHk","KO",0)
w(u,"gbzE","RT",0)
v(C,"exZ",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hX",function(){var t=null
return C.hX(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hX(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hX(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hX(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hX(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hX(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hX(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hX(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hX(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hX(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hX(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hX(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hX(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hX(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hX(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hX(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hX(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hX(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"ey_",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hY",function(){var t=null
return C.hY(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hY(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hY(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hY(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hY(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hY(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hY(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hY(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hY(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hY(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hY(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hY(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hY(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hY(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hY(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hY(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hY(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hY(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"ey0",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["i2",function(){var t=null
return C.i2(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.i2(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.i2(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.i2(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i2(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i2(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.i2(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.i2(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i2(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i2(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.i2(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i2(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.i2(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.i2(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.i2(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.i2(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.i2(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.i2(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Ve,A.aww)
w(A.a4,[C.ab4,C.aHH,C.B0,C.O8,C.HN,C.W_,C.a7C,C.W4,C.a7I,C.a7D,C.bhr])
w(A.o0,[C.bOp,C.bOq,C.bsy,C.bsz,C.bsB,C.drZ,C.cH8,C.cHh,C.cHn,C.cHW,C.cHX,C.cIc,C.cIe,C.cHH,C.cIf,C.cIi,C.cHY,C.cHZ,C.cI_,C.cI2,C.cI3,C.cI4,C.cI5,C.cI6,C.cI8,C.cI9,C.cIa,C.cIb,C.cHm])
x(C.aIq,C.aHH)
x(C.a8M,A.awz)
x(C.aBD,A.ye)
x(C.bsx,A.aHI)
w(A.rC,[C.bsA,C.cH2,C.cH3,C.cH1,C.cH5,C.cH6,C.cH7,C.cH4,C.cH9,C.cHa,C.cHb,C.cHd,C.cHe,C.cHf,C.cHg,C.cHc,C.cHi,C.cHj,C.cHk,C.cHl,C.cHo,C.cHp,C.cHN,C.cHM,C.cI7,C.cHK,C.cHL,C.cHJ,C.cHr,C.cId,C.cHI,C.cHq,C.cHG,C.cIg,C.cHC,C.cHD,C.cHE,C.cIh,C.cHB,C.cHA,C.cHz,C.cHy,C.cHx,C.cI0,C.cHU,C.cHv,C.cHw,C.cI1,C.cHT,C.cHS,C.cHR,C.cHQ,C.cHP,C.cHO,C.cHF,C.cHu,C.cHt,C.cHs])
x(C.bsm,C.bsx)
x(C.OE,A.nG)
x(C.A6,A.Ez)
x(C.cBU,A.Z9)
x(C.IM,A.rE)
x(C.aky,A.qq)
x(C.cHV,A.rD)})()
A.Bw(b.typeUniverse,JSON.parse('{"aHH":{"as":["B0"]},"aIq":{"as":["B0"]},"aBD":{"ye":[]},"OE":{"nG":[]},"IM":{"ak":[],"v":[]},"aky":{"am":["IM"]}}'))
var y=(function rtii(){var x=A.aD
return{J:x("oB"),P:x("cu<eJ?>"),U:x("cu<aa<e,@>?>"),I:x("iq<a4?>"),Q:x("l3"),L:x("ck"),r:x("bY"),D:x("lc"),g:x("NY"),Y:x("A6"),V:x("a6<b6>"),O:x("a6<W>"),R:x("a6<mr>"),p:x("a6<v>"),j:x("U<@>"),W:x("U<a4?>"),f:x("aa<@,@>"),E:x("T<W,v>"),K:x("a4"),N:x("e"),h:x("B0"),i:x("nG"),F:x("en"),l:x("v"),M:x("bM<nG>"),u:x("aU<nG>"),q:x("rk"),y:x("lM<@>"),v:x("a8"),z:x("@"),S:x("W_?"),w:x("HN?"),A:x("U<a4?>?"),n:x("aa<a4?,a4?>?"),X:x("a4?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.Vt=new C.cBU()
D.b0W=new A.z(B.yb,36,B.aQ,null,null,null)
D.aDO=new A.dc(B.a1,null,null,D.b0W,null)
D.b2F=new A.z(B.a_F,36,B.aQ,null,null,null)
D.aEh=new A.dc(B.a1,null,null,D.b2F,null)
D.aKp=new A.ml(28,null,null,null,null,null)
D.aMZ=new A.ai(0,0,10,0)
D.aNf=new A.ai(0,5,8,0)
D.aUq=new A.a2(62848,"MaterialIcons",null,!1)
D.aW8=new A.a2(983528,"MaterialIcons",null,!1)
D.aWY=new A.z(B.pz,16,B.bz,null,null,null)
D.aZt=new A.z(B.o4,18,B.B,null,null,null)
D.aSQ=new A.a2(57648,"MaterialIcons",null,!1)
D.b_l=new A.z(D.aSQ,null,null,null,null,null)
D.b_S=new A.z(B.Mk,null,B.a5,null,null,null)
D.b_T=new A.z(B.uz,18,null,null,null,null)
D.a1U=new A.z(B.Ml,10,B.B,null,null,null)
D.b3f=new A.z(B.a0t,null,null,null,null,null)
D.b8r=new A.z(B.uD,null,B.bz,null,null,null)
D.aTh=new A.a2(58554,"MaterialIcons",null,!1)
D.b8O=new A.z(D.aTh,null,null,null,null,null)
D.baS=new A.aT(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.aT3=new A.a2(58044,"MaterialIcons",null,!1)
D.aZn=new A.z(D.aT3,null,null,null,null,null)
D.bbG=new A.aT(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aZn,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.bcV=new C.A6(0,"paused")
D.bcW=new C.A6(1,"running")
D.bcX=new C.A6(2,"success")
D.bcY=new C.A6(3,"canceled")
D.bcZ=new C.A6(4,"error")
D.c0c=x([D.bcV,D.bcW,D.bcX,D.bcY,D.bcZ],A.aD("a6<A6>"))
D.cKE=new A.bb(-12,"-12\xb0 (Authentic)")
D.cKy=new A.bb(0,"0\xb0 (Straight)")
D.cK7=new A.bb(-20,"-20\xb0 (Tilt)")
D.cJU=new A.bb(12,"+12\xb0 (Right)")
D.c2q=x([D.cKE,D.cKy,D.cK7,D.cJU],A.aD("a6<+(ao,e)>"))
D.cl0=x([B.RY,B.H6,B.H7,B.zQ,B.RZ],A.aD("a6<E8>"))
D.aPd=new A.ai(4,0,0,8)
D.dhe=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.kP,null,null,null,null,null,null,null,null)
D.cCy=new A.P(D.aPd,D.dhe,null)
D.cRw=new A.cH(null,120,null,null)
D.d92=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cS4=new A.bL(D.d92,B.X,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dqL=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cSx=new A.bL(D.dqL,B.X,null,null,null,null,null,null,B.aa,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dpX=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cU4=new A.bL(D.dpX,B.X,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d54=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d6_=new A.h("Show Helpline & Email",null,B.h6,null,null,null,null,null,null,null,null)
D.d60=new A.h("Stamp Rotation Angle",null,B.hW,null,null,null,null,null,null,null,null)
D.d6Z=new A.h("Renders transparent high-res logo alongside title",null,B.cQ,null,null,null,null,null,null,null,null)
D.d7s=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d8i=new A.h("Show Terms & Conditions",null,B.h6,null,null,null,null,null,null,null,null)
D.da1=new A.h("Presets: ",null,B.qp,null,null,null,null,null,null,null,null)
D.da7=new A.h("Remove Custom Watermark",null,B.j4,null,null,null,null,null,null,null,null)
D.db3=new A.h("Background Watermark Logo",null,B.fO,null,null,null,null,null,null,null,null)
D.dbF=new A.h("Show Library Logo in Header",null,B.h6,null,null,null,null,null,null,null,null)
D.dbQ=new A.h("Show Allocated Seat & Hall",null,B.h6,null,null,null,null,null,null,null,null)
D.dcF=new A.h("A4 Full Sheet",null,B.Hi,null,null,null,null,null,null,null,null)
D.ddM=new A.h("Watermark Faintness / Opacity",null,B.hW,null,null,null,null,null,null,null,null)
D.cXZ=new A.R(!0,B.bz,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.de6=new A.h("Revert to Main Logo",null,D.cXZ,null,null,null,null,null,null,null,null)
D.dfJ=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cQ,null,null,null,null,null,null,null,null)
D.dgX=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cQ,null,null,null,null,null,null,null,null)
D.dia=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.el,null,null,null,null,null,null,null,null)
D.diB=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.diI=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.h6,null,null,null,null,null,null,null,null)
D.dkF=new A.h("Includes authorized signature line below the official seal",null,B.cQ,null,null,null,null,null,null,null,null)
D.dlp=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dmk=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.auZ=new A.h("Auto-Remove Paper Background",null,B.bI,null,null,null,null,null,null,null,null)
D.doI=new A.h("Remove Stamp",null,B.Sq,null,null,null,null,null,null,null,null)
D.dqq=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.qp,null,null,null,null,null,null,null,null)
D.drc=new A.h("Remove Stamp",null,B.j4,null,null,null,null,null,null,null,null)
D.drx=new A.h("Watermark Size / Coverage",null,B.hW,null,null,null,null,null,null,null,null)
D.dss=new A.h("Show Authorized Signatory Line",null,B.h6,null,null,null,null,null,null,null,null)
D.dtq=new A.h("Prints official helpline and reception email under title",null,B.cQ,null,null,null,null,null,null,null,null)
D.dtE=new A.h("Stamp Size / Scale",null,B.hW,null,null,null,null,null,null,null,null)
D.dvM=A.ce("Ve")
D.dwa=A.ce("ab4")
D.dwi=A.ce("B0")})();(function staticFields(){$.dE8=A.K(y.N,A.aD("Ve"))
$.efv=A.K(y.N,A.aD("a8M"))
$.dRo=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eF8","dKq",()=>new C.bhr(B.c.gck("")?".":""))})()};
(a=>{a["mpfo7v3Chpd4X1AzKCxVJHkZaYg="]=a.current})($__dart_deferred_initializers__);