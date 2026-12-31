((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
ei4(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.e2y("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.e2y("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.c.aI(s,"gs://"))w=B.c.hS(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dIR.aq(v)){t=$.dIR.h(0,v)
t.toString
return t}u=new C.VQ(d,w,t,"plugins.flutter.io/firebase_storage")
$.dIR.j(0,v,u)
return u},
e2y(d){throw A.w(A.ehV("no-bucket",d,"firebase_storage",null))},
abC(d,e){A.C(e,$.dGp(),!0)
return new C.abB(e,d)},
bP4(d,e){A.C(e,$.a2S(),!0)
return new C.B4(e,d)},
VQ:function VQ(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
abB:function abB(d,e){this.a=d
this.b=e},
aI9:function aI9(){},
bP7:function bP7(d,e,f){this.a=d
this.b=e
this.c=f},
bP8:function bP8(d){this.a=d},
aIY:function aIY(d,e){this.a=d
this.b=e},
B4:function B4(d,e){this.a=d
this.b=e},
ekI(d){return new C.WF(d.a,d.b,d.c,d.d,d.e,d.f)},
a9m:function a9m(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dWf(d,e){var x=A.dKo(e),w=$.dGp()
x=new C.aC8(x,d)
$.dS().j(0,x,w)
return x},
aC8:function aC8(d,e){this.a=d
this.b=e},
ekK(d,e,f,g,h){var x,w,v=e.b
v=$.dP7().a8N(new C.OL(e.ghB().a.a,null,v),new C.I1(v,f,"putData"),g,C.ekI(h),d)
x=$.dGr()
w=new C.btd(v,e)
$.dS().j(0,w,x)
w.ba9(d,e,f,v)
return w},
bto:function bto(){},
btr:function btr(d,e){this.a=d
this.b=e},
btp:function btp(){},
btq:function btq(){},
bts:function bts(d){this.a=d},
btd:function btd(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
ekM(d,e,f){var x=$.a2S(),w=new C.Pg(d,f,e,f)
$.dS().j(0,w,x)
return w},
Pg:function Pg(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
e1C(d,e,f){var x,w,v,u=null
if(d==null)throw A.w(A.lW("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aR(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bh(w)
v=A.Q(x.h(d,1))
throw A.w(A.lW(w,x.h(d,2),v,u))}else if(x.gc9(d)&&x.h(d,0)==null)throw A.w(A.lW("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.db(d)},
lM(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.a6(d)===J.a6(e)&&A.HQ(d,0,y.z).hf(0,new C.dwb(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gH(d)!==e.gH(e))return!1
for(x=d.geQ(),x=x.gae(x);x.G();){w=x.ga1()
u=e.geQ()
u=u.gae(u)
t=w.a
for(;;){if(!u.G()){v=!1
break}s=u.ga1()
if(C.lM(t,s.a))if(C.lM(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
Fe(d){var x,w,v
if(y.j.b(d))return A.bv(J.eN(d,C.eDU(),y.X))
if(y.f.b(d)){for(x=d.geQ(),x=x.gae(x),w=0;x.G();){v=x.ga1()
w+=(C.Fe(v.a)*31^C.Fe(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gK(9221120237041091e3)
if(x&&d===0)return B.j.gK(0)
return J.aO(d)},
dwb:function dwb(d){this.a=d},
A9:function A9(d,e){this.a=d
this.b=e},
OL:function OL(d,e,f){this.a=d
this.b=e
this.c=f},
I1:function I1(d,e,f){this.a=d
this.b=e
this.c=f},
WA:function WA(d){this.a=d},
a8c:function a8c(d,e){this.a=d
this.b=e},
WF:function WF(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a8i:function a8i(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a8d:function a8d(d,e,f){this.a=d
this.b=e
this.c=f},
cEM:function cEM(){},
bik:function bik(d){this.b=d},
enA(){return new C.J7(null)},
J7:function J7(d){this.a=d},
al1:function al1(d,e,f,g,h){var _=this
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
cJ7:function cJ7(d){this.a=d},
cJ8:function cJ8(d){this.a=d},
cJ6:function cJ6(d,e){this.a=d
this.b=e},
cJd:function cJd(d){this.a=d},
cJa:function cJa(d){this.a=d},
cJb:function cJb(d){this.a=d},
cJc:function cJc(d,e){this.a=d
this.b=e},
cJ9:function cJ9(d){this.a=d},
cJe:function cJe(d){this.a=d},
cJf:function cJf(d,e){this.a=d
this.b=e},
cJg:function cJg(d){this.a=d},
cJm:function cJm(d,e){this.a=d
this.b=e},
cJi:function cJi(d){this.a=d},
cJj:function cJj(d){this.a=d},
cJk:function cJk(d){this.a=d},
cJl:function cJl(d,e){this.a=d
this.b=e},
cJh:function cJh(d){this.a=d},
cJn:function cJn(d,e){this.a=d
this.b=e},
cJo:function cJo(d){this.a=d},
cJp:function cJp(d,e){this.a=d
this.b=e},
cJq:function cJq(d){this.a=d},
cJt:function cJt(d){this.a=d},
cJu:function cJu(d){this.a=d},
cJs:function cJs(d){this.a=d},
cK0:function cK0(d){this.a=d},
cK1:function cK1(d){this.a=d},
cKk:function cKk(d){this.a=d},
cKj:function cKj(d,e){this.a=d
this.b=e},
cJx:function cJx(d){this.a=d},
cK2:function cK2(d){this.a=d},
cJT:function cJT(d){this.a=d},
cKd:function cKd(d){this.a=d},
cJS:function cJS(d,e){this.a=d
this.b=e},
cKl:function cKl(d,e){this.a=d
this.b=e},
cJQ:function cJQ(d){this.a=d},
cJR:function cJR(d){this.a=d},
cKm:function cKm(d){this.a=d},
cJP:function cJP(d,e){this.a=d
this.b=e},
cJw:function cJw(d,e){this.a=d
this.b=e},
cKn:function cKn(d,e){this.a=d
this.b=e},
cJO:function cJO(d,e){this.a=d
this.b=e},
cKo:function cKo(d){this.a=d},
cJN:function cJN(d,e){this.a=d
this.b=e},
cJv:function cJv(d,e){this.a=d
this.b=e},
cKp:function cKp(d){this.a=d},
cJM:function cJM(d,e){this.a=d
this.b=e},
cKq:function cKq(d,e){this.a=d
this.b=e},
cJI:function cJI(d){this.a=d},
cJJ:function cJJ(d,e){this.a=d
this.b=e},
cJL:function cJL(d){this.a=d},
cKr:function cKr(d){this.a=d},
cJH:function cJH(d){this.a=d},
cK3:function cK3(d){this.a=d},
cJG:function cJG(d,e){this.a=d
this.b=e},
cK4:function cK4(d,e){this.a=d
this.b=e},
cJF:function cJF(d,e){this.a=d
this.b=e},
cK5:function cK5(d){this.a=d},
cJE:function cJE(d,e){this.a=d
this.b=e},
cK6:function cK6(d){this.a=d},
cJD:function cJD(d,e){this.a=d
this.b=e},
cK7:function cK7(d,e,f){this.a=d
this.b=e
this.c=f},
cJA:function cJA(d){this.a=d},
cJB:function cJB(d,e){this.a=d
this.b=e},
cJC:function cJC(d){this.a=d},
cK8:function cK8(d){this.a=d},
cK_:function cK_(d){this.a=d},
cK9:function cK9(d){this.a=d},
cJZ:function cJZ(d,e){this.a=d
this.b=e},
cKa:function cKa(d){this.a=d},
cJY:function cJY(d,e){this.a=d
this.b=e},
cKb:function cKb(d){this.a=d},
cJX:function cJX(d,e){this.a=d
this.b=e},
cKc:function cKc(d){this.a=d},
cJW:function cJW(d,e){this.a=d
this.b=e},
cKe:function cKe(d){this.a=d},
cJV:function cJV(d,e){this.a=d
this.b=e},
cKf:function cKf(d){this.a=d},
cJU:function cJU(d,e){this.a=d
this.b=e},
cKg:function cKg(d){this.a=d},
cJK:function cJK(d,e){this.a=d
this.b=e},
cKh:function cKh(d){this.a=d},
cJz:function cJz(d){this.a=d},
cKi:function cKi(d){this.a=d},
cJy:function cJy(d){this.a=d},
cJr:function cJr(d){this.a=d},
e30(d,e){if(!y.L.b(d)||!(d instanceof A.r_))A.oZ(d,e)
A.oZ(new A.og("firebase_storage",d.b,d.a,null),e)},
eAZ(d,e,f){var x=A.pA(d,e),w=new A.aV($.b3,f.i("aV<0>"))
w.nm(x)
return w},
hC(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LE(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.L([B.rr,new A.c2("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.oa,new A.c2("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.ob,new A.c2("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.oc,new A.c2("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.od,new A.c2("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.oe,new A.c2("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.of,new A.c2("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.ps,new A.c2("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.ry,new A.c2("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xV,new A.c2("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.rs,new A.c2("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.rt,new A.c2("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.ru,new A.c2("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.rv,new A.c2("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.rw,new A.c2("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.rx,new A.c2("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.uD,new A.c2("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xW,new A.c2("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hD(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LE(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.L([B.rr,new A.c2("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.oa,new A.c2("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.ob,new A.c2("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.oc,new A.c2("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.od,new A.c2("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.oe,new A.c2("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.of,new A.c2("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.ps,new A.c2("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.ry,new A.c2("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xV,new A.c2("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.rs,new A.c2("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.rt,new A.c2("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.ru,new A.c2("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.rv,new A.c2("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.rw,new A.c2("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.rx,new A.c2("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.uD,new A.c2("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xW,new A.c2("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
hI(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LE(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.L([B.rr,new A.c2("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.oa,new A.c2("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.ob,new A.c2("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.oc,new A.c2("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.od,new A.c2("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.oe,new A.c2("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.of,new A.c2("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xV,new A.c2("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.rs,new A.c2("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.rt,new A.c2("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.ru,new A.c2("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.rv,new A.c2("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.rw,new A.c2("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.rx,new A.c2("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[13],C)
D=c[81]
E=c[70]
C.VQ.prototype={
t(d,e){if(e==null)return!1
return e instanceof C.VQ&&e.d.a.a===this.d.a.a&&e.e===this.e},
gK(d){return A.aP(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dvD.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.abB.prototype={
gdh(){return B.h.gam(this.a.a.a.split("/"))},
bOi(d){var x,w
if(d.e!=null)return d
x=B.h.gam(this.a.a.a.split("/"))
w=$.dGy().aqy(x,null)
if(w==null)return d
return new A.Zp(d.a,d.b,d.c,d.d,w,d.f)},
t(d,e){if(e==null)return!1
return e instanceof C.abB&&e.a.a.a===this.a.a.a&&e.b.t(0,this.b)},
gK(d){return A.aP(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dw1.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aI9.prototype={
p5(d,e){return this.bRg(d,e)},
cl(d){return this.p5(d,null)},
bRg(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$p5=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHQ().p5(d,e),$async$p5)
case 3:v=C.bP4(u.b,t.gPq())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$p5,w)},
eF(d,e,f){return this.a.gHQ().eF(new C.bP7(this,d,f),e,f)},
bv(d,e){return this.eF(d,null,e)},
ja(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$ja=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHQ().ja(d),$async$ja)
case 3:v=C.bP4(u.b,t.gPq())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$ja,w)},
fQ(d,e){return this.a.gHQ().bv(new C.bP8(this),y.h).fQ(d,e)},
eG(d){return this.fQ(d,null)},
$ias:1}
C.aIY.prototype={}
C.B4.prototype={
t(d,e){var x,w
if(e==null)return!1
if(e instanceof C.B4){x=e.b
w=this.b
x=C.abC(x,e.a.gL()).t(0,C.abC(w,this.a.gL()))&&x.t(0,w)}else x=!1
return x},
gK(d){var x=this.b
return A.aP(x,C.abC(x,this.a.gL()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dw9.p(0)+"(ref: "+C.abC(this.b,x.gL()).p(0)+", state: "+x.gbn().p(0)+")"}}
C.a9m.prototype={
aR4(d,e){var x,w=d.a.a+"|"+e,v=$.ekH,u=v.h(0,w)
if(u==null){u=$.b1q()
x=new C.a9m(12e4,6e5,6e5,d,e)
$.dS().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
asX(d){return C.dWf(this,d)}}
C.aC8.prototype={
gc4a(){var x=this.b
return new C.OL(x.ghB().a.a,null,x.b)},
gc4b(){var x=this.a.a
return new C.I1(this.b.b,x,B.h.gam(x.split("/")))},
v1(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$v1=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dP7().a8M(s.gc4a(),s.gc4b()),$async$v1)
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
C.e30(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$v1,w)},
asi(d,e){var x=$.dWb
$.dWb=x+1
return C.ekK(x,this.b,this.a.a,d,e)}}
C.bto.prototype={
ba9(d,e,f,g){var x=this,w=new C.btr(x,f).$0()
x.e=A.iw(w,new C.btp(),new C.btq(),A.I(w).i("aS.T"))
x.x=C.ekM(x.w,B.Hl,A.L(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gPq(){var x=this.x
x===$&&A.b()
return x},
gHQ(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHQ=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e7(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.eAZ(t,A.pm(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gam(0).cl(new C.bts(u))
t=u.d
v=(t==null?u.d=new A.bQ(new A.aV($.b3,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHQ,w)}}
C.btd.prototype={}
C.Pg.prototype={
gL(){return C.dWf(this.c,this.d.h(0,"path"))}}
C.A9.prototype={
X(){return"InternalStorageTaskState."+this.b}}
C.OL.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.OL)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lM(x.a,e.a)&&C.lM(x.b,e.b)&&C.lM(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Fe(w)}}
C.I1.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.I1)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lM(x.a,e.a)&&C.lM(x.b,e.b)&&C.lM(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Fe(w)},
gdh(){return this.c}}
C.WA.prototype={
t(d,e){if(e==null)return!1
if(!(e instanceof C.WA)||A.ag(e)!==A.ag(this))return!1
if(this===e)return!0
return C.lM(this.a,e.a)},
gK(d){var x=[A.ag(this)]
B.h.B(x,[this.a])
return C.Fe(x)}}
C.a8c.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8c)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lM(x.a,e.a)&&C.lM(x.b,e.b)},
gK(d){var x=[A.ag(this)]
B.h.B(x,[this.a,this.b])
return C.Fe(x)}}
C.WF.prototype={
RU(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.WF)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lM(x.a,e.a)&&C.lM(x.b,e.b)&&C.lM(x.c,e.c)&&C.lM(x.d,e.d)&&C.lM(x.e,e.e)&&C.lM(x.f,e.f)},
gK(d){var x=[A.ag(this)]
B.h.B(x,this.RU())
return C.Fe(x)}}
C.a8i.prototype={
RU(){var x=this
return[x.a,x.b,x.c,x.d]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8i)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lM(x.a,e.a)&&C.lM(x.b,e.b)&&C.lM(x.c,e.c)&&C.lM(x.d,e.d)},
gK(d){var x=[A.ag(this)]
B.h.B(x,this.RU())
return C.Fe(x)}}
C.a8d.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8d)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lM(x.a,e.a)&&C.lM(x.b,e.b)&&C.lM(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Fe(w)}}
C.cEM.prototype={
cU(d,e){var x=this
if(A.fq(e)){d.cS(4)
d.yg(e)}else if(e instanceof C.A9){d.cS(129)
x.cU(d,e.a)}else if(e instanceof C.OL){d.cS(130)
x.cU(d,[e.a,e.b,e.c])}else if(e instanceof C.I1){d.cS(131)
x.cU(d,[e.a,e.b,e.c])}else if(e instanceof C.WA){d.cS(132)
x.cU(d,[e.a])}else if(e instanceof C.a8c){d.cS(133)
x.cU(d,[e.a,e.b])}else if(e instanceof C.WF){d.cS(134)
x.cU(d,e.RU())}else if(e instanceof C.a8i){d.cS(135)
x.cU(d,e.RU())}else if(e instanceof C.a8d){d.cS(136)
x.cU(d,[e.a,e.b,e.c])}else x.Bd(d,e)},
ne(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.cy(p.es(e))
return x==null?null:D.c04[x]
case 130:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=v.h(w,0)
u.toString
A.bh(u)
t=A.Q(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.OL(u,t,A.bh(w))
case 131:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=v.h(w,0)
u.toString
A.bh(u)
t=v.h(w,1)
t.toString
A.bh(t)
w=v.h(w,2)
w.toString
return new C.I1(u,t,A.bh(w))
case 132:w=p.es(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.WA(w==null?null:w.hU(0,y.T,y.X))
case 133:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=v.h(w,0)
u.toString
return new C.a8c(A.cx(u),A.Q(v.h(w,1)))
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
w=v}return new C.WF(u,t,s,r,q,w)
case 135:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=v.h(w,0)
u.toString
A.cx(u)
t=y.S.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a8i(u,t,s,A.cx(w))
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
return new C.a8d(t,r,J.jq(v.a(w),s))
default:return p.EG(d,e)}}}
C.bik.prototype={
a8M(d,e){return this.c5d(d,e)},
c5d(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8M=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.i9(t,D.Vh,null,y.I).hj([d,e]),$async$a8M)
case 3:s=r.e1C(q.a(g),t,!1)
s.toString
v=A.bh(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8M,w)},
a8N(d,e,f,g,h){return this.c5e(d,e,f,g,h)},
c5e(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8N=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.i9(t,D.Vh,null,y.I).hj([d,e,f,g,h]),$async$a8N)
case 3:s=r.e1C(q.a(j),t,!1)
s.toString
v=A.bh(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8N,w)}}
C.J7.prototype={
ab(){var x=A.L(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.aA()
return new C.al1(x,new A.az(new A.aW("REC",B.ak,B.ag),w),new A.az(B.aw,w),new A.az(new A.aW("Thank you for your payment! \ud83d\udcda",B.ak,B.ag),w),B.kw)}}
C.al1.prototype={
av(){this.aF()
this.Kp()},
v(){var x=this,w=x.x,v=w.V$=$.aA()
w.a_$=0
w=x.y
w.V$=v
w.a_$=0
w=x.z
w.V$=v
w.a_$=0
x.aA()},
Kp(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$Kp=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gL()
k=$.aD()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.c4(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h5(B.kB,null,y.z),$async$Kp)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.c4(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.d7():o
case 4:if(i.length===0){r.q(new C.cJ7(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.J():l).C("[DEFAULT]")
A.C(n,$.a5(),!0)
x=10
return A.d(A.a2(new A.H(n)).n("libraries").u(i).n("settings").u("receipt_template").U(),$async$Kp)
case 10:q=e
if(q.gaM()&&r.c!=null){l=q.F()
r.ayI(l==null?A.K(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.q(new C.cJ8(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kp,w)},
ayI(d){this.q(new C.cJ6(this,d))},
KI(d,e,f){return this.bCE(d,e,f)},
bCE(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$KI=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.To(f)
if(s!=null){r=s
if(r.gbT()>300||r.gb7()>300){p=r
o=r.gbT()>=r.gb7()?300:null
r=A.Fl(p,r.gb7()>r.gbT()?300:null,B.yH,o)}k=new Uint8Array(A.cG(A.b0P(r,9)))
if(J.a6(k)>102400){r=A.Fl(r,220,B.yH,220)
k=new Uint8Array(A.cG(A.b0P(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.J():p).C("[DEFAULT]")
A.C(m,$.a5(),!0)
p=C.ei4(new A.H(m))
o=p.c
if(o==null){o=$.dIQ
if(o==null){o=$.b1q()
l=new C.a9m(12e4,6e5,6e5,null,"")
$.dS().j(0,l,o)
$.dIQ=l
o=l}o=p.c=o.aR4(p.d,p.e)}p=C.abC(p,o.asX("/"))
o=p.a
q=C.abC(p.b,o.b.asX(o.a.bRx("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.asi(p,o.bOi(new A.Zp(null,null,null,null,"image/png",null)))
A.C(o,$.dGr(),!0)
x=7
return A.d(new C.aIY(o,l),$async$KI)
case 7:x=8
return A.d(q.a.v1(),$async$KI)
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
v="data:image/png;base64,"+B.eW.gjS().bx(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KI,w)},
Fs(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Fs=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gL()
f=g.E($.aD(),y.T)
if(f==null){g=g.E($.c4(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.d7():i
if(J.a6(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dM(null,new C.cJd(r),g,!1,null,null,!0,!1,y.g),$async$Fs)
case 3:p=a0
if(p==null){x=1
break}r.q(new C.cJe(r))
$.j6=!0
u=5
o=new A.HN()
x=8
return A.d(o.WV(80,800,p),$async$Fs)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ko(),$async$Fs)
case 9:m=a0
l=A.bn6(m,220)
x=10
return A.d(r.KI(q,"stamp",l),$async$Fs)
case 10:k=a0
if(r.c!=null){r.q(new C.cJf(r,k))
g=r.c
g.toString
A.b3m(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ae(e)
g=r.c
if(g!=null)A.Mh(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.j6=!1
$.mM=null
A.t6()
if(r.c!=null)r.q(new C.cJg(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fs,w)},
Ft(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Ft=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gL()
d=e.E($.aD(),y.T)
if(d==null){d=e.E($.c4(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.d7():i
if(J.a6(q)===0){x=1
break}e=e.E($.c4(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dM(null,new C.cJm(r,h),e,!1,null,null,!0,!1,y.N),$async$Ft)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.c.aI(h,"data:image")||h.length>2000)e.a=r.ae1(h,250)
if(r.c!=null){r.q(new C.cJn(e,r))
e=r.c
e.toString
A.b3m(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.jz:B.k5
r.q(new C.cJo(r))
$.j6=!0
u=5
o=new A.HN()
x=8
return A.d(o.WV(80,800,p),$async$Ft)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ko(),$async$Ft)
case 9:m=a2
l=A.bn6(m,235)
x=10
return A.d(r.KI(q,"watermark",l),$async$Ft)
case 10:k=a2
if(r.c!=null){r.q(new C.cJp(r,k))
e=r.c
e.toString
A.b3m(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ae(a0)
e=r.c
if(e!=null)A.Mh(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.j6=!1
$.mM=null
A.t6()
if(r.c!=null)r.q(new C.cJq(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Ft,w)},
ae1(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.c.m(d,",")?d.split(",")[1]:d
r=J.vF(x)
r=A.aB(r,"\n","")
w=A.aB(r,"\r","")
v=B.fZ.bx(w)
u=A.To(v)
if(u==null)return d
t=u
if(t.gbT()>e||t.gb7()>e){r=t
q=t.gbT()>=t.gb7()?e:null
t=A.Fl(r,t.gb7()>t.gbT()?e:null,B.yH,q)}s=new Uint8Array(A.cG(A.b0P(t,9)))
if(J.a6(s)>61440){t=A.Fl(t,180,B.yH,180)
s=new Uint8Array(A.cG(A.b0P(t,9)))}r=s
r=B.eW.gjS().bx(r)
return"data:image/png;base64,"+r}catch(p){return d}},
KZ(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3
var $async$KZ=A.j(function(a4,a5){if(a4===1){t.push(a5)
x=u}for(;;)switch(x){case 0:a0=r.gL()
a1=a0.E($.aD(),y.T)
if(a1==null||a1.length===0){j=a0.E($.c4(),y.P).gA()
i=j==null?null:j.a
a1=i==null?A.d7():i}if(a1.length===0){x=1
break}r.q(new C.cJt(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.c.aI(q,"data:image")||q.length>2000){q=r.ae1(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.c.aI(p,"data:image")||p.length>2000){p=r.ae1(p,512)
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
J.E(n,"primaryColor",B.c.br(B.c.dU(B.j.iu(r.fx.S(),16),8,"0"),2).toUpperCase())
m=n
n=$.f
e=(n==null?$.f=$.J():n).C("[DEFAULT]")
A.C(e,$.a5(),!0)
n=A.a2(new A.H(e)).n("libraries").u(a1).n("settings").u("receipt_template")
l=A.cJ(m,j,g)
g=$.aH().aa()
J.E(l,"updatedAt",new A.aa(g,g))
g=A.cZ(!0)
l=A.dg(l)
l.toString
x=7
return A.d(n.a.bb(l,g),$async$KZ)
case 7:u=9
x=12
return A.d(A.bW(),$async$KZ)
case 12:k=a5
x=13
return A.d(k.aX("String","cached_receipt_template_"+a1,B.bE.iS(m,null)),$async$KZ)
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
a0.bW($.a32())
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cSn)
s.push(6)
x=5
break
case 4:u=3
a3=t.pop()
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cRL)
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.q(new C.cJu(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KZ,w)},
Se(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8
var $async$Se=A.j(function(a9,b0){if(a9===1){u.push(b0)
x=v}for(;;)switch(x){case 0:e=t.gL().E($.c4(),y.P).gA()
d=e==null?A.dJB(4280171146,"Station Road, City Centre","","","",B.z9,"","+91 9800000000",new A.af(Date.now(),0,!1),"",!1,B.akC,B.z6,"soft_hard",B.k7,null,"",3,"",18,"","+91 9800000000","preview_lib",!1,"",null,null,null,null,"","","",1,0,0,0,"CC","Study Library Center",null,72,"6 AM - 11 PM","","preview_admin","",null,null,null,"",B.EH,7,"Maintain silence.","founder","999293",10,"",B.hH,"active","","en",null,new A.af(Date.now(),0,!1),"",!0,24,B.tz,"",80,"Your Peaceful Study Haven","","","","","","","",B.PY,"","",""):e
a0=d.dy.length!==0?d.dy:"CC"
a1=a0+A.b4(new A.af(Date.now(),0,!1))+"0002"
a2=A.aHP(null,"Main Street, Parli",null,null,!1,null,"",null,null,"City College","Pharmacy",new A.af(Date.now(),0,!1),null,B.fj,null,null,null,null,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.ju,null,null,"","XXXX-XXXX-1234",null,null,B.dN,null,!1,a1,null,!1,!1,!1,!1,null,null,null,null,a1,B.ch,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.aa,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a3=A.v3(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.eF,3,!1,"PLAN-001",!0,!1,d.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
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
g=new A.af(Date.now(),0,!1).cV(2592e9)
s=A.wm(j,null,new A.af(Date.now(),0,!1),B.fj,null,null,null,null,a5+A.b4(new A.af(o,0,!1))+"-0001",null,null,!1,!1,n,null,"UPI",null,k,a5+A.b4(new A.af(m,0,!1))+"-0001",null,null,i,null,B.iq,l,null,null,null,null,new A.af(h,0,!1),g)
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
J.E(r,"primaryColor",B.c.br(B.c.dU(B.j.iu(t.fx.S(),16),8,"0"),2).toUpperCase())
J.E(r,"footerText",B.c.l(t.z.a.a))
q=r
x=6
return A.d(new A.Dt().aZD(s,a2,a3,d,q,"12"),$async$Se)
case 6:p=b0
x=7
return A.d(A.bAs(!0,B.oA,"Fee_Receipt_Sample.pdf",new C.cJs(p),!1),$async$Se)
case 7:v=1
x=5
break
case 3:v=2
a8=u.pop()
r=t.c
if(r!=null)r.J(y.q).f.a0(D.cRY)
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$Se,w)},
R(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2=this,d3=null,d4="Receipt Template",d5="Seat Number",d6="Signature",d7=d2.gL()
d7.l4($.aD(),new C.cK0(d2),y.T)
x=A.D(d8)
w=d7.W($.c4(),y.P).gA()
v=w==null
u=v?d3:w.d
if(u==null)u=""
t=d2.ch
t=t!=null&&t.length!==0?t:u
d7.l4($.a32(),new C.cK1(d2),y.U)
if(d2.fy){d7=A.ar(d8,B.Q,y.J)
d7=d7==null?d3:d7.ga8H()
return A.cs(A.dc(d3,d3,d3,!0,!0,d3,d3,1,d3,d3,d3,!1,d3,!1,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,A.c(d7==null?d4:d7,d3,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3,1,d3,!0),d3,B.bp,d3,!1,d3,d3)}d7=A.ar(d8,B.Q,y.J)
s=d7==null?d3:d7.ga8H()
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
b2=d2.fx.p8()<0.45?B.B:B.cQ
b3=d2.fx.k(0.08)
b4=d2.fx.k(0.35)
b0=A.i(16)
b5=A.V(B.N5,d2.fx,d3,d3,d3,18)
b6=r.ok.x
b7=y.p
b6=A.q(A.a([b5,B.D,A.F(A.c("Live Instant Receipt Preview (A4)",d3,1,B.T,d3,d3,b6==null?d3:b6.aU(B.w),d3,d3,d3),1,d3),A.dK(B.a2e,D.dmd,d2.gaIk(),A.dY(d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,B.ac))],b7),B.k,B.f,B.i,0,d3,d3)
b5=A.i(12)
b8=A.a_(B.bQ,1)
b9=y.V
c0=A.a([new A.b8(0,B.an,B.Z.k(0.05),B.eQ,10)],b9)
c1=A.i(12)
c2=A.a([],b7)
if(d2.CW&&t.length!==0){c3=B.l.a4(d2.cx,0.02,0.35)
c4=B.l.a4(d2.cy,0.4,1.05)
c2.push(A.mS(0,A.aG(A.kB(A.Et(B.a2,d2.aIi(t,150),c4,d3,d3,!0),c3),d3,d3)))}c3=A.a([],b7)
if(j!==!1){j=A.i(8)
c4=A.a_(b4,1)
c5=p.length!==0?A.iA(A.i(7),d2.aIj(p,B.dq,36),B.bW):A.V(B.uS,d2.fx,d3,d3,d3,20)
B.h.B(c3,A.a([A.r(d3,c5,B.m,d3,d3,new A.u(b3,d3,c4,j,d3,d3,B.p),d3,36,d3,d3,d3,d3,d3,36),B.aj],b7))}j=A.a([],b7)
if(i!==!1)j.push(A.c(q.toUpperCase(),d3,1,B.T,d3,d3,d2.oM(d2.fx,B.l.a4(d2.db*0.56,11,16),B.bb),d3,d3,d3))
if(f===!0)j.push(A.c(m,d3,d3,d3,d3,d3,d2.bCy(B.bL,8.5,B.hm),d3,d3,d3))
if(h!==!1)j.push(A.c(o,d3,1,B.T,d3,d3,d2.KG(B.aE,8.5),d3,d3,d3))
if(g!==!1)j.push(A.c("Helpline: "+n,d3,d3,d3,d3,d3,d2.oM(B.bL,8.5,B.W),d3,d3,d3))
c3.push(A.F(A.y(j,B.x,d3,B.f,B.i,0,B.n),1,d3))
j=A.i(12)
i=A.a_(b4,1)
c3.push(A.y(A.a([A.r(d3,A.c("\u2022 PAYMENT CONFIRMED",d3,d3,d3,d3,d3,d2.oM(d2.fx,7.5,B.w),d3,d3,d3),B.m,d3,d3,new A.u(b3,d3,i,j,d3,d3,B.p),d3,d3,d3,d3,B.um,d3,d3,d3),B.aH,A.c("ORIGINAL STUDENT COPY",d3,d3,d3,d3,d3,d2.oM(B.ed,6.5,B.w),d3,d3,d3)],b7),B.f1,d3,B.f,B.i,0,B.n))
c3=A.q(c3,B.x,B.f,B.i,0,d3,d3)
j=A.qH(b4,d3,14,d3,d3)
i=A.i(6)
h=A.a_(b4,1)
g=A.a([A.c("RECEIPT INFO",d3,d3,d3,d3,d3,d2.oM(d2.fx,7,B.w),d3,d3,d3),B.d4],b7)
if(e!==!1)g.push(A.c("No: "+(l+"-"+A.b4(new A.af(v,0,!1))+"-0001"),d3,d3,d3,d3,d3,d2.oM(B.bT,8,B.w),d3,d3,d3))
if(d!==!1)g.push(A.c("Date: 28 Nov 2026",d3,d3,d3,d3,d3,d2.KG(B.bT,8),d3,d3,d3))
if(a4!==!1)g.push(A.c("Mode: UPI",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.w),d3,d3,d3))
v=A.F(A.r(d3,A.y(g,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,B.un,d3,d3,d3),1,d3)
i=A.i(6)
h=A.a_(b4,1)
g=A.a([A.c("STUDENT & DESK",d3,d3,d3,d3,d3,d2.oM(d2.fx,7,B.w),d3,d3,d3),B.d4],b7)
if(a0!==!1)g.push(A.c("Ashish Wagesh Chaudhari",d3,d3,d3,d3,d3,d2.oM(B.bT,8,B.w),d3,d3,d3))
if(a1!==!1)g.push(A.c("Seat #12",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.w),d3,d3,d3))
v=A.q(A.a([v,B.D,A.F(A.r(d3,A.y(g,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,B.un,d3,d3,d3),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)
i=A.i(6)
h=A.a_(B.bQ,1)
g=d2.fx
g=A.r(d3,A.q(A.a([A.F(A.c("PLAN / SERVICE",d3,d3,d3,d3,d3,d2.oM(b2,7,B.w),d3,d3,d3),1,d3),A.c("AMOUNT",d3,d3,d3,d3,d3,d2.oM(b2,7,B.w),d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3),B.m,g,d3,d3,d3,d3,d3,d3,B.uo,d3,d3,d3)
f=a2!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
f=A.a([A.c(f,d3,d3,d3,d3,d3,d2.oM(B.bT,9.5,B.w),d3,d3,d3)],b7)
if(a3!==!1)f.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",d3,d3,d3,d3,d3,d2.KG(B.bL,8),d3,d3,d3))
if(a6)f.push(A.c("+ Security Deposit: \u20b9500",d3,d3,d3,d3,d3,d2.KG(B.bL,8),d3,d3,d3))
if(a5===!0)f.push(A.c("Next Due: 01 Jan 2027",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.W),d3,d3,d3))
f=A.F(A.y(f,B.x,d3,B.f,B.i,0,B.n),1,d3)
e=d2.fx
d=A.i(6)
a0=a6?"\u20b91,500":"\u20b91,000"
i=A.r(d3,A.y(A.a([g,new A.P(B.YA,A.q(A.a([f,A.r(d3,A.c(a0,d3,d3,d3,d3,d3,d2.oM(b2,10.5,B.bb),d3,d3,d3),B.m,d3,d3,new A.u(e,d3,d3,d,d3,d3,B.p),d3,d3,d3,d3,B.d9,d3,d3,d3)],b7),B.k,B.aD,B.i,0,d3,d3),d3)],b7),B.k,d3,B.f,B.i,0,B.n),B.bW,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,d3,d3,d3,d3)
h=A.a([],b7)
if(a7!==!1){g=B.c.l(d2.y.a.a)
g=g.length!==0?g:"\u2022 Fees once paid are non-refundable."
h.push(A.c(g,d3,2,B.T,d3,d3,d2.KG(B.bL,7.8),d3,d3,d3))}h.push(B.aH)
h.push(A.c(b1,d3,1,B.T,d3,d3,d2.oM(d2.fx,8,B.W),d3,d3,d3))
h=A.a([A.F(A.y(h,B.x,d3,B.f,B.i,0,B.n),1,d3)],b7)
if(d2.at||a9){g=A.a([],b7)
if(d2.at){f=d2.as
f=f!=null&&f.length!==0}else f=!1
if(f){f=a9?10:0
e=d2.ax
d=B.l.a4(d2.ay*0.8,0.45,1.15)
a0=d2.as
a0.toString
g.push(new A.P(new A.ai(0,0,0,f),A.Ko(e*3.14159/180,A.Et(B.a2,d2.aIi(a0,44),d,d3,d3,!0)),d3))}if(a9)g.push(A.y(A.a([A.r(d3,d3,B.m,B.aE,d3,d3,d3,1,d3,d3,d3,d3,d3,72),B.aH,A.c("Authorized",d3,d3,d3,d3,d3,d2.KG(B.es,7.5),d3,d3,d3)],b7),B.k,d3,B.f,B.C,0,B.n))
B.h.B(h,A.a([B.D,new A.cC(B.hv,d3,B.bg,B.y,g,d3)],b7))}c2.push(new A.P(B.bt,A.y(A.a([c3,j,v,B.M,i,B.M,A.q(h,B.f1,B.aD,B.i,0,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),d3))
v=A.bI(new A.P(B.bt,A.y(A.a([b6,B.ab,A.r(d3,A.iA(c1,new A.cC(B.bN,d3,B.bg,B.y,c2,d3),B.bW),B.m,d3,d3,new A.u(B.B,d3,b8,b5,c0,d3,B.p),d3,d3,d3,d3,d3,d3,d3,1/0)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(b0,new A.aI(b4,1.4,B.X,-1)))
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
a0=A.r(d3,A.V(D.aVS,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(a0,d3,d3,a1,d3,d3,B.p),d3,d3,d3,d3,B.aU,d3,d3,d3)
a1=x.ok
a4=a1.w
a5=a4==null
a7=A.c("Layout & Branding Identity",d3,1,B.T,d3,d3,a5?d3:a4.aU(B.w),d3,d3,d3)
b0=a1.Q
b5=b0==null
if(b5)b6=d3
else{b6=i.ry
if(b6==null){b6=i.D
if(b6==null)b6=i.k3}b6=b0.bi(b6)}b6=A.q(A.a([a0,B.a7,A.F(A.y(A.a([a7,A.c("Receipt architecture, paper standard and brand accent",d3,2,B.T,d3,d3,b6,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3)
a7=i.RG
a0=a7==null
b8=(a0?i.k2:a7).k(0.4)
c0=A.i(12)
if(g){c1=i.D
if(c1==null)c1=i.k3}else c1=h
c1=A.a_(c1.k(0.7),1)
c2=d?i.b:e
c3=A.i(10)
c2=A.r(d3,A.V(B.d3,a3?i.c:a2,d3,d3,d3,22),B.m,d3,d3,new A.u(c2,d3,d3,c3,d3,d3,B.p),d3,d3,d3,d3,B.c4,d3,d3,d3)
a1=a1.x
c3=a1==null
c4=A.F(A.c("Modern Business Standard",d3,1,B.T,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3),1,d3)
c5=B.Y.k(0.15)
c6=A.i(10)
c6=A.q(A.a([c4,B.D,A.r(d3,D.dcG,B.m,d3,d3,new A.u(c5,d3,A.a_(B.Y.k(0.35),1),c6,d3,d3,B.p),d3,d3,d3,d3,B.fP,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
if(b5)c4=d3
else{c4=i.rx
c4=b0.pb(c4==null?i.k3:c4,1.35)}c0=A.r(d3,A.q(A.a([c2,B.a7,A.F(A.y(A.a([c6,B.aG,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",d3,d3,d3,d3,d3,c4,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3),B.m,d3,d3,new A.u(b8,d3,c1,c0,d3,d3,B.p),d3,d3,d3,d3,B.bt,d3,d3,d3)
b8=A.c("Receipt Number Prefix & Series",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3)
c1=B.c.l(d7.a.a)
if(c1.length===0)c1="REC"
d7=A.bl(d3,B.aa,!1,d3,!0,B.y,d3,A.bn(),d7,d3,d3,d3,d3,d3,2,A.c3(d3,B.S,d3,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,"Sample: "+A.dKP(1,c1,d2.k1?A.bDy(new A.af(Date.now(),0,!1)):B.j.p(A.b4(new A.af(Date.now(),0,!1))))+" (GST 16-char compliant)",d3,d3,d3,d3,"e.g. REC, INV, CC",d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,!0,!1,d3,B.v3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3),B.F,!0,d3,!0,d3,!1,d3,B.al,d3,d3,d3,d3,d3,d3,6,d3,1,d3,d3,!1,"\u2022",d3,new C.cK2(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a5,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.N,d3,B.lz,d3,d3,d3,d3)
c1=d2.k1?"Resets sequence to 0001 each Apr 1 ("+A.bDy(new A.af(Date.now(),0,!1))+")":"Uses calendar year ("+A.b4(new A.af(Date.now(),0,!1))+")"
c2=i.rx
c1=A.l2(d3,B.ad,d3,new C.cKd(d2),d3,A.c(c1,d3,d3,d3,d3,d3,A.z(d3,d3,c2==null?i.k3:c2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),D.diG,d2.k1)
c2=d2.id
c4=c2?d3:new C.cKl(d2,d8)
c5=c2?B.kZ:D.b_C
c4=A.bT(c5,A.c(c2?"Syncing Counter...":"Repair Legacy Names & Sync Counter",d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)
c2=A.c("Receipt Brand Accent Color",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3)
c5=A.X(new A.U(A.a([B.r5,B.kw,B.eY,B.bH,B.fI,B.qZ,B.WJ,B.B5],y.O),new C.cKm(d2),y.E),y.l)
c5.push(B.ay)
c6=a0?i.k2:a7
c7=A.i(20)
if(g){c8=i.D
if(c8==null)c8=i.k3}else c8=h
c8=A.a_(c8,1)
c9=d2.fx
c5.push(A.fo(d3,A.r(d3,A.q(A.a([A.V(B.y7,c9,d3,d3,d3,16),B.ao,A.c("#"+B.c.br(B.c.dU(B.j.iu(c9.S(),16),8,"0"),2).toUpperCase(),d3,d3,d3,d3,d3,B.c6,d3,d3,d3)],b7),B.k,B.f,B.C,0,d3,d3),B.m,d3,d3,new A.u(c6,d3,c8,c7,d3,d3,B.p),d3,d3,d3,d3,B.cy,d3,d3,d3),B.F,!1,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,new C.cKn(d2,d8),d3,d3,d3,d3,d3,d3,!1,B.cl))
c5=A.bP(A.q(c5,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.am)
c6=A.c("Receipt Typography & Font",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3)
c7=B.aku.geQ()
f=A.bI(new A.P(B.eN,A.y(A.a([b6,B.eo,c0,B.R,b8,B.M,d7,c1,new A.e_(B.cv,d3,d3,c4,d3),B.R,c2,B.M,c5,B.R,c6,B.M,A.br(B.O,c7.f3(c7,new C.cKo(d2),y.Q).dZ(0),B.aL,B.O,8,8)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(j,new A.aI(f,1,B.X,-1)))
j=A.i(16)
if(g){d7=i.D
if(d7==null)d7=i.k3}else d7=h
d7=d7.k(0.6)
b6=d?i.b:e
b8=A.i(10)
b6=A.r(d3,A.V(B.il,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(b6,d3,d3,b8,d3,d3,B.p),d3,d3,d3,d3,B.aU,d3,d3,d3)
b8=A.c("Official Stamp & Watermark",d3,d3,d3,d3,d3,a5?d3:a4.aU(B.w),d3,d3,d3)
if(b5)c0=d3
else{c0=i.ry
if(c0==null){c0=i.D
if(c0==null)c0=i.k3}c0=b0.bi(c0)}c0=A.q(A.a([A.q(A.a([b6,B.a7,A.F(A.y(A.a([b8,A.c("Anti-counterfeiting security and authentication",d3,d3,B.T,d3,d3,c0,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3),A.Ei(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cKp(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.at)],b7),B.k,B.aD,B.i,0,d3,d3)
b6=d2.k2?d3:d2.gaI2()
b8=A.i(10)
c1=d2.as
c2=A.a_(c1!=null&&c1.length!==0?i.b.k(0.5):B.bQ,1.5)
c4=A.i(10)
c5=A.a([],b7)
c1=d2.as
if(c1!=null&&c1.length!==0){c1=B.l.a4(d2.ay*0.85,0.55,1.15)
c6=d2.ax
c7=d2.as
c7.toString
c5.push(new A.P(B.fv,A.Et(B.a2,A.Ko(c6*3.14159/180,A.D1(c7,B.jP,d3,d3)),c1,d3,d3,!0),d3))}else c5.push(D.aDN)
c1=i.b
c5.push(A.dO(4,A.r(d3,D.a1x,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.ax),d3,d3,d3,d3,B.ii,d3,d3,d3),d3,d3,d3,4,d3,d3))
b6=A.l3(A.bc(!1,b8,!0,A.r(d3,new A.cC(B.a2,d3,B.bg,B.y,c5,d3),B.m,d3,d3,new A.u(B.hy,d3,c2,c4,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b6,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or change stamp image",d3,d3,d3,d3,d3,d3)
b8=d2.k2
c2=b8?d3:d2.gaI2()
b8=b8?B.kY:D.b36
c4=d2.as
b8=A.a([A.bT(b8,A.c(c4!=null&&c4.length!==0?"Change Stamp":"Upload Official Stamp",d3,d3,d3,d3,d3,d3,d3,d3,d3),c2,d3)],b7)
c2=d2.as
if(c2!=null&&c2.length!==0)B.h.B(b8,A.a([B.aG,A.br(B.O,A.a([A.dK(E.NH,D.auB,d2.k2?d3:new C.cKq(d2,d8),d3),A.dK(B.a0C,D.doC,new C.cKr(d2),d3)],b7),B.aL,B.O,4,8)],b7))
b8.push(B.aH)
c2=d2.as
b8.push(A.c(c2!=null&&c2.length!==0?"Stamp will appear rotated "+B.l.N(d2.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",d3,d3,d3,d3,d3,B.l1,d3,d3,d3))
b6=A.a([c0,B.ae,A.q(A.a([b6,B.dz,A.F(A.y(b8,B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)],b7)
if(d2.at){b8=d?c1:e
c0=A.i(6)
c2=B.l.N(d2.ax)
b8=A.q(A.a([D.d65,B.cr,A.r(d3,A.c(""+c2+"\xb0",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fw,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a4(d2.ax,-45,45)
c0=A.AT(90,""+B.l.N(d2.ax)+"\xb0",45,-45,new C.cK3(d2),c0)
c2=A.a([D.da5,B.ay],b7)
for(d0=0;d0<4;++d0){d1=D.c2l[d0]
c2.push(new A.P(B.n2,A.ee(d3,d3,d3,A.c(d1.b,d3,d3,d3,d3,d3,B.c7,d3,d3,d3),d3,d3,new C.cK4(d2,d1),d3,Math.abs(d2.ax-d1.a)<1,d3,d3,B.ac),d3))}c2=A.bP(A.q(c2,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.am)
c4=d?c1:e
c5=A.i(6)
c6=B.l.N(d2.ay*100)
c4=A.q(A.a([D.dtw,B.cr,A.r(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c4,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fw,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a4(d2.ay,0.6,1.6)
B.h.B(b6,A.a([B.ae,b8,c0,c2,B.ab,c4,A.AT(10,""+B.l.N(d2.ay*100)+"%",1.6,0.6,new C.cK5(d2),c5)],b7))}b6.push(D.aJX)
b6.push(A.q(A.a([A.q(A.a([A.V(B.a_Q,c1,d3,d3,d3,18),B.D,D.db4],b7),B.k,B.f,B.i,0,d3,d3),A.Ei(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cK6(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.CW)],b7),B.k,B.aD,B.i,0,d3,d3))
b6.push(B.aG)
b6.push(D.di7)
if(d2.CW){b8=d2.k3?d3:d2.gaI3()
c0=A.i(10)
c2=t.length!==0
c4=A.a_(c2?c1.k(0.5):B.bQ,1.5)
c5=A.i(10)
c6=A.a([],b7)
if(c2){c7=A.i(9)
c8=B.l.a4(d2.cx*4,0.25,1)
c6.push(A.iA(c7,A.kB(A.D1(t,B.jP,d3,d3),c8),B.bW))}else c6.push(D.aDi)
c6.push(A.dO(4,A.r(d3,D.a1x,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.ax),d3,d3,d3,d3,B.ii,d3,d3,d3),d3,d3,d3,4,d3,d3))
b8=A.l3(A.bc(!1,c0,!0,A.r(d3,new A.cC(B.a2,d3,B.bg,B.y,c6,d3),B.m,d3,d3,new A.u(B.hy,d3,c4,c5,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b8,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or select watermark logo",d3,d3,d3,d3,d3,d3)
c0=d2.k3
c4=c0?d3:d2.gaI3()
c0=c0?B.kY:B.yv
c5=d2.ch
if(c5!=null&&c5.length!==0)c5="Change Watermark Logo"
else c5=u.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c4=A.a([A.bT(c0,A.c(c5,d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)],b7)
if(c2){c0=A.a([],b7)
if(B.c.aI(t,"data:"))c0.push(A.dK(E.NH,D.auB,d2.k3?d3:new C.cK7(d2,t,d8),d3))
c2=d2.ch
if(c2!=null&&c2.length!==0)c0.push(A.dK(D.aWF,D.de7,new C.cK8(d2),d3))
B.h.B(c4,A.a([B.aG,A.br(B.O,c0,B.aL,B.O,4,8)],b7))}c4.push(B.aH)
c0=d2.ch
c2=c0!=null
if(c2&&c0.length!==0)c5="Custom watermark logo active"
else c5=u.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(c2&&c0.length!==0)c0=A.D(d8).ax.a===B.ar?B.hS:B.bX
else if(u.length!==0)c0=A.D(d8).ax.a===B.ar?B.u_:B.la
else c0=A.D(d8).ax.a===B.ar?B.nT:B.fq
c4.push(A.c(c5,d3,d3,d3,d3,d3,A.z(d3,d3,c0,d3,d3,d3,d3,d3,d3,d3,d3,11,d3,d3,B.b2,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3))
c4=A.q(A.a([b8,B.dz,A.F(A.y(c4,B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)
b8=d?c1:e
c0=A.i(6)
c2=B.l.N(d2.cx*100)
b8=A.q(A.a([D.ddM,B.cr,A.r(d3,A.c(""+c2+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fw,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a4(d2.cx,0.02,0.3)
c0=A.AT(28,""+B.l.N(d2.cx*100)+"%",0.3,0.02,new C.cK9(d2),c0)
c2=d?c1:e
c5=A.i(6)
c6=B.l.N(d2.cy*100)
c2=A.q(A.a([D.drn,B.cr,A.r(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c2,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fw,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a4(d2.cy,0.4,1)
B.h.B(b6,A.a([B.ae,c4,B.ae,b8,c0,D.cCU,c2,A.AT(12,""+B.l.N(d2.cy*100)+"%",1,0.4,new C.cKa(d2),c5)],b7))}d7=A.bI(new A.P(B.eN,A.y(b6,B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(j,new A.aI(d7,1,B.X,-1)))
j=A.i(16)
if(g){h=i.D
if(h==null)h=i.k3}h=h.k(0.6)
g=d?c1:e
e=A.i(10)
g=A.r(d3,A.V(D.aU9,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(g,d3,d3,e,d3,d3,B.p),d3,d3,d3,d3,B.aU,d3,d3,d3)
e=A.c("Receipt Details & Policies",d3,d3,d3,d3,d3,a5?d3:a4.aU(B.w),d3,d3,d3)
if(b5)d=d3
else{d=i.ry
if(d==null){d=i.D
if(d==null)d=i.k3}d=b0.bi(d)}d=A.q(A.a([g,B.a7,A.F(A.y(A.a([e,A.c("Display toggles, student code of conduct and footer",d3,d3,B.T,d3,d3,d,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3)
e=k.h(0,d5)
g=A.fg(B.ad,!0,new C.cKb(d2),d3,D.dfI,D.dbS,e!==!1)
e=k.h(0,"Terms")
e=A.fg(B.ad,!0,new C.cKc(d2),d3,D.dgV,D.d8r,e!==!1)
a2=k.h(0,d6)
a2=A.fg(B.ad,!0,new C.cKe(d2),d3,D.dkA,D.dsi,a2!==!1)
a3=k.h(0,"Logo")
a3=A.fg(B.ad,!0,new C.cKf(d2),d3,D.d76,D.dbI,a3!==!1)
k=k.h(0,"Contact")
k=A.fg(B.ad,!0,new C.cKg(d2),d3,D.dth,D.d64,k!==!1)
a4=A.c("Custom Terms & Policies (Optional)",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3)
a5=A.bl(d3,B.aa,!1,d3,!0,B.y,d3,A.bn(),d2.y,d3,d3,d3,d3,d3,2,D.baJ,B.F,!0,d3,!0,d3,!1,d3,B.al,d3,d3,d3,d3,d3,d3,d3,d3,4,d3,d3,!1,"\u2022",d3,new C.cKh(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a5,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.N,d3,B.P,d3,d3,d3,d3)
k=A.bI(new A.P(B.eN,A.y(A.a([d,B.ae,g,e,a2,a3,k,B.f4,a4,B.aG,D.dqk,B.M,a5,B.R,A.c("Receipt Footer Note",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3),B.M,A.c9(d3,!1,d3,a8,D.bby,d3,!1,d3,d3,d3,d3,d3,d3,2,d3,!1,new C.cKi(d2),d3,d3,d3,!1,d3,d3,B.N,d3,B.P,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(j,new A.aI(h,1,B.X,-1)))
j=(a0?i.k2:a7).k(0.35)
i=A.i(12)
c1=A.V(B.dj,c1,d3,d3,d3,20)
d7=A.Po(A.aG(new A.cm(B.lE,A.fj(A.a([v,B.R,f,B.R,d7,B.R,k,B.R,A.bI(new A.P(B.az,A.y(A.a([A.q(A.a([c1,B.D,A.c("Where Branding Elements Are Used",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3),B.ab,d2.ZX("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),d2.ZX("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),d2.ZX("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),d2.ZX("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,j,d3,d3,d3,new A.ap(i,B.G)),B.hr],b7),d3,B.fU,B.az,d3,d3,!1),d3),d3,d3),new C.cKj(d2,s))
v=A.D(d8)
b9=A.a([new A.b8(0,B.an,B.Z.k(0.08),B.vK,8)],b9)
k=d2.go?d3:d2.gbGk()
j=A.aX(d3,d3,d3,B.kh,d3,new A.ap(A.i(12),B.G),d3,d3,d3,d3)
i=d2.go
h=i?B.jc:B.v1
return A.e4(!1,A.cs(d3,d3,d7,A.ea(!0,A.r(d3,A.bi(h,A.c(i?"Saving Template...":"Save Template Settings",d3,d3,d3,d3,d3,B.dZ,d3,d3,d3),k,j),B.m,d3,d3,new A.u(v.at,d3,d3,d3,b9,d3,B.p),d3,d3,d3,d3,B.lT,d3,d3,d3),!0,!1,B.ad,!0,!0),!1,d3,d3),new C.cKk(d8),y.K)},
a2p(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.z(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.eEg().$1$textStyle(v)
case"poppins":return A.Fp().$1$textStyle(v)
case"roboto_mono":return C.eEh().$1$textStyle(v)
default:return C.eEf().$1$textStyle(v)}},
oM(d,e,f){return this.a2p(d,null,e,null,f)},
bCy(d,e,f){return this.a2p(d,null,e,f,null)},
KG(d,e){return this.a2p(d,null,e,null,null)},
bCz(d,e,f){return this.a2p(null,d,e,null,f)},
aIj(d,e,f){var x=null,w=A.f3(d,x,x)
if(w==null)return A.bg(x,f,f)
return A.mL(B.a2,x,x,new C.cJr(f),B.dW,e,x,f,w,x,x,!1,B.dX,f)},
aIi(d,e){return this.aIj(d,B.jP,e)},
ZX(d,e){var x,w=null,v=this.c
v.toString
v=A.r(w,w,B.m,w,w,new A.u(A.D(v).ax.b,w,w,w,w,w,B.ax),w,6,w,D.aMN,w,w,w,6)
x=this.c
x.toString
x=A.D(x)
return new A.P(B.ig,A.q(A.a([v,A.F(A.aFP(w,w,w,B.fX,w,w,!0,w,A.hn(A.a([A.hn(w,w,w,w,w,w,w,w,w,B.bJ,d+": "),A.hn(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.N,w,w,B.cp,B.d6),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["as<~>()","S({background:v0?,backgroundColor:W?,color:W?,decoration:yD?,decorationColor:W?,decorationStyle:Kh?,decorationThickness:an?,fontFeatures:R<CM>?,fontSize:an?,fontStyle:Hv?,fontWeight:nC?,foreground:v0?,height:an?,letterSpacing:an?,locale:kW?,shadows:R<ou>?,textBaseline:wA?,textStyle:S?,wordSpacing:an?})","B4(nT)","M(a0?)"])
C.bP7.prototype={
$1(d){var x=this.a
return this.b.$1(C.bP4(x.b,x.a.gPq()))},
$S(){return this.c.i("0/(nT)")}}
C.bP8.prototype={
$1(d){var x=this.a
return C.bP4(x.b,x.a.gPq())},
$S:z+2}
C.btr.prototype={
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
case 3:a6=new a8.xE(a9+b1,B.eT).a8I()
u=5
g=new A.m4(A.hg(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cf(g.G(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.ga1()
p=D.cl2[J.o(q,"taskState")]
if(p===B.RQ){a4.c=!0
o=A.cQ(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.A4}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.og("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.L(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a2S()
a0=new C.Pg(d,a0,p,a0)
a2=$.dS()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.au(A.bb("Future already completed"))
f.jO(A.pA(m,null))}x=12
break}if(p===B.A4){a4.c=!0
a0=A.cQ(J.o(q,"snapshot"),f,e)
a1=$.a2S()
j=new C.Pg(d,a0,p,a0)
a0=$.dS()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.Hm||p===B.Hl||p===B.RP){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.A4}else a0=!1
x=a0?14:15
break
case 14:k=A.cQ(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a2S()
a3=new C.Pg(d,a0,p,a0)
a0=$.dS()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cf(A.i5(j),$async$$0,w)
case 16:case 15:if(p===B.Hm){a4.c=!0
f=a4.d
if(f!=null){e=a4.x
e===$&&A.b()
a4=f.a
if((a4.a&30)!==0)A.au(A.bb("Future already completed"))
a4.oz(e)}x=12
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
h=A.bm(a7)
C.e30(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cf(null,0,w)
case 2:return A.cf(t.at(-1),1,w)}})
var x=0,w=A.rz($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.rA(w)},
$S:1936}
C.btp.prototype={
$1(d){return d.iV()},
$S:637}
C.btq.prototype={
$1(d){return d.aJ()},
$S:637}
C.bts.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e7(x,y.i)},
$S:1938}
C.dwb.prototype={
$1(d){return C.lM(d.b,J.o(this.a,d.a))},
$S:175}
C.cJ7.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cJ8.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cJ6.prototype={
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
n=A.bE(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.b_(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.b_(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.Q(o.h(0,"watermarkUrl"))
n=A.bE(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.b_(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a4(n==null?0.08:n,0.02,0.4)
n=A.b_(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a4(n==null?0.88:n,0.1,0.98)
n=A.b_(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.Q(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.Q(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dKb(A.Q(o.h(0,"fontFamily")))
x=A.Q(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d6("FF"+x,q,16)
p.fx=A.bD(B.l.a7(w,24)&255,B.l.a7(w,16)&255,B.l.a7(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.ef(n,n.r,n.e,A.I(n).i("ef<1>"));s.G();){r=s.d
if(o.aq(r))n.j(0,r,A.iK(o.h(0,r)))}p.Q=!1},
$S:0}
C.cJd.prototype={
$1(d){var x=null,w=A.a([A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_4,x,x,x,x,new C.cJa(d),!1,x,x,x,x,x,x,x,x,D.diz,x,x,x),A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b8H,x,x,x,x,new C.cJb(d),!1,x,x,x,x,x,x,x,x,B.HC,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_B,x,x,x,x,new C.cJc(v,d),!1,x,x,x,x,x,x,x,x,D.dr4,x,x,x))
return A.ea(!0,A.br(B.O,w,B.aL,B.O,0,0),!0,!1,B.ad,!0,!0)},
$S:41}
C.cJa.prototype={
$0(){A.a4(this.a,!1).M(B.jz)
return null},
$S:0}
C.cJb.prototype={
$0(){A.a4(this.a,!1).M(B.k5)
return null},
$S:0}
C.cJc.prototype={
$0(){A.a4(this.b,!1).M(null)
var x=this.a
x.q(new C.cJ9(x))},
$S:0}
C.cJ9.prototype={
$0(){return this.a.as=null},
$S:0}
C.cJe.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cJf.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cJg.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cJm.prototype={
$1(d){var x,w=null,v=A.a([A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.Dc,w,w,w,w,new C.cJi(d),!1,w,w,w,w,w,w,w,w,B.Sk,w,w,w),A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.ym,w,w,w,w,new C.cJj(d),!1,w,w,w,w,w,w,w,w,D.d57,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,D.b8h,w,w,w,w,new C.cJk(d),!1,w,w,w,w,w,D.dli,w,w,D.d7A,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.pJ,w,w,w,w,new C.cJl(u,d),!1,w,w,w,w,w,w,w,w,D.dab,w,w,w))
return A.ea(!0,A.br(B.O,v,B.aL,B.O,0,0),!0,!1,B.ad,!0,!0)},
$S:41}
C.cJi.prototype={
$0(){A.a4(this.a,!1).M("gallery")
return null},
$S:0}
C.cJj.prototype={
$0(){A.a4(this.a,!1).M("camera")
return null},
$S:0}
C.cJk.prototype={
$0(){A.a4(this.a,!1).M("use_library_logo")
return null},
$S:0}
C.cJl.prototype={
$0(){A.a4(this.b,!1).M(null)
var x=this.a
x.q(new C.cJh(x))},
$S:0}
C.cJh.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cJn.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cJo.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cJp.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cJq.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cJt.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cJu.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cJs.prototype={
$1(d){return this.aYJ(d)},
aYJ(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:248}
C.cK0.prototype={
$2(d,e){if(d!=e&&e!=null&&e.length!==0)this.a.Kp()},
$S:88}
C.cK1.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.ayI(x)},
$S:1939}
C.cKk.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bX())A.a9(x).M(null)
else A.a9(x).aH("/admin/more",null)},
$S:12}
C.cKj.prototype={
$2(d,e){var x=null,w=A.D(d),v=A.D(d).ax,u=v.bC
v=u==null?v.b:u
u=y.p
return A.a([A.K2(A.a([A.aM(x,x,x,B.yq,x,x,this.a.gaIk(),x,x,x,"Preview PDF Receipt",x)],u),!0,w.ax.k2,x,x,100,new A.ff(new C.cJx(this.b),x),x,!0,v,x)],u)},
$S:132}
C.cJx.prototype={
$2(d,e){var x,w,v,u,t=null,s=A.aE(d,t,y.w).w.r.b,r=56+s
A.at(1/0,e.a,e.b)
x=B.l.a4((A.at(1/0,e.c,e.d)-r)/B.l.a4(100+s-r,1,1/0),0,1)
w=A.D(d)
v=A.a([],y.p)
if(x<0.35){u=w.ok.w
u=u==null?t:u.aU(B.w)
v.push(A.dO(0,new A.e_(B.cv,t,t,A.c(this.a,t,1,B.T,t,t,u,t,t,t),t),56,t,56,56,t,t))}u=w.ok.f
u=u==null?t:u.Mg(22,B.w,1.15)
v.push(A.dO(12,A.kB(A.c(this.a,t,2,B.T,t,t,u,t,t,t),x),t,t,16,16,t,t))
return new A.cC(B.bN,t,B.oH,B.y,v,t)},
$S:150}
C.cK2.prototype={
$1(d){var x=this.a
return x.q(new C.cJT(x))},
$S:9}
C.cJT.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cKd.prototype={
$1(d){var x=this.a
return x.q(new C.cJS(x,d))},
$S:2}
C.cJS.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cKl.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:n=s.a
m=n.gL().E($.aD(),y.T)
l=m==null?A.d7():m
n.q(new C.cJQ(n))
v=3
q=$.f
p=(q==null?$.f=$.J():q).C("[DEFAULT]")
A.C(p,$.a5(),!0)
q=A.a2(new A.H(p))
x=6
return A.d(new A.nN(q).DA(l),$async$$0)
case 6:r=e
q=s.b
if(q.e!=null)q.J(y.q).f.a0(A.aN(null,null,null,B.Y,B.a8,B.y,null,A.c("Synced counter to #"+B.c.dU(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
k=u.pop()
q=s.b
if(q.e!=null)q.J(y.q).f.a0(D.cTk)
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(n.c!=null)n.q(new C.cJR(n))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cJQ.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cJR.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cKm.prototype={
$1(d){var x=null,w=this.a,v=A.a_(w.fx.t(0,d)?B.B:B.aq,3),u=w.fx.t(0,d)?A.a([new A.b8(1,B.an,d.k(0.5),B.a1,8)],y.V):x,t=w.fx.t(0,d)?D.aZa:x
return A.fo(x,A.kt(t,x,B.bx,new A.u(d,x,v,x,u,x,B.ax),B.jU,x,36,D.aMv,x,36),B.F,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cJP(w,d),x,x,x,x,x,x,!1,B.cl)},
$S:1940}
C.cJP.prototype={
$0(){var x=this.a
return x.q(new C.cJw(x,this.b))},
$S:0}
C.cJw.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cKn.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b5X(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.q(new C.cJO(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cJO.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cKo.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.ee(x,x,x,A.c(d.b,x,x,x,x,x,w.bCz(v,12,u?B.w:B.b2),x,x,x),x,x,new C.cJN(w,d),x,u,x,x,x)},
$S:1941}
C.cJN.prototype={
$1(d){var x=this.a
x.q(new C.cJv(x,this.b))},
$S:2}
C.cJv.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cKp.prototype={
$1(d){var x=this.a
return x.q(new C.cJM(x,d))},
$S:2}
C.cJM.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cKq.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.q(new C.cJI(q))
try{s=q.as
s.toString
t=A.dJk(s,225)
q.q(new C.cJJ(q,t))
if(q.c!=null)u.b.J(y.q).f.a0(D.cRM)}catch(p){if(q.c!=null)u.b.J(y.q).f.a0(D.as7)}finally{if(q.c!=null)q.q(new C.cJL(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cJI.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cJJ.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cJL.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cKr.prototype={
$0(){var x=this.a
return x.q(new C.cJH(x))},
$S:0}
C.cJH.prototype={
$0(){return this.a.as=null},
$S:0}
C.cK3.prototype={
$1(d){var x=this.a
return x.q(new C.cJG(x,d))},
$S:53}
C.cJG.prototype={
$0(){return this.a.ax=A.z4(B.l.P(this.b,1))},
$S:0}
C.cK4.prototype={
$1(d){var x=this.a
return x.q(new C.cJF(x,this.b))},
$S:2}
C.cJF.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cK5.prototype={
$1(d){var x=this.a
return x.q(new C.cJE(x,d))},
$S:53}
C.cJE.prototype={
$0(){return this.a.ay=A.z4(B.l.P(this.b,2))},
$S:0}
C.cK6.prototype={
$1(d){var x=this.a
return x.q(new C.cJD(x,d))},
$S:2}
C.cJD.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cK7.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:r=u.a
r.q(new C.cJA(r))
try{t=A.dJk(u.b,225)
r.q(new C.cJB(r,t))
if(r.c!=null)u.c.J(y.q).f.a0(D.cU3)}catch(q){if(r.c!=null)u.c.J(y.q).f.a0(D.as7)}finally{if(r.c!=null)r.q(new C.cJC(r))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cJA.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cJB.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cJC.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cK8.prototype={
$0(){var x=this.a
return x.q(new C.cK_(x))},
$S:0}
C.cK_.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cK9.prototype={
$1(d){var x=this.a
return x.q(new C.cJZ(x,d))},
$S:53}
C.cJZ.prototype={
$0(){return this.a.cx=A.z4(B.l.P(this.b,2))},
$S:0}
C.cKa.prototype={
$1(d){var x=this.a
return x.q(new C.cJY(x,d))},
$S:53}
C.cJY.prototype={
$0(){return this.a.cy=A.z4(B.l.P(this.b,2))},
$S:0}
C.cKb.prototype={
$1(d){var x=this.a
return x.q(new C.cJX(x,d))},
$S:2}
C.cJX.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cKc.prototype={
$1(d){var x=this.a
return x.q(new C.cJW(x,d))},
$S:2}
C.cJW.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cKe.prototype={
$1(d){var x=this.a
return x.q(new C.cJV(x,d))},
$S:2}
C.cJV.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cKf.prototype={
$1(d){var x=this.a
return x.q(new C.cJU(x,d))},
$S:2}
C.cJU.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cKg.prototype={
$1(d){var x=this.a
return x.q(new C.cJK(x,d))},
$S:2}
C.cJK.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cKh.prototype={
$1(d){var x=this.a
return x.q(new C.cJz(x))},
$S:9}
C.cJz.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cKi.prototype={
$1(d){var x=this.a
return x.q(new C.cJy(x))},
$S:9}
C.cJy.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cJr.prototype={
$3(d,e,f){var x=this.a
return A.bg(null,x,x)},
$S:1942};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"eDU","Fe",3)
var u
w(u=C.al1.prototype,"gaI2","Fs",0)
w(u,"gaI3","Ft",0)
w(u,"gbGk","KZ",0)
w(u,"gaIk","Se",0)
v(C,"eEf",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hC",function(){var t=null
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
v(C,"eEg",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hD",function(){var t=null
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
v(C,"eEh",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hI",function(){var t=null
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
x(C.VQ,A.awZ)
w(A.a0,[C.abB,C.aI9,C.B4,C.OL,C.I1,C.WA,C.a8c,C.WF,C.a8i,C.a8d,C.bik])
w(A.iB,[C.bP7,C.bP8,C.btp,C.btq,C.bts,C.dwb,C.cJd,C.cJm,C.cJs,C.cK2,C.cKd,C.cKm,C.cKo,C.cJN,C.cKp,C.cK3,C.cK4,C.cK5,C.cK6,C.cK9,C.cKa,C.cKb,C.cKc,C.cKe,C.cKf,C.cKg,C.cKh,C.cKi,C.cJr])
x(C.aIY,C.aI9)
x(C.a9m,A.ax1)
x(C.aC8,A.ym)
x(C.bto,A.aIa)
w(A.jt,[C.btr,C.cJ7,C.cJ8,C.cJ6,C.cJa,C.cJb,C.cJc,C.cJ9,C.cJe,C.cJf,C.cJg,C.cJi,C.cJj,C.cJk,C.cJl,C.cJh,C.cJn,C.cJo,C.cJp,C.cJq,C.cJt,C.cJu,C.cJT,C.cJS,C.cKl,C.cJQ,C.cJR,C.cJP,C.cJw,C.cKn,C.cJO,C.cJv,C.cJM,C.cKq,C.cJI,C.cJJ,C.cJL,C.cKr,C.cJH,C.cJG,C.cJF,C.cJE,C.cJD,C.cK7,C.cJA,C.cJB,C.cJC,C.cK8,C.cK_,C.cJZ,C.cJY,C.cJX,C.cJW,C.cJV,C.cJU,C.cJK,C.cJz,C.cJy])
x(C.btd,C.bto)
x(C.Pg,A.nT)
x(C.A9,A.yT)
x(C.cEM,A.ZH)
x(C.J7,A.jV)
x(C.al1,A.jK)
w(A.ju,[C.cK0,C.cK1,C.cKk,C.cKj,C.cJx])})()
A.k7(b.typeUniverse,JSON.parse('{"aI9":{"as":["B4"]},"aIY":{"as":["B4"]},"aC8":{"ym":[]},"Pg":{"nT":[]},"J7":{"aj":[],"v":[]},"al1":{"am":["J7"]}}'))
var y=(function rtii(){var x=A.av
return{J:x("i7"),P:x("bS<ej?>"),U:x("bS<a8<e,@>?>"),I:x("i9<a0?>"),Q:x("oc"),L:x("ct"),r:x("c2"),D:x("lx"),g:x("OA"),Y:x("A9"),V:x("a3<b8>"),O:x("a3<W>"),R:x("a3<mN>"),p:x("a3<v>"),j:x("R<@>"),W:x("R<a0?>"),f:x("a8<@,@>"),E:x("U<W,v>"),w:x("kf"),K:x("a0"),N:x("e"),h:x("B4"),i:x("nT"),F:x("ev"),l:x("v"),M:x("bQ<nT>"),u:x("aV<nT>"),q:x("kF"),y:x("m4<@>"),v:x("ab"),z:x("@"),S:x("WA?"),x:x("I1?"),A:x("R<a0?>?"),n:x("a8<a0?,a0?>?"),X:x("a0?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.Vh=new C.cEM()
D.b0J=new A.A(B.yl,36,B.aS,null,null,null)
D.aDi=new A.de(B.a2,null,null,D.b0J,null)
D.b2v=new A.A(B.a_l,36,B.aS,null,null,null)
D.aDN=new A.de(B.a2,null,null,D.b2v,null)
D.aJX=new A.kR(28,null,null,null,null,null)
D.aMv=new A.ai(0,0,10,0)
D.aMN=new A.ai(0,5,8,0)
D.aU9=new A.a7(62848,"MaterialIcons",null,!1)
D.aVS=new A.a7(983528,"MaterialIcons",null,!1)
D.aWF=new A.A(B.ni,16,B.bs,null,null,null)
D.aZa=new A.A(B.oh,18,B.B,null,null,null)
D.aSC=new A.a7(57648,"MaterialIcons",null,!1)
D.b_4=new A.A(D.aSC,null,null,null,null,null)
D.b_B=new A.A(B.Mj,null,B.a3,null,null,null)
D.b_C=new A.A(B.uK,18,null,null,null,null)
D.a1x=new A.A(B.Mk,10,B.B,null,null,null)
D.b36=new A.A(B.a0a,null,null,null,null,null)
D.b8h=new A.A(B.uM,null,B.bs,null,null,null)
D.aT0=new A.a7(58554,"MaterialIcons",null,!1)
D.b8H=new A.A(D.aT0,null,null,null,null,null)
D.baJ=new A.aU(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.aSQ=new A.a7(58044,"MaterialIcons",null,!1)
D.aZ4=new A.A(D.aSQ,null,null,null,null,null)
D.bby=new A.aU(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aZ4,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.bcN=new C.A9(0,"paused")
D.bcO=new C.A9(1,"running")
D.bcP=new C.A9(2,"success")
D.bcQ=new C.A9(3,"canceled")
D.bcR=new C.A9(4,"error")
D.c04=x([D.bcN,D.bcO,D.bcP,D.bcQ,D.bcR],A.av("a3<A9>"))
D.cKT=new A.bf(-12,"-12\xb0 (Authentic)")
D.cKQ=new A.bf(0,"0\xb0 (Straight)")
D.cKt=new A.bf(-20,"-20\xb0 (Tilt)")
D.cKg=new A.bf(12,"+12\xb0 (Right)")
D.c2l=x([D.cKT,D.cKQ,D.cKt,D.cKg],A.av("a3<+(an,e)>"))
D.cl2=x([B.RP,B.Hl,B.Hm,B.A4,B.RQ],A.av("a3<Ek>"))
D.aOK=new A.ai(4,0,0,8)
D.dha=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.l1,null,null,null,null,null,null,null,null)
D.cCU=new A.P(D.aOK,D.dha,null)
D.drT=new A.h("Could not save template right now. Please check your connection and try again.",null,null,null,null,null,null,null,null,null,null)
D.cRL=new A.bt(D.drT,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d99=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cRM=new A.bt(D.d99,B.Y,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d5O=new A.h("Could not generate receipt preview right now. Please try again.",null,null,null,null,null,null,null,null,null,null)
D.cRY=new A.bt(D.d5O,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dqB=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cSn=new A.bt(D.dqB,B.Y,null,null,null,null,null,null,B.a8,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.doZ=new A.h("Could not repair template settings right now. Please try again.",null,null,null,null,null,null,null,null,null,null)
D.cTk=new A.bt(D.doZ,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d8m=new A.h("Could not remove image background right now. Please try a different image.",null,null,null,null,null,null,null,null,null,null)
D.as7=new A.bt(D.d8m,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dpT=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cU3=new A.bt(D.dpT,B.Y,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d57=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d64=new A.h("Show Helpline & Email",null,B.hs,null,null,null,null,null,null,null,null)
D.d65=new A.h("Stamp Rotation Angle",null,B.hK,null,null,null,null,null,null,null,null)
D.d76=new A.h("Renders transparent high-res logo alongside title",null,B.cG,null,null,null,null,null,null,null,null)
D.d7A=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d8r=new A.h("Show Terms & Conditions",null,B.hs,null,null,null,null,null,null,null,null)
D.da5=new A.h("Presets: ",null,B.qr,null,null,null,null,null,null,null,null)
D.dab=new A.h("Remove Custom Watermark",null,B.jJ,null,null,null,null,null,null,null,null)
D.db4=new A.h("Background Watermark Logo",null,B.fG,null,null,null,null,null,null,null,null)
D.dbI=new A.h("Show Library Logo in Header",null,B.hs,null,null,null,null,null,null,null,null)
D.dbS=new A.h("Show Allocated Seat & Hall",null,B.hs,null,null,null,null,null,null,null,null)
D.dcG=new A.h("A4 Full Sheet",null,B.Hw,null,null,null,null,null,null,null,null)
D.ddM=new A.h("Watermark Faintness / Opacity",null,B.hK,null,null,null,null,null,null,null,null)
D.cXT=new A.S(!0,B.bs,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.de7=new A.h("Revert to Main Logo",null,D.cXT,null,null,null,null,null,null,null,null)
D.dfI=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cG,null,null,null,null,null,null,null,null)
D.dgV=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cG,null,null,null,null,null,null,null,null)
D.di7=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.e8,null,null,null,null,null,null,null,null)
D.diz=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.diG=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.hs,null,null,null,null,null,null,null,null)
D.dkA=new A.h("Includes authorized signature line below the official seal",null,B.cG,null,null,null,null,null,null,null,null)
D.dli=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dmd=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.auB=new A.h("Auto-Remove Paper Background",null,B.bw,null,null,null,null,null,null,null,null)
D.doC=new A.h("Remove Stamp",null,B.HB,null,null,null,null,null,null,null,null)
D.dqk=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.qr,null,null,null,null,null,null,null,null)
D.dr4=new A.h("Remove Stamp",null,B.jJ,null,null,null,null,null,null,null,null)
D.drn=new A.h("Watermark Size / Coverage",null,B.hK,null,null,null,null,null,null,null,null)
D.dsi=new A.h("Show Authorized Signatory Line",null,B.hs,null,null,null,null,null,null,null,null)
D.dth=new A.h("Prints official helpline and reception email under title",null,B.cG,null,null,null,null,null,null,null,null)
D.dtw=new A.h("Stamp Size / Scale",null,B.hK,null,null,null,null,null,null,null,null)
D.dvD=A.cl("VQ")
D.dw1=A.cl("abB")
D.dw9=A.cl("B4")})();(function staticFields(){$.dIR=A.K(y.N,A.av("VQ"))
$.ekH=A.K(y.N,A.av("a9m"))
$.dWb=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eLs","dP7",()=>new C.bik(B.c.gc9("")?".":""))})()};
(a=>{a["bchCIKz+fx3xWi9v/MKrsAPwQ4k="]=a.current})($__dart_deferred_initializers__);