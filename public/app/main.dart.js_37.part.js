((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
eiq(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.e2T("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.e2T("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.c.aH(s,"gs://"))w=B.c.hS(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dJb.aq(v)){t=$.dJb.h(0,v)
t.toString
return t}u=new C.VT(d,w,t,"plugins.flutter.io/firebase_storage")
$.dJb.j(0,v,u)
return u},
e2T(d){throw A.w(A.eig("no-bucket",d,"firebase_storage",null))},
abF(d,e){A.C(e,$.dGK(),!0)
return new C.abE(e,d)},
bPa(d,e){A.C(e,$.a2V(),!0)
return new C.B5(e,d)},
VT:function VT(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
abE:function abE(d,e){this.a=d
this.b=e},
aId:function aId(){},
bPd:function bPd(d,e,f){this.a=d
this.b=e
this.c=f},
bPe:function bPe(d){this.a=d},
aJ1:function aJ1(d,e){this.a=d
this.b=e},
B5:function B5(d,e){this.a=d
this.b=e},
el4(d){return new C.WI(d.a,d.b,d.c,d.d,d.e,d.f)},
a9p:function a9p(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dWA(d,e){var x=A.dKJ(e),w=$.dGK()
x=new C.aCc(x,d)
$.dS().j(0,x,w)
return x},
aCc:function aCc(d,e){this.a=d
this.b=e},
el6(d,e,f,g,h){var x,w,v=e.b
v=$.dPs().a8P(new C.OP(e.ghB().a.a,null,v),new C.I3(v,f,"putData"),g,C.el4(h),d)
x=$.dGM()
w=new C.btj(v,e)
$.dS().j(0,w,x)
w.bac(d,e,f,v)
return w},
btu:function btu(){},
btx:function btx(d,e){this.a=d
this.b=e},
btv:function btv(){},
btw:function btw(){},
bty:function bty(d){this.a=d},
btj:function btj(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
el8(d,e,f){var x=$.a2V(),w=new C.Pk(d,f,e,f)
$.dS().j(0,w,x)
return w},
Pk:function Pk(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
e1X(d,e,f){var x,w,v,u=null
if(d==null)throw A.w(A.lW("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aR(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bh(w)
v=A.Q(x.h(d,1))
throw A.w(A.lW(w,x.h(d,2),v,u))}else if(x.gc9(d)&&x.h(d,0)==null)throw A.w(A.lW("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.db(d)},
lO(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.a6(d)===J.a6(e)&&A.HS(d,0,y.z).hf(0,new C.dww(e))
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
Fe(d){var x,w,v
if(y.j.b(d))return A.bv(J.eN(d,C.eEg(),y.X))
if(y.f.b(d)){for(x=d.geQ(),x=x.gae(x),w=0;x.G();){v=x.ga1()
w+=(C.Fe(v.a)*31^C.Fe(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gK(9221120237041091e3)
if(x&&d===0)return B.j.gK(0)
return J.aO(d)},
dww:function dww(d){this.a=d},
Aa:function Aa(d,e){this.a=d
this.b=e},
OP:function OP(d,e,f){this.a=d
this.b=e
this.c=f},
I3:function I3(d,e,f){this.a=d
this.b=e
this.c=f},
WD:function WD(d){this.a=d},
a8f:function a8f(d,e){this.a=d
this.b=e},
WI:function WI(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a8l:function a8l(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a8g:function a8g(d,e,f){this.a=d
this.b=e
this.c=f},
cF1:function cF1(){},
biq:function biq(d){this.b=d},
enX(){return new C.J9(null)},
J9:function J9(d){this.a=d},
al5:function al5(d,e,f,g,h){var _=this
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
cJn:function cJn(d){this.a=d},
cJo:function cJo(d){this.a=d},
cJm:function cJm(d,e){this.a=d
this.b=e},
cJt:function cJt(d){this.a=d},
cJq:function cJq(d){this.a=d},
cJr:function cJr(d){this.a=d},
cJs:function cJs(d,e){this.a=d
this.b=e},
cJp:function cJp(d){this.a=d},
cJu:function cJu(d){this.a=d},
cJv:function cJv(d,e){this.a=d
this.b=e},
cJw:function cJw(d){this.a=d},
cJC:function cJC(d,e){this.a=d
this.b=e},
cJy:function cJy(d){this.a=d},
cJz:function cJz(d){this.a=d},
cJA:function cJA(d){this.a=d},
cJB:function cJB(d,e){this.a=d
this.b=e},
cJx:function cJx(d){this.a=d},
cJD:function cJD(d,e){this.a=d
this.b=e},
cJE:function cJE(d){this.a=d},
cJF:function cJF(d,e){this.a=d
this.b=e},
cJG:function cJG(d){this.a=d},
cJJ:function cJJ(d){this.a=d},
cJK:function cJK(d){this.a=d},
cJI:function cJI(d){this.a=d},
cKg:function cKg(d){this.a=d},
cKh:function cKh(d){this.a=d},
cKA:function cKA(d){this.a=d},
cKz:function cKz(d,e){this.a=d
this.b=e},
cJN:function cJN(d){this.a=d},
cKi:function cKi(d){this.a=d},
cK8:function cK8(d){this.a=d},
cKt:function cKt(d){this.a=d},
cK7:function cK7(d,e){this.a=d
this.b=e},
cKB:function cKB(d,e){this.a=d
this.b=e},
cK5:function cK5(d){this.a=d},
cK6:function cK6(d){this.a=d},
cKC:function cKC(d){this.a=d},
cK4:function cK4(d,e){this.a=d
this.b=e},
cJM:function cJM(d,e){this.a=d
this.b=e},
cKD:function cKD(d,e){this.a=d
this.b=e},
cK3:function cK3(d,e){this.a=d
this.b=e},
cKE:function cKE(d){this.a=d},
cK2:function cK2(d,e){this.a=d
this.b=e},
cJL:function cJL(d,e){this.a=d
this.b=e},
cKF:function cKF(d){this.a=d},
cK1:function cK1(d,e){this.a=d
this.b=e},
cKG:function cKG(d,e){this.a=d
this.b=e},
cJY:function cJY(d){this.a=d},
cJZ:function cJZ(d,e){this.a=d
this.b=e},
cK0:function cK0(d){this.a=d},
cKH:function cKH(d){this.a=d},
cJX:function cJX(d){this.a=d},
cKj:function cKj(d){this.a=d},
cJW:function cJW(d,e){this.a=d
this.b=e},
cKk:function cKk(d,e){this.a=d
this.b=e},
cJV:function cJV(d,e){this.a=d
this.b=e},
cKl:function cKl(d){this.a=d},
cJU:function cJU(d,e){this.a=d
this.b=e},
cKm:function cKm(d){this.a=d},
cJT:function cJT(d,e){this.a=d
this.b=e},
cKn:function cKn(d,e,f){this.a=d
this.b=e
this.c=f},
cJQ:function cJQ(d){this.a=d},
cJR:function cJR(d,e){this.a=d
this.b=e},
cJS:function cJS(d){this.a=d},
cKo:function cKo(d){this.a=d},
cKf:function cKf(d){this.a=d},
cKp:function cKp(d){this.a=d},
cKe:function cKe(d,e){this.a=d
this.b=e},
cKq:function cKq(d){this.a=d},
cKd:function cKd(d,e){this.a=d
this.b=e},
cKr:function cKr(d){this.a=d},
cKc:function cKc(d,e){this.a=d
this.b=e},
cKs:function cKs(d){this.a=d},
cKb:function cKb(d,e){this.a=d
this.b=e},
cKu:function cKu(d){this.a=d},
cKa:function cKa(d,e){this.a=d
this.b=e},
cKv:function cKv(d){this.a=d},
cK9:function cK9(d,e){this.a=d
this.b=e},
cKw:function cKw(d){this.a=d},
cK_:function cK_(d,e){this.a=d
this.b=e},
cKx:function cKx(d){this.a=d},
cJP:function cJP(d){this.a=d},
cKy:function cKy(d){this.a=d},
cJO:function cJO(d){this.a=d},
cJH:function cJH(d){this.a=d},
e3l(d,e){if(!y.L.b(d)||!(d instanceof A.r_))A.oZ(d,e)
A.oZ(new A.og("firebase_storage",d.b,d.a,null),e)},
eBl(d,e,f){var x=A.pA(d,e),w=new A.aV($.b3,f.i("aV<0>"))
w.nm(x)
return w},
hC(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LG(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.L([B.rr,new A.c2("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.oa,new A.c2("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.ob,new A.c2("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.oc,new A.c2("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.od,new A.c2("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.oe,new A.c2("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.of,new A.c2("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.ps,new A.c2("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.ry,new A.c2("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xV,new A.c2("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.rs,new A.c2("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.rt,new A.c2("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.ru,new A.c2("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.rv,new A.c2("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.rw,new A.c2("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.rx,new A.c2("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.uD,new A.c2("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xW,new A.c2("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hD(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LG(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.L([B.rr,new A.c2("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.oa,new A.c2("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.ob,new A.c2("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.oc,new A.c2("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.od,new A.c2("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.oe,new A.c2("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.of,new A.c2("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.ps,new A.c2("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.ry,new A.c2("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xV,new A.c2("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.rs,new A.c2("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.rt,new A.c2("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.ru,new A.c2("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.rv,new A.c2("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.rw,new A.c2("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.rx,new A.c2("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.uD,new A.c2("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xW,new A.c2("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
hI(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LG(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.L([B.rr,new A.c2("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.oa,new A.c2("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.ob,new A.c2("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.oc,new A.c2("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.od,new A.c2("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.oe,new A.c2("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.of,new A.c2("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xV,new A.c2("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.rs,new A.c2("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.rt,new A.c2("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.ru,new A.c2("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.rv,new A.c2("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.rw,new A.c2("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.rx,new A.c2("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[13],C)
D=c[82]
E=c[71]
C.VT.prototype={
t(d,e){if(e==null)return!1
return e instanceof C.VT&&e.d.a.a===this.d.a.a&&e.e===this.e},
gK(d){return A.aP(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dvK.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.abE.prototype={
gdh(){return B.h.gam(this.a.a.a.split("/"))},
bOm(d){var x,w
if(d.e!=null)return d
x=B.h.gam(this.a.a.a.split("/"))
w=$.dGT().aqA(x,null)
if(w==null)return d
return new A.Zs(d.a,d.b,d.c,d.d,w,d.f)},
t(d,e){if(e==null)return!1
return e instanceof C.abE&&e.a.a.a===this.a.a.a&&e.b.t(0,this.b)},
gK(d){return A.aP(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dw8.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aId.prototype={
p5(d,e){return this.bRk(d,e)},
cl(d){return this.p5(d,null)},
bRk(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$p5=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHR().p5(d,e),$async$p5)
case 3:v=C.bPa(u.b,t.gPq())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$p5,w)},
eG(d,e,f){return this.a.gHR().eG(new C.bPd(this,d,f),e,f)},
bv(d,e){return this.eG(d,null,e)},
ja(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$ja=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHR().ja(d),$async$ja)
case 3:v=C.bPa(u.b,t.gPq())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$ja,w)},
fQ(d,e){return this.a.gHR().bv(new C.bPe(this),y.h).fQ(d,e)},
eH(d){return this.fQ(d,null)},
$iaq:1}
C.aJ1.prototype={}
C.B5.prototype={
t(d,e){var x,w
if(e==null)return!1
if(e instanceof C.B5){x=e.b
w=this.b
x=C.abF(x,e.a.gL()).t(0,C.abF(w,this.a.gL()))&&x.t(0,w)}else x=!1
return x},
gK(d){var x=this.b
return A.aP(x,C.abF(x,this.a.gL()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dwg.p(0)+"(ref: "+C.abF(this.b,x.gL()).p(0)+", state: "+x.gbn().p(0)+")"}}
C.a9p.prototype={
aR6(d,e){var x,w=d.a.a+"|"+e,v=$.el3,u=v.h(0,w)
if(u==null){u=$.b1u()
x=new C.a9p(12e4,6e5,6e5,d,e)
$.dS().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
asZ(d){return C.dWA(this,d)}}
C.aCc.prototype={
gc4e(){var x=this.b
return new C.OP(x.ghB().a.a,null,x.b)},
gc4f(){var x=this.a.a
return new C.I3(this.b.b,x,B.h.gam(x.split("/")))},
v2(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$v2=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dPs().a8O(s.gc4e(),s.gc4f()),$async$v2)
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
C.e3l(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$v2,w)},
ask(d,e){var x=$.dWw
$.dWw=x+1
return C.el6(x,this.b,this.a.a,d,e)}}
C.btu.prototype={
bac(d,e,f,g){var x=this,w=new C.btx(x,f).$0()
x.e=A.iw(w,new C.btv(),new C.btw(),A.I(w).i("aS.T"))
x.x=C.el8(x.w,B.Hl,A.L(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gPq(){var x=this.x
x===$&&A.b()
return x},
gHR(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHR=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e7(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.eBl(t,A.pm(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gam(0).cl(new C.bty(u))
t=u.d
v=(t==null?u.d=new A.bQ(new A.aV($.b3,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHR,w)}}
C.btj.prototype={}
C.Pk.prototype={
gL(){return C.dWA(this.c,this.d.h(0,"path"))}}
C.Aa.prototype={
Y(){return"InternalStorageTaskState."+this.b}}
C.OP.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.OP)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Fe(w)}}
C.I3.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.I3)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Fe(w)},
gdh(){return this.c}}
C.WD.prototype={
t(d,e){if(e==null)return!1
if(!(e instanceof C.WD)||A.ag(e)!==A.ag(this))return!1
if(this===e)return!0
return C.lO(this.a,e.a)},
gK(d){var x=[A.ag(this)]
B.h.B(x,[this.a])
return C.Fe(x)}}
C.a8f.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8f)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)},
gK(d){var x=[A.ag(this)]
B.h.B(x,[this.a,this.b])
return C.Fe(x)}}
C.WI.prototype={
RV(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.WI)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)&&C.lO(x.d,e.d)&&C.lO(x.e,e.e)&&C.lO(x.f,e.f)},
gK(d){var x=[A.ag(this)]
B.h.B(x,this.RV())
return C.Fe(x)}}
C.a8l.prototype={
RV(){var x=this
return[x.a,x.b,x.c,x.d]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8l)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)&&C.lO(x.d,e.d)},
gK(d){var x=[A.ag(this)]
B.h.B(x,this.RV())
return C.Fe(x)}}
C.a8g.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8g)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Fe(w)}}
C.cF1.prototype={
cU(d,e){var x=this
if(A.fq(e)){d.cS(4)
d.yh(e)}else if(e instanceof C.Aa){d.cS(129)
x.cU(d,e.a)}else if(e instanceof C.OP){d.cS(130)
x.cU(d,[e.a,e.b,e.c])}else if(e instanceof C.I3){d.cS(131)
x.cU(d,[e.a,e.b,e.c])}else if(e instanceof C.WD){d.cS(132)
x.cU(d,[e.a])}else if(e instanceof C.a8f){d.cS(133)
x.cU(d,[e.a,e.b])}else if(e instanceof C.WI){d.cS(134)
x.cU(d,e.RV())}else if(e instanceof C.a8l){d.cS(135)
x.cU(d,e.RV())}else if(e instanceof C.a8g){d.cS(136)
x.cU(d,[e.a,e.b,e.c])}else x.Be(d,e)},
ne(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.cy(p.es(e))
return x==null?null:D.c07[x]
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
return new C.OP(u,t,A.bh(w))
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
return new C.I3(u,t,A.bh(w))
case 132:w=p.es(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.WD(w==null?null:w.hU(0,y.T,y.X))
case 133:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=v.h(w,0)
u.toString
return new C.a8f(A.cx(u),A.Q(v.h(w,1)))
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
w=v}return new C.WI(u,t,s,r,q,w)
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
return new C.a8l(u,t,s,A.cx(w))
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
return new C.a8g(t,r,J.jq(v.a(w),s))
default:return p.EH(d,e)}}}
C.biq.prototype={
a8O(d,e){return this.c5h(d,e)},
c5h(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8O=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.i9(t,D.Vk,null,y.I).hj([d,e]),$async$a8O)
case 3:s=r.e1X(q.a(g),t,!1)
s.toString
v=A.bh(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8O,w)},
a8P(d,e,f,g,h){return this.c5i(d,e,f,g,h)},
c5i(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8P=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.i9(t,D.Vk,null,y.I).hj([d,e,f,g,h]),$async$a8P)
case 3:s=r.e1X(q.a(j),t,!1)
s.toString
v=A.bh(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8P,w)}}
C.J9.prototype={
ab(){var x=A.L(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.aA()
return new C.al5(x,new A.az(new A.aW("REC",B.ak,B.ag),w),new A.az(B.aw,w),new A.az(new A.aW("Thank you for your payment! \ud83d\udcda",B.ak,B.ag),w),B.kw)}}
C.al5.prototype={
av(){this.aF()
this.Kq()},
v(){var x=this,w=x.x,v=w.V$=$.aA()
w.a_$=0
w=x.y
w.V$=v
w.a_$=0
w=x.z
w.V$=v
w.a_$=0
x.aA()},
Kq(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$Kq=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gL()
k=$.aC()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.c4(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h5(B.kB,null,y.z),$async$Kq)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.c4(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.d8():o
case 4:if(i.length===0){r.q(new C.cJn(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.J():l).C("[DEFAULT]")
A.C(n,$.a5(),!0)
x=10
return A.d(A.a1(new A.H(n)).n("libraries").u(i).n("settings").u("receipt_template").U(),$async$Kq)
case 10:q=e
if(q.gaM()&&r.c!=null){l=q.F()
r.ayK(l==null?A.K(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.q(new C.cJo(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kq,w)},
ayK(d){this.q(new C.cJm(this,d))},
KJ(d,e,f){return this.bCI(d,e,f)},
bCI(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$KJ=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.Ts(f)
if(s!=null){r=s
if(r.gbT()>300||r.gb7()>300){p=r
o=r.gbT()>=r.gb7()?300:null
r=A.Fl(p,r.gb7()>r.gbT()?300:null,B.yH,o)}k=new Uint8Array(A.cG(A.b0T(r,9)))
if(J.a6(k)>102400){r=A.Fl(r,220,B.yH,220)
k=new Uint8Array(A.cG(A.b0T(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.J():p).C("[DEFAULT]")
A.C(m,$.a5(),!0)
p=C.eiq(new A.H(m))
o=p.c
if(o==null){o=$.dJa
if(o==null){o=$.b1u()
l=new C.a9p(12e4,6e5,6e5,null,"")
$.dS().j(0,l,o)
$.dJa=l
o=l}o=p.c=o.aR6(p.d,p.e)}p=C.abF(p,o.asZ("/"))
o=p.a
q=C.abF(p.b,o.b.asZ(o.a.bRB("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.ask(p,o.bOm(new A.Zs(null,null,null,null,"image/png",null)))
A.C(o,$.dGM(),!0)
x=7
return A.d(new C.aJ1(o,l),$async$KJ)
case 7:x=8
return A.d(q.a.v2(),$async$KJ)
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
return A.m($async$KJ,w)},
Ft(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Ft=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gL()
f=g.E($.aC(),y.T)
if(f==null){g=g.E($.c4(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.d8():i
if(J.a6(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dL(null,new C.cJt(r),g,!1,null,null,!0,!1,y.g),$async$Ft)
case 3:p=a0
if(p==null){x=1
break}r.q(new C.cJu(r))
$.j6=!0
u=5
o=new A.HP()
x=8
return A.d(o.WW(80,800,p),$async$Ft)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ko(),$async$Ft)
case 9:m=a0
l=A.bnc(m,220)
x=10
return A.d(r.KJ(q,"stamp",l),$async$Ft)
case 10:k=a0
if(r.c!=null){r.q(new C.cJv(r,k))
g=r.c
g.toString
A.b3q(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ae(e)
g=r.c
if(g!=null)A.Mk(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.j6=!1
$.mM=null
A.t6()
if(r.c!=null)r.q(new C.cJw(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Ft,w)},
Fu(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Fu=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gL()
d=e.E($.aC(),y.T)
if(d==null){d=e.E($.c4(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.d8():i
if(J.a6(q)===0){x=1
break}e=e.E($.c4(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dL(null,new C.cJC(r,h),e,!1,null,null,!0,!1,y.N),$async$Fu)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.c.aH(h,"data:image")||h.length>2000)e.a=r.ae3(h,250)
if(r.c!=null){r.q(new C.cJD(e,r))
e=r.c
e.toString
A.b3q(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.jz:B.k5
r.q(new C.cJE(r))
$.j6=!0
u=5
o=new A.HP()
x=8
return A.d(o.WW(80,800,p),$async$Fu)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ko(),$async$Fu)
case 9:m=a2
l=A.bnc(m,235)
x=10
return A.d(r.KJ(q,"watermark",l),$async$Fu)
case 10:k=a2
if(r.c!=null){r.q(new C.cJF(r,k))
e=r.c
e.toString
A.b3q(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ae(a0)
e=r.c
if(e!=null)A.Mk(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.j6=!1
$.mM=null
A.t6()
if(r.c!=null)r.q(new C.cJG(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fu,w)},
ae3(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.c.m(d,",")?d.split(",")[1]:d
r=J.vF(x)
r=A.aB(r,"\n","")
w=A.aB(r,"\r","")
v=B.fZ.bx(w)
u=A.Ts(v)
if(u==null)return d
t=u
if(t.gbT()>e||t.gb7()>e){r=t
q=t.gbT()>=t.gb7()?e:null
t=A.Fl(r,t.gb7()>t.gbT()?e:null,B.yH,q)}s=new Uint8Array(A.cG(A.b0T(t,9)))
if(J.a6(s)>61440){t=A.Fl(t,180,B.yH,180)
s=new Uint8Array(A.cG(A.b0T(t,9)))}r=s
r=B.eW.gjS().bx(r)
return"data:image/png;base64,"+r}catch(p){return d}},
L_(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3
var $async$L_=A.j(function(a4,a5){if(a4===1){t.push(a5)
x=u}for(;;)switch(x){case 0:a0=r.gL()
a1=a0.E($.aC(),y.T)
if(a1==null||a1.length===0){j=a0.E($.c4(),y.P).gA()
i=j==null?null:j.a
a1=i==null?A.d8():i}if(a1.length===0){x=1
break}r.q(new C.cJJ(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.c.aH(q,"data:image")||q.length>2000){q=r.ae3(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.c.aH(p,"data:image")||p.length>2000){p=r.ae3(p,512)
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
n=A.a1(new A.H(e)).n("libraries").u(a1).n("settings").u("receipt_template")
l=A.cJ(m,j,g)
g=$.aH().a8()
J.E(l,"updatedAt",new A.aa(g,g))
g=A.cX(!0)
l=A.df(l)
l.toString
x=7
return A.d(n.a.ba(l,g),$async$L_)
case 7:u=9
x=12
return A.d(A.bW(),$async$L_)
case 12:k=a5
x=13
return A.d(k.aX("String","cached_receipt_template_"+a1,B.bE.iS(m,null)),$async$L_)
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
a0.bV($.a35())
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cSr)
s.push(6)
x=5
break
case 4:u=3
a3=t.pop()
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cRP)
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.q(new C.cJK(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$L_,w)},
Sf(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8
var $async$Sf=A.j(function(a9,b0){if(a9===1){u.push(b0)
x=v}for(;;)switch(x){case 0:e=t.gL().E($.c4(),y.P).gA()
d=e==null?A.dJW(4280171146,"Station Road, City Centre","","","",B.z9,"","+91 9800000000",new A.af(Date.now(),0,!1),"",!1,B.akD,B.z6,"soft_hard",B.k7,null,"",3,"",18,"","+91 9800000000","preview_lib",!1,"",null,null,null,null,"","","",1,0,0,0,"CC","Study Library Center",null,72,"6 AM - 11 PM","","preview_admin","",null,null,null,"",B.EH,7,"Maintain silence.","founder","999293",10,"",B.hH,"active","","en",null,new A.af(Date.now(),0,!1),"",!0,24,B.tz,"",80,"Your Peaceful Study Haven","","","","","","","",B.Q0,"","",""):e
a0=d.dy.length!==0?d.dy:"CC"
a1=a0+A.b4(new A.af(Date.now(),0,!1))+"0002"
a2=A.aHT(null,"Main Street, Parli",null,null,!1,null,"",null,null,"City College","Pharmacy",new A.af(Date.now(),0,!1),null,B.f9,null,null,null,null,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.ju,null,null,"","XXXX-XXXX-1234",null,null,B.dN,null,!1,a1,null,!1,!1,!1,!1,null,null,null,null,a1,B.ch,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.ab,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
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
s=A.wm(j,null,new A.af(Date.now(),0,!1),B.f9,null,null,null,null,a5+A.b4(new A.af(o,0,!1))+"-0001",null,null,!1,!1,n,null,"UPI",null,k,a5+A.b4(new A.af(m,0,!1))+"-0001",null,null,i,null,B.ir,l,null,null,null,null,new A.af(h,0,!1),g)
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
return A.d(new A.Dt().aZF(s,a2,a3,d,q,"12"),$async$Sf)
case 6:p=b0
x=7
return A.d(A.bAy(!0,B.oA,"Fee_Receipt_Sample.pdf",new C.cJI(p),!1),$async$Sf)
case 7:v=1
x=5
break
case 3:v=2
a8=u.pop()
r=t.c
if(r!=null)r.J(y.q).f.a0(D.cS1)
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$Sf,w)},
R(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2=this,d3=null,d4="Receipt Template",d5="Seat Number",d6="Signature",d7=d2.gL()
d7.l4($.aC(),new C.cKg(d2),y.T)
x=A.D(d8)
w=d7.W($.c4(),y.P).gA()
v=w==null
u=v?d3:w.d
if(u==null)u=""
t=d2.ch
t=t!=null&&t.length!==0?t:u
d7.l4($.a35(),new C.cKh(d2),y.U)
if(d2.fy){d7=A.as(d8,B.Q,y.J)
d7=d7==null?d3:d7.ga8J()
return A.cs(A.dc(d3,d3,d3,!0,!0,d3,d3,1,d3,d3,d3,!1,d3,!1,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,A.c(d7==null?d4:d7,d3,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3,1,d3,!0),d3,B.bp,d3,!1,d3,d3)}d7=A.as(d8,B.Q,y.J)
s=d7==null?d3:d7.ga8J()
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
b5=A.V(B.N7,d2.fx,d3,d3,d3,18)
b6=r.ok.x
b7=y.p
b6=A.q(A.a([b5,B.D,A.F(A.c("Live Instant Receipt Preview (A4)",d3,1,B.R,d3,d3,b6==null?d3:b6.aU(B.w),d3,d3,d3),1,d3),A.dK(B.a2f,D.dmk,d2.gaIm(),A.dZ(d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,B.ac))],b7),B.k,B.f,B.i,0,d3,d3)
b5=A.i(12)
b8=A.a_(B.bQ,1)
b9=y.V
c0=A.a([new A.b8(0,B.an,B.Z.k(0.05),B.eQ,10)],b9)
c1=A.i(12)
c2=A.a([],b7)
if(d2.CW&&t.length!==0){c3=B.l.a4(d2.cx,0.02,0.35)
c4=B.l.a4(d2.cy,0.4,1.05)
c2.push(A.mS(0,A.aG(A.kB(A.Et(B.a0,d2.aIk(t,150),c4,d3,d3,!0),c3),d3,d3)))}c3=A.a([],b7)
if(j!==!1){j=A.i(8)
c4=A.a_(b4,1)
c5=p.length!==0?A.iA(A.i(7),d2.aIl(p,B.dq,36),B.bW):A.V(B.uS,d2.fx,d3,d3,d3,20)
B.h.B(c3,A.a([A.r(d3,c5,B.m,d3,d3,new A.u(b3,d3,c4,j,d3,d3,B.p),d3,36,d3,d3,d3,d3,d3,36),B.aj],b7))}j=A.a([],b7)
if(i!==!1)j.push(A.c(q.toUpperCase(),d3,1,B.R,d3,d3,d2.oM(d2.fx,B.l.a4(d2.db*0.56,11,16),B.bb),d3,d3,d3))
if(f===!0)j.push(A.c(m,d3,d3,d3,d3,d3,d2.bCC(B.bL,8.5,B.hm),d3,d3,d3))
if(h!==!1)j.push(A.c(o,d3,1,B.R,d3,d3,d2.KH(B.aE,8.5),d3,d3,d3))
if(g!==!1)j.push(A.c("Helpline: "+n,d3,d3,d3,d3,d3,d2.oM(B.bL,8.5,B.W),d3,d3,d3))
c3.push(A.F(A.y(j,B.x,d3,B.f,B.i,0,B.n),1,d3))
j=A.i(12)
i=A.a_(b4,1)
c3.push(A.y(A.a([A.r(d3,A.c("\u2022 PAYMENT CONFIRMED",d3,d3,d3,d3,d3,d2.oM(d2.fx,7.5,B.w),d3,d3,d3),B.m,d3,d3,new A.u(b3,d3,i,j,d3,d3,B.p),d3,d3,d3,d3,B.um,d3,d3,d3),B.aH,A.c("ORIGINAL STUDENT COPY",d3,d3,d3,d3,d3,d2.oM(B.ee,6.5,B.w),d3,d3,d3)],b7),B.f1,d3,B.f,B.i,0,B.n))
c3=A.q(c3,B.x,B.f,B.i,0,d3,d3)
j=A.qH(b4,d3,14,d3,d3)
i=A.i(6)
h=A.a_(b4,1)
g=A.a([A.c("RECEIPT INFO",d3,d3,d3,d3,d3,d2.oM(d2.fx,7,B.w),d3,d3,d3),B.d4],b7)
if(e!==!1)g.push(A.c("No: "+(l+"-"+A.b4(new A.af(v,0,!1))+"-0001"),d3,d3,d3,d3,d3,d2.oM(B.bU,8,B.w),d3,d3,d3))
if(d!==!1)g.push(A.c("Date: 28 Nov 2026",d3,d3,d3,d3,d3,d2.KH(B.bU,8),d3,d3,d3))
if(a4!==!1)g.push(A.c("Mode: UPI",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.w),d3,d3,d3))
v=A.F(A.r(d3,A.y(g,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,B.un,d3,d3,d3),1,d3)
i=A.i(6)
h=A.a_(b4,1)
g=A.a([A.c("STUDENT & DESK",d3,d3,d3,d3,d3,d2.oM(d2.fx,7,B.w),d3,d3,d3),B.d4],b7)
if(a0!==!1)g.push(A.c("Ashish Wagesh Chaudhari",d3,d3,d3,d3,d3,d2.oM(B.bU,8,B.w),d3,d3,d3))
if(a1!==!1)g.push(A.c("Seat #12",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.w),d3,d3,d3))
v=A.q(A.a([v,B.D,A.F(A.r(d3,A.y(g,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,B.un,d3,d3,d3),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)
i=A.i(6)
h=A.a_(B.bQ,1)
g=d2.fx
g=A.r(d3,A.q(A.a([A.F(A.c("PLAN / SERVICE",d3,d3,d3,d3,d3,d2.oM(b2,7,B.w),d3,d3,d3),1,d3),A.c("AMOUNT",d3,d3,d3,d3,d3,d2.oM(b2,7,B.w),d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3),B.m,g,d3,d3,d3,d3,d3,d3,B.uo,d3,d3,d3)
f=a2!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
f=A.a([A.c(f,d3,d3,d3,d3,d3,d2.oM(B.bU,9.5,B.w),d3,d3,d3)],b7)
if(a3!==!1)f.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",d3,d3,d3,d3,d3,d2.KH(B.bL,8),d3,d3,d3))
if(a6)f.push(A.c("+ Security Deposit: \u20b9500",d3,d3,d3,d3,d3,d2.KH(B.bL,8),d3,d3,d3))
if(a5===!0)f.push(A.c("Next Due: 01 Jan 2027",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.W),d3,d3,d3))
f=A.F(A.y(f,B.x,d3,B.f,B.i,0,B.n),1,d3)
e=d2.fx
d=A.i(6)
a0=a6?"\u20b91,500":"\u20b91,000"
i=A.r(d3,A.y(A.a([g,new A.P(B.YC,A.q(A.a([f,A.r(d3,A.c(a0,d3,d3,d3,d3,d3,d2.oM(b2,10.5,B.bb),d3,d3,d3),B.m,d3,d3,new A.u(e,d3,d3,d,d3,d3,B.p),d3,d3,d3,d3,B.d9,d3,d3,d3)],b7),B.k,B.aD,B.i,0,d3,d3),d3)],b7),B.k,d3,B.f,B.i,0,B.n),B.bW,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,d3,d3,d3,d3)
h=A.a([],b7)
if(a7!==!1){g=B.c.l(d2.y.a.a)
g=g.length!==0?g:"\u2022 Fees once paid are non-refundable."
h.push(A.c(g,d3,2,B.R,d3,d3,d2.KH(B.bL,7.8),d3,d3,d3))}h.push(B.aH)
h.push(A.c(b1,d3,1,B.R,d3,d3,d2.oM(d2.fx,8,B.W),d3,d3,d3))
h=A.a([A.F(A.y(h,B.x,d3,B.f,B.i,0,B.n),1,d3)],b7)
if(d2.at||a9){g=A.a([],b7)
if(d2.at){f=d2.as
f=f!=null&&f.length!==0}else f=!1
if(f){f=a9?10:0
e=d2.ax
d=B.l.a4(d2.ay*0.8,0.45,1.15)
a0=d2.as
a0.toString
g.push(new A.P(new A.ai(0,0,0,f),A.Kq(e*3.14159/180,A.Et(B.a0,d2.aIk(a0,44),d,d3,d3,!0)),d3))}if(a9)g.push(A.y(A.a([A.r(d3,d3,B.m,B.aE,d3,d3,d3,1,d3,d3,d3,d3,d3,72),B.aH,A.c("Authorized",d3,d3,d3,d3,d3,d2.KH(B.es,7.5),d3,d3,d3)],b7),B.k,d3,B.f,B.C,0,B.n))
B.h.B(h,A.a([B.D,new A.cC(B.hv,d3,B.bg,B.y,g,d3)],b7))}c2.push(new A.P(B.bu,A.y(A.a([c3,j,v,B.M,i,B.M,A.q(h,B.f1,B.aD,B.i,0,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),d3))
v=A.bI(new A.P(B.bu,A.y(A.a([b6,B.aa,A.r(d3,A.iA(c1,new A.cC(B.bN,d3,B.bg,B.y,c2,d3),B.bW),B.m,d3,d3,new A.u(B.B,d3,b8,b5,c0,d3,B.p),d3,d3,d3,d3,d3,d3,d3,1/0)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(b0,new A.aI(b4,1.4,B.X,-1)))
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
a0=A.r(d3,A.V(D.aVU,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(a0,d3,d3,a1,d3,d3,B.p),d3,d3,d3,d3,B.aU,d3,d3,d3)
a1=x.ok
a4=a1.w
a5=a4==null
a7=A.c("Layout & Branding Identity",d3,1,B.R,d3,d3,a5?d3:a4.aU(B.w),d3,d3,d3)
b0=a1.Q
b5=b0==null
if(b5)b6=d3
else{b6=i.ry
if(b6==null){b6=i.D
if(b6==null)b6=i.k3}b6=b0.bi(b6)}b6=A.q(A.a([a0,B.a7,A.F(A.y(A.a([a7,A.c("Receipt architecture, paper standard and brand accent",d3,2,B.R,d3,d3,b6,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3)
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
c4=A.F(A.c("Modern Business Standard",d3,1,B.R,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3),1,d3)
c5=B.Y.k(0.15)
c6=A.i(10)
c6=A.q(A.a([c4,B.D,A.r(d3,D.dcL,B.m,d3,d3,new A.u(c5,d3,A.a_(B.Y.k(0.35),1),c6,d3,d3,B.p),d3,d3,d3,d3,B.fP,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
if(b5)c4=d3
else{c4=i.rx
c4=b0.pb(c4==null?i.k3:c4,1.35)}c0=A.r(d3,A.q(A.a([c2,B.a7,A.F(A.y(A.a([c6,B.aG,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",d3,d3,d3,d3,d3,c4,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3),B.m,d3,d3,new A.u(b8,d3,c1,c0,d3,d3,B.p),d3,d3,d3,d3,B.bu,d3,d3,d3)
b8=A.c("Receipt Number Prefix & Series",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3)
c1=B.c.l(d7.a.a)
if(c1.length===0)c1="REC"
d7=A.bl(d3,B.ab,!1,d3,!0,B.y,d3,A.bn(),d7,d3,d3,d3,d3,d3,2,A.c3(d3,B.T,d3,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,"Sample: "+A.dL9(1,c1,d2.k1?A.bDE(new A.af(Date.now(),0,!1)):B.j.p(A.b4(new A.af(Date.now(),0,!1))))+" (GST 16-char compliant)",d3,d3,d3,d3,"e.g. REC, INV, CC",d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,!0,!1,d3,B.v3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3),B.F,!0,d3,!0,d3,!1,d3,B.al,d3,d3,d3,d3,d3,d3,6,d3,1,d3,d3,!1,"\u2022",d3,new C.cKi(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a5,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.N,d3,B.lz,d3,d3,d3,d3)
c1=d2.k1?"Resets sequence to 0001 each Apr 1 ("+A.bDE(new A.af(Date.now(),0,!1))+")":"Uses calendar year ("+A.b4(new A.af(Date.now(),0,!1))+")"
c2=i.rx
c1=A.l3(d3,B.ad,d3,new C.cKt(d2),d3,A.c(c1,d3,d3,d3,d3,d3,A.z(d3,d3,c2==null?i.k3:c2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),D.diN,d2.k1)
c2=d2.id
c4=c2?d3:new C.cKB(d2,d8)
c5=c2?B.kZ:D.b_E
c4=A.bT(c5,A.c(c2?"Syncing Counter...":"Repair Legacy Names & Sync Counter",d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)
c2=A.c("Receipt Brand Accent Color",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3)
c5=A.X(new A.T(A.a([B.r5,B.kw,B.eY,B.bH,B.fI,B.qZ,B.WM,B.B5],y.O),new C.cKC(d2),y.E),y.l)
c5.push(B.ay)
c6=a0?i.k2:a7
c7=A.i(20)
if(g){c8=i.D
if(c8==null)c8=i.k3}else c8=h
c8=A.a_(c8,1)
c9=d2.fx
c5.push(A.fo(d3,A.r(d3,A.q(A.a([A.V(B.y7,c9,d3,d3,d3,16),B.ao,A.c("#"+B.c.br(B.c.dU(B.j.iu(c9.S(),16),8,"0"),2).toUpperCase(),d3,d3,d3,d3,d3,B.c6,d3,d3,d3)],b7),B.k,B.f,B.C,0,d3,d3),B.m,d3,d3,new A.u(c6,d3,c8,c7,d3,d3,B.p),d3,d3,d3,d3,B.cy,d3,d3,d3),B.F,!1,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,new C.cKD(d2,d8),d3,d3,d3,d3,d3,d3,!1,B.cl))
c5=A.bP(A.q(c5,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.am)
c6=A.c("Receipt Typography & Font",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3)
c7=B.akv.geQ()
f=A.bI(new A.P(B.eN,A.y(A.a([b6,B.eo,c0,B.S,b8,B.M,d7,c1,new A.e0(B.cv,d3,d3,c4,d3),B.S,c2,B.M,c5,B.S,c6,B.M,A.br(B.O,c7.f3(c7,new C.cKE(d2),y.Q).dZ(0),B.aL,B.O,8,8)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(j,new A.aI(f,1,B.X,-1)))
j=A.i(16)
if(g){d7=i.D
if(d7==null)d7=i.k3}else d7=h
d7=d7.k(0.6)
b6=d?i.b:e
b8=A.i(10)
b6=A.r(d3,A.V(B.im,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(b6,d3,d3,b8,d3,d3,B.p),d3,d3,d3,d3,B.aU,d3,d3,d3)
b8=A.c("Official Stamp & Watermark",d3,d3,d3,d3,d3,a5?d3:a4.aU(B.w),d3,d3,d3)
if(b5)c0=d3
else{c0=i.ry
if(c0==null){c0=i.D
if(c0==null)c0=i.k3}c0=b0.bi(c0)}c0=A.q(A.a([A.q(A.a([b6,B.a7,A.F(A.y(A.a([b8,A.c("Anti-counterfeiting security and authentication",d3,d3,B.R,d3,d3,c0,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3),A.Ei(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cKF(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.at)],b7),B.k,B.aD,B.i,0,d3,d3)
b6=d2.k2?d3:d2.gaI4()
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
c5.push(new A.P(B.fv,A.Et(B.a0,A.Kq(c6*3.14159/180,A.D1(c7,B.jP,d3,d3)),c1,d3,d3,!0),d3))}else c5.push(D.aDP)
c1=i.b
c5.push(A.dO(4,A.r(d3,D.a1z,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.ax),d3,d3,d3,d3,B.ij,d3,d3,d3),d3,d3,d3,4,d3,d3))
b6=A.l4(A.bc(!1,b8,!0,A.r(d3,new A.cC(B.a0,d3,B.bg,B.y,c5,d3),B.m,d3,d3,new A.u(B.hy,d3,c2,c4,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b6,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or change stamp image",d3,d3,d3,d3,d3,d3)
b8=d2.k2
c2=b8?d3:d2.gaI4()
b8=b8?B.kY:D.b39
c4=d2.as
b8=A.a([A.bT(b8,A.c(c4!=null&&c4.length!==0?"Change Stamp":"Upload Official Stamp",d3,d3,d3,d3,d3,d3,d3,d3,d3),c2,d3)],b7)
c2=d2.as
if(c2!=null&&c2.length!==0)B.h.B(b8,A.a([B.aG,A.br(B.O,A.a([A.dK(E.NJ,D.auC,d2.k2?d3:new C.cKG(d2,d8),d3),A.dK(B.a0E,D.doJ,new C.cKH(d2),d3)],b7),B.aL,B.O,4,8)],b7))
b8.push(B.aH)
c2=d2.as
b8.push(A.c(c2!=null&&c2.length!==0?"Stamp will appear rotated "+B.l.N(d2.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",d3,d3,d3,d3,d3,B.l1,d3,d3,d3))
b6=A.a([c0,B.ae,A.q(A.a([b6,B.dz,A.F(A.y(b8,B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)],b7)
if(d2.at){b8=d?c1:e
c0=A.i(6)
c2=B.l.N(d2.ax)
b8=A.q(A.a([D.d6a,B.cr,A.r(d3,A.c(""+c2+"\xb0",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fw,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a4(d2.ax,-45,45)
c0=A.AU(90,""+B.l.N(d2.ax)+"\xb0",45,-45,new C.cKj(d2),c0)
c2=A.a([D.daa,B.ay],b7)
for(d0=0;d0<4;++d0){d1=D.c2o[d0]
c2.push(new A.P(B.n3,A.ee(d3,d3,d3,A.c(d1.b,d3,d3,d3,d3,d3,B.c7,d3,d3,d3),d3,d3,new C.cKk(d2,d1),d3,Math.abs(d2.ax-d1.a)<1,d3,d3,B.ac),d3))}c2=A.bP(A.q(c2,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.am)
c4=d?c1:e
c5=A.i(6)
c6=B.l.N(d2.ay*100)
c4=A.q(A.a([D.dtD,B.cr,A.r(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c4,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fw,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a4(d2.ay,0.6,1.6)
B.h.B(b6,A.a([B.ae,b8,c0,c2,B.aa,c4,A.AU(10,""+B.l.N(d2.ay*100)+"%",1.6,0.6,new C.cKl(d2),c5)],b7))}b6.push(D.aJZ)
b6.push(A.q(A.a([A.q(A.a([A.V(B.a_S,c1,d3,d3,d3,18),B.D,D.db9],b7),B.k,B.f,B.i,0,d3,d3),A.Ei(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cKm(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.CW)],b7),B.k,B.aD,B.i,0,d3,d3))
b6.push(B.aG)
b6.push(D.die)
if(d2.CW){b8=d2.k3?d3:d2.gaI5()
c0=A.i(10)
c2=t.length!==0
c4=A.a_(c2?c1.k(0.5):B.bQ,1.5)
c5=A.i(10)
c6=A.a([],b7)
if(c2){c7=A.i(9)
c8=B.l.a4(d2.cx*4,0.25,1)
c6.push(A.iA(c7,A.kB(A.D1(t,B.jP,d3,d3),c8),B.bW))}else c6.push(D.aDj)
c6.push(A.dO(4,A.r(d3,D.a1z,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.ax),d3,d3,d3,d3,B.ij,d3,d3,d3),d3,d3,d3,4,d3,d3))
b8=A.l4(A.bc(!1,c0,!0,A.r(d3,new A.cC(B.a0,d3,B.bg,B.y,c6,d3),B.m,d3,d3,new A.u(B.hy,d3,c4,c5,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b8,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or select watermark logo",d3,d3,d3,d3,d3,d3)
c0=d2.k3
c4=c0?d3:d2.gaI5()
c0=c0?B.kY:B.yv
c5=d2.ch
if(c5!=null&&c5.length!==0)c5="Change Watermark Logo"
else c5=u.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c4=A.a([A.bT(c0,A.c(c5,d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)],b7)
if(c2){c0=A.a([],b7)
if(B.c.aH(t,"data:"))c0.push(A.dK(E.NJ,D.auC,d2.k3?d3:new C.cKn(d2,t,d8),d3))
c2=d2.ch
if(c2!=null&&c2.length!==0)c0.push(A.dK(D.aWH,D.ded,new C.cKo(d2),d3))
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
b8=A.q(A.a([D.ddS,B.cr,A.r(d3,A.c(""+c2+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fw,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a4(d2.cx,0.02,0.3)
c0=A.AU(28,""+B.l.N(d2.cx*100)+"%",0.3,0.02,new C.cKp(d2),c0)
c2=d?c1:e
c5=A.i(6)
c6=B.l.N(d2.cy*100)
c2=A.q(A.a([D.dru,B.cr,A.r(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c2,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fw,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a4(d2.cy,0.4,1)
B.h.B(b6,A.a([B.ae,c4,B.ae,b8,c0,D.cCY,c2,A.AU(12,""+B.l.N(d2.cy*100)+"%",1,0.4,new C.cKq(d2),c5)],b7))}d7=A.bI(new A.P(B.eN,A.y(b6,B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(j,new A.aI(d7,1,B.X,-1)))
j=A.i(16)
if(g){h=i.D
if(h==null)h=i.k3}h=h.k(0.6)
g=d?c1:e
e=A.i(10)
g=A.r(d3,A.V(D.aUc,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(g,d3,d3,e,d3,d3,B.p),d3,d3,d3,d3,B.aU,d3,d3,d3)
e=A.c("Receipt Details & Policies",d3,d3,d3,d3,d3,a5?d3:a4.aU(B.w),d3,d3,d3)
if(b5)d=d3
else{d=i.ry
if(d==null){d=i.D
if(d==null)d=i.k3}d=b0.bi(d)}d=A.q(A.a([g,B.a7,A.F(A.y(A.a([e,A.c("Display toggles, student code of conduct and footer",d3,d3,B.R,d3,d3,d,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3)
e=k.h(0,d5)
g=A.fg(B.ad,!0,new C.cKr(d2),d3,D.dfO,D.dbX,e!==!1)
e=k.h(0,"Terms")
e=A.fg(B.ad,!0,new C.cKs(d2),d3,D.dh0,D.d8w,e!==!1)
a2=k.h(0,d6)
a2=A.fg(B.ad,!0,new C.cKu(d2),d3,D.dkH,D.dsp,a2!==!1)
a3=k.h(0,"Logo")
a3=A.fg(B.ad,!0,new C.cKv(d2),d3,D.d7b,D.dbN,a3!==!1)
k=k.h(0,"Contact")
k=A.fg(B.ad,!0,new C.cKw(d2),d3,D.dto,D.d69,k!==!1)
a4=A.c("Custom Terms & Policies (Optional)",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3)
a5=A.bl(d3,B.ab,!1,d3,!0,B.y,d3,A.bn(),d2.y,d3,d3,d3,d3,d3,2,D.baM,B.F,!0,d3,!0,d3,!1,d3,B.al,d3,d3,d3,d3,d3,d3,d3,d3,4,d3,d3,!1,"\u2022",d3,new C.cKx(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a5,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.N,d3,B.P,d3,d3,d3,d3)
k=A.bI(new A.P(B.eN,A.y(A.a([d,B.ae,g,e,a2,a3,k,B.f4,a4,B.aG,D.dqr,B.M,a5,B.S,A.c("Receipt Footer Note",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3),B.M,A.c9(d3,!1,d3,a8,D.bbB,d3,!1,d3,d3,d3,d3,d3,d3,2,d3,!1,new C.cKy(d2),d3,d3,d3,!1,d3,d3,B.N,d3,B.P,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(j,new A.aI(h,1,B.X,-1)))
j=(a0?i.k2:a7).k(0.35)
i=A.i(12)
c1=A.V(B.dk,c1,d3,d3,d3,20)
d7=A.Ps(A.aG(new A.cj(B.lE,A.fj(A.a([v,B.S,f,B.S,d7,B.S,k,B.S,A.bI(new A.P(B.az,A.y(A.a([A.q(A.a([c1,B.D,A.c("Where Branding Elements Are Used",d3,d3,d3,d3,d3,c3?d3:a1.aU(B.w),d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3),B.aa,d2.ZY("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),d2.ZY("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),d2.ZY("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),d2.ZY("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,j,d3,d3,d3,new A.ap(i,B.G)),B.hr],b7),d3,B.fU,B.az,d3,d3,!1),d3),d3,d3),new C.cKz(d2,s))
v=A.D(d8)
b9=A.a([new A.b8(0,B.an,B.Z.k(0.08),B.vK,8)],b9)
k=d2.go?d3:d2.gbGo()
j=A.aX(d3,d3,d3,B.kh,d3,new A.ap(A.i(12),B.G),d3,d3,d3,d3)
i=d2.go
h=i?B.jc:B.v1
return A.e4(!1,A.cs(d3,d3,d7,A.ea(!0,A.r(d3,A.bi(h,A.c(i?"Saving Template...":"Save Template Settings",d3,d3,d3,d3,d3,B.dZ,d3,d3,d3),k,j),B.m,d3,d3,new A.u(v.at,d3,d3,d3,b9,d3,B.p),d3,d3,d3,d3,B.lT,d3,d3,d3),!0,!1,B.ad,!0,!0),!1,d3,d3),new C.cKA(d8),y.K)},
a2r(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.z(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.eED().$1$textStyle(v)
case"poppins":return A.Fp().$1$textStyle(v)
case"roboto_mono":return C.eEE().$1$textStyle(v)
default:return C.eEC().$1$textStyle(v)}},
oM(d,e,f){return this.a2r(d,null,e,null,f)},
bCC(d,e,f){return this.a2r(d,null,e,f,null)},
KH(d,e){return this.a2r(d,null,e,null,null)},
bCD(d,e,f){return this.a2r(null,d,e,null,f)},
aIl(d,e,f){var x=null,w=A.f3(d,x,x)
if(w==null)return A.bg(x,f,f)
return A.mL(B.a0,x,x,new C.cJH(f),B.dW,e,x,f,w,x,x,!1,B.dX,f)},
aIk(d,e){return this.aIl(d,B.jP,e)},
ZY(d,e){var x,w=null,v=this.c
v.toString
v=A.r(w,w,B.m,w,w,new A.u(A.D(v).ax.b,w,w,w,w,w,B.ax),w,6,w,D.aMP,w,w,w,6)
x=this.c
x.toString
x=A.D(x)
return new A.P(B.ih,A.q(A.a([v,A.F(A.aFT(w,w,w,B.fX,w,w,!0,w,A.hn(A.a([A.hn(w,w,w,w,w,w,w,w,w,B.bJ,d+": "),A.hn(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.N,w,w,B.cp,B.d6),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["aq<~>()","S({background:v0?,backgroundColor:W?,color:W?,decoration:yD?,decorationColor:W?,decorationStyle:Kj?,decorationThickness:an?,fontFeatures:R<CM>?,fontSize:an?,fontStyle:Hx?,fontWeight:nC?,foreground:v0?,height:an?,letterSpacing:an?,locale:kW?,shadows:R<ou>?,textBaseline:wA?,textStyle:S?,wordSpacing:an?})","B5(nT)","M(a0?)"])
C.bPd.prototype={
$1(d){var x=this.a
return this.b.$1(C.bPa(x.b,x.a.gPq()))},
$S(){return this.c.i("0/(nT)")}}
C.bPe.prototype={
$1(d){var x=this.a
return C.bPa(x.b,x.a.gPq())},
$S:z+2}
C.btx.prototype={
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
case 3:a6=new a8.xE(a9+b1,B.eT).a8K()
u=5
g=new A.m4(A.hg(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cf(g.G(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.ga1()
p=D.cl5[J.o(q,"taskState")]
if(p===B.RT){a4.c=!0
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
a1=$.a2V()
a0=new C.Pk(d,a0,p,a0)
a2=$.dS()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.au(A.bb("Future already completed"))
f.jO(A.pA(m,null))}x=12
break}if(p===B.A4){a4.c=!0
a0=A.cQ(J.o(q,"snapshot"),f,e)
a1=$.a2V()
j=new C.Pk(d,a0,p,a0)
a0=$.dS()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.Hm||p===B.Hl||p===B.RS){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.A4}else a0=!1
x=a0?14:15
break
case 14:k=A.cQ(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a2V()
a3=new C.Pk(d,a0,p,a0)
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
C.e3l(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cf(null,0,w)
case 2:return A.cf(t.at(-1),1,w)}})
var x=0,w=A.rz($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.rA(w)},
$S:1936}
C.btv.prototype={
$1(d){return d.iV()},
$S:636}
C.btw.prototype={
$1(d){return d.aJ()},
$S:636}
C.bty.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e7(x,y.i)},
$S:1938}
C.dww.prototype={
$1(d){return C.lO(d.b,J.o(this.a,d.a))},
$S:164}
C.cJn.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cJo.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cJm.prototype={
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
p.fr=A.dKw(A.Q(o.h(0,"fontFamily")))
x=A.Q(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d7("FF"+x,q,16)
p.fx=A.bD(B.l.a7(w,24)&255,B.l.a7(w,16)&255,B.l.a7(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.ef(n,n.r,n.e,A.I(n).i("ef<1>"));s.G();){r=s.d
if(o.aq(r))n.j(0,r,A.iK(o.h(0,r)))}p.Q=!1},
$S:0}
C.cJt.prototype={
$1(d){var x=null,w=A.a([A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_6,x,x,x,x,new C.cJq(d),!1,x,x,x,x,x,x,x,x,D.diG,x,x,x),A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b8K,x,x,x,x,new C.cJr(d),!1,x,x,x,x,x,x,x,x,B.HC,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_D,x,x,x,x,new C.cJs(v,d),!1,x,x,x,x,x,x,x,x,D.drb,x,x,x))
return A.ea(!0,A.br(B.O,w,B.aL,B.O,0,0),!0,!1,B.ad,!0,!0)},
$S:41}
C.cJq.prototype={
$0(){A.a4(this.a,!1).M(B.jz)
return null},
$S:0}
C.cJr.prototype={
$0(){A.a4(this.a,!1).M(B.k5)
return null},
$S:0}
C.cJs.prototype={
$0(){A.a4(this.b,!1).M(null)
var x=this.a
x.q(new C.cJp(x))},
$S:0}
C.cJp.prototype={
$0(){return this.a.as=null},
$S:0}
C.cJu.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cJv.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cJw.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cJC.prototype={
$1(d){var x,w=null,v=A.a([A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.Dc,w,w,w,w,new C.cJy(d),!1,w,w,w,w,w,w,w,w,B.Sn,w,w,w),A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.ym,w,w,w,w,new C.cJz(d),!1,w,w,w,w,w,w,w,w,D.d5c,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,D.b8k,w,w,w,w,new C.cJA(d),!1,w,w,w,w,w,D.dlp,w,w,D.d7F,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.pJ,w,w,w,w,new C.cJB(u,d),!1,w,w,w,w,w,w,w,w,D.dag,w,w,w))
return A.ea(!0,A.br(B.O,v,B.aL,B.O,0,0),!0,!1,B.ad,!0,!0)},
$S:41}
C.cJy.prototype={
$0(){A.a4(this.a,!1).M("gallery")
return null},
$S:0}
C.cJz.prototype={
$0(){A.a4(this.a,!1).M("camera")
return null},
$S:0}
C.cJA.prototype={
$0(){A.a4(this.a,!1).M("use_library_logo")
return null},
$S:0}
C.cJB.prototype={
$0(){A.a4(this.b,!1).M(null)
var x=this.a
x.q(new C.cJx(x))},
$S:0}
C.cJx.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cJD.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cJE.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cJF.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cJG.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cJJ.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cJK.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cJI.prototype={
$1(d){return this.aYL(d)},
aYL(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:264}
C.cKg.prototype={
$2(d,e){if(d!=e&&e!=null&&e.length!==0)this.a.Kq()},
$S:93}
C.cKh.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.ayK(x)},
$S:1939}
C.cKA.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bX())A.a9(x).M(null)
else A.a9(x).aI("/admin/more",null)},
$S:12}
C.cKz.prototype={
$2(d,e){var x=null,w=A.D(d),v=A.D(d).ax,u=v.bC
v=u==null?v.b:u
u=y.p
return A.a([A.K4(A.a([A.aM(x,x,x,B.yq,x,x,this.a.gaIm(),x,x,x,"Preview PDF Receipt",x)],u),!0,w.ax.k2,x,x,100,new A.ff(new C.cJN(this.b),x),x,!0,v,x)],u)},
$S:134}
C.cJN.prototype={
$2(d,e){var x,w,v,u,t=null,s=A.aE(d,t,y.w).w.r.b,r=56+s
A.at(1/0,e.a,e.b)
x=B.l.a4((A.at(1/0,e.c,e.d)-r)/B.l.a4(100+s-r,1,1/0),0,1)
w=A.D(d)
v=A.a([],y.p)
if(x<0.35){u=w.ok.w
u=u==null?t:u.aU(B.w)
v.push(A.dO(0,new A.e0(B.cv,t,t,A.c(this.a,t,1,B.R,t,t,u,t,t,t),t),56,t,56,56,t,t))}u=w.ok.f
u=u==null?t:u.Mh(22,B.w,1.15)
v.push(A.dO(12,A.kB(A.c(this.a,t,2,B.R,t,t,u,t,t,t),x),t,t,16,16,t,t))
return new A.cC(B.bN,t,B.oH,B.y,v,t)},
$S:149}
C.cKi.prototype={
$1(d){var x=this.a
return x.q(new C.cK8(x))},
$S:8}
C.cK8.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cKt.prototype={
$1(d){var x=this.a
return x.q(new C.cK7(x,d))},
$S:2}
C.cK7.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cKB.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:n=s.a
m=n.gL().E($.aC(),y.T)
l=m==null?A.d8():m
n.q(new C.cK5(n))
v=3
q=$.f
p=(q==null?$.f=$.J():q).C("[DEFAULT]")
A.C(p,$.a5(),!0)
q=A.a1(new A.H(p))
x=6
return A.d(new A.nN(q).DB(l),$async$$0)
case 6:r=e
q=s.b
if(q.e!=null)q.J(y.q).f.a0(A.aN(null,null,null,B.Y,B.a8,B.y,null,A.c("Synced counter to #"+B.c.dU(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
k=u.pop()
q=s.b
if(q.e!=null)q.J(y.q).f.a0(D.cTo)
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(n.c!=null)n.q(new C.cK6(n))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cK5.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cK6.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cKC.prototype={
$1(d){var x=null,w=this.a,v=A.a_(w.fx.t(0,d)?B.B:B.aq,3),u=w.fx.t(0,d)?A.a([new A.b8(1,B.an,d.k(0.5),B.a2,8)],y.V):x,t=w.fx.t(0,d)?D.aZc:x
return A.fo(x,A.kt(t,x,B.bx,new A.u(d,x,v,x,u,x,B.ax),B.jU,x,36,D.aMx,x,36),B.F,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cK4(w,d),x,x,x,x,x,x,!1,B.cl)},
$S:1940}
C.cK4.prototype={
$0(){var x=this.a
return x.q(new C.cJM(x,this.b))},
$S:0}
C.cJM.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cKD.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b60(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.q(new C.cK3(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cK3.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cKE.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.ee(x,x,x,A.c(d.b,x,x,x,x,x,w.bCD(v,12,u?B.w:B.b2),x,x,x),x,x,new C.cK2(w,d),x,u,x,x,x)},
$S:1941}
C.cK2.prototype={
$1(d){var x=this.a
x.q(new C.cJL(x,this.b))},
$S:2}
C.cJL.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cKF.prototype={
$1(d){var x=this.a
return x.q(new C.cK1(x,d))},
$S:2}
C.cK1.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cKG.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.q(new C.cJY(q))
try{s=q.as
s.toString
t=A.dJF(s,225)
q.q(new C.cJZ(q,t))
if(q.c!=null)u.b.J(y.q).f.a0(D.cRQ)}catch(p){if(q.c!=null)u.b.J(y.q).f.a0(D.as8)}finally{if(q.c!=null)q.q(new C.cK0(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cJY.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cJZ.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cK0.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cKH.prototype={
$0(){var x=this.a
return x.q(new C.cJX(x))},
$S:0}
C.cJX.prototype={
$0(){return this.a.as=null},
$S:0}
C.cKj.prototype={
$1(d){var x=this.a
return x.q(new C.cJW(x,d))},
$S:54}
C.cJW.prototype={
$0(){return this.a.ax=A.z4(B.l.P(this.b,1))},
$S:0}
C.cKk.prototype={
$1(d){var x=this.a
return x.q(new C.cJV(x,this.b))},
$S:2}
C.cJV.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cKl.prototype={
$1(d){var x=this.a
return x.q(new C.cJU(x,d))},
$S:54}
C.cJU.prototype={
$0(){return this.a.ay=A.z4(B.l.P(this.b,2))},
$S:0}
C.cKm.prototype={
$1(d){var x=this.a
return x.q(new C.cJT(x,d))},
$S:2}
C.cJT.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cKn.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:r=u.a
r.q(new C.cJQ(r))
try{t=A.dJF(u.b,225)
r.q(new C.cJR(r,t))
if(r.c!=null)u.c.J(y.q).f.a0(D.cU7)}catch(q){if(r.c!=null)u.c.J(y.q).f.a0(D.as8)}finally{if(r.c!=null)r.q(new C.cJS(r))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cJQ.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cJR.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cJS.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cKo.prototype={
$0(){var x=this.a
return x.q(new C.cKf(x))},
$S:0}
C.cKf.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cKp.prototype={
$1(d){var x=this.a
return x.q(new C.cKe(x,d))},
$S:54}
C.cKe.prototype={
$0(){return this.a.cx=A.z4(B.l.P(this.b,2))},
$S:0}
C.cKq.prototype={
$1(d){var x=this.a
return x.q(new C.cKd(x,d))},
$S:54}
C.cKd.prototype={
$0(){return this.a.cy=A.z4(B.l.P(this.b,2))},
$S:0}
C.cKr.prototype={
$1(d){var x=this.a
return x.q(new C.cKc(x,d))},
$S:2}
C.cKc.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cKs.prototype={
$1(d){var x=this.a
return x.q(new C.cKb(x,d))},
$S:2}
C.cKb.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cKu.prototype={
$1(d){var x=this.a
return x.q(new C.cKa(x,d))},
$S:2}
C.cKa.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cKv.prototype={
$1(d){var x=this.a
return x.q(new C.cK9(x,d))},
$S:2}
C.cK9.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cKw.prototype={
$1(d){var x=this.a
return x.q(new C.cK_(x,d))},
$S:2}
C.cK_.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cKx.prototype={
$1(d){var x=this.a
return x.q(new C.cJP(x))},
$S:8}
C.cJP.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cKy.prototype={
$1(d){var x=this.a
return x.q(new C.cJO(x))},
$S:8}
C.cJO.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cJH.prototype={
$3(d,e,f){var x=this.a
return A.bg(null,x,x)},
$S:1942};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"eEg","Fe",3)
var u
w(u=C.al5.prototype,"gaI4","Ft",0)
w(u,"gaI5","Fu",0)
w(u,"gbGo","L_",0)
w(u,"gaIm","Sf",0)
v(C,"eEC",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hC",function(){var t=null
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
v(C,"eED",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hD",function(){var t=null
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
v(C,"eEE",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hI",function(){var t=null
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
x(C.VT,A.ax1)
w(A.a0,[C.abE,C.aId,C.B5,C.OP,C.I3,C.WD,C.a8f,C.WI,C.a8l,C.a8g,C.biq])
w(A.iB,[C.bPd,C.bPe,C.btv,C.btw,C.bty,C.dww,C.cJt,C.cJC,C.cJI,C.cKi,C.cKt,C.cKC,C.cKE,C.cK2,C.cKF,C.cKj,C.cKk,C.cKl,C.cKm,C.cKp,C.cKq,C.cKr,C.cKs,C.cKu,C.cKv,C.cKw,C.cKx,C.cKy,C.cJH])
x(C.aJ1,C.aId)
x(C.a9p,A.ax4)
x(C.aCc,A.ym)
x(C.btu,A.aIe)
w(A.jt,[C.btx,C.cJn,C.cJo,C.cJm,C.cJq,C.cJr,C.cJs,C.cJp,C.cJu,C.cJv,C.cJw,C.cJy,C.cJz,C.cJA,C.cJB,C.cJx,C.cJD,C.cJE,C.cJF,C.cJG,C.cJJ,C.cJK,C.cK8,C.cK7,C.cKB,C.cK5,C.cK6,C.cK4,C.cJM,C.cKD,C.cK3,C.cJL,C.cK1,C.cKG,C.cJY,C.cJZ,C.cK0,C.cKH,C.cJX,C.cJW,C.cJV,C.cJU,C.cJT,C.cKn,C.cJQ,C.cJR,C.cJS,C.cKo,C.cKf,C.cKe,C.cKd,C.cKc,C.cKb,C.cKa,C.cK9,C.cK_,C.cJP,C.cJO])
x(C.btj,C.btu)
x(C.Pk,A.nT)
x(C.Aa,A.yT)
x(C.cF1,A.ZK)
x(C.J9,A.jV)
x(C.al5,A.jK)
w(A.ju,[C.cKg,C.cKh,C.cKA,C.cKz,C.cJN])})()
A.k7(b.typeUniverse,JSON.parse('{"aId":{"aq":["B5"]},"aJ1":{"aq":["B5"]},"aCc":{"ym":[]},"Pk":{"nT":[]},"J9":{"aj":[],"v":[]},"al5":{"am":["J9"]}}'))
var y=(function rtii(){var x=A.av
return{J:x("i7"),P:x("bS<ej?>"),U:x("bS<a8<e,@>?>"),I:x("i9<a0?>"),Q:x("oc"),L:x("ct"),r:x("c2"),D:x("lz"),g:x("OE"),Y:x("Aa"),V:x("a3<b8>"),O:x("a3<W>"),R:x("a3<mN>"),p:x("a3<v>"),j:x("R<@>"),W:x("R<a0?>"),f:x("a8<@,@>"),E:x("T<W,v>"),w:x("kf"),K:x("a0"),N:x("e"),h:x("B5"),i:x("nT"),F:x("ev"),l:x("v"),M:x("bQ<nT>"),u:x("aV<nT>"),q:x("kF"),y:x("m4<@>"),v:x("ab"),z:x("@"),S:x("WD?"),x:x("I3?"),A:x("R<a0?>?"),n:x("a8<a0?,a0?>?"),X:x("a0?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.Vk=new C.cF1()
D.b0L=new A.A(B.yl,36,B.aS,null,null,null)
D.aDj=new A.de(B.a0,null,null,D.b0L,null)
D.b2x=new A.A(B.a_n,36,B.aS,null,null,null)
D.aDP=new A.de(B.a0,null,null,D.b2x,null)
D.aJZ=new A.kR(28,null,null,null,null,null)
D.aMx=new A.ai(0,0,10,0)
D.aMP=new A.ai(0,5,8,0)
D.aUc=new A.a7(62848,"MaterialIcons",null,!1)
D.aVU=new A.a7(983528,"MaterialIcons",null,!1)
D.aWH=new A.A(B.nj,16,B.bs,null,null,null)
D.aZc=new A.A(B.oh,18,B.B,null,null,null)
D.aSF=new A.a7(57648,"MaterialIcons",null,!1)
D.b_6=new A.A(D.aSF,null,null,null,null,null)
D.b_D=new A.A(B.Mk,null,B.a3,null,null,null)
D.b_E=new A.A(B.uK,18,null,null,null,null)
D.a1z=new A.A(B.Ml,10,B.B,null,null,null)
D.b39=new A.A(B.a0c,null,null,null,null,null)
D.b8k=new A.A(B.uM,null,B.bs,null,null,null)
D.aT3=new A.a7(58554,"MaterialIcons",null,!1)
D.b8K=new A.A(D.aT3,null,null,null,null,null)
D.baM=new A.aU(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.aST=new A.a7(58044,"MaterialIcons",null,!1)
D.aZ6=new A.A(D.aST,null,null,null,null,null)
D.bbB=new A.aU(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aZ6,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.bcQ=new C.Aa(0,"paused")
D.bcR=new C.Aa(1,"running")
D.bcS=new C.Aa(2,"success")
D.bcT=new C.Aa(3,"canceled")
D.bcU=new C.Aa(4,"error")
D.c07=x([D.bcQ,D.bcR,D.bcS,D.bcT,D.bcU],A.av("a3<Aa>"))
D.cKX=new A.bf(-12,"-12\xb0 (Authentic)")
D.cKU=new A.bf(0,"0\xb0 (Straight)")
D.cKx=new A.bf(-20,"-20\xb0 (Tilt)")
D.cKk=new A.bf(12,"+12\xb0 (Right)")
D.c2o=x([D.cKX,D.cKU,D.cKx,D.cKk],A.av("a3<+(an,e)>"))
D.cl5=x([B.RS,B.Hl,B.Hm,B.A4,B.RT],A.av("a3<Ek>"))
D.aOM=new A.ai(4,0,0,8)
D.dhg=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.l1,null,null,null,null,null,null,null,null)
D.cCY=new A.P(D.aOM,D.dhg,null)
D.ds_=new A.h("Could not save template right now. Please check your connection and try again.",null,null,null,null,null,null,null,null,null,null)
D.cRP=new A.bt(D.ds_,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d9e=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cRQ=new A.bt(D.d9e,B.Y,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d5T=new A.h("Could not generate receipt preview right now. Please try again.",null,null,null,null,null,null,null,null,null,null)
D.cS1=new A.bt(D.d5T,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dqI=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cSr=new A.bt(D.dqI,B.Y,null,null,null,null,null,null,B.a8,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dp5=new A.h("Could not repair template settings right now. Please try again.",null,null,null,null,null,null,null,null,null,null)
D.cTo=new A.bt(D.dp5,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d8r=new A.h("Could not remove image background right now. Please try a different image.",null,null,null,null,null,null,null,null,null,null)
D.as8=new A.bt(D.d8r,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dq_=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cU7=new A.bt(D.dq_,B.Y,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d5c=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d69=new A.h("Show Helpline & Email",null,B.hs,null,null,null,null,null,null,null,null)
D.d6a=new A.h("Stamp Rotation Angle",null,B.hK,null,null,null,null,null,null,null,null)
D.d7b=new A.h("Renders transparent high-res logo alongside title",null,B.cG,null,null,null,null,null,null,null,null)
D.d7F=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d8w=new A.h("Show Terms & Conditions",null,B.hs,null,null,null,null,null,null,null,null)
D.daa=new A.h("Presets: ",null,B.qr,null,null,null,null,null,null,null,null)
D.dag=new A.h("Remove Custom Watermark",null,B.jJ,null,null,null,null,null,null,null,null)
D.db9=new A.h("Background Watermark Logo",null,B.fG,null,null,null,null,null,null,null,null)
D.dbN=new A.h("Show Library Logo in Header",null,B.hs,null,null,null,null,null,null,null,null)
D.dbX=new A.h("Show Allocated Seat & Hall",null,B.hs,null,null,null,null,null,null,null,null)
D.dcL=new A.h("A4 Full Sheet",null,B.Hw,null,null,null,null,null,null,null,null)
D.ddS=new A.h("Watermark Faintness / Opacity",null,B.hK,null,null,null,null,null,null,null,null)
D.cXX=new A.S(!0,B.bs,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.ded=new A.h("Revert to Main Logo",null,D.cXX,null,null,null,null,null,null,null,null)
D.dfO=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cG,null,null,null,null,null,null,null,null)
D.dh0=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cG,null,null,null,null,null,null,null,null)
D.die=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.e9,null,null,null,null,null,null,null,null)
D.diG=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.diN=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.hs,null,null,null,null,null,null,null,null)
D.dkH=new A.h("Includes authorized signature line below the official seal",null,B.cG,null,null,null,null,null,null,null,null)
D.dlp=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dmk=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.auC=new A.h("Auto-Remove Paper Background",null,B.bt,null,null,null,null,null,null,null,null)
D.doJ=new A.h("Remove Stamp",null,B.HB,null,null,null,null,null,null,null,null)
D.dqr=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.qr,null,null,null,null,null,null,null,null)
D.drb=new A.h("Remove Stamp",null,B.jJ,null,null,null,null,null,null,null,null)
D.dru=new A.h("Watermark Size / Coverage",null,B.hK,null,null,null,null,null,null,null,null)
D.dsp=new A.h("Show Authorized Signatory Line",null,B.hs,null,null,null,null,null,null,null,null)
D.dto=new A.h("Prints official helpline and reception email under title",null,B.cG,null,null,null,null,null,null,null,null)
D.dtD=new A.h("Stamp Size / Scale",null,B.hK,null,null,null,null,null,null,null,null)
D.dvK=A.cm("VT")
D.dw8=A.cm("abE")
D.dwg=A.cm("B5")})();(function staticFields(){$.dJb=A.K(y.N,A.av("VT"))
$.el3=A.K(y.N,A.av("a9p"))
$.dWw=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eLP","dPs",()=>new C.biq(B.c.gc9("")?".":""))})()};
(a=>{a["artQ9ASHnhHat16i+xlR8eXldC8="]=a.current})($__dart_deferred_initializers__);