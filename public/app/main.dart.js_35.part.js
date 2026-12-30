((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
egL(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.e1e("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.e1e("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.c.aL(s,"gs://"))w=B.c.hP(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dHC.aq(v)){t=$.dHC.h(0,v)
t.toString
return t}u=new C.VJ(d,w,t,"plugins.flutter.io/firebase_storage")
$.dHC.j(0,v,u)
return u},
e1e(d){throw A.w(A.egB("no-bucket",d,"firebase_storage",null))},
abr(d,e){A.C(e,$.dFc(),!0)
return new C.abq(e,d)},
bOC(d,e){A.C(e,$.a2J(),!0)
return new C.B_(e,d)},
VJ:function VJ(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
abq:function abq(d,e){this.a=d
this.b=e},
aHR:function aHR(){},
bOF:function bOF(d,e,f){this.a=d
this.b=e
this.c=f},
bOG:function bOG(d){this.a=d},
aIF:function aIF(d,e){this.a=d
this.b=e},
B_:function B_(d,e){this.a=d
this.b=e},
ejm(d){return new C.Wz(d.a,d.b,d.c,d.d,d.e,d.f)},
a9b:function a9b(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dUY(d,e){var x=A.dJ9(e),w=$.dFc()
x=new C.aBR(x,d)
$.dS().j(0,x,w)
return x},
aBR:function aBR(d,e){this.a=d
this.b=e},
ejo(d,e,f,g,h){var x,w,v=e.b
v=$.dNR().a8x(new C.OD(e.ghA().a.a,null,v),new C.HV(v,f,"putData"),g,C.ejm(h),d)
x=$.dFe()
w=new C.bsU(v,e)
$.dS().j(0,w,x)
w.b9A(d,e,f,v)
return w},
bt4:function bt4(){},
bt7:function bt7(d,e){this.a=d
this.b=e},
bt5:function bt5(){},
bt6:function bt6(){},
bt8:function bt8(d){this.a=d},
bsU:function bsU(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
ejq(d,e,f){var x=$.a2J(),w=new C.P8(d,f,e,f)
$.dS().j(0,w,x)
return w},
P8:function P8(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
e0i(d,e,f){var x,w,v,u=null
if(d==null)throw A.w(A.lS("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aS(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bg(w)
v=A.Q(x.h(d,1))
throw A.w(A.lS(w,x.h(d,2),v,u))}else if(x.gc8(d)&&x.h(d,0)==null)throw A.w(A.lS("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.db(d)},
lI(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.a8(d)===J.a8(e)&&A.HJ(d,0,y.z).he(0,new C.duX(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gH(d)!==e.gH(e))return!1
for(x=d.geQ(),x=x.gae(x);x.G();){w=x.ga1()
u=e.geQ()
u=u.gae(u)
t=w.a
for(;;){if(!u.G()){v=!1
break}s=u.ga1()
if(C.lI(t,s.a))if(C.lI(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
F6(d){var x,w,v
if(y.j.b(d))return A.bv(J.eM(d,C.eCu(),y.X))
if(y.f.b(d)){for(x=d.geQ(),x=x.gae(x),w=0;x.G();){v=x.ga1()
w+=(C.F6(v.a)*31^C.F6(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gK(9221120237041091e3)
if(x&&d===0)return B.j.gK(0)
return J.aN(d)},
duX:function duX(d){this.a=d},
A4:function A4(d,e){this.a=d
this.b=e},
OD:function OD(d,e,f){this.a=d
this.b=e
this.c=f},
HV:function HV(d,e,f){this.a=d
this.b=e
this.c=f},
Wu:function Wu(d){this.a=d},
a82:function a82(d,e){this.a=d
this.b=e},
Wz:function Wz(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a88:function a88(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a83:function a83(d,e,f){this.a=d
this.b=e
this.c=f},
cEc:function cEc(){},
bi0:function bi0(d){this.b=d},
eme(){return new C.J_(null)},
J_:function J_(d){this.a=d},
akM:function akM(d,e,f,g,h){var _=this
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
cIy:function cIy(d){this.a=d},
cIz:function cIz(d){this.a=d},
cIx:function cIx(d,e){this.a=d
this.b=e},
cIE:function cIE(d){this.a=d},
cIB:function cIB(d){this.a=d},
cIC:function cIC(d){this.a=d},
cID:function cID(d,e){this.a=d
this.b=e},
cIA:function cIA(d){this.a=d},
cIF:function cIF(d){this.a=d},
cIG:function cIG(d,e){this.a=d
this.b=e},
cIH:function cIH(d){this.a=d},
cIN:function cIN(d,e){this.a=d
this.b=e},
cIJ:function cIJ(d){this.a=d},
cIK:function cIK(d){this.a=d},
cIL:function cIL(d){this.a=d},
cIM:function cIM(d,e){this.a=d
this.b=e},
cII:function cII(d){this.a=d},
cIO:function cIO(d,e){this.a=d
this.b=e},
cIP:function cIP(d){this.a=d},
cIQ:function cIQ(d,e){this.a=d
this.b=e},
cIR:function cIR(d){this.a=d},
cIU:function cIU(d){this.a=d},
cIV:function cIV(d){this.a=d},
cIT:function cIT(d){this.a=d},
cJr:function cJr(d){this.a=d},
cJs:function cJs(d){this.a=d},
cJL:function cJL(d){this.a=d},
cJK:function cJK(d,e){this.a=d
this.b=e},
cIY:function cIY(d){this.a=d},
cJt:function cJt(d){this.a=d},
cJj:function cJj(d){this.a=d},
cJE:function cJE(d){this.a=d},
cJi:function cJi(d,e){this.a=d
this.b=e},
cJM:function cJM(d,e){this.a=d
this.b=e},
cJg:function cJg(d){this.a=d},
cJh:function cJh(d){this.a=d},
cJN:function cJN(d){this.a=d},
cJf:function cJf(d,e){this.a=d
this.b=e},
cIX:function cIX(d,e){this.a=d
this.b=e},
cJO:function cJO(d,e){this.a=d
this.b=e},
cJe:function cJe(d,e){this.a=d
this.b=e},
cJP:function cJP(d){this.a=d},
cJd:function cJd(d,e){this.a=d
this.b=e},
cIW:function cIW(d,e){this.a=d
this.b=e},
cJQ:function cJQ(d){this.a=d},
cJc:function cJc(d,e){this.a=d
this.b=e},
cJR:function cJR(d,e){this.a=d
this.b=e},
cJ8:function cJ8(d){this.a=d},
cJ9:function cJ9(d,e){this.a=d
this.b=e},
cJb:function cJb(d){this.a=d},
cJS:function cJS(d){this.a=d},
cJ7:function cJ7(d){this.a=d},
cJu:function cJu(d){this.a=d},
cJ6:function cJ6(d,e){this.a=d
this.b=e},
cJv:function cJv(d,e){this.a=d
this.b=e},
cJ5:function cJ5(d,e){this.a=d
this.b=e},
cJw:function cJw(d){this.a=d},
cJ4:function cJ4(d,e){this.a=d
this.b=e},
cJx:function cJx(d){this.a=d},
cJ3:function cJ3(d,e){this.a=d
this.b=e},
cJy:function cJy(d,e,f){this.a=d
this.b=e
this.c=f},
cJ0:function cJ0(d){this.a=d},
cJ1:function cJ1(d,e){this.a=d
this.b=e},
cJ2:function cJ2(d){this.a=d},
cJz:function cJz(d){this.a=d},
cJq:function cJq(d){this.a=d},
cJA:function cJA(d){this.a=d},
cJp:function cJp(d,e){this.a=d
this.b=e},
cJB:function cJB(d){this.a=d},
cJo:function cJo(d,e){this.a=d
this.b=e},
cJC:function cJC(d){this.a=d},
cJn:function cJn(d,e){this.a=d
this.b=e},
cJD:function cJD(d){this.a=d},
cJm:function cJm(d,e){this.a=d
this.b=e},
cJF:function cJF(d){this.a=d},
cJl:function cJl(d,e){this.a=d
this.b=e},
cJG:function cJG(d){this.a=d},
cJk:function cJk(d,e){this.a=d
this.b=e},
cJH:function cJH(d){this.a=d},
cJa:function cJa(d,e){this.a=d
this.b=e},
cJI:function cJI(d){this.a=d},
cJ_:function cJ_(d){this.a=d},
cJJ:function cJJ(d){this.a=d},
cIZ:function cIZ(d){this.a=d},
cIS:function cIS(d){this.a=d},
e1H(d,e){if(!y.L.b(d)||!(d instanceof A.qZ))A.oV(d,e)
A.oV(new A.of("firebase_storage",d.b,d.a,null),e)},
ezz(d,e,f){var x=A.pt(d,e),w=new A.aV($.b2,f.i("aV<0>"))
w.nm(x)
return w},
hC(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.Lw(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.L([B.rl,new A.c_("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.o8,new A.c_("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.o9,new A.c_("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.oa,new A.c_("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.ob,new A.c_("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.oc,new A.c_("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.od,new A.c_("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.pp,new A.c_("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.rs,new A.c_("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xP,new A.c_("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.rm,new A.c_("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.rn,new A.c_("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.ro,new A.c_("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.rp,new A.c_("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.rq,new A.c_("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.rr,new A.c_("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.uz,new A.c_("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xQ,new A.c_("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hD(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.Lw(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.L([B.rl,new A.c_("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.o8,new A.c_("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.o9,new A.c_("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.oa,new A.c_("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.ob,new A.c_("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.oc,new A.c_("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.od,new A.c_("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.pp,new A.c_("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.rs,new A.c_("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xP,new A.c_("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.rm,new A.c_("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.rn,new A.c_("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.ro,new A.c_("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.rp,new A.c_("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.rq,new A.c_("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.rr,new A.c_("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.uz,new A.c_("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xQ,new A.c_("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
hI(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.Lw(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.L([B.rl,new A.c_("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.o8,new A.c_("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.o9,new A.c_("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.oa,new A.c_("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.ob,new A.c_("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.oc,new A.c_("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.od,new A.c_("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xP,new A.c_("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.rm,new A.c_("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.rn,new A.c_("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.ro,new A.c_("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.rp,new A.c_("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.rq,new A.c_("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.rr,new A.c_("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[13],C)
D=c[80]
E=c[70]
C.VJ.prototype={
t(d,e){if(e==null)return!1
return e instanceof C.VJ&&e.d.a.a===this.d.a.a&&e.e===this.e},
gK(d){return A.aP(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.duJ.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.abq.prototype={
gdm(){return B.h.gak(this.a.a.a.split("/"))},
bNu(d){var x,w
if(d.e!=null)return d
x=B.h.gak(this.a.a.a.split("/"))
w=$.dFl().aqb(x,null)
if(w==null)return d
return new A.Zj(d.a,d.b,d.c,d.d,w,d.f)},
t(d,e){if(e==null)return!1
return e instanceof C.abq&&e.a.a.a===this.a.a.a&&e.b.t(0,this.b)},
gK(d){return A.aP(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dv7.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aHR.prototype={
p5(d,e){return this.bQq(d,e)},
cp(d){return this.p5(d,null)},
bQq(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$p5=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHP().p5(d,e),$async$p5)
case 3:v=C.bOC(u.b,t.gPf())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$p5,w)},
eF(d,e,f){return this.a.gHP().eF(new C.bOF(this,d,f),e,f)},
bv(d,e){return this.eF(d,null,e)},
ja(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$ja=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHP().ja(d),$async$ja)
case 3:v=C.bOC(u.b,t.gPf())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$ja,w)},
h0(d,e){return this.a.gHP().bv(new C.bOG(this),y.h).h0(d,e)},
f_(d){return this.h0(d,null)},
$iaq:1}
C.aIF.prototype={}
C.B_.prototype={
t(d,e){var x,w
if(e==null)return!1
if(e instanceof C.B_){x=e.b
w=this.b
x=C.abr(x,e.a.gL()).t(0,C.abr(w,this.a.gL()))&&x.t(0,w)}else x=!1
return x},
gK(d){var x=this.b
return A.aP(x,C.abr(x,this.a.gL()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dvf.p(0)+"(ref: "+C.abr(this.b,x.gL()).p(0)+", state: "+x.gbm().p(0)+")"}}
C.a9b.prototype={
aQA(d,e){var x,w=d.a.a+"|"+e,v=$.ejl,u=v.h(0,w)
if(u==null){u=$.b17()
x=new C.a9b(12e4,6e5,6e5,d,e)
$.dS().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
asy(d){return C.dUY(this,d)}}
C.aBR.prototype={
gc3k(){var x=this.b
return new C.OD(x.ghA().a.a,null,x.b)},
gc3l(){var x=this.a.a
return new C.HV(this.b.b,x,B.h.gak(x.split("/")))},
v_(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$v_=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dNR().a8w(s.gc3k(),s.gc3l()),$async$v_)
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
p=A.bm(n)
C.e1H(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$v_,w)},
arV(d,e){var x=$.dUU
$.dUU=x+1
return C.ejo(x,this.b,this.a.a,d,e)}}
C.bt4.prototype={
b9A(d,e,f,g){var x=this,w=new C.bt7(x,f).$0()
x.e=A.ib(w,new C.bt5(),new C.bt6(),A.I(w).i("aR.T"))
x.x=C.ejq(x.w,B.Hj,A.L(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gPf(){var x=this.x
x===$&&A.b()
return x},
gHP(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHP=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.ea(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.ezz(t,A.q8(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gak(0).cp(new C.bt8(u))
t=u.d
v=(t==null?u.d=new A.bN(new A.aV($.b2,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHP,w)}}
C.bsU.prototype={}
C.P8.prototype={
gL(){return C.dUY(this.c,this.d.h(0,"path"))}}
C.A4.prototype={
W(){return"InternalStorageTaskState."+this.b}}
C.OD.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.OD)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lI(x.a,e.a)&&C.lI(x.b,e.b)&&C.lI(x.c,e.c)},
gK(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F6(w)}}
C.HV.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.HV)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lI(x.a,e.a)&&C.lI(x.b,e.b)&&C.lI(x.c,e.c)},
gK(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F6(w)},
gdm(){return this.c}}
C.Wu.prototype={
t(d,e){if(e==null)return!1
if(!(e instanceof C.Wu)||A.af(e)!==A.af(this))return!1
if(this===e)return!0
return C.lI(this.a,e.a)},
gK(d){var x=[A.af(this)]
B.h.B(x,[this.a])
return C.F6(x)}}
C.a82.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a82)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lI(x.a,e.a)&&C.lI(x.b,e.b)},
gK(d){var x=[A.af(this)]
B.h.B(x,[this.a,this.b])
return C.F6(x)}}
C.Wz.prototype={
RJ(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.Wz)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lI(x.a,e.a)&&C.lI(x.b,e.b)&&C.lI(x.c,e.c)&&C.lI(x.d,e.d)&&C.lI(x.e,e.e)&&C.lI(x.f,e.f)},
gK(d){var x=[A.af(this)]
B.h.B(x,this.RJ())
return C.F6(x)}}
C.a88.prototype={
RJ(){var x=this
return[x.a,x.b,x.c,x.d]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a88)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lI(x.a,e.a)&&C.lI(x.b,e.b)&&C.lI(x.c,e.c)&&C.lI(x.d,e.d)},
gK(d){var x=[A.af(this)]
B.h.B(x,this.RJ())
return C.F6(x)}}
C.a83.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a83)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lI(x.a,e.a)&&C.lI(x.b,e.b)&&C.lI(x.c,e.c)},
gK(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F6(w)}}
C.cEc.prototype={
cU(d,e){var x=this
if(A.fq(e)){d.cS(4)
d.yc(e)}else if(e instanceof C.A4){d.cS(129)
x.cU(d,e.a)}else if(e instanceof C.OD){d.cS(130)
x.cU(d,[e.a,e.b,e.c])}else if(e instanceof C.HV){d.cS(131)
x.cU(d,[e.a,e.b,e.c])}else if(e instanceof C.Wu){d.cS(132)
x.cU(d,[e.a])}else if(e instanceof C.a82){d.cS(133)
x.cU(d,[e.a,e.b])}else if(e instanceof C.Wz){d.cS(134)
x.cU(d,e.RJ())}else if(e instanceof C.a88){d.cS(135)
x.cU(d,e.RJ())}else if(e instanceof C.a83){d.cS(136)
x.cU(d,[e.a,e.b,e.c])}else x.Bc(d,e)},
ne(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.cP(p.er(e))
return x==null?null:D.c_M[x]
case 130:w=p.er(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bg(u)
t=A.Q(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.OD(u,t,A.bg(w))
case 131:w=p.er(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bg(u)
t=v.h(w,1)
t.toString
A.bg(t)
w=v.h(w,2)
w.toString
return new C.HV(u,t,A.bg(w))
case 132:w=p.er(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.Wu(w==null?null:w.hR(0,y.T,y.X))
case 133:w=p.er(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
return new C.a82(A.cw(u),A.Q(v.h(w,1)))
case 134:w=p.er(e)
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
v=w.hR(0,v,v)
w=v}return new C.Wz(u,t,s,r,q,w)
case 135:w=p.er(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.cw(u)
t=y.S.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a88(u,t,s,A.cw(w))
case 136:w=p.er(e)
w.toString
v=y.W
v.a(w)
u=J.aS(w)
t=u.h(w,0)
t.toString
s=y.x
t=J.jo(v.a(t),s)
r=A.Q(u.h(w,1))
w=u.h(w,2)
w.toString
return new C.a83(t,r,J.jo(v.a(w),s))
default:return p.EG(d,e)}}}
C.bi0.prototype={
a8w(d,e){return this.c4n(d,e)},
c4n(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8w=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.i7(t,D.Vc,null,y.I).hh([d,e]),$async$a8w)
case 3:s=r.e0i(q.a(g),t,!1)
s.toString
v=A.bg(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8w,w)},
a8x(d,e,f,g,h){return this.c4o(d,e,f,g,h)},
c4o(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8x=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.i7(t,D.Vc,null,y.I).hh([d,e,f,g,h]),$async$a8x)
case 3:s=r.e0i(q.a(j),t,!1)
s.toString
v=A.bg(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8x,w)}}
C.J_.prototype={
a9(){var x=A.L(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.aA()
return new C.akM(x,new A.az(new A.aW("REC",B.al,B.ag),w),new A.az(B.au,w),new A.az(new A.aW("Thank you for your payment! \ud83d\udcda",B.al,B.ag),w),B.kq)}}
C.akM.prototype={
aw(){this.aG()
this.Kk()},
u(){var x=this,w=x.x,v=w.U$=$.aA()
w.a_$=0
w=x.y
w.U$=v
w.a_$=0
w=x.z
w.U$=v
w.a_$=0
x.aA()},
Kk(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$Kk=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gL()
k=$.aC()
j=y.T
i=l.D(k,j)
if(i==null||i.length===0){p=l.D($.c1(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h4(B.kv,null,y.z),$async$Kk)
case 5:if(r.c==null){x=1
break}k=l.D(k,j)
if(k==null){l=l.D($.c1(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.d7():o
case 4:if(i.length===0){r.q(new C.cIy(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.H():l).C("[DEFAULT]")
A.C(n,$.a5(),!0)
x=10
return A.d(A.a0(new A.G(n)).n("libraries").v(i).n("settings").v("receipt_template").V(),$async$Kk)
case 10:q=e
if(q.gaN()&&r.c!=null){l=q.F()
r.ayi(l==null?A.J(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.q(new C.cIz(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kk,w)},
ayi(d){this.q(new C.cIx(this,d))},
KC(d,e,f){return this.bBU(d,e,f)},
bBU(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$KC=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.Th(f)
if(s!=null){r=s
if(r.gbQ()>300||r.gb5()>300){p=r
o=r.gbQ()>=r.gb5()?300:null
r=A.Fe(p,r.gb5()>r.gbQ()?300:null,B.yB,o)}k=new Uint8Array(A.cD(A.b0w(r,9)))
if(J.a8(k)>102400){r=A.Fe(r,220,B.yB,220)
k=new Uint8Array(A.cD(A.b0w(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.H():p).C("[DEFAULT]")
A.C(m,$.a5(),!0)
p=C.egL(new A.G(m))
o=p.c
if(o==null){o=$.dHB
if(o==null){o=$.b17()
l=new C.a9b(12e4,6e5,6e5,null,"")
$.dS().j(0,l,o)
$.dHB=l
o=l}o=p.c=o.aQA(p.d,p.e)}p=C.abr(p,o.asy("/"))
o=p.a
q=C.abr(p.b,o.b.asy(o.a.bQH("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.arV(p,o.bNu(new A.Zj(null,null,null,null,"image/png",null)))
A.C(o,$.dFe(),!0)
x=7
return A.d(new C.aIF(o,l),$async$KC)
case 7:x=8
return A.d(q.a.v_(),$async$KC)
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
v="data:image/png;base64,"+B.eW.gjR().by(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KC,w)},
Fs(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Fs=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gL()
f=g.D($.aC(),y.T)
if(f==null){g=g.D($.c1(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.d7():i
if(J.a8(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dJ(null,new C.cIE(r),g,!1,null,!0,!1,y.g),$async$Fs)
case 3:p=a0
if(p==null){x=1
break}r.q(new C.cIF(r))
$.j3=!0
u=5
o=new A.HG()
x=8
return A.d(o.WK(80,800,p),$async$Fs)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ko(),$async$Fs)
case 9:m=a0
l=A.bmN(m,220)
x=10
return A.d(r.KC(q,"stamp",l),$async$Fs)
case 10:k=a0
if(r.c!=null){r.q(new C.cIG(r,k))
g=r.c
g.toString
A.b34(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ae(e)
g=r.c
if(g!=null)A.M8(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.j3=!1
$.mI=null
A.rZ()
if(r.c!=null)r.q(new C.cIH(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fs,w)},
Ft(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Ft=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gL()
d=e.D($.aC(),y.T)
if(d==null){d=e.D($.c1(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.d7():i
if(J.a8(q)===0){x=1
break}e=e.D($.c1(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dJ(null,new C.cIN(r,h),e,!1,null,!0,!1,y.N),$async$Ft)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.c.aL(h,"data:image")||h.length>2000)e.a=r.adI(h,250)
if(r.c!=null){r.q(new C.cIO(e,r))
e=r.c
e.toString
A.b34(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.ju:B.k2
r.q(new C.cIP(r))
$.j3=!0
u=5
o=new A.HG()
x=8
return A.d(o.WK(80,800,p),$async$Ft)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ko(),$async$Ft)
case 9:m=a2
l=A.bmN(m,235)
x=10
return A.d(r.KC(q,"watermark",l),$async$Ft)
case 10:k=a2
if(r.c!=null){r.q(new C.cIQ(r,k))
e=r.c
e.toString
A.b34(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ae(a0)
e=r.c
if(e!=null)A.M8(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.j3=!1
$.mI=null
A.rZ()
if(r.c!=null)r.q(new C.cIR(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Ft,w)},
adI(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.c.m(d,",")?d.split(",")[1]:d
r=J.vB(x)
r=A.aB(r,"\n","")
w=A.aB(r,"\r","")
v=B.fT.by(w)
u=A.Th(v)
if(u==null)return d
t=u
if(t.gbQ()>e||t.gb5()>e){r=t
q=t.gbQ()>=t.gb5()?e:null
t=A.Fe(r,t.gb5()>t.gbQ()?e:null,B.yB,q)}s=new Uint8Array(A.cD(A.b0w(t,9)))
if(J.a8(s)>61440){t=A.Fe(t,180,B.yB,180)
s=new Uint8Array(A.cD(A.b0w(t,9)))}r=s
r=B.eW.gjR().by(r)
return"data:image/png;base64,"+r}catch(p){return d}},
KS(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3
var $async$KS=A.j(function(a4,a5){if(a4===1){t.push(a5)
x=u}for(;;)switch(x){case 0:a0=r.gL()
a1=a0.D($.aC(),y.T)
if(a1==null||a1.length===0){j=a0.D($.c1(),y.P).gA()
i=j==null?null:j.a
a1=i==null?A.d7():i}if(a1.length===0){x=1
break}r.q(new C.cIU(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.c.aL(q,"data:image")||q.length>2000){q=r.adI(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.c.aL(p,"data:image")||p.length>2000){p=r.adI(p,512)
r.as=p}if(p.length>256e3){p=""
r.as=null}}h=B.c.l(r.x.a.a)
o=h.length===0?"REC":h
j=y.N
g=y.z
n=A.cQ(r.w,j,g)
J.K(n,"prefix",o)
J.K(n,"resetOnFinancialYear",r.k1)
J.K(n,"customTerms",B.c.l(r.y.a.a))
J.K(n,"footerText",B.c.l(r.z.a.a))
f=p
if(f==null)f=""
J.K(n,"stampUrl",f)
J.K(n,"stampEnabled",r.at)
J.K(n,"stampRotation",r.ax)
J.K(n,"stampScale",r.ay)
f=q
if(f==null)f=""
J.K(n,"watermarkUrl",f)
J.K(n,"watermarkEnabled",r.CW)
J.K(n,"watermarkOpacity",r.cx)
J.K(n,"watermarkScale",r.cy)
J.K(n,"headerFontSize",r.db)
J.K(n,"receiptStyle",r.dx)
J.K(n,"pageSize",r.dy)
J.K(n,"fontFamily",r.fr)
J.K(n,"primaryColor",B.c.bs(B.c.dT(B.j.it(r.fx.S(),16),8,"0"),2).toUpperCase())
m=n
n=$.f
e=(n==null?$.f=$.H():n).C("[DEFAULT]")
A.C(e,$.a5(),!0)
n=A.a0(new A.G(e)).n("libraries").v(a1).n("settings").v("receipt_template")
l=A.cQ(m,j,g)
g=$.aH().a8()
J.K(l,"updatedAt",new A.ab(g,g))
g=A.cY(!0)
l=A.dj(l)
l.toString
x=7
return A.d(n.a.ba(l,g),$async$KS)
case 7:u=9
x=12
return A.d(A.bY(),$async$KS)
case 12:k=a5
x=13
return A.d(k.b_("String","cached_receipt_template_"+a1,B.bI.j1(m,null)),$async$KS)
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
a0.bX($.a2U())
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cRP)
s.push(6)
x=5
break
case 4:u=3
a3=t.pop()
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cRe)
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.q(new C.cIV(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KS,w)},
S3(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8
var $async$S3=A.j(function(a9,b0){if(a9===1){u.push(b0)
x=v}for(;;)switch(x){case 0:e=t.gL().D($.c1(),y.P).gA()
d=e==null?A.dIm(4280171146,"Station Road, City Centre","","","",B.z2,"","+91 9800000000",new A.ag(Date.now(),0,!1),"",!1,B.aks,B.z0,"soft_hard",B.k4,null,"",3,"",18,"","+91 9800000000","preview_lib",!1,"",null,null,null,null,"","","",1,0,0,0,"CC","Study Library Center",null,72,"6 AM - 11 PM","","preview_admin","",null,null,null,"",B.EE,7,"Maintain silence.","founder","999293",10,"",B.hE,"active","","en",null,new A.ag(Date.now(),0,!1),"",!0,24,B.ts,"",80,"Your Peaceful Study Haven","","","","","","","",B.PU,"","",""):e
a0=d.dy.length!==0?d.dy:"CC"
a1=a0+A.ba(new A.ag(Date.now(),0,!1))+"0002"
a2=A.aHw(null,"Main Street, Parli",null,null,!1,null,null,null,"City College","Pharmacy",new A.ag(Date.now(),0,!1),null,B.fz,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.js,null,null,"","XXXX-XXXX-1234",null,null,B.dN,null,!1,a1,null,!1,!1,!1,!1,null,null,null,null,a1,B.cp,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.a8,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a3=A.uZ(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.eD,3,!1,"PLAN-001",!0,!1,d.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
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
g=new A.ag(Date.now(),0,!1).dg(2592e9)
s=A.wh(j,null,new A.ag(Date.now(),0,!1),B.fz,null,null,null,null,a5+A.ba(new A.ag(o,0,!1))+"-0001",null,null,!1,!1,n,null,"UPI",null,k,a5+A.ba(new A.ag(m,0,!1))+"-0001",null,null,i,null,B.ip,l,null,null,null,null,new A.ag(h,0,!1),g)
v=3
r=A.cQ(a4,y.N,y.X)
J.K(r,"customTerms",B.c.l(t.y.a.a))
J.K(r,"stampUrl",t.as)
J.K(r,"stampEnabled",t.at)
J.K(r,"stampRotation",t.ax)
J.K(r,"stampScale",t.ay)
J.K(r,"watermarkUrl",t.ch)
J.K(r,"watermarkEnabled",t.CW)
J.K(r,"watermarkOpacity",t.cx)
J.K(r,"watermarkScale",t.cy)
J.K(r,"headerFontSize",t.db)
J.K(r,"receiptStyle",t.dx)
J.K(r,"pageSize",t.dy)
J.K(r,"fontFamily",t.fr)
J.K(r,"primaryColor",B.c.bs(B.c.dT(B.j.it(t.fx.S(),16),8,"0"),2).toUpperCase())
J.K(r,"footerText",B.c.l(t.z.a.a))
q=r
x=6
return A.d(new A.Dm().aZ7(s,a2,a3,d,q,"12"),$async$S3)
case 6:p=b0
x=7
return A.d(A.bA7(!0,B.oA,"Fee_Receipt_Sample.pdf",new C.cIT(p),!1),$async$S3)
case 7:v=1
x=5
break
case 3:v=2
a8=u.pop()
r=t.c
if(r!=null)r.J(y.q).f.a0(D.cRr)
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$S3,w)},
R(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2=this,d3=null,d4="Receipt Template",d5="Seat Number",d6="Signature",d7=d2.gL()
d7.l2($.aC(),new C.cJr(d2),y.T)
x=A.D(d8)
w=d7.Y($.c1(),y.P).gA()
v=w==null
u=v?d3:w.d
if(u==null)u=""
t=d2.ch
t=t!=null&&t.length!==0?t:u
d7.l2($.a2U(),new C.cJs(d2),y.U)
if(d2.fy){d7=A.au(d8,B.U,y.J)
d7=d7==null?d3:d7.ga8r()
return A.cr(A.dc(d3,d3,d3,!0,!0,d3,d3,1,d3,d3,d3,!1,d3,!1,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,A.c(d7==null?d4:d7,d3,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3,1,d3,!0),d3,B.bm,d3,!1,d3,d3)}d7=A.au(d8,B.U,y.J)
s=d7==null?d3:d7.ga8r()
if(s==null)s=d4
r=A.D(d8)
q=(v?d3:B.c.l(w.b).length!==0)===!0?B.c.l(w.b):"Study Centre"
p=v?d3:w.d
if(p==null)p=""
o=(v?d3:B.c.l(w.c).length!==0)===!0?B.c.l(w.c):"Station Road, City Centre"
if(v)d7=d3
else{d7=w.e
d7=B.c.l(d7).length!==0}if(d7===!0){d7=w.e
n=B.c.l(d7)}else n="+91 98000 00000"
m=(v?d3:B.c.l(w.fr).length!==0)===!0?B.c.l(w.fr):"Your Peaceful Study Haven"
d7=d2.x
v=B.c.l(d7.a.a)
l=v.length===0?"REC":v.toUpperCase()
v=Date.now()
k=d2.w
j=k.h(0,"Logo")
i=k.h(0,"Org Name")
h=k.h(0,"Address")
g=k.h(0,"Contact")
f=k.h(0,"Tagline")
e=k.h(0,"Receipt #")
d=k.h(0,"Date")
a0=k.h(0,"Student Name")
a1=k.h(0,d5)
a2=k.h(0,"Plan Name")
a3=k.h(0,"Valid From")
a4=k.h(0,"Payment Method")
a5=k.h(0,"Security Deposit")
a6=a5!==!1
a5=k.h(0,"Next Due Date")
a7=k.h(0,"Terms")
a8=k.h(0,d6)
a9=a8!==!1
a8=d2.z
b0=B.c.l(a8.a.a)
if(b0.length!==0)b1=A.aB(b0,"{libraryName}",q)
else b1="Thank you for choosing "+q
b2=d2.fx.p8()<0.45?B.B:B.cP
b3=d2.fx.k(0.08)
b4=d2.fx.k(0.35)
b0=A.i(16)
b5=A.V(B.N2,d2.fx,d3,d3,d3,18)
b6=r.ok.x
b7=y.p
b6=A.q(A.a([b5,B.D,A.E(A.c("Live Instant Receipt Preview (A4)",d3,1,B.R,d3,d3,b6==null?d3:b6.aT(B.w),d3,d3,d3),1,d3),A.dH(B.a27,D.dln,d2.gaHS(),A.dZ(d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,B.ac))],b7),B.k,B.f,B.i,0,d3,d3)
b5=A.i(12)
b8=A.a1(B.bP,1)
b9=y.V
c0=A.a([new A.b7(0,B.an,B.Z.k(0.05),B.eQ,10)],b9)
c1=A.i(12)
c2=A.a([],b7)
if(d2.CW&&t.length!==0){c3=B.l.a4(d2.cx,0.02,0.35)
c4=B.l.a4(d2.cy,0.4,1.05)
c2.push(A.mO(0,A.aF(A.kR(A.El(B.a2,d2.aHQ(t,150),c4,d3,d3,!0),c3),d3,d3)))}c3=A.a([],b7)
if(j!==!1){j=A.i(8)
c4=A.a1(b4,1)
c5=p.length!==0?A.iw(A.i(7),d2.aHR(p,B.dn,36),B.bV):A.V(B.uO,d2.fx,d3,d3,d3,20)
B.h.B(c3,A.a([A.r(d3,c5,B.m,d3,d3,new A.u(b3,d3,c4,j,d3,d3,B.p),d3,36,d3,d3,d3,d3,d3,36),B.aj],b7))}j=A.a([],b7)
if(i!==!1)j.push(A.c(q.toUpperCase(),d3,1,B.R,d3,d3,d2.oM(d2.fx,B.l.a4(d2.db*0.56,11,16),B.bb),d3,d3,d3))
if(f===!0)j.push(A.c(m,d3,d3,d3,d3,d3,d2.bBO(B.bJ,8.5,B.hj),d3,d3,d3))
if(h!==!1)j.push(A.c(o,d3,1,B.R,d3,d3,d2.KA(B.aD,8.5),d3,d3,d3))
if(g!==!1)j.push(A.c("Helpline: "+n,d3,d3,d3,d3,d3,d2.oM(B.bJ,8.5,B.X),d3,d3,d3))
c3.push(A.E(A.y(j,B.x,d3,B.f,B.i,0,B.n),1,d3))
j=A.i(12)
i=A.a1(b4,1)
c3.push(A.y(A.a([A.r(d3,A.c("\u2022 PAYMENT CONFIRMED",d3,d3,d3,d3,d3,d2.oM(d2.fx,7.5,B.w),d3,d3,d3),B.m,d3,d3,new A.u(b3,d3,i,j,d3,d3,B.p),d3,d3,d3,d3,B.ui,d3,d3,d3),B.aH,A.c("ORIGINAL STUDENT COPY",d3,d3,d3,d3,d3,d2.oM(B.eb,6.5,B.w),d3,d3,d3)],b7),B.f1,d3,B.f,B.i,0,B.n))
c3=A.q(c3,B.x,B.f,B.i,0,d3,d3)
j=A.qD(b4,d3,14,d3,d3)
i=A.i(6)
h=A.a1(b4,1)
g=A.a([A.c("RECEIPT INFO",d3,d3,d3,d3,d3,d2.oM(d2.fx,7,B.w),d3,d3,d3),B.d8],b7)
if(e!==!1)g.push(A.c("No: "+(l+"-"+A.ba(new A.ag(v,0,!1))+"-0001"),d3,d3,d3,d3,d3,d2.oM(B.bT,8,B.w),d3,d3,d3))
if(d!==!1)g.push(A.c("Date: 28 Nov 2026",d3,d3,d3,d3,d3,d2.KA(B.bT,8),d3,d3,d3))
if(a4!==!1)g.push(A.c("Mode: UPI",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.w),d3,d3,d3))
v=A.E(A.r(d3,A.y(g,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,B.uj,d3,d3,d3),1,d3)
i=A.i(6)
h=A.a1(b4,1)
g=A.a([A.c("STUDENT & DESK",d3,d3,d3,d3,d3,d2.oM(d2.fx,7,B.w),d3,d3,d3),B.d8],b7)
if(a0!==!1)g.push(A.c("Ashish Wagesh Chaudhari",d3,d3,d3,d3,d3,d2.oM(B.bT,8,B.w),d3,d3,d3))
if(a1!==!1)g.push(A.c("Seat #12",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.w),d3,d3,d3))
v=A.q(A.a([v,B.D,A.E(A.r(d3,A.y(g,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,B.uj,d3,d3,d3),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)
i=A.i(6)
h=A.a1(B.bP,1)
g=d2.fx
g=A.r(d3,A.q(A.a([A.E(A.c("PLAN / SERVICE",d3,d3,d3,d3,d3,d2.oM(b2,7,B.w),d3,d3,d3),1,d3),A.c("AMOUNT",d3,d3,d3,d3,d3,d2.oM(b2,7,B.w),d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3),B.m,g,d3,d3,d3,d3,d3,d3,B.uk,d3,d3,d3)
f=a2!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
f=A.a([A.c(f,d3,d3,d3,d3,d3,d2.oM(B.bT,9.5,B.w),d3,d3,d3)],b7)
if(a3!==!1)f.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",d3,d3,d3,d3,d3,d2.KA(B.bJ,8),d3,d3,d3))
if(a6)f.push(A.c("+ Security Deposit: \u20b9500",d3,d3,d3,d3,d3,d2.KA(B.bJ,8),d3,d3,d3))
if(a5===!0)f.push(A.c("Next Due: 01 Jan 2027",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.X),d3,d3,d3))
f=A.E(A.y(f,B.x,d3,B.f,B.i,0,B.n),1,d3)
e=d2.fx
d=A.i(6)
a0=a6?"\u20b91,500":"\u20b91,000"
i=A.r(d3,A.y(A.a([g,new A.P(B.Yt,A.q(A.a([f,A.r(d3,A.c(a0,d3,d3,d3,d3,d3,d2.oM(b2,10.5,B.bb),d3,d3,d3),B.m,d3,d3,new A.u(e,d3,d3,d,d3,d3,B.p),d3,d3,d3,d3,B.d6,d3,d3,d3)],b7),B.k,B.aA,B.i,0,d3,d3),d3)],b7),B.k,d3,B.f,B.i,0,B.n),B.bV,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,d3,d3,d3,d3)
h=A.a([],b7)
if(a7!==!1){g=B.c.l(d2.y.a.a)
g=g.length!==0?g:"\u2022 Fees once paid are non-refundable."
h.push(A.c(g,d3,2,B.R,d3,d3,d2.KA(B.bJ,7.8),d3,d3,d3))}h.push(B.aH)
h.push(A.c(b1,d3,1,B.R,d3,d3,d2.oM(d2.fx,8,B.X),d3,d3,d3))
h=A.a([A.E(A.y(h,B.x,d3,B.f,B.i,0,B.n),1,d3)],b7)
if(d2.at||a9){g=A.a([],b7)
if(d2.at){f=d2.as
f=f!=null&&f.length!==0}else f=!1
if(f){f=a9?10:0
e=d2.ax
d=B.l.a4(d2.ay*0.8,0.45,1.15)
a0=d2.as
a0.toString
g.push(new A.P(new A.ai(0,0,0,f),A.Kg(e*3.14159/180,A.El(B.a2,d2.aHQ(a0,44),d,d3,d3,!0)),d3))}if(a9)g.push(A.y(A.a([A.r(d3,d3,B.m,B.aD,d3,d3,d3,1,d3,d3,d3,d3,d3,72),B.aH,A.c("Authorized",d3,d3,d3,d3,d3,d2.KA(B.eo,7.5),d3,d3,d3)],b7),B.k,d3,B.f,B.C,0,B.n))
B.h.B(h,A.a([B.D,new A.cB(B.ht,d3,B.bi,B.y,g,d3)],b7))}c2.push(new A.P(B.bv,A.y(A.a([c3,j,v,B.N,i,B.N,A.q(h,B.f1,B.aA,B.i,0,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),d3))
v=A.bJ(new A.P(B.bv,A.y(A.a([b6,B.aa,A.r(d3,A.iw(c1,new A.cB(B.bO,d3,B.bi,B.y,c2,d3),B.bV),B.m,d3,d3,new A.u(B.B,d3,b8,b5,c0,d3,B.p),d3,d3,d3,d3,d3,d3,d3,1/0)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ao(b0,new A.aK(b4,1.4,B.W,-1)))
j=A.i(16)
i=x.ax
h=i.to
g=h==null
if(g){f=i.E
if(f==null)f=i.k3}else f=h
f=f.k(0.6)
e=i.d
d=e==null
a0=d?i.b:e
a1=A.i(10)
a2=i.e
a3=a2==null
a0=A.r(d3,A.V(D.aVI,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(a0,d3,d3,a1,d3,d3,B.p),d3,d3,d3,d3,B.aT,d3,d3,d3)
a1=x.ok
a4=a1.w
a5=a4==null
a7=A.c("Layout & Branding Identity",d3,1,B.R,d3,d3,a5?d3:a4.aT(B.w),d3,d3,d3)
b0=a1.Q
b5=b0==null
if(b5)b6=d3
else{b6=i.ry
if(b6==null){b6=i.E
if(b6==null)b6=i.k3}b6=b0.bh(b6)}b6=A.q(A.a([a0,B.a7,A.E(A.y(A.a([a7,A.c("Receipt architecture, paper standard and brand accent",d3,2,B.R,d3,d3,b6,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3)
a7=i.RG
a0=a7==null
b8=(a0?i.k2:a7).k(0.4)
c0=A.i(12)
if(g){c1=i.E
if(c1==null)c1=i.k3}else c1=h
c1=A.a1(c1.k(0.7),1)
c2=d?i.b:e
c3=A.i(10)
c2=A.r(d3,A.V(B.cY,a3?i.c:a2,d3,d3,d3,22),B.m,d3,d3,new A.u(c2,d3,d3,c3,d3,d3,B.p),d3,d3,d3,d3,B.c4,d3,d3,d3)
a1=a1.x
c3=a1==null
c4=A.E(A.c("Modern Business Standard",d3,1,B.R,d3,d3,c3?d3:a1.aT(B.w),d3,d3,d3),1,d3)
c5=B.Y.k(0.15)
c6=A.i(10)
c6=A.q(A.a([c4,B.D,A.r(d3,D.dbX,B.m,d3,d3,new A.u(c5,d3,A.a1(B.Y.k(0.35),1),c6,d3,d3,B.p),d3,d3,d3,d3,B.h3,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
if(b5)c4=d3
else{c4=i.rx
c4=b0.pb(c4==null?i.k3:c4,1.35)}c0=A.r(d3,A.q(A.a([c2,B.a7,A.E(A.y(A.a([c6,B.aF,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",d3,d3,d3,d3,d3,c4,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3),B.m,d3,d3,new A.u(b8,d3,c1,c0,d3,d3,B.p),d3,d3,d3,d3,B.bv,d3,d3,d3)
b8=A.c("Receipt Number Prefix & Series",d3,d3,d3,d3,d3,c3?d3:a1.aT(B.w),d3,d3,d3)
c1=B.c.l(d7.a.a)
if(c1.length===0)c1="REC"
d7=A.bl(d3,B.a8,!1,d3,!0,B.y,d3,A.bn(),d7,d3,d3,d3,d3,d3,2,A.c0(d3,B.S,d3,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,"Sample: "+A.dJA(1,c1,d2.k1?A.bDd(new A.ag(Date.now(),0,!1)):B.j.p(A.ba(new A.ag(Date.now(),0,!1))))+" (GST 16-char compliant)",d3,d3,d3,d3,"e.g. REC, INV, CC",d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,!0,!1,d3,B.v_,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3),B.F,!0,d3,!0,d3,!1,d3,B.am,d3,d3,d3,d3,d3,d3,6,d3,1,d3,d3,!1,"\u2022",d3,new C.cJt(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a4,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.M,d3,B.lx,d3,d3,d3,d3)
c1=d2.k1?"Resets sequence to 0001 each Apr 1 ("+A.bDd(new A.ag(Date.now(),0,!1))+")":"Uses calendar year ("+A.ba(new A.ag(Date.now(),0,!1))+")"
c2=i.rx
c1=A.kY(d3,B.a9,d3,new C.cJE(d2),d3,A.c(c1,d3,d3,d3,d3,d3,A.z(d3,d3,c2==null?i.k3:c2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),D.dhR,d2.k1)
c2=d2.id
c4=c2?d3:new C.cJM(d2,d8)
c5=c2?B.kV:D.b_p
c4=A.bR(c5,A.c(c2?"Syncing Counter...":"Repair Legacy Names & Sync Counter",d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)
c2=A.c("Receipt Brand Accent Color",d3,d3,d3,d3,d3,c3?d3:a1.aT(B.w),d3,d3,d3)
c5=A.X(new A.U(A.a([B.r0,B.kq,B.f8,B.bF,B.fF,B.qT,B.WD,B.JC],y.O),new C.cJN(d2),y.E),y.l)
c5.push(B.az)
c6=a0?i.k2:a7
c7=A.i(20)
if(g){c8=i.E
if(c8==null)c8=i.k3}else c8=h
c8=A.a1(c8,1)
c9=d2.fx
c5.push(A.fm(d3,A.r(d3,A.q(A.a([A.V(B.y1,c9,d3,d3,d3,16),B.ao,A.c("#"+B.c.bs(B.c.dT(B.j.it(c9.S(),16),8,"0"),2).toUpperCase(),d3,d3,d3,d3,d3,B.c5,d3,d3,d3)],b7),B.k,B.f,B.C,0,d3,d3),B.m,d3,d3,new A.u(c6,d3,c8,c7,d3,d3,B.p),d3,d3,d3,d3,B.cx,d3,d3,d3),B.F,!1,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,new C.cJO(d2,d8),d3,d3,d3,d3,d3,d3,!1,B.cj))
c5=A.bP(A.q(c5,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.ak)
c6=A.c("Receipt Typography & Font",d3,d3,d3,d3,d3,c3?d3:a1.aT(B.w),d3,d3,d3)
c7=B.akk.geQ()
f=A.bJ(new A.P(B.eN,A.y(A.a([b6,B.ek,c0,B.Q,b8,B.N,d7,c1,new A.e8(B.cG,d3,d3,c4,d3),B.Q,c2,B.N,c5,B.Q,c6,B.N,A.bu(B.O,c7.f2(c7,new C.cJP(d2),y.Q).dY(0),B.aO,B.O,8,8)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ao(j,new A.aK(f,1,B.W,-1)))
j=A.i(16)
if(g){d7=i.E
if(d7==null)d7=i.k3}else d7=h
d7=d7.k(0.6)
b6=d?i.b:e
b8=A.i(10)
b6=A.r(d3,A.V(B.ik,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(b6,d3,d3,b8,d3,d3,B.p),d3,d3,d3,d3,B.aT,d3,d3,d3)
b8=A.c("Official Stamp & Watermark",d3,d3,d3,d3,d3,a5?d3:a4.aT(B.w),d3,d3,d3)
if(b5)c0=d3
else{c0=i.ry
if(c0==null){c0=i.E
if(c0==null)c0=i.k3}c0=b0.bh(c0)}c0=A.q(A.a([A.q(A.a([b6,B.a7,A.E(A.y(A.a([b8,A.c("Anti-counterfeiting security and authentication",d3,d3,B.R,d3,d3,c0,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3),A.Ea(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cJQ(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.at)],b7),B.k,B.aA,B.i,0,d3,d3)
b6=d2.k2?d3:d2.gaHA()
b8=A.i(10)
c1=d2.as
c2=A.a1(c1!=null&&c1.length!==0?i.b.k(0.5):B.bP,1.5)
c4=A.i(10)
c5=A.a([],b7)
c1=d2.as
if(c1!=null&&c1.length!==0){c1=B.l.a4(d2.ay*0.85,0.55,1.15)
c6=d2.ax
c7=d2.as
c7.toString
c5.push(new A.P(B.ft,A.El(B.a2,A.Kg(c6*3.14159/180,A.CV(c7,B.jL,d3,d3)),c1,d3,d3,!0),d3))}else c5.push(D.aDJ)
c1=i.b
c5.push(A.dM(4,A.r(d3,D.a1q,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.ax),d3,d3,d3,d3,B.ih,d3,d3,d3),d3,d3,d3,4,d3,d3))
b6=A.kZ(A.bd(!1,b8,!0,A.r(d3,new A.cB(B.a2,d3,B.bi,B.y,c5,d3),B.m,d3,d3,new A.u(B.hw,d3,c2,c4,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b6,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or change stamp image",d3,d3,d3,d3,d3,d3)
b8=d2.k2
c2=b8?d3:d2.gaHA()
b8=b8?B.kU:D.b2R
c4=d2.as
b8=A.a([A.bR(b8,A.c(c4!=null&&c4.length!==0?"Change Stamp":"Upload Official Stamp",d3,d3,d3,d3,d3,d3,d3,d3,d3),c2,d3)],b7)
c2=d2.as
if(c2!=null&&c2.length!==0)B.h.B(b8,A.a([B.aF,A.bu(B.O,A.a([A.dH(E.ND,D.auu,d2.k2?d3:new C.cJR(d2,d8),d3),A.dH(B.a0w,D.dnI,new C.cJS(d2),d3)],b7),B.aO,B.O,4,8)],b7))
b8.push(B.aH)
c2=d2.as
b8.push(A.c(c2!=null&&c2.length!==0?"Stamp will appear rotated "+B.l.M(d2.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",d3,d3,d3,d3,d3,B.kY,d3,d3,d3))
b6=A.a([c0,B.ae,A.q(A.a([b6,B.dy,A.E(A.y(b8,B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)],b7)
if(d2.at){b8=d?c1:e
c0=A.i(6)
c2=B.l.M(d2.ax)
b8=A.q(A.a([D.d5n,B.cq,A.r(d3,A.c(""+c2+"\xb0",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fu,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a4(d2.ax,-45,45)
c0=A.AO(90,""+B.l.M(d2.ax)+"\xb0",45,-45,new C.cJu(d2),c0)
c2=A.a([D.d9m,B.az],b7)
for(d0=0;d0<4;++d0){d1=D.c20[d0]
c2.push(new A.P(B.mW,A.em(d3,d3,d3,A.c(d1.b,d3,d3,d3,d3,d3,B.cc,d3,d3,d3),d3,d3,new C.cJv(d2,d1),d3,Math.abs(d2.ax-d1.a)<1,d3,d3,B.ac),d3))}c2=A.bP(A.q(c2,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.ak)
c4=d?c1:e
c5=A.i(6)
c6=B.l.M(d2.ay*100)
c4=A.q(A.a([D.dsC,B.cq,A.r(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c4,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fu,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a4(d2.ay,0.6,1.6)
B.h.B(b6,A.a([B.ae,b8,c0,c2,B.aa,c4,A.AO(10,""+B.l.M(d2.ay*100)+"%",1.6,0.6,new C.cJw(d2),c5)],b7))}b6.push(D.aJR)
b6.push(A.q(A.a([A.q(A.a([A.V(B.a_J,c1,d3,d3,d3,18),B.D,D.dal],b7),B.k,B.f,B.i,0,d3,d3),A.Ea(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cJx(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.CW)],b7),B.k,B.aA,B.i,0,d3,d3))
b6.push(B.aF)
b6.push(D.dhk)
if(d2.CW){b8=d2.k3?d3:d2.gaHB()
c0=A.i(10)
c2=t.length!==0
c4=A.a1(c2?c1.k(0.5):B.bP,1.5)
c5=A.i(10)
c6=A.a([],b7)
if(c2){c7=A.i(9)
c8=B.l.a4(d2.cx*4,0.25,1)
c6.push(A.iw(c7,A.kR(A.CV(t,B.jL,d3,d3),c8),B.bV))}else c6.push(D.aDe)
c6.push(A.dM(4,A.r(d3,D.a1q,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.ax),d3,d3,d3,d3,B.ih,d3,d3,d3),d3,d3,d3,4,d3,d3))
b8=A.kZ(A.bd(!1,c0,!0,A.r(d3,new A.cB(B.a2,d3,B.bi,B.y,c6,d3),B.m,d3,d3,new A.u(B.hw,d3,c4,c5,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b8,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or select watermark logo",d3,d3,d3,d3,d3,d3)
c0=d2.k3
c4=c0?d3:d2.gaHB()
c0=c0?B.kU:B.yp
c5=d2.ch
if(c5!=null&&c5.length!==0)c5="Change Watermark Logo"
else c5=u.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c4=A.a([A.bR(c0,A.c(c5,d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)],b7)
if(c2){c0=A.a([],b7)
if(B.c.aL(t,"data:"))c0.push(A.dH(E.ND,D.auu,d2.k3?d3:new C.cJy(d2,t,d8),d3))
c2=d2.ch
if(c2!=null&&c2.length!==0)c0.push(A.dH(D.aWu,D.ddp,new C.cJz(d2),d3))
B.h.B(c4,A.a([B.aF,A.bu(B.O,c0,B.aO,B.O,4,8)],b7))}c4.push(B.aH)
c0=d2.ch
c2=c0!=null
if(c2&&c0.length!==0)c5="Custom watermark logo active"
else c5=u.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(c2&&c0.length!==0)c0=A.D(d8).ax.a===B.ar?B.hQ:B.bW
else if(u.length!==0)c0=A.D(d8).ax.a===B.ar?B.tV:B.l7
else c0=A.D(d8).ax.a===B.ar?B.nP:B.fn
c4.push(A.c(c5,d3,d3,d3,d3,d3,A.z(d3,d3,c0,d3,d3,d3,d3,d3,d3,d3,d3,11,d3,d3,B.b1,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3))
c4=A.q(A.a([b8,B.dy,A.E(A.y(c4,B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)
b8=d?c1:e
c0=A.i(6)
c2=B.l.M(d2.cx*100)
b8=A.q(A.a([D.dd3,B.cq,A.r(d3,A.c(""+c2+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fu,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a4(d2.cx,0.02,0.3)
c0=A.AO(28,""+B.l.M(d2.cx*100)+"%",0.3,0.02,new C.cJA(d2),c0)
c2=d?c1:e
c5=A.i(6)
c6=B.l.M(d2.cy*100)
c2=A.q(A.a([D.dqt,B.cq,A.r(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c2,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fu,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a4(d2.cy,0.4,1)
B.h.B(b6,A.a([B.ae,c4,B.ae,b8,c0,D.cCs,c2,A.AO(12,""+B.l.M(d2.cy*100)+"%",1,0.4,new C.cJB(d2),c5)],b7))}d7=A.bJ(new A.P(B.eN,A.y(b6,B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ao(j,new A.aK(d7,1,B.W,-1)))
j=A.i(16)
if(g){h=i.E
if(h==null)h=i.k3}h=h.k(0.6)
g=d?c1:e
e=A.i(10)
g=A.r(d3,A.V(D.aU_,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(g,d3,d3,e,d3,d3,B.p),d3,d3,d3,d3,B.aT,d3,d3,d3)
e=A.c("Receipt Details & Policies",d3,d3,d3,d3,d3,a5?d3:a4.aT(B.w),d3,d3,d3)
if(b5)d=d3
else{d=i.ry
if(d==null){d=i.E
if(d==null)d=i.k3}d=b0.bh(d)}d=A.q(A.a([g,B.a7,A.E(A.y(A.a([e,A.c("Display toggles, student code of conduct and footer",d3,d3,B.R,d3,d3,d,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3)
e=k.h(0,d5)
g=A.fd(B.a9,!0,new C.cJC(d2),d3,D.deY,D.db6,e!==!1)
e=k.h(0,"Terms")
e=A.fd(B.a9,!0,new C.cJD(d2),d3,D.dg7,D.d7J,e!==!1)
a2=k.h(0,d6)
a2=A.fd(B.a9,!0,new C.cJF(d2),d3,D.djL,D.drn,a2!==!1)
a3=k.h(0,"Logo")
a3=A.fd(B.a9,!0,new C.cJG(d2),d3,D.d6o,D.daX,a3!==!1)
k=k.h(0,"Contact")
k=A.fd(B.a9,!0,new C.cJH(d2),d3,D.dsn,D.d5m,k!==!1)
a4=A.c("Custom Terms & Policies (Optional)",d3,d3,d3,d3,d3,c3?d3:a1.aT(B.w),d3,d3,d3)
a5=A.bl(d3,B.a8,!1,d3,!0,B.y,d3,A.bn(),d2.y,d3,d3,d3,d3,d3,2,D.bat,B.F,!0,d3,!0,d3,!1,d3,B.am,d3,d3,d3,d3,d3,d3,d3,d3,4,d3,d3,!1,"\u2022",d3,new C.cJI(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a4,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.M,d3,B.P,d3,d3,d3,d3)
k=A.bJ(new A.P(B.eN,A.y(A.a([d,B.ae,g,e,a2,a3,k,B.eL,a4,B.aF,D.dpp,B.N,a5,B.Q,A.c("Receipt Footer Note",d3,d3,d3,d3,d3,c3?d3:a1.aT(B.w),d3,d3,d3),B.N,A.c7(d3,!1,d3,a8,D.bbh,d3,!1,d3,d3,d3,d3,d3,d3,2,d3,!1,new C.cJJ(d2),d3,d3,d3,!1,d3,d3,B.M,d3,B.P,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ao(j,new A.aK(h,1,B.W,-1)))
j=(a0?i.k2:a7).k(0.35)
i=A.i(12)
c1=A.V(B.dl,c1,d3,d3,d3,20)
d7=A.Pg(A.aF(new A.cl(B.lC,A.fi(A.a([v,B.Q,f,B.Q,d7,B.Q,k,B.Q,A.bJ(new A.P(B.ay,A.y(A.a([A.q(A.a([c1,B.D,A.c("Where Branding Elements Are Used",d3,d3,d3,d3,d3,c3?d3:a1.aT(B.w),d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3),B.aa,d2.ZP("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),d2.ZP("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),d2.ZP("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),d2.ZP("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,j,d3,d3,d3,new A.ao(i,B.G)),B.hp],b7),d3,B.hb,B.ay,d3,d3,!1),d3),d3,d3),new C.cJK(d2,s))
v=A.D(d8)
b9=A.a([new A.b7(0,B.an,B.Z.k(0.08),B.vH,8)],b9)
k=d2.go?d3:d2.gbFx()
j=A.aY(d3,d3,d3,B.kd,d3,new A.ao(A.i(12),B.G),d3,d3,d3,d3)
i=d2.go
h=i?B.ja:B.uY
return A.e_(!1,A.cr(d3,d3,d7,A.ec(!0,A.r(d3,A.bi(h,A.c(i?"Saving Template...":"Save Template Settings",d3,d3,d3,d3,d3,B.dJ,d3,d3,d3),k,j),B.m,d3,d3,new A.u(v.at,d3,d3,d3,b9,d3,B.p),d3,d3,d3,d3,B.lO,d3,d3,d3),!0,!1,B.a9,!0,!0),!1,d3,d3),new C.cJL(d8),y.K)},
a2e(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.z(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.eCR().$1$textStyle(v)
case"poppins":return A.Fi().$1$textStyle(v)
case"roboto_mono":return C.eCS().$1$textStyle(v)
default:return C.eCQ().$1$textStyle(v)}},
oM(d,e,f){return this.a2e(d,null,e,null,f)},
bBO(d,e,f){return this.a2e(d,null,e,f,null)},
KA(d,e){return this.a2e(d,null,e,null,null)},
bBP(d,e,f){return this.a2e(null,d,e,null,f)},
aHR(d,e,f){var x=null,w=A.f2(d,x,x)
if(w==null)return A.bh(x,f,f)
return A.mH(B.a2,x,x,new C.cIS(f),B.dV,e,x,f,w,x,x,!1,B.dW,f)},
aHQ(d,e){return this.aHR(d,B.jL,e)},
ZP(d,e){var x,w=null,v=this.c
v.toString
v=A.r(w,w,B.m,w,w,new A.u(A.D(v).ax.b,w,w,w,w,w,B.ax),w,6,w,D.aMH,w,w,w,6)
x=this.c
x.toString
x=A.D(x)
return new A.P(B.ie,A.q(A.a([v,A.E(A.aFx(w,w,w,B.fQ,w,w,!0,w,A.hi(A.a([A.hi(w,w,w,w,w,w,w,w,w,B.bQ,d+": "),A.hi(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.M,w,w,B.cn,B.d5),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["aq<~>()","T({background:uW?,backgroundColor:W?,color:W?,decoration:yy?,decorationColor:W?,decorationStyle:K9?,decorationThickness:an?,fontFeatures:R<CG>?,fontSize:an?,fontStyle:Hp?,fontWeight:nB?,foreground:uW?,height:an?,letterSpacing:an?,locale:kP?,shadows:R<ot>?,textBaseline:wu?,textStyle:T?,wordSpacing:an?})","B_(nS)","M(a_?)"])
C.bOF.prototype={
$1(d){var x=this.a
return this.b.$1(C.bOC(x.b,x.a.gPf()))},
$S(){return this.c.i("0/(nS)")}}
C.bOG.prototype={
$1(d){var x=this.a
return C.bOC(x.b,x.a.gPf())},
$S:z+2}
C.bt7.prototype={
$0(){var $async$$0=A.j(function(b0,b1){switch(b0){case 2:s=v
x=s.pop()
break
case 1:t.push(b1)
x=u}for(;;)switch(x){case 0:a4=r.a
a5=null
a8=A
a9="plugins.flutter.io/firebase_storage/taskEvent/"
x=3
return A.cv(a4.f,$async$$0,w)
case 3:a6=new a8.xw(a9+b1,B.eT).a8s()
u=5
g=new A.m0(A.hb(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cv(g.G(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.ga1()
p=D.ckD[J.o(q,"taskState")]
if(p===B.RM){a4.c=!0
o=A.cW(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.zY}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.of("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.L(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a2J()
a0=new C.P8(d,a0,p,a0)
a2=$.dS()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.at(A.bb("Future already completed"))
f.jN(A.pt(m,null))}x=12
break}if(p===B.zY){a4.c=!0
a0=A.cW(J.o(q,"snapshot"),f,e)
a1=$.a2J()
j=new C.P8(d,a0,p,a0)
a0=$.dS()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.Hk||p===B.Hj||p===B.RL){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.zY}else a0=!1
x=a0?14:15
break
case 14:k=A.cW(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a2J()
a3=new C.P8(d,a0,p,a0)
a0=$.dS()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cv(A.iS(j),$async$$0,w)
case 16:case 15:if(p===B.Hk){a4.c=!0
f=a4.d
if(f!=null){e=a4.x
e===$&&A.b()
a4=f.a
if((a4.a&30)!==0)A.at(A.bb("Future already completed"))
a4.oz(e)}x=12
break}x=11
break
case 12:s.push(10)
x=9
break
case 8:s=[5]
case 9:u=5
x=17
return A.cv(g.aH(),$async$$0,w)
case 17:x=s.pop()
break
case 10:u=2
x=7
break
case 5:u=4
a7=t.pop()
i=A.ae(a7)
h=A.bm(a7)
C.e1H(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cv(null,0,w)
case 2:return A.cv(t.at(-1),1,w)}})
var x=0,w=A.tQ($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.tS(w)},
$S:1933}
C.bt5.prototype={
$1(d){return d.iU()},
$S:630}
C.bt6.prototype={
$1(d){return d.aH()},
$S:630}
C.bt8.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.ea(x,y.i)},
$S:1935}
C.duX.prototype={
$1(d){return C.lI(d.b,J.o(this.a,d.a))},
$S:162}
C.cIy.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cIz.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cIx.prototype={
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
n=A.bD(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.b1(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.b1(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.Q(o.h(0,"watermarkUrl"))
n=A.bD(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.b1(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a4(n==null?0.08:n,0.02,0.4)
n=A.b1(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a4(n==null?0.88:n,0.1,0.98)
n=A.b1(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.Q(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.Q(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dIX(A.Q(o.h(0,"fontFamily")))
x=A.Q(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d6("FF"+x,q,16)
p.fx=A.bB(B.l.a7(w,24)&255,B.l.a7(w,16)&255,B.l.a7(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.eb(n,n.r,n.e,A.I(n).i("eb<1>"));s.G();){r=s.d
if(o.aq(r))n.j(0,r,A.iH(o.h(0,r)))}p.Q=!1},
$S:0}
C.cIE.prototype={
$1(d){var x=null,w=A.a([A.c4(!1,x,x,x,!0,x,x,x,!0,x,x,D.aZS,x,x,x,x,new C.cIB(d),!1,x,x,x,x,x,x,x,x,D.dhL,x,x,x),A.c4(!1,x,x,x,!0,x,x,x,!0,x,x,D.b8r,x,x,x,x,new C.cIC(d),!1,x,x,x,x,x,x,x,x,B.HA,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c4(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_o,x,x,x,x,new C.cID(v,d),!1,x,x,x,x,x,x,x,x,D.dqa,x,x,x))
return A.ec(!0,A.bu(B.O,w,B.aO,B.O,0,0),!0,!1,B.a9,!0,!0)},
$S:40}
C.cIB.prototype={
$0(){A.a4(this.a,!1).N(B.ju)
return null},
$S:0}
C.cIC.prototype={
$0(){A.a4(this.a,!1).N(B.k2)
return null},
$S:0}
C.cID.prototype={
$0(){A.a4(this.b,!1).N(null)
var x=this.a
x.q(new C.cIA(x))},
$S:0}
C.cIA.prototype={
$0(){return this.a.as=null},
$S:0}
C.cIF.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cIG.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cIH.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cIN.prototype={
$1(d){var x,w=null,v=A.a([A.c4(!1,w,w,w,!0,w,w,w,!0,w,w,B.D9,w,w,w,w,new C.cIJ(d),!1,w,w,w,w,w,w,w,w,B.Sf,w,w,w),A.c4(!1,w,w,w,!0,w,w,w,!0,w,w,B.yg,w,w,w,w,new C.cIK(d),!1,w,w,w,w,w,w,w,w,D.d4q,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c4(!1,w,w,w,!0,w,w,w,!0,w,w,D.b81,w,w,w,w,new C.cIL(d),!1,w,w,w,w,w,D.dkt,w,w,D.d6S,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c4(!1,w,w,w,!0,w,w,w,!0,w,w,B.pG,w,w,w,w,new C.cIM(u,d),!1,w,w,w,w,w,w,w,w,D.d9s,w,w,w))
return A.ec(!0,A.bu(B.O,v,B.aO,B.O,0,0),!0,!1,B.a9,!0,!0)},
$S:40}
C.cIJ.prototype={
$0(){A.a4(this.a,!1).N("gallery")
return null},
$S:0}
C.cIK.prototype={
$0(){A.a4(this.a,!1).N("camera")
return null},
$S:0}
C.cIL.prototype={
$0(){A.a4(this.a,!1).N("use_library_logo")
return null},
$S:0}
C.cIM.prototype={
$0(){A.a4(this.b,!1).N(null)
var x=this.a
x.q(new C.cII(x))},
$S:0}
C.cII.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cIO.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cIP.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cIQ.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cIR.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cIU.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cIV.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cIT.prototype={
$1(d){return this.aYe(d)},
aYe(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:245}
C.cJr.prototype={
$2(d,e){if(d!=e&&e!=null&&e.length!==0)this.a.Kk()},
$S:89}
C.cJs.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.ayi(x)},
$S:1936}
C.cJL.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bV())A.a9(x).N(null)
else A.a9(x).aK("/admin/more",null)},
$S:12}
C.cJK.prototype={
$2(d,e){var x=null,w=A.D(d),v=A.D(d).ax,u=v.bD
v=u==null?v.b:u
u=y.p
return A.a([A.JV(A.a([A.aL(x,x,x,B.yk,x,x,this.a.gaHS(),x,x,x,"Preview PDF Receipt",x)],u),!0,w.ax.k2,x,x,100,new A.fh(new C.cIY(this.b),x),x,!0,v,x)],u)},
$S:135}
C.cIY.prototype={
$2(d,e){var x,w,v,u,t=null,s=A.aE(d,t,y.w).w.r.b,r=56+s
A.as(1/0,e.a,e.b)
x=B.l.a4((A.as(1/0,e.c,e.d)-r)/B.l.a4(100+s-r,1,1/0),0,1)
w=A.D(d)
v=A.a([],y.p)
if(x<0.35){u=w.ok.w
u=u==null?t:u.aT(B.w)
v.push(A.dM(0,new A.e8(B.cG,t,t,A.c(this.a,t,1,B.R,t,t,u,t,t,t),t),56,t,56,56,t,t))}u=w.ok.f
u=u==null?t:u.M8(22,B.w,1.15)
v.push(A.dM(12,A.kR(A.c(this.a,t,2,B.R,t,t,u,t,t,t),x),t,t,16,16,t,t))
return new A.cB(B.bO,t,B.oH,B.y,v,t)},
$S:147}
C.cJt.prototype={
$1(d){var x=this.a
return x.q(new C.cJj(x))},
$S:8}
C.cJj.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cJE.prototype={
$1(d){var x=this.a
return x.q(new C.cJi(x,d))},
$S:2}
C.cJi.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cJM.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:n=s.a
m=n.gL().D($.aC(),y.T)
l=m==null?A.d7():m
n.q(new C.cJg(n))
v=3
q=$.f
p=(q==null?$.f=$.H():q).C("[DEFAULT]")
A.C(p,$.a5(),!0)
q=A.a0(new A.G(p))
x=6
return A.d(new A.nM(q).DA(l),$async$$0)
case 6:r=e
q=s.b
if(q.e!=null)q.J(y.q).f.a0(A.aO(null,null,null,B.Y,B.ab,B.y,null,A.c("Synced counter to #"+B.c.dT(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
k=u.pop()
q=s.b
if(q.e!=null)q.J(y.q).f.a0(D.cSM)
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(n.c!=null)n.q(new C.cJh(n))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cJg.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cJh.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cJN.prototype={
$1(d){var x=null,w=this.a,v=A.a1(w.fx.t(0,d)?B.B:B.aq,3),u=w.fx.t(0,d)?A.a([new A.b7(1,B.an,d.k(0.5),B.a1,8)],y.V):x,t=w.fx.t(0,d)?D.aYZ:x
return A.fm(x,A.kq(t,x,B.bu,new A.u(d,x,v,x,u,x,B.ax),B.jR,x,36,D.aMp,x,36),B.F,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cJf(w,d),x,x,x,x,x,x,!1,B.cj)},
$S:1937}
C.cJf.prototype={
$0(){var x=this.a
return x.q(new C.cIX(x,this.b))},
$S:0}
C.cIX.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cJO.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b5F(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.q(new C.cJe(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cJe.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cJP.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.em(x,x,x,A.c(d.b,x,x,x,x,x,w.bBP(v,12,u?B.w:B.b1),x,x,x),x,x,new C.cJd(w,d),x,u,x,x,x)},
$S:1938}
C.cJd.prototype={
$1(d){var x=this.a
x.q(new C.cIW(x,this.b))},
$S:2}
C.cIW.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cJQ.prototype={
$1(d){var x=this.a
return x.q(new C.cJc(x,d))},
$S:2}
C.cJc.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cJR.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.q(new C.cJ8(q))
try{s=q.as
s.toString
t=A.dI5(s,225)
q.q(new C.cJ9(q,t))
if(q.c!=null)u.b.J(y.q).f.a0(D.cRf)}catch(p){if(q.c!=null)u.b.J(y.q).f.a0(D.arV)}finally{if(q.c!=null)q.q(new C.cJb(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cJ8.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cJ9.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cJb.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cJS.prototype={
$0(){var x=this.a
return x.q(new C.cJ7(x))},
$S:0}
C.cJ7.prototype={
$0(){return this.a.as=null},
$S:0}
C.cJu.prototype={
$1(d){var x=this.a
return x.q(new C.cJ6(x,d))},
$S:54}
C.cJ6.prototype={
$0(){return this.a.ax=A.z_(B.l.P(this.b,1))},
$S:0}
C.cJv.prototype={
$1(d){var x=this.a
return x.q(new C.cJ5(x,this.b))},
$S:2}
C.cJ5.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cJw.prototype={
$1(d){var x=this.a
return x.q(new C.cJ4(x,d))},
$S:54}
C.cJ4.prototype={
$0(){return this.a.ay=A.z_(B.l.P(this.b,2))},
$S:0}
C.cJx.prototype={
$1(d){var x=this.a
return x.q(new C.cJ3(x,d))},
$S:2}
C.cJ3.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cJy.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:r=u.a
r.q(new C.cJ0(r))
try{t=A.dI5(u.b,225)
r.q(new C.cJ1(r,t))
if(r.c!=null)u.c.J(y.q).f.a0(D.cTv)}catch(q){if(r.c!=null)u.c.J(y.q).f.a0(D.arV)}finally{if(r.c!=null)r.q(new C.cJ2(r))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cJ0.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cJ1.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cJ2.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cJz.prototype={
$0(){var x=this.a
return x.q(new C.cJq(x))},
$S:0}
C.cJq.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cJA.prototype={
$1(d){var x=this.a
return x.q(new C.cJp(x,d))},
$S:54}
C.cJp.prototype={
$0(){return this.a.cx=A.z_(B.l.P(this.b,2))},
$S:0}
C.cJB.prototype={
$1(d){var x=this.a
return x.q(new C.cJo(x,d))},
$S:54}
C.cJo.prototype={
$0(){return this.a.cy=A.z_(B.l.P(this.b,2))},
$S:0}
C.cJC.prototype={
$1(d){var x=this.a
return x.q(new C.cJn(x,d))},
$S:2}
C.cJn.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cJD.prototype={
$1(d){var x=this.a
return x.q(new C.cJm(x,d))},
$S:2}
C.cJm.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cJF.prototype={
$1(d){var x=this.a
return x.q(new C.cJl(x,d))},
$S:2}
C.cJl.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cJG.prototype={
$1(d){var x=this.a
return x.q(new C.cJk(x,d))},
$S:2}
C.cJk.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cJH.prototype={
$1(d){var x=this.a
return x.q(new C.cJa(x,d))},
$S:2}
C.cJa.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cJI.prototype={
$1(d){var x=this.a
return x.q(new C.cJ_(x))},
$S:8}
C.cJ_.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cJJ.prototype={
$1(d){var x=this.a
return x.q(new C.cIZ(x))},
$S:8}
C.cIZ.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cIS.prototype={
$3(d,e,f){var x=this.a
return A.bh(null,x,x)},
$S:1939};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"eCu","F6",3)
var u
w(u=C.akM.prototype,"gaHA","Fs",0)
w(u,"gaHB","Ft",0)
w(u,"gbFx","KS",0)
w(u,"gaHS","S3",0)
v(C,"eCQ",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hC",function(){var t=null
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
v(C,"eCR",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hD",function(){var t=null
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
v(C,"eCS",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hI",function(){var t=null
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
x(C.VJ,A.awI)
w(A.a_,[C.abq,C.aHR,C.B_,C.OD,C.HV,C.Wu,C.a82,C.Wz,C.a88,C.a83,C.bi0])
w(A.ix,[C.bOF,C.bOG,C.bt5,C.bt6,C.bt8,C.duX,C.cIE,C.cIN,C.cIT,C.cJt,C.cJE,C.cJN,C.cJP,C.cJd,C.cJQ,C.cJu,C.cJv,C.cJw,C.cJx,C.cJA,C.cJB,C.cJC,C.cJD,C.cJF,C.cJG,C.cJH,C.cJI,C.cJJ,C.cIS])
x(C.aIF,C.aHR)
x(C.a9b,A.awL)
x(C.aBR,A.yg)
x(C.bt4,A.aHS)
w(A.jq,[C.bt7,C.cIy,C.cIz,C.cIx,C.cIB,C.cIC,C.cID,C.cIA,C.cIF,C.cIG,C.cIH,C.cIJ,C.cIK,C.cIL,C.cIM,C.cII,C.cIO,C.cIP,C.cIQ,C.cIR,C.cIU,C.cIV,C.cJj,C.cJi,C.cJM,C.cJg,C.cJh,C.cJf,C.cIX,C.cJO,C.cJe,C.cIW,C.cJc,C.cJR,C.cJ8,C.cJ9,C.cJb,C.cJS,C.cJ7,C.cJ6,C.cJ5,C.cJ4,C.cJ3,C.cJy,C.cJ0,C.cJ1,C.cJ2,C.cJz,C.cJq,C.cJp,C.cJo,C.cJn,C.cJm,C.cJl,C.cJk,C.cJa,C.cJ_,C.cIZ])
x(C.bsU,C.bt4)
x(C.P8,A.nS)
x(C.A4,A.yO)
x(C.cEc,A.ZC)
x(C.J_,A.jT)
x(C.akM,A.jJ)
w(A.jr,[C.cJr,C.cJs,C.cJL,C.cJK,C.cIY])})()
A.k5(b.typeUniverse,JSON.parse('{"aHR":{"aq":["B_"]},"aIF":{"aq":["B_"]},"aBR":{"yg":[]},"P8":{"nS":[]},"J_":{"aj":[],"v":[]},"akM":{"am":["J_"]}}'))
var y=(function rtii(){var x=A.aw
return{J:x("i4"),P:x("cb<ei?>"),U:x("cb<a6<e,@>?>"),I:x("i7<a_?>"),Q:x("pB"),L:x("cs"),r:x("c_"),D:x("lu"),g:x("Os"),Y:x("A4"),V:x("a3<b7>"),O:x("a3<W>"),R:x("a3<mJ>"),p:x("a3<v>"),j:x("R<@>"),W:x("R<a_?>"),f:x("a6<@,@>"),E:x("U<W,v>"),w:x("kd"),K:x("a_"),N:x("e"),h:x("B_"),i:x("nS"),F:x("ev"),l:x("v"),M:x("bN<nS>"),u:x("aV<nS>"),q:x("kB"),y:x("m0<@>"),v:x("aa"),z:x("@"),S:x("Wu?"),x:x("HV?"),A:x("R<a_?>?"),n:x("a6<a_?,a_?>?"),X:x("a_?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.Vc=new C.cEc()
D.b0u=new A.A(B.yf,36,B.aR,null,null,null)
D.aDe=new A.de(B.a2,null,null,D.b0u,null)
D.b2f=new A.A(B.a_g,36,B.aR,null,null,null)
D.aDJ=new A.de(B.a2,null,null,D.b2f,null)
D.aJR=new A.l3(28,null,null,null,null,null)
D.aMp=new A.ai(0,0,10,0)
D.aMH=new A.ai(0,5,8,0)
D.aU_=new A.a7(62848,"MaterialIcons",null,!1)
D.aVI=new A.a7(983528,"MaterialIcons",null,!1)
D.aWu=new A.A(B.om,16,B.bs,null,null,null)
D.aYZ=new A.A(B.of,18,B.B,null,null,null)
D.aSr=new A.a7(57648,"MaterialIcons",null,!1)
D.aZS=new A.A(D.aSr,null,null,null,null,null)
D.b_o=new A.A(B.Mi,null,B.a5,null,null,null)
D.b_p=new A.A(B.uG,18,null,null,null,null)
D.a1q=new A.A(B.Mj,10,B.B,null,null,null)
D.b2R=new A.A(B.a04,null,null,null,null,null)
D.b81=new A.A(B.uI,null,B.bs,null,null,null)
D.aSR=new A.a7(58554,"MaterialIcons",null,!1)
D.b8r=new A.A(D.aSR,null,null,null,null,null)
D.bat=new A.aU(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.aSF=new A.a7(58044,"MaterialIcons",null,!1)
D.aYT=new A.A(D.aSF,null,null,null,null,null)
D.bbh=new A.aU(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aYT,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.bcv=new C.A4(0,"paused")
D.bcw=new C.A4(1,"running")
D.bcx=new C.A4(2,"success")
D.bcy=new C.A4(3,"canceled")
D.bcz=new C.A4(4,"error")
D.c_M=x([D.bcv,D.bcw,D.bcx,D.bcy,D.bcz],A.aw("a3<A4>"))
D.cKq=new A.bf(-12,"-12\xb0 (Authentic)")
D.cKn=new A.bf(0,"0\xb0 (Straight)")
D.cK0=new A.bf(-20,"-20\xb0 (Tilt)")
D.cJO=new A.bf(12,"+12\xb0 (Right)")
D.c20=x([D.cKq,D.cKn,D.cK0,D.cJO],A.aw("a3<+(an,e)>"))
D.ckD=x([B.RL,B.Hj,B.Hk,B.zY,B.RM],A.aw("a3<Ec>"))
D.aOE=new A.ai(4,0,0,8)
D.dgo=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.kY,null,null,null,null,null,null,null,null)
D.cCs=new A.P(D.aOE,D.dgo,null)
D.dqZ=new A.h("Could not save template right now. Please check your connection and try again.",null,null,null,null,null,null,null,null,null,null)
D.cRe=new A.br(D.dqZ,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d8q=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cRf=new A.br(D.d8q,B.Y,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d56=new A.h("Could not generate receipt preview right now. Please try again.",null,null,null,null,null,null,null,null,null,null)
D.cRr=new A.br(D.d56,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dpH=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cRP=new A.br(D.dpH,B.Y,null,null,null,null,null,null,B.ab,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.do4=new A.h("Could not repair template settings right now. Please try again.",null,null,null,null,null,null,null,null,null,null)
D.cSM=new A.br(D.do4,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d7E=new A.h("Could not remove image background right now. Please try a different image.",null,null,null,null,null,null,null,null,null,null)
D.arV=new A.br(D.d7E,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.doY=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cTv=new A.br(D.doY,B.Y,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d4q=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d5m=new A.h("Show Helpline & Email",null,B.i3,null,null,null,null,null,null,null,null)
D.d5n=new A.h("Stamp Rotation Angle",null,B.hH,null,null,null,null,null,null,null,null)
D.d6o=new A.h("Renders transparent high-res logo alongside title",null,B.cI,null,null,null,null,null,null,null,null)
D.d6S=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d7J=new A.h("Show Terms & Conditions",null,B.i3,null,null,null,null,null,null,null,null)
D.d9m=new A.h("Presets: ",null,B.qo,null,null,null,null,null,null,null,null)
D.d9s=new A.h("Remove Custom Watermark",null,B.jE,null,null,null,null,null,null,null,null)
D.dal=new A.h("Background Watermark Logo",null,B.fR,null,null,null,null,null,null,null,null)
D.daX=new A.h("Show Library Logo in Header",null,B.i3,null,null,null,null,null,null,null,null)
D.db6=new A.h("Show Allocated Seat & Hall",null,B.i3,null,null,null,null,null,null,null,null)
D.dbX=new A.h("A4 Full Sheet",null,B.Hu,null,null,null,null,null,null,null,null)
D.dd3=new A.h("Watermark Faintness / Opacity",null,B.hH,null,null,null,null,null,null,null,null)
D.cXj=new A.T(!0,B.bs,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.ddp=new A.h("Revert to Main Logo",null,D.cXj,null,null,null,null,null,null,null,null)
D.deY=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cI,null,null,null,null,null,null,null,null)
D.dg7=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cI,null,null,null,null,null,null,null,null)
D.dhk=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.e6,null,null,null,null,null,null,null,null)
D.dhL=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.dhR=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.i3,null,null,null,null,null,null,null,null)
D.djL=new A.h("Includes authorized signature line below the official seal",null,B.cI,null,null,null,null,null,null,null,null)
D.dkt=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dln=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.auu=new A.h("Auto-Remove Paper Background",null,B.bx,null,null,null,null,null,null,null,null)
D.dnI=new A.h("Remove Stamp",null,B.Hz,null,null,null,null,null,null,null,null)
D.dpp=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.qo,null,null,null,null,null,null,null,null)
D.dqa=new A.h("Remove Stamp",null,B.jE,null,null,null,null,null,null,null,null)
D.dqt=new A.h("Watermark Size / Coverage",null,B.hH,null,null,null,null,null,null,null,null)
D.drn=new A.h("Show Authorized Signatory Line",null,B.i3,null,null,null,null,null,null,null,null)
D.dsn=new A.h("Prints official helpline and reception email under title",null,B.cI,null,null,null,null,null,null,null,null)
D.dsC=new A.h("Stamp Size / Scale",null,B.hH,null,null,null,null,null,null,null,null)
D.duJ=A.ck("VJ")
D.dv7=A.ck("abq")
D.dvf=A.ck("B_")})();(function staticFields(){$.dHC=A.J(y.N,A.aw("VJ"))
$.ejl=A.J(y.N,A.aw("a9b"))
$.dUU=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eK2","dNR",()=>new C.bi0(B.c.gc8("")?".":""))})()};
(a=>{a["TgB0JsPzVdEIcqsTSUzkjAqDG5M="]=a.current})($__dart_deferred_initializers__);