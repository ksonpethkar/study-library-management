((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,E,C={
e1j(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.dN5("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.dN5("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.d.aP(s,"gs://"))w=B.d.iw(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dsT.ar(v)){t=$.dsT.h(0,v)
t.toString
return t}u=new C.U7(d,w,t,"plugins.flutter.io/firebase_storage")
$.dsT.j(0,v,u)
return u},
dN5(d){throw A.t(A.e1b("no-bucket",d,"firebase_storage",null))},
a9J(d,e){A.C(e,$.dqv(),!0)
return new C.a9I(e,d)},
bKA(d,e){A.C(e,$.a11(),!0)
return new C.Ah(e,d)},
U7:function U7(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
a9I:function a9I(d,e){this.a=d
this.b=e},
aFO:function aFO(){},
bKD:function bKD(d,e,f){this.a=d
this.b=e
this.c=f},
bKE:function bKE(d){this.a=d},
aGw:function aGw(d,e){this.a=d
this.b=e},
Ah:function Ah(d,e){this.a=d
this.b=e},
e3M(d){return new C.V_(d.a,d.b,d.c,d.d,d.e,d.f)},
a7p:function a7p(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dFW(d,e){var x=A.dut(e),w=$.dqv()
x=new C.azP(x,d)
$.dY().j(0,x,w)
return x},
azP:function azP(d,e){this.a=d
this.b=e},
e3O(d,e,f,g,h){var x,w,v=e.b
v=$.dyZ().a7b(new C.Ne(e.ghm().a.a,null,v),new C.GW(v,f,"putData"),g,C.e3M(h),d)
x=$.dqx()
w=new C.bpr(v,e)
$.dY().j(0,w,x)
w.b6j(d,e,f,v)
return w},
bpC:function bpC(){},
bpF:function bpF(d,e){this.a=d
this.b=e},
bpD:function bpD(){},
bpE:function bpE(){},
bpG:function bpG(d){this.a=d},
bpr:function bpr(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
e3Q(d,e,f){var x=$.a11(),w=new C.NG(d,f,e,f)
$.dY().j(0,w,x)
return w},
NG:function NG(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
dM8(d,e,f){var x,w,v,u=null
if(d==null)throw A.t(A.mG("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aT(d)
if(x.gG(d)>1){w=x.h(d,0)
w.toString
A.bc(w)
v=A.E(x.h(d,1))
throw A.t(A.mG(w,x.h(d,2),v,u))}else if(x.gcJ(d)&&x.h(d,0)==null)throw A.t(A.mG("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.dv(d)},
l7(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.a9(d)===J.a9(e)&&A.N7(d,0,y.z).hd(0,new C.dhv(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gG(d)!==e.gG(e))return!1
for(x=d.gf_(),x=x.gac(x);x.E();){w=x.gZ()
u=e.gf_()
u=u.gac(u)
t=w.a
for(;;){if(!u.E()){v=!1
break}s=u.gZ()
if(C.l7(t,s.a))if(C.l7(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
E7(d){var x,w,v
if(y.j.b(d))return A.bq(J.eA(d,C.elK(),y.X))
if(y.f.b(d)){for(x=d.gf_(),x=x.gac(x),w=0;x.E();){v=x.gZ()
w+=(C.E7(v.a)*31^C.E7(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gJ(9221120237041091e3)
if(x&&d===0)return B.j.gJ(0)
return J.aI(d)},
dhv:function dhv(d){this.a=d},
zr:function zr(d,e){this.a=d
this.b=e},
Ne:function Ne(d,e,f){this.a=d
this.b=e
this.c=f},
GW:function GW(d,e,f){this.a=d
this.b=e
this.c=f},
UV:function UV(d){this.a=d},
a6f:function a6f(d,e){this.a=d
this.b=e},
V_:function V_(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a6l:function a6l(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a6g:function a6g(d,e,f){this.a=d
this.b=e
this.c=f},
cuZ:function cuZ(){},
beL:function beL(d){this.b=d},
e6x(){return new C.HV(null)},
HV:function HV(d){this.a=d},
aj2:function aj2(d,e,f,g,h){var _=this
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
cyH:function cyH(d){this.a=d},
cyI:function cyI(d){this.a=d},
cyG:function cyG(d,e){this.a=d
this.b=e},
cyN:function cyN(d){this.a=d},
cyK:function cyK(d){this.a=d},
cyL:function cyL(d){this.a=d},
cyM:function cyM(d,e){this.a=d
this.b=e},
cyJ:function cyJ(d){this.a=d},
cyO:function cyO(d){this.a=d},
cyP:function cyP(d,e){this.a=d
this.b=e},
cyQ:function cyQ(d){this.a=d},
cyW:function cyW(d,e){this.a=d
this.b=e},
cyS:function cyS(d){this.a=d},
cyT:function cyT(d){this.a=d},
cyU:function cyU(d){this.a=d},
cyV:function cyV(d,e){this.a=d
this.b=e},
cyR:function cyR(d){this.a=d},
cyX:function cyX(d,e){this.a=d
this.b=e},
cyY:function cyY(d){this.a=d},
cyZ:function cyZ(d,e){this.a=d
this.b=e},
cz_:function cz_(d){this.a=d},
cz2:function cz2(d){this.a=d},
cz3:function cz3(d){this.a=d},
cz1:function cz1(d){this.a=d},
czz:function czz(d){this.a=d},
czA:function czA(d){this.a=d},
czr:function czr(d){this.a=d},
czB:function czB(d){this.a=d},
czq:function czq(d,e){this.a=d
this.b=e},
czM:function czM(d,e){this.a=d
this.b=e},
czo:function czo(d){this.a=d},
czp:function czp(d){this.a=d},
czR:function czR(d){this.a=d},
czn:function czn(d,e){this.a=d
this.b=e},
cz5:function cz5(d,e){this.a=d
this.b=e},
czS:function czS(d,e){this.a=d
this.b=e},
czm:function czm(d,e){this.a=d
this.b=e},
czT:function czT(d){this.a=d},
czl:function czl(d,e){this.a=d
this.b=e},
cz4:function cz4(d,e){this.a=d
this.b=e},
czU:function czU(d){this.a=d},
czk:function czk(d,e){this.a=d
this.b=e},
czV:function czV(d,e){this.a=d
this.b=e},
czg:function czg(d){this.a=d},
czh:function czh(d,e){this.a=d
this.b=e},
czi:function czi(d){this.a=d},
czW:function czW(d){this.a=d},
czf:function czf(d){this.a=d},
czX:function czX(d){this.a=d},
cze:function cze(d,e){this.a=d
this.b=e},
czC:function czC(d,e){this.a=d
this.b=e},
czd:function czd(d,e){this.a=d
this.b=e},
czD:function czD(d){this.a=d},
czc:function czc(d,e){this.a=d
this.b=e},
czE:function czE(d){this.a=d},
czb:function czb(d,e){this.a=d
this.b=e},
czF:function czF(d,e,f){this.a=d
this.b=e
this.c=f},
czy:function czy(d){this.a=d},
cz9:function cz9(d,e){this.a=d
this.b=e},
cza:function cza(d){this.a=d},
czG:function czG(d){this.a=d},
czx:function czx(d){this.a=d},
czH:function czH(d){this.a=d},
czw:function czw(d,e){this.a=d
this.b=e},
czI:function czI(d){this.a=d},
czv:function czv(d,e){this.a=d
this.b=e},
czJ:function czJ(d){this.a=d},
czu:function czu(d,e){this.a=d
this.b=e},
czK:function czK(d){this.a=d},
czt:function czt(d,e){this.a=d
this.b=e},
czL:function czL(d){this.a=d},
czs:function czs(d,e){this.a=d
this.b=e},
czN:function czN(d){this.a=d},
czj:function czj(d,e){this.a=d
this.b=e},
czO:function czO(d){this.a=d},
cz8:function cz8(d,e){this.a=d
this.b=e},
czP:function czP(d){this.a=d},
cz7:function cz7(d){this.a=d},
czQ:function czQ(d){this.a=d},
cz6:function cz6(d){this.a=d},
cz0:function cz0(d){this.a=d},
dNv(d,e){if(!y.L.b(d)||!(d instanceof A.qu))A.ot(d,e)
A.ot(new A.ov("firebase_storage",d.b,d.a,null),e)},
eiS(d,e,f){var x=A.p_(d,e),w=new A.aR($.aZ,f.i("aR<0>"))
w.nb(x)
return w},
hN(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.Kg(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.N([B.qP,new A.bV("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.nB,new A.bV("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.nC,new A.bV("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.nD,new A.bV("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.nE,new A.bV("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.nF,new A.bV("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.nG,new A.bV("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.oZ,new A.bV("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.qW,new A.bV("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xn,new A.bV("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.qQ,new A.bV("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.qR,new A.bV("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.qS,new A.bV("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.qT,new A.bV("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.qU,new A.bV("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.qV,new A.bV("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.u1,new A.bV("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xo,new A.bV("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hO(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.Kg(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.N([B.qP,new A.bV("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.nB,new A.bV("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.nC,new A.bV("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.nD,new A.bV("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.nE,new A.bV("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.nF,new A.bV("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.nG,new A.bV("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.oZ,new A.bV("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.qW,new A.bV("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xn,new A.bV("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.qQ,new A.bV("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.qR,new A.bV("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.qS,new A.bV("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.qT,new A.bV("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.qU,new A.bV("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.qV,new A.bV("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.u1,new A.bV("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xo,new A.bV("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
hT(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.Kg(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.N([B.qP,new A.bV("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.nB,new A.bV("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.nC,new A.bV("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.nD,new A.bV("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.nE,new A.bV("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.nF,new A.bV("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.nG,new A.bV("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xn,new A.bV("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.qQ,new A.bV("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.qR,new A.bV("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.qS,new A.bV("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.qT,new A.bV("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.qU,new A.bV("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.qV,new A.bV("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D
J=c[1]
A=c[0]
B=c[2]
E=c[27]
C=a.updateHolder(c[5],C)
D=c[32]
C.U7.prototype={
q(d,e){if(e==null)return!1
return e instanceof C.U7&&e.d.a.a===this.d.a.a&&e.e===this.e},
gJ(d){return A.aJ(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
n(d){return D.dml.n(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.a9I.prototype={
gdi(){return B.h.gao(this.a.a.a.split("/"))},
bJ3(d){var x,w
if(d.e!=null)return d
x=B.h.gao(this.a.a.a.split("/"))
w=$.dqE().anN(x,null)
if(w==null)return d
return new A.XD(d.a,d.b,d.c,d.d,w,d.f)},
q(d,e){if(e==null)return!1
return e instanceof C.a9I&&e.a.a.a===this.a.a.a&&e.b.q(0,this.b)},
gJ(d){return A.aJ(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
n(d){return D.dmJ.n(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aFO.prototype={
oU(d,e){return this.bM2(d,e)},
cX(d){return this.oU(d,null)},
bM2(d,e){var x=0,w=A.o(y.h),v,u=this,t
var $async$oU=A.j(function(f,g){if(f===1)return A.l(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHl().oU(d,e),$async$oU)
case 3:v=C.bKA(u.b,t.gOp())
x=1
break
case 1:return A.m(v,w)}})
return A.n($async$oU,w)},
ew(d,e,f){return this.a.gHl().ew(new C.bKD(this,d,f),e,f)},
bq(d,e){return this.ew(d,null,e)},
jr(d){var x=0,w=A.o(y.h),v,u=this,t
var $async$jr=A.j(function(e,f){if(e===1)return A.l(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHl().jr(d),$async$jr)
case 3:v=C.bKA(u.b,t.gOp())
x=1
break
case 1:return A.m(v,w)}})
return A.n($async$jr,w)},
lA(d,e){return this.a.gHl().bq(new C.bKE(this),y.h).lA(d,e)},
hM(d){return this.lA(d,null)},
$iau:1}
C.aGw.prototype={}
C.Ah.prototype={
q(d,e){var x,w
if(e==null)return!1
if(e instanceof C.Ah){x=e.b
w=this.b
x=C.a9J(x,e.a.gP()).q(0,C.a9J(w,this.a.gP()))&&x.q(0,w)}else x=!1
return x},
gJ(d){var x=this.b
return A.aJ(x,C.a9J(x,this.a.gP()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
n(d){var x=this.a
return D.dmR.n(0)+"(ref: "+C.a9J(this.b,x.gP()).n(0)+", state: "+x.gbr().n(0)+")"}}
C.a7p.prototype={
aNC(d,e){var x,w=d.a.a+"|"+e,v=$.e3L,u=v.h(0,w)
if(u==null){u=$.aZE()
x=new C.a7p(12e4,6e5,6e5,d,e)
$.dY().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
apP(d){return C.dFW(this,d)}}
C.azP.prototype={
gbZM(){var x=this.b
return new C.Ne(x.ghm().a.a,null,x.b)},
gbZN(){var x=this.a.a
return new C.GW(this.b.b,x,B.h.gao(x.split("/")))},
uQ(){var x=0,w=A.o(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$uQ=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dyZ().a7a(s.gbZM(),s.gbZN()),$async$uQ)
case 7:r=e
v=r
x=1
break
u=2
x=6
break
case 4:u=3
n=t.pop()
q=A.ac(n)
p=A.bl(n)
C.dNv(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.m(v,w)
case 2:return A.l(t.at(-1),w)}})
return A.n($async$uQ,w)},
apf(d,e){var x=$.dFS
$.dFS=x+1
return C.e3O(x,this.b,this.a.a,d,e)}}
C.bpC.prototype={
b6j(d,e,f,g){var x=this,w=new C.bpF(x,f).$0()
x.e=A.ih(w,new C.bpD(),new C.bpE(),A.D(w).i("aQ.T"))
x.x=C.e3Q(x.w,B.GC,A.N(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gOp(){var x=this.x
x===$&&A.b()
return x},
gHl(){var x=0,w=A.o(y.i),v,u=this,t
var $async$gHl=A.j(function(d,e){if(d===1)return A.l(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e2(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.eiS(t,A.pB(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gao(0).cX(new C.bpG(u))
t=u.d
v=(t==null?u.d=new A.bH(new A.aR($.aZ,y.u),y.M):t).a
x=1
break}case 1:return A.m(v,w)}})
return A.n($async$gHl,w)}}
C.bpr.prototype={}
C.NG.prototype={
gP(){return C.dFW(this.c,this.d.h(0,"path"))}}
C.zr.prototype={
V(){return"InternalStorageTaskState."+this.b}}
C.Ne.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.Ne)||A.aa(e)!==A.aa(x))return!1
if(x===e)return!0
return C.l7(x.a,e.a)&&C.l7(x.b,e.b)&&C.l7(x.c,e.c)},
gJ(d){var x=this,w=[A.aa(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.E7(w)}}
C.GW.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.GW)||A.aa(e)!==A.aa(x))return!1
if(x===e)return!0
return C.l7(x.a,e.a)&&C.l7(x.b,e.b)&&C.l7(x.c,e.c)},
gJ(d){var x=this,w=[A.aa(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.E7(w)},
gdi(){return this.c}}
C.UV.prototype={
q(d,e){if(e==null)return!1
if(!(e instanceof C.UV)||A.aa(e)!==A.aa(this))return!1
if(this===e)return!0
return C.l7(this.a,e.a)},
gJ(d){var x=[A.aa(this)]
B.h.B(x,[this.a])
return C.E7(x)}}
C.a6f.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a6f)||A.aa(e)!==A.aa(x))return!1
if(x===e)return!0
return C.l7(x.a,e.a)&&C.l7(x.b,e.b)},
gJ(d){var x=[A.aa(this)]
B.h.B(x,[this.a,this.b])
return C.E7(x)}}
C.V_.prototype={
QF(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.V_)||A.aa(e)!==A.aa(x))return!1
if(x===e)return!0
return C.l7(x.a,e.a)&&C.l7(x.b,e.b)&&C.l7(x.c,e.c)&&C.l7(x.d,e.d)&&C.l7(x.e,e.e)&&C.l7(x.f,e.f)},
gJ(d){var x=[A.aa(this)]
B.h.B(x,this.QF())
return C.E7(x)}}
C.a6l.prototype={
QF(){var x=this
return[x.a,x.b,x.c,x.d]},
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a6l)||A.aa(e)!==A.aa(x))return!1
if(x===e)return!0
return C.l7(x.a,e.a)&&C.l7(x.b,e.b)&&C.l7(x.c,e.c)&&C.l7(x.d,e.d)},
gJ(d){var x=[A.aa(this)]
B.h.B(x,this.QF())
return C.E7(x)}}
C.a6g.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a6g)||A.aa(e)!==A.aa(x))return!1
if(x===e)return!0
return C.l7(x.a,e.a)&&C.l7(x.b,e.b)&&C.l7(x.c,e.c)},
gJ(d){var x=this,w=[A.aa(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.E7(w)}}
C.cuZ.prototype={
cY(d,e){var x=this
if(A.fD(e)){d.cU(4)
d.Aq(e)}else if(e instanceof C.zr){d.cU(129)
x.cY(d,e.a)}else if(e instanceof C.Ne){d.cU(130)
x.cY(d,[e.a,e.b,e.c])}else if(e instanceof C.GW){d.cU(131)
x.cY(d,[e.a,e.b,e.c])}else if(e instanceof C.UV){d.cU(132)
x.cY(d,[e.a])}else if(e instanceof C.a6f){d.cU(133)
x.cY(d,[e.a,e.b])}else if(e instanceof C.V_){d.cU(134)
x.cY(d,e.QF())}else if(e instanceof C.a6l){d.cU(135)
x.cY(d,e.QF())}else if(e instanceof C.a6g){d.cU(136)
x.cY(d,[e.a,e.b,e.c])}else x.Eq(d,e)},
nw(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.cl(p.ev(e))
return x==null?null:D.bWx[x]
case 130:w=p.ev(e)
w.toString
y.W.a(w)
v=J.aT(w)
u=v.h(w,0)
u.toString
A.bc(u)
t=A.E(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.Ne(u,t,A.bc(w))
case 131:w=p.ev(e)
w.toString
y.W.a(w)
v=J.aT(w)
u=v.h(w,0)
u.toString
A.bc(u)
t=v.h(w,1)
t.toString
A.bc(t)
w=v.h(w,2)
w.toString
return new C.GW(u,t,A.bc(w))
case 132:w=p.ev(e)
w.toString
w=y.n.a(J.k(y.W.a(w),0))
return new C.UV(w==null?null:w.ii(0,y.T,y.X))
case 133:w=p.ev(e)
w.toString
y.W.a(w)
v=J.aT(w)
u=v.h(w,0)
u.toString
return new C.a6f(A.ct(u),A.E(v.h(w,1)))
case 134:w=p.ev(e)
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
v=w.ii(0,v,v)
w=v}return new C.V_(u,t,s,r,q,w)
case 135:w=p.ev(e)
w.toString
y.W.a(w)
v=J.aT(w)
u=v.h(w,0)
u.toString
A.ct(u)
t=y.S.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a6l(u,t,s,A.ct(w))
case 136:w=p.ev(e)
w.toString
v=y.W
v.a(w)
u=J.aT(w)
t=u.h(w,0)
t.toString
s=y.w
t=J.iF(v.a(t),s)
r=A.E(u.h(w,1))
w=u.h(w,2)
w.toString
return new C.a6g(t,r,J.iF(v.a(w),s))
default:return p.IN(d,e)}}}
C.beL.prototype={
a7a(d,e){return this.c_Q(d,e)},
c_Q(d,e){var x=0,w=A.o(y.N),v,u=this,t,s,r,q
var $async$a7a=A.j(function(f,g){if(f===1)return A.l(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.ia(t,D.Ub,null,y.I).hs([d,e]),$async$a7a)
case 3:s=r.dM8(q.a(g),t,!1)
s.toString
v=A.bc(s)
x=1
break
case 1:return A.m(v,w)}})
return A.n($async$a7a,w)},
a7b(d,e,f,g,h){return this.c_R(d,e,f,g,h)},
c_R(d,e,f,g,h){var x=0,w=A.o(y.N),v,u=this,t,s,r,q
var $async$a7b=A.j(function(i,j){if(i===1)return A.l(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.ia(t,D.Ub,null,y.I).hs([d,e,f,g,h]),$async$a7b)
case 3:s=r.dM8(q.a(j),t,!1)
s.toString
v=A.bc(s)
x=1
break
case 1:return A.m(v,w)}})
return A.n($async$a7b,w)}}
C.HV.prototype={
aa(){var x=A.N(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.ax()
return new C.aj2(x,new A.ay(new A.b0("REC",B.aj,B.ac),w),new A.ay(B.av,w),new A.ay(new A.b0("Thank you for your payment! \ud83d\udcda",B.aj,B.ac),w),B.k8)}}
C.aj2.prototype={
av(){this.aJ()
this.QA()},
t(){var x=this,w=x.x,v=w.W$=$.ax()
w.a_$=0
w=x.y
w.W$=v
w.a_$=0
w=x.z
w.W$=v
w.a_$=0
x.aB()},
QA(){var x=0,w=A.o(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$QA=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gP()
k=$.aA()
j=y.T
i=l.F(k,j)
if(i==null||i.length===0){p=l.F($.cv(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.hf(B.j1,null,y.z),$async$QA)
case 5:if(r.c==null){x=1
break}k=l.F(k,j)
if(k==null){l=l.F($.cv(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.dg():o
case 4:if(i.length===0){r.u(new C.cyH(r))
x=1
break}u=7
l=$.e
n=(l==null?$.e=$.J():l).D("[DEFAULT]")
A.C(n,$.a6(),!0)
x=10
return A.d(A.a1(new A.I(n)).m("libraries").v(i).m("settings").v("receipt_template").Y(),$async$QA)
case 10:q=e
if(q.gaU()&&r.c!=null){l=q.H()
r.avy(l==null?A.H(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.u(new C.cyI(r))
x=s.pop()
break
case 9:case 1:return A.m(v,w)
case 2:return A.l(t.at(-1),w)}})
return A.n($async$QA,w)},
avy(d){this.u(new C.cyG(this,d))},
K3(d,e,f){return this.bxO(d,e,f)},
bxO(d,e,f){var x=0,w=A.o(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$K3=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.RI(f)
if(s!=null){r=s
if(r.gbO()>300||r.gb0()>300){p=r
o=r.gbO()>=r.gb0()?300:null
r=A.Ef(p,r.gb0()>r.gbO()?300:null,B.y6,o)}k=new Uint8Array(A.cy(A.aZ5(r,9)))
if(J.a9(k)>102400){r=A.Ef(r,220,B.y6,220)
k=new Uint8Array(A.cy(A.aZ5(r,9)))}}}catch(i){k=f}u=4
p=$.e
m=(p==null?$.e=$.J():p).D("[DEFAULT]")
A.C(m,$.a6(),!0)
p=C.e1j(new A.I(m))
o=p.c
if(o==null){o=$.dsS
if(o==null){o=$.aZE()
l=new C.a7p(12e4,6e5,6e5,null,"")
$.dY().j(0,l,o)
$.dsS=l
o=l}o=p.c=o.aNC(p.d,p.e)}p=C.a9J(p,o.apP("/"))
o=p.a
q=C.a9J(p.b,o.b.apP(o.a.bMj("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.apf(p,o.bJ3(new A.XD(null,null,null,null,"image/png",null)))
A.C(o,$.dqx(),!0)
x=7
return A.d(new C.aGw(o,l),$async$K3)
case 7:x=8
return A.d(q.a.uQ(),$async$K3)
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
v="data:image/png;base64,"+B.eP.gk_().bA(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.m(v,w)
case 2:return A.l(t.at(-1),w)}})
return A.n($async$K3,w)},
F6(){var x=0,w=A.o(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$F6=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gP()
f=g.F($.aA(),y.T)
if(f==null){g=g.F($.cv(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.dg():i
if(J.a9(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dS(null,new C.cyN(r),g,!1,null,!1,!1,y.g),$async$F6)
case 3:p=a0
if(p==null){x=1
break}r.u(new C.cyO(r))
$.jO=!0
u=5
o=new A.GH()
x=8
return A.d(o.Vx(80,800,p),$async$F6)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.kh(),$async$F6)
case 9:m=a0
l=A.bjs(m,220)
x=10
return A.d(r.K3(q,"stamp",l),$async$F6)
case 10:k=a0
if(r.c!=null){r.u(new C.cyP(r,k))
g=r.c
g.toString
A.apr(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ac(e)
g=r.c
if(g!=null)A.S8(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jO=!1
$.qk=new A.af(Date.now(),0,!1)
$.ql=null
A.rh()
if(r.c!=null)r.u(new C.cyQ(r))
x=s.pop()
break
case 7:case 1:return A.m(v,w)
case 2:return A.l(t.at(-1),w)}})
return A.n($async$F6,w)},
F7(){var x=0,w=A.o(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$F7=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gP()
d=e.F($.aA(),y.T)
if(d==null){d=e.F($.cv(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.dg():i
if(J.a9(q)===0){x=1
break}e=e.F($.cv(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dS(null,new C.cyW(r,h),e,!1,null,!1,!1,y.N),$async$F7)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.d.aP(h,"data:image")||h.length>2000)e.a=r.ac5(h,250)
if(r.c!=null){r.u(new C.cyX(e,r))
e=r.c
e.toString
A.apr(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.j9:B.jH
r.u(new C.cyY(r))
$.jO=!0
u=5
o=new A.GH()
x=8
return A.d(o.Vx(80,800,p),$async$F7)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.kh(),$async$F7)
case 9:m=a2
l=A.bjs(m,235)
x=10
return A.d(r.K3(q,"watermark",l),$async$F7)
case 10:k=a2
if(r.c!=null){r.u(new C.cyZ(r,k))
e=r.c
e.toString
A.apr(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ac(a0)
e=r.c
if(e!=null)A.S8(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jO=!1
$.qk=new A.af(Date.now(),0,!1)
$.ql=null
A.rh()
if(r.c!=null)r.u(new C.cz_(r))
x=s.pop()
break
case 7:case 1:return A.m(v,w)
case 2:return A.l(t.at(-1),w)}})
return A.n($async$F7,w)},
ac5(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.d.k(d,",")?d.split(",")[1]:d
r=J.uW(x)
r=A.az(r,"\n","")
w=A.az(r,"\r","")
v=B.fz.bA(w)
u=A.RI(v)
if(u==null)return d
t=u
if(t.gbO()>e||t.gb0()>e){r=t
q=t.gbO()>=t.gb0()?e:null
t=A.Ef(r,t.gb0()>t.gbO()?e:null,B.y6,q)}s=new Uint8Array(A.cy(A.aZ5(t,9)))
if(J.a9(s)>61440){t=A.Ef(t,180,B.y6,180)
s=new Uint8Array(A.cy(A.aZ5(t,9)))}r=s
r=B.eP.gk_().bA(r)
return"data:image/png;base64,"+r}catch(p){return d}},
Kj(){var x=0,w=A.o(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4
var $async$Kj=A.j(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:a1=r.gP()
a2=a1.F($.aA(),y.T)
if(a2==null||a2.length===0){i=a1.F($.cv(),y.P).gA()
h=i==null?null:i.a
a2=h==null?A.dg():h}if(a2.length===0){x=1
break}r.u(new C.cz2(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.d.aP(q,"data:image")||q.length>2000){q=r.ac5(q,250)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.d.aP(p,"data:image")||p.length>2000){p=r.ac5(p,250)
r.as=p}if(p.length>256e3){p=""
r.as=null}}g=B.d.p(r.x.a.a)
o=g.length===0?"REC":g
i=y.N
f=y.z
n=A.d_(r.w,i,f)
J.O(n,"prefix",o)
J.O(n,"resetOnFinancialYear",r.k1)
J.O(n,"customTerms",B.d.p(r.y.a.a))
J.O(n,"footerText",B.d.p(r.z.a.a))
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
J.O(n,"primaryColor",B.d.bo(B.d.eg(B.j.il(r.fx.S(),16),8,"0"),2).toUpperCase())
m=n
n=$.e
d=(n==null?$.e=$.J():n).D("[DEFAULT]")
A.C(d,$.a6(),!0)
n=A.a1(new A.I(d)).m("libraries").v(a2).m("settings").v("receipt_template")
l=A.d_(m,i,f)
f=$.aO().ae()
J.O(l,"updatedAt",new A.ab(f,f))
f=A.dh(!0)
l=A.dw(l)
l.toString
x=7
return A.d(n.a.be(l,f),$async$Kj)
case 7:u=9
x=12
return A.d(A.cf(),$async$Kj)
case 12:k=a6
x=13
return A.d(k.bi("String","cached_receipt_template_"+a2,B.cd.l2(m,null)),$async$Kj)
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
a1.cq($.a1b())
n=r.c
if(n!=null)n.K(y.q).f.a0(D.cLV)
s.push(6)
x=5
break
case 4:u=3
a4=t.pop()
j=A.ac(a4)
n=r.c
if(n!=null)n.K(y.q).f.a0(A.aS(null,null,null,null,null,B.z,null,A.c("Error saving template: "+A.q(j),null,null,null,null,null,null,null,null,null),null,B.L,null,null,null,null,null,null,null,null,null,null))
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.u(new C.cz3(r))
x=s.pop()
break
case 6:case 1:return A.m(v,w)
case 2:return A.l(t.at(-1),w)}})
return A.n($async$Kj,w)},
R0(){var x=0,w=A.o(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$R0=A.j(function(b0,b1){if(b0===1){u.push(b1)
x=v}for(;;)switch(x){case 0:d=t.gP().F($.cv(),y.P).gA()
a0=d==null?A.dtG(4280171146,"Station Road, City Centre","","","",B.Of,"+91 9800000000",new A.af(Date.now(),0,!1),"",!1,B.EY,B.jJ,"","",18,"","+91 9800000000","preview_lib",null,null,"","","","CC","Study Library Center","6 AM - 11 PM","","preview_admin","",null,"",B.E4,7,"Maintain silence.","999293",10,B.hd,"","en",new A.af(Date.now(),0,!1),"",!0,24,B.rT,"","Your Peaceful Study Haven","","","","","","",""):d
a1=a0.dx.length!==0?a0.dx:"CC"
a2=a1+A.bj(new A.af(Date.now(),0,!1))+"0002"
a3=A.aFw(null,"Main Street, Parli",null,null,null,"City College","Pharmacy",new A.af(Date.now(),0,!1),null,B.hx,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.j2,null,null,"","XXXX-XXXX-1234",null,null,B.dA,null,!1,a2,null,!1,!1,!1,!1,null,null,null,null,a2,B.ct,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.ad,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a4=A.u7(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.et,3,!1,"PLAN-001",!0,!1,a0.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
a5=t.w
a6=a5.h(0,"Security Deposit")
a7=a6!==!1
a8=B.d.p(t.x.a.a)
a6=(a8.length!==0?a8:"REC")+"-"
n=Date.now()
m=a0.a
l=Date.now()
k=a3.a
j=a4.a
i=a7?1500:1000
h=a7?500:null
g=Date.now()
f=new A.af(Date.now(),0,!1).ef(2592e9)
s=A.vH(i,null,new A.af(Date.now(),0,!1),B.hx,null,null,null,null,a6+A.bj(new A.af(n,0,!1))+"-0001",null,null,!1,!1,m,null,"UPI",null,j,a6+A.bj(new A.af(l,0,!1))+"-0001",null,null,h,null,B.hW,k,null,null,null,null,new A.af(g,0,!1),f)
v=3
r=A.d_(a5,y.N,y.X)
J.O(r,"customTerms",B.d.p(t.y.a.a))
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
J.O(r,"primaryColor",B.d.bo(B.d.eg(B.j.il(t.fx.S(),16),8,"0"),2).toUpperCase())
J.O(r,"footerText",B.d.p(t.z.a.a))
q=r
x=6
return A.d(new A.Cr().aW_(s,a3,a4,a0,q,"12"),$async$R0)
case 6:p=b1
x=7
return A.d(A.bwM(!0,B.pB,"Fee_Receipt_Sample.pdf",new C.cz1(p),!1),$async$R0)
case 7:v=1
x=5
break
case 3:v=2
a9=u.pop()
o=A.ac(a9)
r=t.c
if(r!=null)r.K(y.q).f.a0(A.aS(null,null,null,null,null,B.z,null,A.c("Could not generate preview: "+A.q(o),null,null,null,null,null,null,null,null,null),null,B.L,null,null,null,null,null,null,null,null,null,null))
x=5
break
case 2:x=1
break
case 5:return A.m(null,w)
case 1:return A.l(u.at(-1),w)}})
return A.n($async$R0,w)},
T(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8=this,c9=null,d0="Receipt Template",d1="Seat Number",d2="Signature",d3=A.G(d8),d4=c8.gP(),d5=d4.a1($.cv(),y.P).gA(),d6=d5==null,d7=d6?c9:d5.d
if(d7==null)d7=""
x=c8.ch
x=x!=null&&x.length!==0?x:d7
d4.pr($.a1b(),new C.czz(c8),y.U)
if(c8.fy){d4=A.aC(d8,B.ab,y.J)
d4=d4==null?c9:d4.ga74()
return A.cm(A.cG(c9,c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9,1,c9,!0),c9,B.bi,c9,!1,c9,c9)}d4=A.aC(d8,B.ab,y.J)
d4=d4==null?c9:d4.ga74()
d4=A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9)
w=c8.gbxJ()
v=A.aN(c9,c9,c9,B.xT,c9,c9,w,c9,c9,c9,"Preview PDF Receipt",c9)
u=c8.go
t=u?B.iP:B.pa
s=y.p
d4=A.cG(A.a([v,A.aN(c9,c9,c9,t,c9,c9,u?c9:c8.gaGo(),c9,c9,c9,"Save Settings",c9)],s),c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,d4,c9,c9,c9,1,c9,!0)
r=A.G(d8)
q=(d6?c9:B.d.p(d5.b).length!==0)===!0?B.d.p(d5.b):"The Cozy Corner Study Centre"
p=d6?c9:d5.d
if(p==null)p=""
o=(d6?c9:B.d.p(d5.c).length!==0)===!0?B.d.p(d5.c):"Station Road, City Centre"
if(d6)v=c9
else{v=d5.e
v=B.d.p(v).length!==0}if(v===!0){v=d5.e
n=B.d.p(v)}else n="+91 98000 00000"
m=(d6?c9:B.d.p(d5.dy).length!==0)===!0?B.d.p(d5.dy):"Your Peaceful Study Haven"
d6=c8.x
v=B.d.p(d6.a.a)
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
a8=B.d.p(a6.a.a)
if(a8.length!==0)a9=A.az(a8,"{libraryName}",q)
else a9="Thank you for choosing "+q
b0=c8.fx.ua()<0.45?B.B:B.cV
b1=c8.fx.l(0.08)
b2=c8.fx.l(0.35)
a8=A.i(16)
b3=A.X(B.Me,c8.fx,c9,c9,c9,18)
b4=r.ok.x
w=A.r(A.a([b3,B.D,A.M(A.c("Live Instant Receipt Preview (A4)",c9,1,B.W,c9,c9,b4==null?c9:b4.b5(B.w),c9,c9,c9),1,c9),A.e7(B.a0S,D.ddn,w,A.ew(c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,B.ai))],s),B.k,B.f,B.i,0,c9,c9)
b3=A.i(12)
b4=A.a3(B.bI,1)
b5=y.V
b6=A.a([new A.b5(0,B.ag,B.a0.l(0.05),B.en,10)],b5)
b7=A.i(12)
b8=A.a([],s)
if(c8.CW&&x.length!==0){b9=B.l.a5(c8.cx,0.02,0.35)
c0=B.l.a5(c8.cy,0.4,1.05)
b8.push(A.mb(0,A.aH(A.mF(A.Al(B.a2,c8.aEX(x,150),c0,c9,c9,!0),b9),c9,c9)))}b9=A.a([],s)
if(t!==!1){t=A.i(8)
c0=A.a3(b2,1)
c1=p.length!==0?A.iZ(A.i(7),c8.aEY(p,B.dn,36),B.c0):A.X(B.C8,c8.fx,c9,c9,c9,20)
B.h.B(b9,A.a([A.u(c9,c1,B.m,c9,c9,new A.w(b1,c9,c0,t,c9,c9,B.q),c9,36,c9,c9,c9,c9,c9,36),B.ao],s))}t=A.a([],s)
if(k!==!1)t.push(A.c(q.toUpperCase(),c9,1,B.W,c9,c9,c8.oE(c8.fx,B.l.a5(c8.db*0.56,11,16),B.b8),c9,c9,c9))
if(h===!0)t.push(A.c(m,c9,c9,c9,c9,c9,c8.bxH(B.bD,8.5,B.fS),c9,c9,c9))
if(j!==!1)t.push(A.c(o,c9,1,B.W,c9,c9,c8.K1(B.aB,8.5),c9,c9,c9))
if(i!==!1)t.push(A.c("Helpline: "+n,c9,c9,c9,c9,c9,c8.oE(B.bD,8.5,B.a_),c9,c9,c9))
b9.push(A.M(A.y(t,B.x,c9,B.f,B.i,0,B.o),1,c9))
t=A.i(12)
k=A.a3(b2,1)
b9.push(A.y(A.a([A.u(c9,A.c("\u2022 PAYMENT CONFIRMED",c9,c9,c9,c9,c9,c8.oE(c8.fx,7.5,B.w),c9,c9,c9),B.m,c9,c9,new A.w(b1,c9,k,t,c9,c9,B.q),c9,c9,c9,c9,B.tL,c9,c9,c9),B.aO,A.c("ORIGINAL STUDENT COPY",c9,c9,c9,c9,c9,c8.oE(B.dN,6.5,B.w),c9,c9,c9)],s),B.eV,c9,B.f,B.i,0,B.o))
b9=A.r(b9,B.x,B.f,B.i,0,c9,c9)
t=A.ve(b2,c9,14,c9,c9)
k=A.i(6)
j=A.a3(b2,1)
i=A.a([A.c("RECEIPT INFO",c9,c9,c9,c9,c9,c8.oE(c8.fx,7,B.w),c9,c9,c9),B.dh],s)
if(g!==!1)i.push(A.c("No: "+(l+"-"+A.bj(new A.af(v,0,!1))+"-0001"),c9,c9,c9,c9,c9,c8.oE(B.bJ,8,B.w),c9,c9,c9))
if(f!==!1)i.push(A.c("Date: 28 Nov 2026",c9,c9,c9,c9,c9,c8.K1(B.bJ,8),c9,c9,c9))
if(a2!==!1)i.push(A.c("Mode: UPI",c9,c9,c9,c9,c9,c8.oE(c8.fx,8,B.w),c9,c9,c9))
v=A.M(A.u(c9,A.y(i,B.x,c9,B.f,B.i,0,B.o),B.m,c9,c9,new A.w(c9,c9,j,k,c9,c9,B.q),c9,c9,c9,c9,B.tM,c9,c9,c9),1,c9)
k=A.i(6)
j=A.a3(b2,1)
i=A.a([A.c("STUDENT & DESK",c9,c9,c9,c9,c9,c8.oE(c8.fx,7,B.w),c9,c9,c9),B.dh],s)
if(e!==!1)i.push(A.c("Ashish Wagesh Chaudhari",c9,c9,c9,c9,c9,c8.oE(B.bJ,8,B.w),c9,c9,c9))
if(d!==!1)i.push(A.c("Seat #12",c9,c9,c9,c9,c9,c8.oE(c8.fx,8,B.w),c9,c9,c9))
v=A.r(A.a([v,B.D,A.M(A.u(c9,A.y(i,B.x,c9,B.f,B.i,0,B.o),B.m,c9,c9,new A.w(c9,c9,j,k,c9,c9,B.q),c9,c9,c9,c9,B.tM,c9,c9,c9),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
k=A.i(6)
j=A.a3(B.bI,1)
i=c8.fx
i=A.u(c9,A.r(A.a([A.M(A.c("PLAN / SERVICE",c9,c9,c9,c9,c9,c8.oE(b0,7,B.w),c9,c9,c9),1,c9),A.c("AMOUNT",c9,c9,c9,c9,c9,c8.oE(b0,7,B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.m,i,c9,c9,c9,c9,c9,c9,B.tN,c9,c9,c9)
h=a0!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
h=A.a([A.c(h,c9,c9,c9,c9,c9,c8.oE(B.bJ,9.5,B.w),c9,c9,c9)],s)
if(a1!==!1)h.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",c9,c9,c9,c9,c9,c8.K1(B.bD,8),c9,c9,c9))
if(a4)h.push(A.c("+ Security Deposit: \u20b9500",c9,c9,c9,c9,c9,c8.K1(B.bD,8),c9,c9,c9))
if(a3===!0)h.push(A.c("Next Due: 01 Jan 2027",c9,c9,c9,c9,c9,c8.oE(c8.fx,8,B.a_),c9,c9,c9))
h=A.M(A.y(h,B.x,c9,B.f,B.i,0,B.o),1,c9)
g=c8.fx
f=A.i(6)
e=a4?"\u20b91,500":"\u20b91,000"
k=A.u(c9,A.y(A.a([i,new A.R(B.Xl,A.r(A.a([h,A.u(c9,A.c(e,c9,c9,c9,c9,c9,c8.oE(b0,10.5,B.b8),c9,c9,c9),B.m,c9,c9,new A.w(g,c9,c9,f,c9,c9,B.q),c9,c9,c9,c9,B.dd,c9,c9,c9)],s),B.k,B.az,B.i,0,c9,c9),c9)],s),B.k,c9,B.f,B.i,0,B.o),B.c0,c9,c9,new A.w(c9,c9,j,k,c9,c9,B.q),c9,c9,c9,c9,c9,c9,c9,c9)
j=A.a([],s)
if(a5!==!1){i=B.d.p(c8.y.a.a)
i=i.length!==0?i:"\u2022 Fees once paid are non-refundable."
j.push(A.c(i,c9,2,B.W,c9,c9,c8.K1(B.bD,7.8),c9,c9,c9))}j.push(B.aO)
j.push(A.c(a9,c9,1,B.W,c9,c9,c8.oE(c8.fx,8,B.a_),c9,c9,c9))
j=A.a([A.M(A.y(j,B.x,c9,B.f,B.i,0,B.o),1,c9)],s)
if(c8.at||a7){i=A.a([],s)
if(c8.at){h=c8.as
h=h!=null&&h.length!==0}else h=!1
if(h){h=c8.ax
g=B.l.a5(c8.ay*0.55,0.35,0.9)
f=c8.as
f.toString
i.push(A.J6(h*3.14159/180,A.Al(B.a2,c8.aEX(f,42),g,c9,c9,!0)))}if(a7)B.h.B(i,A.a([B.ar,A.y(A.a([A.u(c9,c9,B.m,B.dN,c9,c9,c9,1,c9,c9,c9,c9,c9,56),B.aO,A.c("Authorized",c9,c9,c9,c9,c9,c8.K1(B.bD,7.5),c9,c9,c9)],s),B.k,c9,B.f,B.i,0,B.o)],s))
B.h.B(j,A.a([B.D,A.r(i,B.k,B.f,B.C,0,c9,c9)],s))}b8.push(new A.R(B.bR,A.y(A.a([b9,t,v,B.N,k,B.N,A.r(j,B.eV,B.az,B.i,0,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),c9))
w=A.bZ(new A.R(B.bR,A.y(A.a([w,B.af,A.u(c9,A.iZ(b7,new A.cM(B.bY,c9,B.be,B.z,b8,c9),B.c0),B.m,c9,c9,new A.w(B.B,c9,b4,b3,b6,c9,B.q),c9,c9,c9,c9,c9,c9,c9,1/0)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.as(a8,new A.aM(b2,1.4,B.U,-1)))
v=A.i(16)
t=d3.ax
k=t.to
j=k==null
if(j){i=t.C
if(i==null)i=t.k3}else i=k
i=i.l(0.6)
h=t.d
g=h==null
f=g?t.b:h
e=A.i(10)
d=t.e
a0=d==null
f=A.u(c9,A.X(D.aSR,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.w(f,c9,c9,e,c9,c9,B.q),c9,c9,c9,c9,B.aP,c9,c9,c9)
e=d3.ok
a1=e.w
a2=a1==null
a3=A.c("Layout & Branding Identity",c9,1,B.W,c9,c9,a2?c9:a1.b5(B.w),c9,c9,c9)
a5=e.Q
a8=a5==null
if(a8)b3=c9
else{b3=t.ry
if(b3==null){b3=t.C
if(b3==null)b3=t.k3}b3=a5.bl(b3)}b3=A.r(A.a([f,B.a4,A.M(A.y(A.a([a3,A.c("Receipt architecture, paper standard and brand accent",c9,2,B.W,c9,c9,b3,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
a3=t.RG
f=a3==null
b4=(f?t.k2:a3).l(0.4)
b6=A.i(12)
if(j){b7=t.C
if(b7==null)b7=t.k3}else b7=k
b7=A.a3(b7.l(0.7),1)
b8=g?t.b:h
b9=A.i(10)
b8=A.u(c9,A.X(B.de,a0?t.c:d,c9,c9,c9,22),B.m,c9,c9,new A.w(b8,c9,c9,b9,c9,c9,B.q),c9,c9,c9,c9,B.cl,c9,c9,c9)
e=e.x
b9=e==null
c0=A.M(A.c("Modern Business Standard",c9,1,B.W,c9,c9,b9?c9:e.b5(B.w),c9,c9,c9),1,c9)
c1=B.V.l(0.15)
c2=A.i(10)
c2=A.r(A.a([c0,B.D,A.u(c9,D.d4A,B.m,c9,c9,new A.w(c1,c9,A.a3(B.V.l(0.35),1),c2,c9,c9,B.q),c9,c9,c9,c9,B.fR,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
if(a8)c0=c9
else{c0=t.rx
c0=a5.p_(c0==null?t.k3:c0,1.35)}b6=A.u(c9,A.r(A.a([b8,B.a4,A.M(A.y(A.a([c2,B.aG,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",c9,c9,c9,c9,c9,c0,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9),B.m,c9,c9,new A.w(b4,c9,b7,b6,c9,c9,B.q),c9,c9,c9,c9,B.bR,c9,c9,c9)
b4=A.c("Receipt Number Prefix & Series",c9,c9,c9,c9,c9,b9?c9:e.b5(B.w),c9,c9,c9)
b7=B.d.p(d6.a.a)
if(b7.length===0)b7="REC"
d6=A.bC(c9,B.ad,!1,c9,!0,B.z,c9,A.bF(),d6,c9,c9,c9,c9,c9,2,A.c6(c9,B.T,c9,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,"Sample: "+A.duU(1,b7,c8.k1?A.bzA(new A.af(Date.now(),0,!1)):B.j.n(A.bj(new A.af(Date.now(),0,!1))))+" (GST 16-char compliant)",c9,c9,c9,c9,"e.g. REC, INV, CC",c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,!0,!1,c9,B.uw,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9),B.G,!0,c9,!0,c9,!1,c9,B.as,c9,c9,c9,c9,c9,c9,6,c9,1,c9,c9,!1,"\u2022",c9,new C.czA(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.aa,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.M,c9,B.ob,c9,c9,c9,c9)
b7=c8.k1?"Resets sequence to 0001 each Apr 1 ("+A.bzA(new A.af(Date.now(),0,!1))+")":"Uses calendar year ("+A.bj(new A.af(Date.now(),0,!1))+")"
b8=t.rx
b7=A.mh(c9,B.a8,c9,new C.czB(c8),c9,A.c(b7,c9,c9,c9,c9,c9,A.z(c9,c9,b8==null?t.k3:b8,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),D.da3,c8.k1)
b8=c8.id
c0=b8?c9:new C.czM(c8,d8)
c1=b8?B.lN:D.aXd
c0=A.c2(c1,A.c(b8?"Syncing Counter...":"Repair Legacy Names & Sync Counter",c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)
b8=A.c("Receipt Brand Accent Color",c9,c9,c9,c9,c9,b9?c9:e.b5(B.w),c9,c9,c9)
c1=A.Y(new A.W(A.a([B.ll,B.k8,B.fm,B.bF,B.fL,B.qo,B.Vw,B.IU],y.O),new C.czR(c8),y.E),y.l)
c1.push(B.ax)
c2=f?t.k2:a3
c3=A.i(20)
if(j){c4=t.C
if(c4==null)c4=t.k3}else c4=k
c4=A.a3(c4,1)
c5=c8.fx
c1.push(A.fe(c9,A.u(c9,A.r(A.a([A.X(B.xy,c5,c9,c9,c9,16),B.ar,A.c("#"+B.d.bo(B.d.eg(B.j.il(c5.S(),16),8,"0"),2).toUpperCase(),c9,c9,c9,c9,c9,B.cf,c9,c9,c9)],s),B.k,B.f,B.C,0,c9,c9),B.m,c9,c9,new A.w(c2,c9,c4,c3,c9,c9,B.q),c9,c9,c9,c9,B.cC,c9,c9,c9),B.G,!1,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,new C.czS(c8,d8),c9,c9,c9,c9,c9,c9,!1,B.ce))
c1=A.bU(A.r(c1,B.k,B.f,B.i,0,c9,c9),c9,B.G,c9,c9,c9,c9,B.ah)
c2=A.c("Receipt Typography & Font",c9,c9,c9,c9,c9,b9?c9:e.b5(B.w),c9,c9,c9)
c3=B.aiQ.gf_()
i=A.bZ(new A.R(B.ev,A.y(A.a([b3,B.fj,b6,B.R,b4,B.N,d6,b7,new A.eN(B.cT,c9,c9,c0,c9),B.R,b8,B.N,c1,B.R,c2,B.N,A.bP(B.S,c3.f4(c3,new C.czT(c8),y.Q).dC(0),B.b0,B.S,8,8)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.as(v,new A.aM(i,1,B.U,-1)))
v=A.i(16)
if(j){d6=t.C
if(d6==null)d6=t.k3}else d6=k
d6=d6.l(0.6)
b3=g?t.b:h
b4=A.i(10)
b3=A.u(c9,A.X(B.j8,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.w(b3,c9,c9,b4,c9,c9,B.q),c9,c9,c9,c9,B.aP,c9,c9,c9)
b4=A.c("Official Stamp & Watermark",c9,c9,c9,c9,c9,a2?c9:a1.b5(B.w),c9,c9,c9)
if(a8)b6=c9
else{b6=t.ry
if(b6==null){b6=t.C
if(b6==null)b6=t.k3}b6=a5.bl(b6)}b6=A.r(A.a([A.r(A.a([b3,B.a4,A.M(A.y(A.a([b4,A.c("Anti-counterfeiting security and authentication",c9,c9,B.W,c9,c9,b6,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9),A.Df(c9,c9,c9,c9,!1,B.G,c9,c9,c9,c9,c9,c9,new C.czU(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.at)],s),B.k,B.az,B.i,0,c9,c9)
b3=c8.k2?c9:c8.gaEH()
b4=A.i(10)
b7=c8.as
b8=A.a3(b7!=null&&b7.length!==0?t.b.l(0.5):B.bI,1.5)
c0=A.i(10)
c1=A.a([],s)
b7=c8.as
if(b7!=null&&b7.length!==0){b7=A.i(9)
c2=B.l.a5(c8.ay,0.6,1.6)
c3=c8.ax
c4=c8.as
c4.toString
c1.push(A.iZ(b7,A.Al(B.a2,A.J6(c3*3.14159/180,A.C1(c4,B.k3,c9,c9)),c2,c9,c9,!0),B.c0))}else c1.push(D.aBz)
b7=t.b
c1.push(A.ea(4,A.u(c9,D.a0d,B.m,c9,c9,new A.w(b7,c9,c9,c9,c9,c9,B.at),c9,c9,c9,c9,B.ib,c9,c9,c9),c9,c9,c9,4,c9,c9))
b3=A.kF(A.bh(!1,b4,!0,A.u(c9,new A.cM(B.a2,c9,B.be,B.z,c1,c9),B.m,c9,c9,new A.w(B.h4,c9,b8,c0,c9,c9,B.q),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b3,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or change stamp image",c9,c9,c9,c9,c9,c9)
b4=c8.k2
b8=b4?c9:c8.gaEH()
b4=b4?B.jT:D.b_q
c0=c8.as
b4=A.a([A.c2(b4,A.c(c0!=null&&c0.length!==0?"Change Stamp":"Upload Official Stamp",c9,c9,c9,c9,c9,c9,c9,c9,c9),b8,c9)],s)
b8=c8.as
if(b8!=null&&b8.length!==0)B.h.B(b4,A.a([B.aG,A.bP(B.S,A.a([A.e7(E.ML,D.asz,c8.k2?c9:new C.czV(c8,d8),c9),A.e7(B.a_m,D.dfH,new C.czW(c8),c9)],s),B.b0,B.S,4,8)],s))
b4.push(B.aO)
b8=c8.as
b4.push(A.c(b8!=null&&b8.length!==0?"Stamp will appear rotated "+B.l.L(c8.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",c9,c9,c9,c9,c9,B.kB,c9,c9,c9))
b3=A.a([b6,B.ae,A.r(A.a([b3,B.dI,A.M(A.y(b4,B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9)],s)
if(c8.at){b4=g?b7:h
b6=A.i(6)
b8=B.l.L(c8.ax)
b4=A.r(A.a([D.cZB,B.ci,A.u(c9,A.c(""+b8+"\xb0",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.w(b4,c9,c9,b6,c9,c9,B.q),c9,c9,c9,c9,B.h9,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a5(c8.ax,-45,45)
b6=A.aEL(90,""+B.l.L(c8.ax)+"\xb0",45,-45,new C.czX(c8),b6)
b8=A.a([D.d2b,B.ax],s)
for(c6=0;c6<4;++c6){c7=D.bYJ[c6]
b8.push(new A.R(B.mo,A.eX(c9,c9,c9,A.c(c7.b,c9,c9,c9,c9,c9,B.c3,c9,c9,c9),c9,c9,new C.czC(c8,c7),c9,Math.abs(c8.ax-c7.a)<1,c9,c9,B.ai),c9))}b8=A.bU(A.r(b8,B.k,B.f,B.i,0,c9,c9),c9,B.G,c9,c9,c9,c9,B.ah)
c0=g?b7:h
c1=A.i(6)
c2=B.l.L(c8.ay*100)
c0=A.r(A.a([D.dkg,B.ci,A.u(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.w(c0,c9,c9,c1,c9,c9,B.q),c9,c9,c9,c9,B.h9,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a5(c8.ay,0.6,1.6)
B.h.B(b3,A.a([B.ae,b4,b6,b8,B.af,c0,A.aEL(10,""+B.l.L(c8.ay*100)+"%",1.6,0.6,new C.czD(c8),c1)],s))}b3.push(D.aHI)
b3.push(A.r(A.a([A.r(A.a([A.X(B.ZA,b7,c9,c9,c9,18),B.D,D.d38],s),B.k,B.f,B.i,0,c9,c9),A.Df(c9,c9,c9,c9,!1,B.G,c9,c9,c9,c9,c9,c9,new C.czE(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.CW)],s),B.k,B.az,B.i,0,c9,c9))
b3.push(B.aG)
b3.push(D.d9y)
if(c8.CW){b4=c8.k3?c9:c8.gaEI()
b6=A.i(10)
b8=x.length!==0
c0=A.a3(b8?b7.l(0.5):B.bI,1.5)
c1=A.i(10)
c2=A.a([],s)
if(b8){c3=A.i(9)
c4=B.l.a5(c8.cx*4,0.25,1)
c2.push(A.iZ(c3,A.mF(A.C1(x,B.k3,c9,c9),c4),B.c0))}else c2.push(D.aB8)
c2.push(A.ea(4,A.u(c9,D.a0d,B.m,c9,c9,new A.w(b7,c9,c9,c9,c9,c9,B.at),c9,c9,c9,c9,B.ib,c9,c9,c9),c9,c9,c9,4,c9,c9))
b4=A.kF(A.bh(!1,b6,!0,A.u(c9,new A.cM(B.a2,c9,B.be,B.z,c2,c9),B.m,c9,c9,new A.w(B.h4,c9,c0,c1,c9,c9,B.q),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b4,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or select watermark logo",c9,c9,c9,c9,c9,c9)
b6=c8.k3
c0=b6?c9:c8.gaEI()
b6=b6?B.jT:B.xW
c1=c8.ch
if(c1!=null&&c1.length!==0)c1="Change Watermark Logo"
else c1=d7.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c0=A.a([A.c2(b6,A.c(c1,c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)],s)
if(b8){b6=A.a([],s)
if(B.d.aP(x,"data:"))b6.push(A.e7(E.ML,D.asz,c8.k3?c9:new C.czF(c8,x,d8),c9))
b8=c8.ch
if(b8!=null&&b8.length!==0)b6.push(A.e7(D.aTB,D.d5O,new C.czG(c8),c9))
B.h.B(c0,A.a([B.aG,A.bP(B.S,b6,B.b0,B.S,4,8)],s))}c0.push(B.aO)
b6=c8.ch
b8=b6!=null
if(b8&&b6.length!==0)c1="Custom watermark logo active"
else c1=d7.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(b8&&b6.length!==0)b6=A.G(d8).ax.a===B.ay?B.hN:B.c6
else if(d7.length!==0)b6=A.G(d8).ax.a===B.ay?B.tq:B.kM
else b6=A.G(d8).ax.a===B.ay?B.oD:B.hr
c0.push(A.c(c1,c9,c9,c9,c9,c9,A.z(c9,c9,b6,c9,c9,c9,c9,c9,c9,c9,c9,11,c9,c9,B.aX,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9))
c0=A.r(A.a([b4,B.dI,A.M(A.y(c0,B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
b4=g?b7:h
b6=A.i(6)
b8=B.l.L(c8.cx*100)
b4=A.r(A.a([D.d5v,B.ci,A.u(c9,A.c(""+b8+"%",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.w(b4,c9,c9,b6,c9,c9,B.q),c9,c9,c9,c9,B.h9,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a5(c8.cx,0.02,0.3)
b6=A.aEL(28,""+B.l.L(c8.cx*100)+"%",0.3,0.02,new C.czH(c8),b6)
b8=g?b7:h
c1=A.i(6)
c2=B.l.L(c8.cy*100)
b8=A.r(A.a([D.dig,B.ci,A.u(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.w(b8,c9,c9,c1,c9,c9,B.q),c9,c9,c9,c9,B.h9,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a5(c8.cy,0.4,1)
B.h.B(b3,A.a([B.ae,c0,B.ae,b4,b6,D.cxm,b8,A.aEL(12,""+B.l.L(c8.cy*100)+"%",1,0.4,new C.czI(c8),c1)],s))}d6=A.bZ(new A.R(B.ev,A.y(b3,B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.as(v,new A.aM(d6,1,B.U,-1)))
v=A.i(16)
if(j){k=t.C
if(k==null)k=t.k3}k=k.l(0.6)
j=g?b7:h
h=A.i(10)
j=A.u(c9,A.X(D.aRc,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.w(j,c9,c9,h,c9,c9,B.q),c9,c9,c9,c9,B.aP,c9,c9,c9)
h=A.c("Receipt Details & Policies",c9,c9,c9,c9,c9,a2?c9:a1.b5(B.w),c9,c9,c9)
if(a8)g=c9
else{g=t.ry
if(g==null){g=t.C
if(g==null)g=t.k3}g=a5.bl(g)}g=A.r(A.a([j,B.a4,A.M(A.y(A.a([h,A.c("Display toggles, student code of conduct and footer",c9,c9,B.W,c9,c9,g,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
h=u.h(0,d1)
j=A.fg(B.a8,!0,new C.czJ(c8),c9,D.d7k,D.d3T,h!==!1)
h=u.h(0,"Terms")
h=A.fg(B.a8,!0,new C.czK(c8),c9,D.d8s,D.d0F,h!==!1)
d=u.h(0,d2)
d=A.fg(B.a8,!0,new C.czL(c8),c9,D.dbR,D.dj8,d!==!1)
a0=u.h(0,"Logo")
a0=A.fg(B.a8,!0,new C.czN(c8),c9,D.d_u,D.d3I,a0!==!1)
u=u.h(0,"Contact")
u=A.fg(B.a8,!0,new C.czO(c8),c9,D.dk2,D.cZA,u!==!1)
a1=A.c("Custom Terms & Policies (Optional)",c9,c9,c9,c9,c9,b9?c9:e.b5(B.w),c9,c9,c9)
a2=A.bC(c9,B.ad,!1,c9,!0,B.z,c9,A.bF(),c8.y,c9,c9,c9,c9,c9,2,D.b6w,B.G,!0,c9,!0,c9,!1,c9,B.as,c9,c9,c9,c9,c9,c9,c9,c9,4,c9,c9,!1,"\u2022",c9,new C.czP(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.aa,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.M,c9,B.P,c9,c9,c9,c9)
v=A.bZ(new A.R(B.ev,A.y(A.a([g,B.ae,j,h,d,a0,u,B.eX,a1,B.aG,D.dhb,B.N,a2,B.R,A.c("Receipt Footer Note",c9,c9,c9,c9,c9,b9?c9:e.b5(B.w),c9,c9,c9),B.N,A.c0(c9,!1,c9,a6,D.b7h,c9,!1,c9,c9,c9,c9,c9,c9,2,c9,!1,new C.czQ(c8),c9,c9,c9,!1,c9,c9,B.M,c9,B.P,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.as(v,new A.aM(k,1,B.U,-1)))
u=(f?t.k2:a3).l(0.35)
t=A.i(12)
b7=A.X(B.dt,b7,c9,c9,c9,20)
d6=A.aH(new A.cK(B.oy,A.fz(A.a([w,B.R,i,B.R,d6,B.R,v,B.R,A.bZ(new A.R(B.aC,A.y(A.a([A.r(A.a([b7,B.D,A.c("Where Branding Elements Are Used",c9,c9,c9,c9,c9,b9?c9:e.b5(B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.af,c8.YA("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),c8.YA("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),c8.YA("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),c8.YA("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,u,c9,c9,c9,new A.as(t,B.F)),D.cKX],s),c9,c9,B.aC,c9,c9,!1),c9),c9,c9)
w=A.G(d8)
b5=A.a([new A.b5(0,B.ag,B.a0.l(0.08),B.vd,8)],b5)
v=c8.go?c9:c8.gaGo()
u=A.b3(c9,c9,c9,B.jS,c9,new A.as(A.i(12),B.F),c9,c9,c9)
t=c8.go
s=t?B.iP:B.ut
return A.cm(d4,c9,d6,A.em(!0,A.u(c9,A.bt(s,A.c(t?"Saving Template...":"Save Template Settings",c9,c9,c9,c9,c9,B.dV,c9,c9,c9),v,u),B.m,c9,c9,new A.w(w.at,c9,c9,c9,b5,c9,B.q),c9,c9,c9,c9,B.ns,c9,c9,c9),!0,!1,B.a8,!0,!0),!1,c9,c9)},
a0L(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.z(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.em5().$1$textStyle(v)
case"poppins":return A.Ei().$1$textStyle(v)
case"roboto_mono":return C.em6().$1$textStyle(v)
default:return C.em4().$1$textStyle(v)}},
oE(d,e,f){return this.a0L(d,null,e,null,f)},
bxH(d,e,f){return this.a0L(d,null,e,f,null)},
K1(d,e){return this.a0L(d,null,e,null,null)},
bxI(d,e,f){return this.a0L(null,d,e,null,f)},
aEY(d,e,f){var x=null,w=A.f0(d,x,x)
if(w==null)return A.bm(x,f,f)
return A.n6(B.a2,x,x,new C.cz0(f),B.dQ,e,x,f,w,x,x,!1,B.dT,f)},
aEX(d,e){return this.aEY(d,B.k3,e)},
YA(d,e){var x,w=null,v=this.c
v.toString
v=A.u(w,w,B.m,w,w,new A.w(A.G(v).ax.b,w,w,w,w,w,B.at),w,6,w,D.aKp,w,w,w,6)
x=this.c
x.toString
x=A.G(x)
return new A.R(B.i7,A.r(A.a([v,A.M(A.aDw(w,w,w,B.fW,w,w,!0,w,A.fY(A.a([A.fY(w,w,w,w,w,w,w,w,w,B.bT,d+": "),A.fY(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.M,w,w,B.cg,B.d_),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["au<~>()","S({background:u3?,backgroundColor:U?,color:U?,decoration:xZ?,decorationColor:U?,decorationStyle:J_?,decorationThickness:al?,fontFeatures:T<BO>?,fontSize:al?,fontStyle:Gs?,fontWeight:n5?,foreground:u3?,height:al?,letterSpacing:al?,locale:lg?,shadows:T<nZ>?,textBaseline:vT?,textStyle:S?,wordSpacing:al?})","Ah(no)","L(a0?)"])
C.bKD.prototype={
$1(d){var x=this.a
return this.b.$1(C.bKA(x.b,x.a.gOp()))},
$S(){return this.c.i("0/(no)")}}
C.bKE.prototype={
$1(d){var x=this.a
return C.bKA(x.b,x.a.gOp())},
$S:z+2}
C.bpF.prototype={
$0(){var $async$$0=A.j(function(b0,b1){switch(b0){case 2:s=v
x=s.pop()
break
case 1:t.push(b1)
x=u}for(;;)switch(x){case 0:a4=r.a
a5=null
a8=A
a9="plugins.flutter.io/firebase_storage/taskEvent/"
x=3
return A.cF(a4.f,$async$$0,w)
case 3:a6=new a8.x0(a9+b1,B.eA).a75()
u=5
g=new A.lS(A.ij(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cF(g.E(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.gZ()
p=D.cg2[J.k(q,"taskState")]
if(p===B.QO){a4.c=!0
o=A.cZ(J.k(q,"error"),f,e)
n=J.k(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.zm}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.k(o,"message")
m=new A.ov("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.N(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a11()
a0=new C.NG(d,a0,p,a0)
a2=$.dY()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.ar(A.b8("Future already completed"))
f.jJ(A.p_(m,null))}x=12
break}if(p===B.zm){a4.c=!0
a0=A.cZ(J.k(q,"snapshot"),f,e)
a1=$.a11()
j=new C.NG(d,a0,p,a0)
a0=$.dY()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.GD||p===B.GC||p===B.QN){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.zm}else a0=!1
x=a0?14:15
break
case 14:k=A.cZ(J.k(q,"snapshot"),f,e)
a5=J.k(k,"metadata")
a0=k
a1=$.a11()
a3=new C.NG(d,a0,p,a0)
a0=$.dY()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cF(A.jn(j),$async$$0,w)
case 16:case 15:if(p===B.GD){a4.c=!0
f=a4.d
if(f!=null){e=a4.x
e===$&&A.b()
a4=f.a
if((a4.a&30)!==0)A.ar(A.b8("Future already completed"))
a4.oq(e)}x=12
break}x=11
break
case 12:s.push(10)
x=9
break
case 8:s=[5]
case 9:u=5
x=17
return A.cF(g.aG(),$async$$0,w)
case 17:x=s.pop()
break
case 10:u=2
x=7
break
case 5:u=4
a7=t.pop()
i=A.ac(a7)
h=A.bl(a7)
C.dNv(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cF(null,0,w)
case 2:return A.cF(t.at(-1),1,w)}})
var x=0,w=A.t7($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.t9(w)},
$S:1874}
C.bpD.prototype={
$1(d){return d.iJ()},
$S:439}
C.bpE.prototype={
$1(d){return d.aG()},
$S:439}
C.bpG.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e2(x,y.i)},
$S:1876}
C.dhv.prototype={
$1(d){return C.l7(d.b,J.k(this.a,d.a))},
$S:186}
C.cyH.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cyI.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cyG.prototype={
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
n=A.bd(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.b_(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.b_(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.E(o.h(0,"watermarkUrl"))
n=A.bd(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.b_(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a5(n==null?0.08:n,0.02,0.4)
n=A.b_(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a5(n==null?0.88:n,0.1,0.98)
n=A.b_(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.E(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.E(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dui(A.E(o.h(0,"fontFamily")))
x=A.E(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d0("FF"+x,q,16)
p.fx=A.bu(B.l.a4(w,24)&255,B.l.a4(w,16)&255,B.l.a4(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.dZ(n,n.r,n.e,A.D(n).i("dZ<1>"));s.E();){r=s.d
if(o.ar(r))n.j(0,r,A.ii(o.h(0,r)))}p.Q=!1},
$S:0}
C.cyN.prototype={
$1(d){var x=null,w=A.a([A.c1(!1,x,x,x,!0,x,x,x,!0,x,x,D.aWI,x,x,x,x,new C.cyK(d),!1,x,x,x,x,x,x,x,x,D.d9X,x,x,x),A.c1(!1,x,x,x,!0,x,x,x,!0,x,x,D.b4D,x,x,x,x,new C.cyL(d),!1,x,x,x,x,x,x,x,x,B.GT,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c1(!1,x,x,x,!0,x,x,x,!0,x,x,D.aXc,x,x,x,x,new C.cyM(v,d),!1,x,x,x,x,x,x,x,x,D.dhW,x,x,x))
return A.em(!0,A.bP(B.S,w,B.b0,B.S,0,0),!0,!1,B.a8,!0,!0)},
$S:38}
C.cyK.prototype={
$0(){A.a4(this.a,!1).O(B.j9)
return null},
$S:0}
C.cyL.prototype={
$0(){A.a4(this.a,!1).O(B.jH)
return null},
$S:0}
C.cyM.prototype={
$0(){A.a4(this.b,!1).O(null)
var x=this.a
x.u(new C.cyJ(x))},
$S:0}
C.cyJ.prototype={
$0(){return this.a.as=null},
$S:0}
C.cyO.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cyP.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cyQ.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cyW.prototype={
$1(d){var x,w=null,v=A.a([A.c1(!1,w,w,w,!0,w,w,w,!0,w,w,B.Cv,w,w,w,w,new C.cyS(d),!1,w,w,w,w,w,w,w,w,B.Rg,w,w,w),A.c1(!1,w,w,w,!0,w,w,w,!0,w,w,B.xP,w,w,w,w,new C.cyT(d),!1,w,w,w,w,w,w,w,w,D.cYM,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c1(!1,w,w,w,!0,w,w,w,!0,w,w,D.b4h,w,w,w,w,new C.cyU(d),!1,w,w,w,w,w,D.dcx,w,w,D.d_U,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c1(!1,w,w,w,!0,w,w,w,!0,w,w,B.pb,w,w,w,w,new C.cyV(u,d),!1,w,w,w,w,w,w,w,w,D.d2g,w,w,w))
return A.em(!0,A.bP(B.S,v,B.b0,B.S,0,0),!0,!1,B.a8,!0,!0)},
$S:38}
C.cyS.prototype={
$0(){A.a4(this.a,!1).O("gallery")
return null},
$S:0}
C.cyT.prototype={
$0(){A.a4(this.a,!1).O("camera")
return null},
$S:0}
C.cyU.prototype={
$0(){A.a4(this.a,!1).O("use_library_logo")
return null},
$S:0}
C.cyV.prototype={
$0(){A.a4(this.b,!1).O(null)
var x=this.a
x.u(new C.cyR(x))},
$S:0}
C.cyR.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cyX.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cyY.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cyZ.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cz_.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cz2.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cz3.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cz1.prototype={
$1(d){return this.aVb(d)},
aVb(d){var x=0,w=A.o(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.l(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.m(v,w)}})
return A.n($async$$1,w)},
$S:217}
C.czz.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.avy(x)},
$S:1877}
C.czA.prototype={
$1(d){var x=this.a
return x.u(new C.czr(x))},
$S:7}
C.czr.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.czB.prototype={
$1(d){var x=this.a
return x.u(new C.czq(x,d))},
$S:2}
C.czq.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.czM.prototype={
$0(){var x=0,w=A.o(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k,j
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:m=s.a
l=m.gP().F($.aA(),y.T)
k=l==null?A.dg():l
m.u(new C.czo(m))
v=3
p=$.e
o=(p==null?$.e=$.J():p).D("[DEFAULT]")
A.C(o,$.a6(),!0)
p=A.a1(new A.I(o))
x=6
return A.d(new A.ni(p).Dk(k),$async$$0)
case 6:r=e
if(m.c!=null)s.b.K(y.q).f.a0(A.aS(null,null,null,B.V,B.a9,B.z,null,A.c("Synced counter to #"+B.d.eg(B.j.n(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.L,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
j=u.pop()
q=A.ac(j)
if(m.c!=null)s.b.K(y.q).f.a0(A.aS(null,null,null,null,null,B.z,null,A.c("Repair failed: "+A.q(q),null,null,null,null,null,null,null,null,null),null,B.L,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(m.c!=null)m.u(new C.czp(m))
x=t.pop()
break
case 5:return A.m(null,w)
case 1:return A.l(u.at(-1),w)}})
return A.n($async$$0,w)},
$S:1}
C.czo.prototype={
$0(){return this.a.id=!0},
$S:0}
C.czp.prototype={
$0(){return this.a.id=!1},
$S:0}
C.czR.prototype={
$1(d){var x=null,w=this.a,v=A.a3(w.fx.q(0,d)?B.B:B.am,3),u=w.fx.q(0,d)?A.a([new A.b5(1,B.ag,d.l(0.5),B.Z,8)],y.V):x,t=w.fx.q(0,d)?D.aVV:x
return A.fe(x,A.kf(t,x,B.bm,new A.w(d,x,v,x,u,x,B.at),B.jw,x,36,D.aK9,x,36),B.G,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.czn(w,d),x,x,x,x,x,x,!1,B.ce)},
$S:1878}
C.czn.prototype={
$0(){var x=this.a
return x.u(new C.cz5(x,this.b))},
$S:0}
C.cz5.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.czS.prototype={
$0(){var x=0,w=A.o(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.l(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b2S(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.u(new C.czm(u,t))
return A.m(null,w)}})
return A.n($async$$0,w)},
$S:1}
C.czm.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.czT.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.eX(x,x,x,A.c(d.b,x,x,x,x,x,w.bxI(v,12,u?B.w:B.aX),x,x,x),x,x,new C.czl(w,d),x,u,x,x,x)},
$S:1879}
C.czl.prototype={
$1(d){var x=this.a
x.u(new C.cz4(x,this.b))},
$S:2}
C.cz4.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.czU.prototype={
$1(d){var x=this.a
return x.u(new C.czk(x,d))},
$S:2}
C.czk.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.czV.prototype={
$0(){var x=0,w=A.o(y.H),v=[],u=this,t,s,r,q,p
var $async$$0=A.j(function(d,e){if(d===1)return A.l(e,w)
for(;;)switch(x){case 0:p=u.a
p.u(new C.czg(p))
try{r=p.as
r.toString
t=A.dtn(r,225)
p.u(new C.czh(p,t))
if(p.c!=null)u.b.K(y.q).f.a0(D.cLt)}catch(o){s=A.ac(o)
if(p.c!=null)u.b.K(y.q).f.a0(A.aS(null,null,null,null,null,B.z,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.L,null,null,null,null,null,null,null,null,null,null))}finally{if(p.c!=null)p.u(new C.czi(p))}return A.m(null,w)}})
return A.n($async$$0,w)},
$S:1}
C.czg.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.czh.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.czi.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.czW.prototype={
$0(){var x=this.a
return x.u(new C.czf(x))},
$S:0}
C.czf.prototype={
$0(){return this.a.as=null},
$S:0}
C.czX.prototype={
$1(d){var x=this.a
return x.u(new C.cze(x,d))},
$S:72}
C.cze.prototype={
$0(){return this.a.ax=A.yq(B.l.N(this.b,1))},
$S:0}
C.czC.prototype={
$1(d){var x=this.a
return x.u(new C.czd(x,this.b))},
$S:2}
C.czd.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.czD.prototype={
$1(d){var x=this.a
return x.u(new C.czc(x,d))},
$S:72}
C.czc.prototype={
$0(){return this.a.ay=A.yq(B.l.N(this.b,2))},
$S:0}
C.czE.prototype={
$1(d){var x=this.a
return x.u(new C.czb(x,d))},
$S:2}
C.czb.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.czF.prototype={
$0(){var x=0,w=A.o(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.l(e,w)
for(;;)switch(x){case 0:q=u.a
q.u(new C.czy(q))
try{t=A.dtn(u.b,225)
q.u(new C.cz9(q,t))
if(q.c!=null)u.c.K(y.q).f.a0(D.cNo)}catch(p){s=A.ac(p)
if(q.c!=null)u.c.K(y.q).f.a0(A.aS(null,null,null,null,null,B.z,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.L,null,null,null,null,null,null,null,null,null,null))}finally{if(q.c!=null)q.u(new C.cza(q))}return A.m(null,w)}})
return A.n($async$$0,w)},
$S:1}
C.czy.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cz9.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cza.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.czG.prototype={
$0(){var x=this.a
return x.u(new C.czx(x))},
$S:0}
C.czx.prototype={
$0(){return this.a.ch=null},
$S:0}
C.czH.prototype={
$1(d){var x=this.a
return x.u(new C.czw(x,d))},
$S:72}
C.czw.prototype={
$0(){return this.a.cx=A.yq(B.l.N(this.b,2))},
$S:0}
C.czI.prototype={
$1(d){var x=this.a
return x.u(new C.czv(x,d))},
$S:72}
C.czv.prototype={
$0(){return this.a.cy=A.yq(B.l.N(this.b,2))},
$S:0}
C.czJ.prototype={
$1(d){var x=this.a
return x.u(new C.czu(x,d))},
$S:2}
C.czu.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.czK.prototype={
$1(d){var x=this.a
return x.u(new C.czt(x,d))},
$S:2}
C.czt.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.czL.prototype={
$1(d){var x=this.a
return x.u(new C.czs(x,d))},
$S:2}
C.czs.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.czN.prototype={
$1(d){var x=this.a
return x.u(new C.czj(x,d))},
$S:2}
C.czj.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.czO.prototype={
$1(d){var x=this.a
return x.u(new C.cz8(x,d))},
$S:2}
C.cz8.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.czP.prototype={
$1(d){var x=this.a
return x.u(new C.cz7(x))},
$S:7}
C.cz7.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.czQ.prototype={
$1(d){var x=this.a
return x.u(new C.cz6(x))},
$S:7}
C.cz6.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cz0.prototype={
$3(d,e,f){var x=this.a
return A.bm(null,x,x)},
$S:1880};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"elK","E7",3)
var u
w(u=C.aj2.prototype,"gaEH","F6",0)
w(u,"gaEI","F7",0)
w(u,"gaGo","Kj",0)
w(u,"gbxJ","R0",0)
v(C,"em4",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$3$color$fontSize$height","$2$fontWeight$height","$3$color$fontSize$height","$1$fontFeatures"],["hN",function(){var t=null
return C.hN(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hN(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hN(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hN(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hN(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hN(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hN(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hN(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hN(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hN(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hN(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hN(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hN(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hN(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hN(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hN(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hN(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hN(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"em5",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$3$color$fontSize$height","$2$fontWeight$height","$3$color$fontSize$height","$1$fontFeatures"],["hO",function(){var t=null
return C.hO(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hO(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hO(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hO(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hO(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hO(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hO(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hO(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hO(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hO(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hO(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hO(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hO(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hO(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hO(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hO(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hO(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hO(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"em6",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$3$color$fontSize$height","$2$fontWeight$height","$3$color$fontSize$height","$1$fontFeatures"],["hT",function(){var t=null
return C.hT(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hT(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hT(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hT(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hT(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hT(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hT(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hT(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hT(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hT(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hT(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hT(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hT(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hT(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hT(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hT(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hT(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.U7,A.auM)
w(A.a0,[C.a9I,C.aFO,C.Ah,C.Ne,C.GW,C.UV,C.a6f,C.V_,C.a6l,C.a6g,C.beL])
w(A.mx,[C.bKD,C.bKE,C.bpD,C.bpE,C.bpG,C.dhv,C.cyN,C.cyW,C.cz1,C.czA,C.czB,C.czR,C.czT,C.czl,C.czU,C.czX,C.czC,C.czD,C.czE,C.czH,C.czI,C.czJ,C.czK,C.czL,C.czN,C.czO,C.czP,C.czQ,C.cz0])
x(C.aGw,C.aFO)
x(C.a7p,A.auP)
x(C.azP,A.xH)
x(C.bpC,A.aFP)
w(A.p4,[C.bpF,C.cyH,C.cyI,C.cyG,C.cyK,C.cyL,C.cyM,C.cyJ,C.cyO,C.cyP,C.cyQ,C.cyS,C.cyT,C.cyU,C.cyV,C.cyR,C.cyX,C.cyY,C.cyZ,C.cz_,C.cz2,C.cz3,C.czr,C.czq,C.czM,C.czo,C.czp,C.czn,C.cz5,C.czS,C.czm,C.cz4,C.czk,C.czV,C.czg,C.czh,C.czi,C.czW,C.czf,C.cze,C.czd,C.czc,C.czb,C.czF,C.czy,C.cz9,C.cza,C.czG,C.czx,C.czw,C.czv,C.czu,C.czt,C.czs,C.czj,C.cz8,C.cz7,C.cz6])
x(C.bpr,C.bpC)
x(C.NG,A.no)
x(C.zr,A.JC)
x(C.cuZ,A.XX)
x(C.HV,A.p6)
x(C.aj2,A.om)
x(C.czz,A.p5)})()
A.wo(b.typeUniverse,JSON.parse('{"aFO":{"au":["Ah"]},"aGw":{"au":["Ah"]},"azP":{"xH":[]},"NG":{"no":[]},"HV":{"ak":[],"x":[]},"aj2":{"ao":["HV"]}}'))
var y=(function rtii(){var x=A.aB
return{J:x("mw"),P:x("cN<hE?>"),U:x("cN<ad<f,@>?>"),I:x("ia<a0?>"),Q:x("q3"),L:x("ci"),r:x("bV"),D:x("kU"),g:x("N4"),Y:x("zr"),V:x("a5<b5>"),O:x("a5<U>"),R:x("a5<m6>"),p:x("a5<x>"),j:x("T<@>"),W:x("T<a0?>"),f:x("ad<@,@>"),E:x("W<U,x>"),K:x("a0"),N:x("f"),h:x("Ah"),i:x("no"),F:x("eh"),l:x("x"),M:x("bH<no>"),u:x("aR<no>"),q:x("pJ"),y:x("lS<@>"),v:x("a8"),z:x("@"),S:x("UV?"),w:x("GW?"),A:x("T<a0?>?"),n:x("ad<a0?,a0?>?"),X:x("a0?"),T:x("f?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.Ub=new C.cuZ()
D.aYf=new A.A(B.Cj,36,B.aL,null,null,null)
D.aB8=new A.dc(B.a2,null,null,D.aYf,null)
D.aZT=new A.A(B.Z8,36,B.aL,null,null,null)
D.aBz=new A.dc(B.a2,null,null,D.aZT,null)
D.aHI=new A.m_(28,null,null,null,null,null)
D.aK9=new A.ai(0,0,10,0)
D.aKp=new A.ai(0,5,8,0)
D.aRc=new A.a2(62848,"MaterialIcons",null,!1)
D.aSR=new A.a2(983528,"MaterialIcons",null,!1)
D.aTB=new A.A(B.p6,16,B.bw,null,null,null)
D.aVV=new A.A(B.nI,18,B.B,null,null,null)
D.aPG=new A.a2(57648,"MaterialIcons",null,!1)
D.aWI=new A.A(D.aPG,null,null,null,null,null)
D.aXc=new A.A(B.Ls,null,B.a7,null,null,null)
D.aXd=new A.A(B.u8,18,null,null,null,null)
D.a0d=new A.A(B.Lt,10,B.B,null,null,null)
D.b_q=new A.A(B.ZV,null,null,null,null,null)
D.b4h=new A.A(B.ud,null,B.bw,null,null,null)
D.aQ7=new A.a2(58554,"MaterialIcons",null,!1)
D.b4D=new A.A(D.aQ7,null,null,null,null,null)
D.b6w=new A.aV(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.aPU=new A.a2(58044,"MaterialIcons",null,!1)
D.aVQ=new A.A(D.aPU,null,null,null,null,null)
D.b7h=new A.aV(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aVQ,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.b8o=new C.zr(0,"paused")
D.b8p=new C.zr(1,"running")
D.b8q=new C.zr(2,"success")
D.b8r=new C.zr(3,"canceled")
D.b8s=new C.zr(4,"error")
D.bWx=x([D.b8o,D.b8p,D.b8q,D.b8r,D.b8s],A.aB("a5<zr>"))
D.cF7=new A.bk(-12,"-12\xb0 (Authentic)")
D.cF4=new A.bk(0,"0\xb0 (Straight)")
D.cEK=new A.bk(-20,"-20\xb0 (Tilt)")
D.cEE=new A.bk(12,"+12\xb0 (Right)")
D.bYJ=x([D.cF7,D.cF4,D.cEK,D.cEE],A.aB("a5<+(al,f)>"))
D.cg2=x([B.QN,B.GC,B.GD,B.zm,B.QO],A.aB("a5<Di>"))
D.aMf=new A.ai(4,0,0,8)
D.d8I=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.kB,null,null,null,null,null,null,null,null)
D.cxm=new A.R(D.aMf,D.d8I,null)
D.cKX=new A.cS(null,120,null,null)
D.d1l=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cLt=new A.bJ(D.d1l,B.V,null,null,null,null,null,null,null,null,null,null,null,B.L,!1,null,null,null,B.z,null)
D.dhv=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cLV=new A.bJ(D.dhv,B.V,null,null,null,null,null,null,B.a9,null,null,null,null,B.L,!1,null,null,null,B.z,null)
D.dgN=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cNo=new A.bJ(D.dgN,B.V,null,null,null,null,null,null,null,null,null,null,null,B.L,!1,null,null,null,B.z,null)
D.cYM=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.cZA=new A.h("Show Helpline & Email",null,B.ip,null,null,null,null,null,null,null,null)
D.cZB=new A.h("Stamp Rotation Angle",null,B.jj,null,null,null,null,null,null,null,null)
D.d_u=new A.h("Renders transparent high-res logo alongside title",null,B.cQ,null,null,null,null,null,null,null,null)
D.d_U=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d0F=new A.h("Show Terms & Conditions",null,B.ip,null,null,null,null,null,null,null,null)
D.d2b=new A.h("Presets: ",null,B.pT,null,null,null,null,null,null,null,null)
D.d2g=new A.h("Remove Custom Watermark",null,B.jW,null,null,null,null,null,null,null,null)
D.d38=new A.h("Background Watermark Logo",null,B.hG,null,null,null,null,null,null,null,null)
D.d3I=new A.h("Show Library Logo in Header",null,B.ip,null,null,null,null,null,null,null,null)
D.d3T=new A.h("Show Allocated Seat & Hall",null,B.ip,null,null,null,null,null,null,null,null)
D.d4A=new A.h("A4 Full Sheet",null,B.GM,null,null,null,null,null,null,null,null)
D.d5v=new A.h("Watermark Faintness / Opacity",null,B.jj,null,null,null,null,null,null,null,null)
D.cR0=new A.S(!0,B.bw,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.d5O=new A.h("Revert to Main Logo",null,D.cR0,null,null,null,null,null,null,null,null)
D.d7k=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cQ,null,null,null,null,null,null,null,null)
D.d8s=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cQ,null,null,null,null,null,null,null,null)
D.d9y=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.e3,null,null,null,null,null,null,null,null)
D.d9X=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.da3=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.ip,null,null,null,null,null,null,null,null)
D.dbR=new A.h("Includes authorized signature line below the official seal",null,B.cQ,null,null,null,null,null,null,null,null)
D.dcx=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.ddn=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.asz=new A.h("Auto-Remove Paper Background",null,B.bN,null,null,null,null,null,null,null,null)
D.dfH=new A.h("Remove Stamp",null,B.Rb,null,null,null,null,null,null,null,null)
D.dhb=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.pT,null,null,null,null,null,null,null,null)
D.dhW=new A.h("Remove Stamp",null,B.jW,null,null,null,null,null,null,null,null)
D.dig=new A.h("Watermark Size / Coverage",null,B.jj,null,null,null,null,null,null,null,null)
D.dj8=new A.h("Show Authorized Signatory Line",null,B.ip,null,null,null,null,null,null,null,null)
D.dk2=new A.h("Prints official helpline and reception email under title",null,B.cQ,null,null,null,null,null,null,null,null)
D.dkg=new A.h("Stamp Size / Scale",null,B.jj,null,null,null,null,null,null,null,null)
D.dml=A.cc("U7")
D.dmJ=A.cc("a9I")
D.dmR=A.cc("Ah")})();(function staticFields(){$.dsT=A.H(y.N,A.aB("U7"))
$.e3L=A.H(y.N,A.aB("a7p"))
$.dFS=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"etb","dyZ",()=>new C.beL(B.d.gcJ("")?".":""))})()};
(a=>{a["KQqVWo1QqDxZiqv13SpA3OCi1wI="]=a.current})($__dart_deferred_initializers__);