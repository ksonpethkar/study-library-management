((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
eiR(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.e3j("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.e3j("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.c.aH(s,"gs://"))w=B.c.hS(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dJA.aq(v)){t=$.dJA.h(0,v)
t.toString
return t}u=new C.VV(d,w,t,"plugins.flutter.io/firebase_storage")
$.dJA.j(0,v,u)
return u},
e3j(d){throw A.w(A.eiH("no-bucket",d,"firebase_storage",null))},
abI(d,e){A.C(e,$.dH8(),!0)
return new C.abH(e,d)},
bPq(d,e){A.C(e,$.a2Y(),!0)
return new C.B6(e,d)},
VV:function VV(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
abH:function abH(d,e){this.a=d
this.b=e},
aIi:function aIi(){},
bPt:function bPt(d,e,f){this.a=d
this.b=e
this.c=f},
bPu:function bPu(d){this.a=d},
aJ6:function aJ6(d,e){this.a=d
this.b=e},
B6:function B6(d,e){this.a=d
this.b=e},
elv(d){return new C.WK(d.a,d.b,d.c,d.d,d.e,d.f)},
a9s:function a9s(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dX0(d,e){var x=A.dL7(e),w=$.dH8()
x=new C.aCg(x,d)
$.dT().j(0,x,w)
return x},
aCg:function aCg(d,e){this.a=d
this.b=e},
elx(d,e,f,g,h){var x,w,v=e.b
v=$.dPR().a8R(new C.OS(e.ghB().a.a,null,v),new C.I4(v,f,"putData"),g,C.elv(h),d)
x=$.dHa()
w=new C.bts(v,e)
$.dT().j(0,w,x)
w.bag(d,e,f,v)
return w},
btD:function btD(){},
btG:function btG(d,e){this.a=d
this.b=e},
btE:function btE(){},
btF:function btF(){},
btH:function btH(d){this.a=d},
bts:function bts(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
elz(d,e,f){var x=$.a2Y(),w=new C.Pn(d,f,e,f)
$.dT().j(0,w,x)
return w},
Pn:function Pn(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
e2n(d,e,f){var x,w,v,u=null
if(d==null)throw A.w(A.lW("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aR(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bh(w)
v=A.Q(x.h(d,1))
throw A.w(A.lW(w,x.h(d,2),v,u))}else if(x.gc9(d)&&x.h(d,0)==null)throw A.w(A.lW("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.dc(d)},
lO(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.a6(d)===J.a6(e)&&A.HT(d,0,y.z).hf(0,new C.dwV(e))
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
Ff(d){var x,w,v
if(y.j.b(d))return A.bv(J.eN(d,C.eEM(),y.X))
if(y.f.b(d)){for(x=d.geQ(),x=x.gae(x),w=0;x.G();){v=x.ga1()
w+=(C.Ff(v.a)*31^C.Ff(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gK(9221120237041091e3)
if(x&&d===0)return B.j.gK(0)
return J.aO(d)},
dwV:function dwV(d){this.a=d},
Aa:function Aa(d,e){this.a=d
this.b=e},
OS:function OS(d,e,f){this.a=d
this.b=e
this.c=f},
I4:function I4(d,e,f){this.a=d
this.b=e
this.c=f},
WF:function WF(d){this.a=d},
a8i:function a8i(d,e){this.a=d
this.b=e},
WK:function WK(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a8o:function a8o(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a8j:function a8j(d,e,f){this.a=d
this.b=e
this.c=f},
cFk:function cFk(){},
biy:function biy(d){this.b=d},
eon(){return new C.Ja(null)},
Ja:function Ja(d){this.a=d},
al9:function al9(d,e,f,g,h){var _=this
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
cJG:function cJG(d){this.a=d},
cJH:function cJH(d){this.a=d},
cJF:function cJF(d,e){this.a=d
this.b=e},
cJM:function cJM(d){this.a=d},
cJJ:function cJJ(d){this.a=d},
cJK:function cJK(d){this.a=d},
cJL:function cJL(d,e){this.a=d
this.b=e},
cJI:function cJI(d){this.a=d},
cJN:function cJN(d){this.a=d},
cJO:function cJO(d,e){this.a=d
this.b=e},
cJP:function cJP(d){this.a=d},
cJV:function cJV(d,e){this.a=d
this.b=e},
cJR:function cJR(d){this.a=d},
cJS:function cJS(d){this.a=d},
cJT:function cJT(d){this.a=d},
cJU:function cJU(d,e){this.a=d
this.b=e},
cJQ:function cJQ(d){this.a=d},
cJW:function cJW(d,e){this.a=d
this.b=e},
cJX:function cJX(d){this.a=d},
cJY:function cJY(d,e){this.a=d
this.b=e},
cJZ:function cJZ(d){this.a=d},
cK1:function cK1(d){this.a=d},
cK2:function cK2(d){this.a=d},
cK0:function cK0(d){this.a=d},
cKz:function cKz(d){this.a=d},
cKA:function cKA(d){this.a=d},
cKT:function cKT(d){this.a=d},
cKS:function cKS(d,e){this.a=d
this.b=e},
cK5:function cK5(d){this.a=d},
cKB:function cKB(d){this.a=d},
cKr:function cKr(d){this.a=d},
cKM:function cKM(d){this.a=d},
cKq:function cKq(d,e){this.a=d
this.b=e},
cKU:function cKU(d,e){this.a=d
this.b=e},
cKo:function cKo(d){this.a=d},
cKp:function cKp(d){this.a=d},
cKV:function cKV(d){this.a=d},
cKn:function cKn(d,e){this.a=d
this.b=e},
cK4:function cK4(d,e){this.a=d
this.b=e},
cKW:function cKW(d,e){this.a=d
this.b=e},
cKm:function cKm(d,e){this.a=d
this.b=e},
cKX:function cKX(d){this.a=d},
cKl:function cKl(d,e){this.a=d
this.b=e},
cK3:function cK3(d,e){this.a=d
this.b=e},
cKY:function cKY(d){this.a=d},
cKk:function cKk(d,e){this.a=d
this.b=e},
cKZ:function cKZ(d,e){this.a=d
this.b=e},
cKg:function cKg(d){this.a=d},
cKh:function cKh(d,e){this.a=d
this.b=e},
cKj:function cKj(d){this.a=d},
cL_:function cL_(d){this.a=d},
cKf:function cKf(d){this.a=d},
cKC:function cKC(d){this.a=d},
cKe:function cKe(d,e){this.a=d
this.b=e},
cKD:function cKD(d,e){this.a=d
this.b=e},
cKd:function cKd(d,e){this.a=d
this.b=e},
cKE:function cKE(d){this.a=d},
cKc:function cKc(d,e){this.a=d
this.b=e},
cKF:function cKF(d){this.a=d},
cKb:function cKb(d,e){this.a=d
this.b=e},
cKG:function cKG(d,e,f){this.a=d
this.b=e
this.c=f},
cK8:function cK8(d){this.a=d},
cK9:function cK9(d,e){this.a=d
this.b=e},
cKa:function cKa(d){this.a=d},
cKH:function cKH(d){this.a=d},
cKy:function cKy(d){this.a=d},
cKI:function cKI(d){this.a=d},
cKx:function cKx(d,e){this.a=d
this.b=e},
cKJ:function cKJ(d){this.a=d},
cKw:function cKw(d,e){this.a=d
this.b=e},
cKK:function cKK(d){this.a=d},
cKv:function cKv(d,e){this.a=d
this.b=e},
cKL:function cKL(d){this.a=d},
cKu:function cKu(d,e){this.a=d
this.b=e},
cKN:function cKN(d){this.a=d},
cKt:function cKt(d,e){this.a=d
this.b=e},
cKO:function cKO(d){this.a=d},
cKs:function cKs(d,e){this.a=d
this.b=e},
cKP:function cKP(d){this.a=d},
cKi:function cKi(d,e){this.a=d
this.b=e},
cKQ:function cKQ(d){this.a=d},
cK7:function cK7(d){this.a=d},
cKR:function cKR(d){this.a=d},
cK6:function cK6(d){this.a=d},
cK_:function cK_(d){this.a=d},
e3M(d,e){if(!y.L.b(d)||!(d instanceof A.r_))A.oZ(d,e)
A.oZ(new A.og("firebase_storage",d.b,d.a,null),e)},
eBR(d,e,f){var x=A.pA(d,e),w=new A.aV($.b4,f.i("aV<0>"))
w.nm(x)
return w},
hC(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LH(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.L([B.rr,new A.c3("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.ob,new A.c3("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.oc,new A.c3("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.od,new A.c3("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.oe,new A.c3("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.of,new A.c3("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.og,new A.c3("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.ps,new A.c3("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.ry,new A.c3("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xX,new A.c3("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.rs,new A.c3("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.rt,new A.c3("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.ru,new A.c3("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.rv,new A.c3("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.rw,new A.c3("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.rx,new A.c3("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.uE,new A.c3("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xY,new A.c3("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hD(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LH(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.L([B.rr,new A.c3("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.ob,new A.c3("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.oc,new A.c3("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.od,new A.c3("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.oe,new A.c3("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.of,new A.c3("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.og,new A.c3("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.ps,new A.c3("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.ry,new A.c3("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xX,new A.c3("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.rs,new A.c3("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.rt,new A.c3("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.ru,new A.c3("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.rv,new A.c3("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.rw,new A.c3("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.rx,new A.c3("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.uE,new A.c3("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xY,new A.c3("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
hI(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.LH(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.L([B.rr,new A.c3("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.ob,new A.c3("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.oc,new A.c3("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.od,new A.c3("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.oe,new A.c3("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.of,new A.c3("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.og,new A.c3("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xX,new A.c3("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.rs,new A.c3("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.rt,new A.c3("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.ru,new A.c3("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.rv,new A.c3("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.rw,new A.c3("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.rx,new A.c3("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[13],C)
D=c[82]
E=c[71]
C.VV.prototype={
t(d,e){if(e==null)return!1
return e instanceof C.VV&&e.d.a.a===this.d.a.a&&e.e===this.e},
gK(d){return A.aP(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dvV.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.abH.prototype={
gdi(){return B.h.gam(this.a.a.a.split("/"))},
bOr(d){var x,w
if(d.e!=null)return d
x=B.h.gam(this.a.a.a.split("/"))
w=$.dHh().aqD(x,null)
if(w==null)return d
return new A.Zu(d.a,d.b,d.c,d.d,w,d.f)},
t(d,e){if(e==null)return!1
return e instanceof C.abH&&e.a.a.a===this.a.a.a&&e.b.t(0,this.b)},
gK(d){return A.aP(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dwj.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aIi.prototype={
p5(d,e){return this.bRp(d,e)},
cl(d){return this.p5(d,null)},
bRp(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$p5=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHS().p5(d,e),$async$p5)
case 3:v=C.bPq(u.b,t.gPr())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$p5,w)},
eG(d,e,f){return this.a.gHS().eG(new C.bPt(this,d,f),e,f)},
bv(d,e){return this.eG(d,null,e)},
ja(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$ja=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHS().ja(d),$async$ja)
case 3:v=C.bPq(u.b,t.gPr())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$ja,w)},
fR(d,e){return this.a.gHS().bv(new C.bPu(this),y.h).fR(d,e)},
eH(d){return this.fR(d,null)},
$iaq:1}
C.aJ6.prototype={}
C.B6.prototype={
t(d,e){var x,w
if(e==null)return!1
if(e instanceof C.B6){x=e.b
w=this.b
x=C.abI(x,e.a.gL()).t(0,C.abI(w,this.a.gL()))&&x.t(0,w)}else x=!1
return x},
gK(d){var x=this.b
return A.aP(x,C.abI(x,this.a.gL()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dwr.p(0)+"(ref: "+C.abI(this.b,x.gL()).p(0)+", state: "+x.gbn().p(0)+")"}}
C.a9s.prototype={
aRb(d,e){var x,w=d.a.a+"|"+e,v=$.elu,u=v.h(0,w)
if(u==null){u=$.b1B()
x=new C.a9s(12e4,6e5,6e5,d,e)
$.dT().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
at2(d){return C.dX0(this,d)}}
C.aCg.prototype={
gc4i(){var x=this.b
return new C.OS(x.ghB().a.a,null,x.b)},
gc4j(){var x=this.a.a
return new C.I4(this.b.b,x,B.h.gam(x.split("/")))},
v2(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$v2=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dPR().a8Q(s.gc4i(),s.gc4j()),$async$v2)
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
p=A.bn(n)
C.e3M(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$v2,w)},
aso(d,e){var x=$.dWX
$.dWX=x+1
return C.elx(x,this.b,this.a.a,d,e)}}
C.btD.prototype={
bag(d,e,f,g){var x=this,w=new C.btG(x,f).$0()
x.e=A.io(w,new C.btE(),new C.btF(),A.I(w).i("aS.T"))
x.x=C.elz(x.w,B.Hr,A.L(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gPr(){var x=this.x
x===$&&A.b()
return x},
gHS(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHS=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e8(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.eBR(t,A.pm(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gam(0).cl(new C.btH(u))
t=u.d
v=(t==null?u.d=new A.bQ(new A.aV($.b4,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHS,w)}}
C.bts.prototype={}
C.Pn.prototype={
gL(){return C.dX0(this.c,this.d.h(0,"path"))}}
C.Aa.prototype={
X(){return"InternalStorageTaskState."+this.b}}
C.OS.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.OS)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Ff(w)}}
C.I4.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.I4)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Ff(w)},
gdi(){return this.c}}
C.WF.prototype={
t(d,e){if(e==null)return!1
if(!(e instanceof C.WF)||A.ag(e)!==A.ag(this))return!1
if(this===e)return!0
return C.lO(this.a,e.a)},
gK(d){var x=[A.ag(this)]
B.h.B(x,[this.a])
return C.Ff(x)}}
C.a8i.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8i)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)},
gK(d){var x=[A.ag(this)]
B.h.B(x,[this.a,this.b])
return C.Ff(x)}}
C.WK.prototype={
RX(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.WK)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)&&C.lO(x.d,e.d)&&C.lO(x.e,e.e)&&C.lO(x.f,e.f)},
gK(d){var x=[A.ag(this)]
B.h.B(x,this.RX())
return C.Ff(x)}}
C.a8o.prototype={
RX(){var x=this
return[x.a,x.b,x.c,x.d]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8o)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)&&C.lO(x.d,e.d)},
gK(d){var x=[A.ag(this)]
B.h.B(x,this.RX())
return C.Ff(x)}}
C.a8j.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a8j)||A.ag(e)!==A.ag(x))return!1
if(x===e)return!0
return C.lO(x.a,e.a)&&C.lO(x.b,e.b)&&C.lO(x.c,e.c)},
gK(d){var x=this,w=[A.ag(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.Ff(w)}}
C.cFk.prototype={
cU(d,e){var x=this
if(A.fq(e)){d.cS(4)
d.yh(e)}else if(e instanceof C.Aa){d.cS(129)
x.cU(d,e.a)}else if(e instanceof C.OS){d.cS(130)
x.cU(d,[e.a,e.b,e.c])}else if(e instanceof C.I4){d.cS(131)
x.cU(d,[e.a,e.b,e.c])}else if(e instanceof C.WF){d.cS(132)
x.cU(d,[e.a])}else if(e instanceof C.a8i){d.cS(133)
x.cU(d,[e.a,e.b])}else if(e instanceof C.WK){d.cS(134)
x.cU(d,e.RX())}else if(e instanceof C.a8o){d.cS(135)
x.cU(d,e.RX())}else if(e instanceof C.a8j){d.cS(136)
x.cU(d,[e.a,e.b,e.c])}else x.Bf(d,e)},
ne(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.cy(p.es(e))
return x==null?null:D.c0d[x]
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
return new C.OS(u,t,A.bh(w))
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
return new C.I4(u,t,A.bh(w))
case 132:w=p.es(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.WF(w==null?null:w.hU(0,y.T,y.X))
case 133:w=p.es(e)
w.toString
y.W.a(w)
v=J.aR(w)
u=v.h(w,0)
u.toString
return new C.a8i(A.cx(u),A.Q(v.h(w,1)))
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
w=v}return new C.WK(u,t,s,r,q,w)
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
return new C.a8o(u,t,s,A.cx(w))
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
return new C.a8j(t,r,J.jq(v.a(w),s))
default:return p.EI(d,e)}}}
C.biy.prototype={
a8Q(d,e){return this.c5l(d,e)},
c5l(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8Q=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.i9(t,D.Vo,null,y.I).hj([d,e]),$async$a8Q)
case 3:s=r.e2n(q.a(g),t,!1)
s.toString
v=A.bh(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8Q,w)},
a8R(d,e,f,g,h){return this.c5m(d,e,f,g,h)},
c5m(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8R=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.i9(t,D.Vo,null,y.I).hj([d,e,f,g,h]),$async$a8R)
case 3:s=r.e2n(q.a(j),t,!1)
s.toString
v=A.bh(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8R,w)}}
C.Ja.prototype={
ab(){var x=A.L(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.aA()
return new C.al9(x,new A.az(new A.aW("REC",B.ak,B.ag),w),new A.az(B.aw,w),new A.az(new A.aW("Thank you for your payment! \ud83d\udcda",B.ak,B.ag),w),B.kw)}}
C.al9.prototype={
av(){this.aF()
this.Kr()},
v(){var x=this,w=x.x,v=w.V$=$.aA()
w.a_$=0
w=x.y
w.V$=v
w.a_$=0
w=x.z
w.V$=v
w.a_$=0
x.aA()},
Kr(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$Kr=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gL()
k=$.aD()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.c2(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h5(B.kB,null,y.z),$async$Kr)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.c2(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.d8():o
case 4:if(i.length===0){r.q(new C.cJG(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.J():l).C("[DEFAULT]")
A.C(n,$.a5(),!0)
x=10
return A.d(A.a1(new A.H(n)).n("libraries").u(i).n("settings").u("receipt_template").U(),$async$Kr)
case 10:q=e
if(q.gaM()&&r.c!=null){l=q.F()
r.ayO(l==null?A.K(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.q(new C.cJH(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kr,w)},
ayO(d){this.q(new C.cJF(this,d))},
KK(d,e,f){return this.bCN(d,e,f)},
bCN(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$KK=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.Tw(f)
if(s!=null){r=s
if(r.gbT()>300||r.gb7()>300){p=r
o=r.gbT()>=r.gb7()?300:null
r=A.Fm(p,r.gb7()>r.gbT()?300:null,B.yK,o)}k=new Uint8Array(A.cG(A.b1_(r,9)))
if(J.a6(k)>102400){r=A.Fm(r,220,B.yK,220)
k=new Uint8Array(A.cG(A.b1_(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.J():p).C("[DEFAULT]")
A.C(m,$.a5(),!0)
p=C.eiR(new A.H(m))
o=p.c
if(o==null){o=$.dJz
if(o==null){o=$.b1B()
l=new C.a9s(12e4,6e5,6e5,null,"")
$.dT().j(0,l,o)
$.dJz=l
o=l}o=p.c=o.aRb(p.d,p.e)}p=C.abI(p,o.at2("/"))
o=p.a
q=C.abI(p.b,o.b.at2(o.a.bRG("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.aso(p,o.bOr(new A.Zu(null,null,null,null,"image/png",null)))
A.C(o,$.dHa(),!0)
x=7
return A.d(new C.aJ6(o,l),$async$KK)
case 7:x=8
return A.d(q.a.v2(),$async$KK)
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
v="data:image/png;base64,"+B.eX.gjS().bx(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KK,w)},
Fu(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Fu=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gL()
f=g.E($.aD(),y.T)
if(f==null){g=g.E($.c2(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.d8():i
if(J.a6(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dM(null,new C.cJM(r),g,!1,null,null,!0,!1,y.g),$async$Fu)
case 3:p=a0
if(p==null){x=1
break}r.q(new C.cJN(r))
$.j7=!0
u=5
o=new A.HQ()
x=8
return A.d(o.WX(80,800,p),$async$Fu)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ko(),$async$Fu)
case 9:m=a0
l=A.bnl(m,220)
x=10
return A.d(r.KK(q,"stamp",l),$async$Fu)
case 10:k=a0
if(r.c!=null){r.q(new C.cJO(r,k))
g=r.c
g.toString
A.b3x(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ae(e)
g=r.c
if(g!=null)A.Mn(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.j7=!1
$.mM=null
A.t7()
if(r.c!=null)r.q(new C.cJP(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fu,w)},
Fv(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Fv=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gL()
d=e.E($.aD(),y.T)
if(d==null){d=e.E($.c2(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.d8():i
if(J.a6(q)===0){x=1
break}e=e.E($.c2(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dM(null,new C.cJV(r,h),e,!1,null,null,!0,!1,y.N),$async$Fv)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.c.aH(h,"data:image")||h.length>2000)e.a=r.ae5(h,250)
if(r.c!=null){r.q(new C.cJW(e,r))
e=r.c
e.toString
A.b3x(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.jz:B.k5
r.q(new C.cJX(r))
$.j7=!0
u=5
o=new A.HQ()
x=8
return A.d(o.WX(80,800,p),$async$Fv)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ko(),$async$Fv)
case 9:m=a2
l=A.bnl(m,235)
x=10
return A.d(r.KK(q,"watermark",l),$async$Fv)
case 10:k=a2
if(r.c!=null){r.q(new C.cJY(r,k))
e=r.c
e.toString
A.b3x(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ae(a0)
e=r.c
if(e!=null)A.Mn(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.j7=!1
$.mM=null
A.t7()
if(r.c!=null)r.q(new C.cJZ(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fv,w)},
ae5(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.c.m(d,",")?d.split(",")[1]:d
r=J.vG(x)
r=A.aB(r,"\n","")
w=A.aB(r,"\r","")
v=B.h_.bx(w)
u=A.Tw(v)
if(u==null)return d
t=u
if(t.gbT()>e||t.gb7()>e){r=t
q=t.gbT()>=t.gb7()?e:null
t=A.Fm(r,t.gb7()>t.gbT()?e:null,B.yK,q)}s=new Uint8Array(A.cG(A.b1_(t,9)))
if(J.a6(s)>61440){t=A.Fm(t,180,B.yK,180)
s=new Uint8Array(A.cG(A.b1_(t,9)))}r=s
r=B.eX.gjS().bx(r)
return"data:image/png;base64,"+r}catch(p){return d}},
L0(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3
var $async$L0=A.j(function(a4,a5){if(a4===1){t.push(a5)
x=u}for(;;)switch(x){case 0:a0=r.gL()
a1=a0.E($.aD(),y.T)
if(a1==null||a1.length===0){j=a0.E($.c2(),y.P).gA()
i=j==null?null:j.a
a1=i==null?A.d8():i}if(a1.length===0){x=1
break}r.q(new C.cK1(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.c.aH(q,"data:image")||q.length>2000){q=r.ae5(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.c.aH(p,"data:image")||p.length>2000){p=r.ae5(p,512)
r.as=p}if(p.length>256e3){p=""
r.as=null}}h=B.c.l(r.x.a.a)
o=h.length===0?"REC":h
j=y.N
g=y.z
n=A.cJ(r.w,j,g)
J.D(n,"prefix",o)
J.D(n,"resetOnFinancialYear",r.k1)
J.D(n,"customTerms",B.c.l(r.y.a.a))
J.D(n,"footerText",B.c.l(r.z.a.a))
f=p
if(f==null)f=""
J.D(n,"stampUrl",f)
J.D(n,"stampEnabled",r.at)
J.D(n,"stampRotation",r.ax)
J.D(n,"stampScale",r.ay)
f=q
if(f==null)f=""
J.D(n,"watermarkUrl",f)
J.D(n,"watermarkEnabled",r.CW)
J.D(n,"watermarkOpacity",r.cx)
J.D(n,"watermarkScale",r.cy)
J.D(n,"headerFontSize",r.db)
J.D(n,"receiptStyle",r.dx)
J.D(n,"pageSize",r.dy)
J.D(n,"fontFamily",r.fr)
J.D(n,"primaryColor",B.c.br(B.c.dU(B.j.iu(r.fx.S(),16),8,"0"),2).toUpperCase())
m=n
n=$.f
e=(n==null?$.f=$.J():n).C("[DEFAULT]")
A.C(e,$.a5(),!0)
n=A.a1(new A.H(e)).n("libraries").u(a1).n("settings").u("receipt_template")
l=A.cJ(m,j,g)
g=$.aH().a9()
J.D(l,"updatedAt",new A.aa(g,g))
g=A.cX(!0)
l=A.dg(l)
l.toString
x=7
return A.d(n.a.bb(l,g),$async$L0)
case 7:u=9
x=12
return A.d(A.bU(),$async$L0)
case 12:k=a5
x=13
return A.d(k.aZ("String","cached_receipt_template_"+a1,B.bE.iS(m,null)),$async$L0)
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
a0.bV($.a38())
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cSA)
s.push(6)
x=5
break
case 4:u=3
a3=t.pop()
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cRY)
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.q(new C.cK2(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$L0,w)},
Sh(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8
var $async$Sh=A.j(function(a9,b0){if(a9===1){u.push(b0)
x=v}for(;;)switch(x){case 0:e=t.gL().E($.c2(),y.P).gA()
d=e==null?A.dKk(4280171146,"Station Road, City Centre","","","",B.zc,"","+91 9800000000",new A.af(Date.now(),0,!1),"",!1,B.akH,B.z9,"soft_hard",B.k7,null,"",3,"",18,"","+91 9800000000","preview_lib",!1,"",null,null,null,null,"","","",1,0,0,0,"CC","Study Library Center",null,72,"6 AM - 11 PM","","preview_admin","",null,null,null,"",B.EN,7,"Maintain silence.","founder","999293",10,"",B.hI,"active","","en",null,new A.af(Date.now(),0,!1),"",!0,24,B.tz,"",80,"Your Peaceful Study Haven","","","","","","","",B.Q3,"","",""):e
a0=d.dy.length!==0?d.dy:"CC"
a1=a0+A.b2(new A.af(Date.now(),0,!1))+"0002"
a2=A.aHY(null,"Main Street, Parli",null,null,!1,null,"",null,null,"City College","Pharmacy",new A.af(Date.now(),0,!1),null,B.f9,null,null,null,null,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.jv,null,null,"","XXXX-XXXX-1234",null,null,B.dO,null,!1,a1,null,!1,!1,!1,!1,null,null,null,null,a1,B.c9,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.ac,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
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
s=A.wn(j,null,new A.af(Date.now(),0,!1),B.f9,null,null,null,null,a5+A.b2(new A.af(o,0,!1))+"-0001",null,null,!1,!1,n,null,"UPI",null,k,a5+A.b2(new A.af(m,0,!1))+"-0001",null,null,i,null,B.is,l,null,null,null,null,new A.af(h,0,!1),g)
v=3
r=A.cJ(a4,y.N,y.X)
J.D(r,"customTerms",B.c.l(t.y.a.a))
J.D(r,"stampUrl",t.as)
J.D(r,"stampEnabled",t.at)
J.D(r,"stampRotation",t.ax)
J.D(r,"stampScale",t.ay)
J.D(r,"watermarkUrl",t.ch)
J.D(r,"watermarkEnabled",t.CW)
J.D(r,"watermarkOpacity",t.cx)
J.D(r,"watermarkScale",t.cy)
J.D(r,"headerFontSize",t.db)
J.D(r,"receiptStyle",t.dx)
J.D(r,"pageSize",t.dy)
J.D(r,"fontFamily",t.fr)
J.D(r,"primaryColor",B.c.br(B.c.dU(B.j.iu(t.fx.S(),16),8,"0"),2).toUpperCase())
J.D(r,"footerText",B.c.l(t.z.a.a))
q=r
x=6
return A.d(new A.Du().aZJ(s,a2,a3,d,q,"12"),$async$Sh)
case 6:p=b0
x=7
return A.d(A.bAH(!0,B.oB,"Fee_Receipt_Sample.pdf",new C.cK0(p),!1),$async$Sh)
case 7:v=1
x=5
break
case 3:v=2
a8=u.pop()
r=t.c
if(r!=null)r.J(y.q).f.a0(D.cSa)
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$Sh,w)},
R(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2=this,d3=null,d4="Receipt Template",d5="Seat Number",d6="Signature",d7=d2.gL()
d7.l4($.aD(),new C.cKz(d2),y.T)
x=A.E(d8)
w=d7.W($.c2(),y.P).gA()
v=w==null
u=v?d3:w.d
if(u==null)u=""
t=d2.ch
t=t!=null&&t.length!==0?t:u
d7.l4($.a38(),new C.cKA(d2),y.U)
if(d2.fy){d7=A.as(d8,B.Q,y.J)
d7=d7==null?d3:d7.ga8L()
return A.cs(A.dd(d3,d3,d3,!0,!0,d3,d3,1,d3,d3,d3,!1,d3,!1,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,A.c(d7==null?d4:d7,d3,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3,1,d3,!0),d3,B.bp,d3,!1,d3,d3)}d7=A.as(d8,B.Q,y.J)
s=d7==null?d3:d7.ga8L()
if(s==null)s=d4
r=A.E(d8)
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
b2=d2.fx.p8()<0.45?B.B:B.cR
b3=d2.fx.k(0.08)
b4=d2.fx.k(0.35)
b0=A.i(16)
b5=A.V(B.Na,d2.fx,d3,d3,d3,18)
b6=r.ok.x
b7=y.p
b6=A.q(A.a([b5,B.D,A.F(A.c("Live Instant Receipt Preview (A4)",d3,1,B.R,d3,d3,b6==null?d3:b6.aV(B.w),d3,d3,d3),1,d3),A.dL(B.a2j,D.dmv,d2.gaIr(),A.dW(d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,B.ab))],b7),B.k,B.f,B.i,0,d3,d3)
b5=A.i(12)
b8=A.a_(B.bQ,1)
b9=y.V
c0=A.a([new A.b8(0,B.an,B.Z.k(0.05),B.eR,10)],b9)
c1=A.i(12)
c2=A.a([],b7)
if(d2.CW&&t.length!==0){c3=B.l.a4(d2.cx,0.02,0.35)
c4=B.l.a4(d2.cy,0.4,1.05)
c2.push(A.mS(0,A.aG(A.kB(A.Eu(B.a0,d2.aIp(t,150),c4,d3,d3,!0),c3),d3,d3)))}c3=A.a([],b7)
if(j!==!1){j=A.i(8)
c4=A.a_(b4,1)
c5=p.length!==0?A.iC(A.i(7),d2.aIq(p,B.ds,36),B.bW):A.V(B.uS,d2.fx,d3,d3,d3,20)
B.h.B(c3,A.a([A.r(d3,c5,B.m,d3,d3,new A.u(b3,d3,c4,j,d3,d3,B.p),d3,36,d3,d3,d3,d3,d3,36),B.aj],b7))}j=A.a([],b7)
if(i!==!1)j.push(A.c(q.toUpperCase(),d3,1,B.R,d3,d3,d2.oM(d2.fx,B.l.a4(d2.db*0.56,11,16),B.bb),d3,d3,d3))
if(f===!0)j.push(A.c(m,d3,d3,d3,d3,d3,d2.bCH(B.bL,8.5,B.hm),d3,d3,d3))
if(h!==!1)j.push(A.c(o,d3,1,B.R,d3,d3,d2.KI(B.aF,8.5),d3,d3,d3))
if(g!==!1)j.push(A.c("Helpline: "+n,d3,d3,d3,d3,d3,d2.oM(B.bL,8.5,B.W),d3,d3,d3))
c3.push(A.F(A.y(j,B.x,d3,B.f,B.i,0,B.n),1,d3))
j=A.i(12)
i=A.a_(b4,1)
c3.push(A.y(A.a([A.r(d3,A.c("\u2022 PAYMENT CONFIRMED",d3,d3,d3,d3,d3,d2.oM(d2.fx,7.5,B.w),d3,d3,d3),B.m,d3,d3,new A.u(b3,d3,i,j,d3,d3,B.p),d3,d3,d3,d3,B.un,d3,d3,d3),B.aH,A.c("ORIGINAL STUDENT COPY",d3,d3,d3,d3,d3,d2.oM(B.ee,6.5,B.w),d3,d3,d3)],b7),B.f1,d3,B.f,B.i,0,B.n))
c3=A.q(c3,B.x,B.f,B.i,0,d3,d3)
j=A.qH(b4,d3,14,d3,d3)
i=A.i(6)
h=A.a_(b4,1)
g=A.a([A.c("RECEIPT INFO",d3,d3,d3,d3,d3,d2.oM(d2.fx,7,B.w),d3,d3,d3),B.d5],b7)
if(e!==!1)g.push(A.c("No: "+(l+"-"+A.b2(new A.af(v,0,!1))+"-0001"),d3,d3,d3,d3,d3,d2.oM(B.bU,8,B.w),d3,d3,d3))
if(d!==!1)g.push(A.c("Date: 28 Nov 2026",d3,d3,d3,d3,d3,d2.KI(B.bU,8),d3,d3,d3))
if(a4!==!1)g.push(A.c("Mode: UPI",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.w),d3,d3,d3))
v=A.F(A.r(d3,A.y(g,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,B.uo,d3,d3,d3),1,d3)
i=A.i(6)
h=A.a_(b4,1)
g=A.a([A.c("STUDENT & DESK",d3,d3,d3,d3,d3,d2.oM(d2.fx,7,B.w),d3,d3,d3),B.d5],b7)
if(a0!==!1)g.push(A.c("Ashish Wagesh Chaudhari",d3,d3,d3,d3,d3,d2.oM(B.bU,8,B.w),d3,d3,d3))
if(a1!==!1)g.push(A.c("Seat #12",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.w),d3,d3,d3))
v=A.q(A.a([v,B.D,A.F(A.r(d3,A.y(g,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,B.uo,d3,d3,d3),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)
i=A.i(6)
h=A.a_(B.bQ,1)
g=d2.fx
g=A.r(d3,A.q(A.a([A.F(A.c("PLAN / SERVICE",d3,d3,d3,d3,d3,d2.oM(b2,7,B.w),d3,d3,d3),1,d3),A.c("AMOUNT",d3,d3,d3,d3,d3,d2.oM(b2,7,B.w),d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3),B.m,g,d3,d3,d3,d3,d3,d3,B.up,d3,d3,d3)
f=a2!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
f=A.a([A.c(f,d3,d3,d3,d3,d3,d2.oM(B.bU,9.5,B.w),d3,d3,d3)],b7)
if(a3!==!1)f.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",d3,d3,d3,d3,d3,d2.KI(B.bL,8),d3,d3,d3))
if(a6)f.push(A.c("+ Security Deposit: \u20b9500",d3,d3,d3,d3,d3,d2.KI(B.bL,8),d3,d3,d3))
if(a5===!0)f.push(A.c("Next Due: 01 Jan 2027",d3,d3,d3,d3,d3,d2.oM(d2.fx,8,B.W),d3,d3,d3))
f=A.F(A.y(f,B.x,d3,B.f,B.i,0,B.n),1,d3)
e=d2.fx
d=A.i(6)
a0=a6?"\u20b91,500":"\u20b91,000"
i=A.r(d3,A.y(A.a([g,new A.P(B.YG,A.q(A.a([f,A.r(d3,A.c(a0,d3,d3,d3,d3,d3,d2.oM(b2,10.5,B.bb),d3,d3,d3),B.m,d3,d3,new A.u(e,d3,d3,d,d3,d3,B.p),d3,d3,d3,d3,B.da,d3,d3,d3)],b7),B.k,B.aE,B.i,0,d3,d3),d3)],b7),B.k,d3,B.f,B.i,0,B.n),B.bW,d3,d3,new A.u(d3,d3,h,i,d3,d3,B.p),d3,d3,d3,d3,d3,d3,d3,d3)
h=A.a([],b7)
if(a7!==!1){g=B.c.l(d2.y.a.a)
g=g.length!==0?g:"\u2022 Fees once paid are non-refundable."
h.push(A.c(g,d3,2,B.R,d3,d3,d2.KI(B.bL,7.8),d3,d3,d3))}h.push(B.aH)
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
g.push(new A.P(new A.ai(0,0,0,f),A.Kr(e*3.14159/180,A.Eu(B.a0,d2.aIp(a0,44),d,d3,d3,!0)),d3))}if(a9)g.push(A.y(A.a([A.r(d3,d3,B.m,B.aF,d3,d3,d3,1,d3,d3,d3,d3,d3,72),B.aH,A.c("Authorized",d3,d3,d3,d3,d3,d2.KI(B.es,7.5),d3,d3,d3)],b7),B.k,d3,B.f,B.C,0,B.n))
B.h.B(h,A.a([B.D,new A.cD(B.hv,d3,B.bg,B.y,g,d3)],b7))}c2.push(new A.P(B.bv,A.y(A.a([c3,j,v,B.M,i,B.M,A.q(h,B.f1,B.aE,B.i,0,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),d3))
v=A.bI(new A.P(B.bv,A.y(A.a([b6,B.aa,A.r(d3,A.iC(c1,new A.cD(B.bN,d3,B.bg,B.y,c2,d3),B.bW),B.m,d3,d3,new A.u(B.B,d3,b8,b5,c0,d3,B.p),d3,d3,d3,d3,d3,d3,d3,1/0)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(b0,new A.aI(b4,1.4,B.X,-1)))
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
a0=A.r(d3,A.V(D.aW0,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(a0,d3,d3,a1,d3,d3,B.p),d3,d3,d3,d3,B.aU,d3,d3,d3)
a1=x.ok
a4=a1.w
a5=a4==null
a7=A.c("Layout & Branding Identity",d3,1,B.R,d3,d3,a5?d3:a4.aV(B.w),d3,d3,d3)
b0=a1.Q
b5=b0==null
if(b5)b6=d3
else{b6=i.ry
if(b6==null){b6=i.D
if(b6==null)b6=i.k3}b6=b0.bk(b6)}b6=A.q(A.a([a0,B.a7,A.F(A.y(A.a([a7,A.c("Receipt architecture, paper standard and brand accent",d3,2,B.R,d3,d3,b6,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3)
a7=i.RG
a0=a7==null
b8=(a0?i.k2:a7).k(0.4)
c0=A.i(12)
if(g){c1=i.D
if(c1==null)c1=i.k3}else c1=h
c1=A.a_(c1.k(0.7),1)
c2=d?i.b:e
c3=A.i(10)
c2=A.r(d3,A.V(B.d4,a3?i.c:a2,d3,d3,d3,22),B.m,d3,d3,new A.u(c2,d3,d3,c3,d3,d3,B.p),d3,d3,d3,d3,B.c5,d3,d3,d3)
a1=a1.x
c3=a1==null
c4=A.F(A.c("Modern Business Standard",d3,1,B.R,d3,d3,c3?d3:a1.aV(B.w),d3,d3,d3),1,d3)
c5=B.Y.k(0.15)
c6=A.i(10)
c6=A.q(A.a([c4,B.D,A.r(d3,D.dcV,B.m,d3,d3,new A.u(c5,d3,A.a_(B.Y.k(0.35),1),c6,d3,d3,B.p),d3,d3,d3,d3,B.fS,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
if(b5)c4=d3
else{c4=i.rx
c4=b0.pb(c4==null?i.k3:c4,1.35)}c0=A.r(d3,A.q(A.a([c2,B.a7,A.F(A.y(A.a([c6,B.aG,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",d3,d3,d3,d3,d3,c4,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3),B.m,d3,d3,new A.u(b8,d3,c1,c0,d3,d3,B.p),d3,d3,d3,d3,B.bv,d3,d3,d3)
b8=A.c("Receipt Number Prefix & Series",d3,d3,d3,d3,d3,c3?d3:a1.aV(B.w),d3,d3,d3)
c1=B.c.l(d7.a.a)
if(c1.length===0)c1="REC"
d7=A.bm(d3,B.ac,!1,d3,!0,B.y,d3,A.bo(),d7,d3,d3,d3,d3,d3,2,A.c4(d3,B.T,d3,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,"Sample: "+A.dLy(1,c1,d2.k1?A.bDN(new A.af(Date.now(),0,!1)):B.j.p(A.b2(new A.af(Date.now(),0,!1))))+" (GST 16-char compliant)",d3,d3,d3,d3,"e.g. REC, INV, CC",d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,!0,!1,d3,B.v3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3),B.F,!0,d3,!0,d3,!1,d3,B.al,d3,d3,d3,d3,d3,d3,6,d3,1,d3,d3,!1,"\u2022",d3,new C.cKB(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a5,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.N,d3,B.lz,d3,d3,d3,d3)
c1=d2.k1?"Resets sequence to 0001 each Apr 1 ("+A.bDN(new A.af(Date.now(),0,!1))+")":"Uses calendar year ("+A.b2(new A.af(Date.now(),0,!1))+")"
c2=i.rx
c1=A.l3(d3,B.ad,d3,new C.cKM(d2),d3,A.c(c1,d3,d3,d3,d3,d3,A.z(d3,d3,c2==null?i.k3:c2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),D.diX,d2.k1)
c2=d2.id
c4=c2?d3:new C.cKU(d2,d8)
c5=c2?B.kZ:D.b_K
c4=A.bT(c5,A.c(c2?"Syncing Counter...":"Repair Legacy Names & Sync Counter",d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)
c2=A.c("Receipt Brand Accent Color",d3,d3,d3,d3,d3,c3?d3:a1.aV(B.w),d3,d3,d3)
c5=A.X(new A.T(A.a([B.r5,B.kw,B.eZ,B.bH,B.fM,B.qZ,B.WQ,B.B8],y.O),new C.cKV(d2),y.E),y.l)
c5.push(B.ay)
c6=a0?i.k2:a7
c7=A.i(20)
if(g){c8=i.D
if(c8==null)c8=i.k3}else c8=h
c8=A.a_(c8,1)
c9=d2.fx
c5.push(A.fo(d3,A.r(d3,A.q(A.a([A.V(B.yb,c9,d3,d3,d3,16),B.ao,A.c("#"+B.c.br(B.c.dU(B.j.iu(c9.S(),16),8,"0"),2).toUpperCase(),d3,d3,d3,d3,d3,B.c6,d3,d3,d3)],b7),B.k,B.f,B.C,0,d3,d3),B.m,d3,d3,new A.u(c6,d3,c8,c7,d3,d3,B.p),d3,d3,d3,d3,B.cu,d3,d3,d3),B.F,!1,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,new C.cKW(d2,d8),d3,d3,d3,d3,d3,d3,!1,B.cn))
c5=A.bP(A.q(c5,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.am)
c6=A.c("Receipt Typography & Font",d3,d3,d3,d3,d3,c3?d3:a1.aV(B.w),d3,d3,d3)
c7=B.akz.geQ()
f=A.bI(new A.P(B.eP,A.y(A.a([b6,B.eo,c0,B.S,b8,B.M,d7,c1,new A.e1(B.cw,d3,d3,c4,d3),B.S,c2,B.M,c5,B.S,c6,B.M,A.br(B.O,c7.f3(c7,new C.cKX(d2),y.Q).dZ(0),B.aL,B.O,8,8)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(j,new A.aI(f,1,B.X,-1)))
j=A.i(16)
if(g){d7=i.D
if(d7==null)d7=i.k3}else d7=h
d7=d7.k(0.6)
b6=d?i.b:e
b8=A.i(10)
b6=A.r(d3,A.V(B.io,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(b6,d3,d3,b8,d3,d3,B.p),d3,d3,d3,d3,B.aU,d3,d3,d3)
b8=A.c("Official Stamp & Watermark",d3,d3,d3,d3,d3,a5?d3:a4.aV(B.w),d3,d3,d3)
if(b5)c0=d3
else{c0=i.ry
if(c0==null){c0=i.D
if(c0==null)c0=i.k3}c0=b0.bk(c0)}c0=A.q(A.a([A.q(A.a([b6,B.a7,A.F(A.y(A.a([b8,A.c("Anti-counterfeiting security and authentication",d3,d3,B.R,d3,d3,c0,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3),A.Ej(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cKY(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.at)],b7),B.k,B.aE,B.i,0,d3,d3)
b6=d2.k2?d3:d2.gaI9()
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
c5.push(new A.P(B.fw,A.Eu(B.a0,A.Kr(c6*3.14159/180,A.D2(c7,B.jP,d3,d3)),c1,d3,d3,!0),d3))}else c5.push(D.aDT)
c1=i.b
c5.push(A.dP(4,A.r(d3,D.a1D,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.ax),d3,d3,d3,d3,B.ij,d3,d3,d3),d3,d3,d3,4,d3,d3))
b6=A.l4(A.bc(!1,b8,!0,A.r(d3,new A.cD(B.a0,d3,B.bg,B.y,c5,d3),B.m,d3,d3,new A.u(B.hz,d3,c2,c4,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b6,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or change stamp image",d3,d3,d3,d3,d3,d3)
b8=d2.k2
c2=b8?d3:d2.gaI9()
b8=b8?B.kY:D.b3f
c4=d2.as
b8=A.a([A.bT(b8,A.c(c4!=null&&c4.length!==0?"Change Stamp":"Upload Official Stamp",d3,d3,d3,d3,d3,d3,d3,d3,d3),c2,d3)],b7)
c2=d2.as
if(c2!=null&&c2.length!==0)B.h.B(b8,A.a([B.aG,A.br(B.O,A.a([A.dL(E.NL,D.auG,d2.k2?d3:new C.cKZ(d2,d8),d3),A.dL(B.a0I,D.doU,new C.cL_(d2),d3)],b7),B.aL,B.O,4,8)],b7))
b8.push(B.aH)
c2=d2.as
b8.push(A.c(c2!=null&&c2.length!==0?"Stamp will appear rotated "+B.l.N(d2.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",d3,d3,d3,d3,d3,B.l1,d3,d3,d3))
b6=A.a([c0,B.ae,A.q(A.a([b6,B.dA,A.F(A.y(b8,B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)],b7)
if(d2.at){b8=d?c1:e
c0=A.i(6)
c2=B.l.N(d2.ax)
b8=A.q(A.a([D.d6k,B.cr,A.r(d3,A.c(""+c2+"\xb0",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fx,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a4(d2.ax,-45,45)
c0=A.AV(90,""+B.l.N(d2.ax)+"\xb0",45,-45,new C.cKC(d2),c0)
c2=A.a([D.dak,B.ay],b7)
for(d0=0;d0<4;++d0){d1=D.c2u[d0]
c2.push(new A.P(B.n6,A.ee(d3,d3,d3,A.c(d1.b,d3,d3,d3,d3,d3,B.c7,d3,d3,d3),d3,d3,new C.cKD(d2,d1),d3,Math.abs(d2.ax-d1.a)<1,d3,d3,B.ab),d3))}c2=A.bP(A.q(c2,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.am)
c4=d?c1:e
c5=A.i(6)
c6=B.l.N(d2.ay*100)
c4=A.q(A.a([D.dtO,B.cr,A.r(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c4,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fx,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a4(d2.ay,0.6,1.6)
B.h.B(b6,A.a([B.ae,b8,c0,c2,B.aa,c4,A.AV(10,""+B.l.N(d2.ay*100)+"%",1.6,0.6,new C.cKE(d2),c5)],b7))}b6.push(D.aK2)
b6.push(A.q(A.a([A.q(A.a([A.V(B.a_W,c1,d3,d3,d3,18),B.D,D.dbj],b7),B.k,B.f,B.i,0,d3,d3),A.Ej(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cKF(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.CW)],b7),B.k,B.aE,B.i,0,d3,d3))
b6.push(B.aG)
b6.push(D.dio)
if(d2.CW){b8=d2.k3?d3:d2.gaIa()
c0=A.i(10)
c2=t.length!==0
c4=A.a_(c2?c1.k(0.5):B.bQ,1.5)
c5=A.i(10)
c6=A.a([],b7)
if(c2){c7=A.i(9)
c8=B.l.a4(d2.cx*4,0.25,1)
c6.push(A.iC(c7,A.kB(A.D2(t,B.jP,d3,d3),c8),B.bW))}else c6.push(D.aDn)
c6.push(A.dP(4,A.r(d3,D.a1D,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.ax),d3,d3,d3,d3,B.ij,d3,d3,d3),d3,d3,d3,4,d3,d3))
b8=A.l4(A.bc(!1,c0,!0,A.r(d3,new A.cD(B.a0,d3,B.bg,B.y,c6,d3),B.m,d3,d3,new A.u(B.hz,d3,c4,c5,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b8,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or select watermark logo",d3,d3,d3,d3,d3,d3)
c0=d2.k3
c4=c0?d3:d2.gaIa()
c0=c0?B.kY:B.yz
c5=d2.ch
if(c5!=null&&c5.length!==0)c5="Change Watermark Logo"
else c5=u.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c4=A.a([A.bT(c0,A.c(c5,d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)],b7)
if(c2){c0=A.a([],b7)
if(B.c.aH(t,"data:"))c0.push(A.dL(E.NL,D.auG,d2.k3?d3:new C.cKG(d2,t,d8),d3))
c2=d2.ch
if(c2!=null&&c2.length!==0)c0.push(A.dL(D.aWN,D.den,new C.cKH(d2),d3))
B.h.B(c4,A.a([B.aG,A.br(B.O,c0,B.aL,B.O,4,8)],b7))}c4.push(B.aH)
c0=d2.ch
c2=c0!=null
if(c2&&c0.length!==0)c5="Custom watermark logo active"
else c5=u.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(c2&&c0.length!==0)c0=A.E(d8).ax.a===B.ar?B.hT:B.bX
else if(u.length!==0)c0=A.E(d8).ax.a===B.ar?B.u_:B.la
else c0=A.E(d8).ax.a===B.ar?B.nT:B.fi
c4.push(A.c(c5,d3,d3,d3,d3,d3,A.z(d3,d3,c0,d3,d3,d3,d3,d3,d3,d3,d3,11,d3,d3,B.b2,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3))
c4=A.q(A.a([b8,B.dA,A.F(A.y(c4,B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.x,B.f,B.i,0,d3,d3)
b8=d?c1:e
c0=A.i(6)
c2=B.l.N(d2.cx*100)
b8=A.q(A.a([D.de1,B.cr,A.r(d3,A.c(""+c2+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fx,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a4(d2.cx,0.02,0.3)
c0=A.AV(28,""+B.l.N(d2.cx*100)+"%",0.3,0.02,new C.cKI(d2),c0)
c2=d?c1:e
c5=A.i(6)
c6=B.l.N(d2.cy*100)
c2=A.q(A.a([D.drF,B.cr,A.r(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.z(d3,d3,a3?i.c:a2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c2,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fx,d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a4(d2.cy,0.4,1)
B.h.B(b6,A.a([B.ae,c4,B.ae,b8,c0,D.cD2,c2,A.AV(12,""+B.l.N(d2.cy*100)+"%",1,0.4,new C.cKJ(d2),c5)],b7))}d7=A.bI(new A.P(B.eP,A.y(b6,B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(j,new A.aI(d7,1,B.X,-1)))
j=A.i(16)
if(g){h=i.D
if(h==null)h=i.k3}h=h.k(0.6)
g=d?c1:e
e=A.i(10)
g=A.r(d3,A.V(D.aUi,a3?i.c:a2,d3,d3,d3,20),B.m,d3,d3,new A.u(g,d3,d3,e,d3,d3,B.p),d3,d3,d3,d3,B.aU,d3,d3,d3)
e=A.c("Receipt Details & Policies",d3,d3,d3,d3,d3,a5?d3:a4.aV(B.w),d3,d3,d3)
if(b5)d=d3
else{d=i.ry
if(d==null){d=i.D
if(d==null)d=i.k3}d=b0.bk(d)}d=A.q(A.a([g,B.a7,A.F(A.y(A.a([e,A.c("Display toggles, student code of conduct and footer",d3,d3,B.R,d3,d3,d,d3,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),1,d3)],b7),B.k,B.f,B.i,0,d3,d3)
e=k.h(0,d5)
g=A.fg(B.ad,!0,new C.cKK(d2),d3,D.dfY,D.dc6,e!==!1)
e=k.h(0,"Terms")
e=A.fg(B.ad,!0,new C.cKL(d2),d3,D.dha,D.d8G,e!==!1)
a2=k.h(0,d6)
a2=A.fg(B.ad,!0,new C.cKN(d2),d3,D.dkS,D.dsA,a2!==!1)
a3=k.h(0,"Logo")
a3=A.fg(B.ad,!0,new C.cKO(d2),d3,D.d7l,D.dbX,a3!==!1)
k=k.h(0,"Contact")
k=A.fg(B.ad,!0,new C.cKP(d2),d3,D.dtz,D.d6j,k!==!1)
a4=A.c("Custom Terms & Policies (Optional)",d3,d3,d3,d3,d3,c3?d3:a1.aV(B.w),d3,d3,d3)
a5=A.bm(d3,B.ac,!1,d3,!0,B.y,d3,A.bo(),d2.y,d3,d3,d3,d3,d3,2,D.baS,B.F,!0,d3,!0,d3,!1,d3,B.al,d3,d3,d3,d3,d3,d3,d3,d3,4,d3,d3,!1,"\u2022",d3,new C.cKQ(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a5,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.N,d3,B.P,d3,d3,d3,d3)
k=A.bI(new A.P(B.eP,A.y(A.a([d,B.ae,g,e,a2,a3,k,B.f4,a4,B.aG,D.dqC,B.M,a5,B.S,A.c("Receipt Footer Note",d3,d3,d3,d3,d3,c3?d3:a1.aV(B.w),d3,d3,d3),B.M,A.c9(d3,!1,d3,a8,D.bbH,d3,!1,d3,d3,d3,d3,d3,d3,2,d3,!1,new C.cKR(d2),d3,d3,d3,!1,d3,d3,B.N,d3,B.P,d3,d3)],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ap(j,new A.aI(h,1,B.X,-1)))
j=(a0?i.k2:a7).k(0.35)
i=A.i(12)
c1=A.V(B.dl,c1,d3,d3,d3,20)
d7=A.Pv(A.aG(new A.ci(B.lE,A.fj(A.a([v,B.S,f,B.S,d7,B.S,k,B.S,A.bI(new A.P(B.az,A.y(A.a([A.q(A.a([c1,B.D,A.c("Where Branding Elements Are Used",d3,d3,d3,d3,d3,c3?d3:a1.aV(B.w),d3,d3,d3)],b7),B.k,B.f,B.i,0,d3,d3),B.aa,d2.ZZ("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),d2.ZZ("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),d2.ZZ("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),d2.ZZ("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],b7),B.x,d3,B.f,B.i,0,B.n),d3),d3,j,d3,d3,d3,new A.ap(i,B.G)),B.hr],b7),d3,B.fV,B.az,d3,d3,!1),d3),d3,d3),new C.cKS(d2,s))
v=A.E(d8)
b9=A.a([new A.b8(0,B.an,B.Z.k(0.08),B.vL,8)],b9)
k=d2.go?d3:d2.gbGt()
j=A.aX(d3,d3,d3,B.kh,d3,new A.ap(A.i(12),B.G),d3,d3,d3,d3)
i=d2.go
h=i?B.jd:B.v1
return A.e4(!1,A.cs(d3,d3,d7,A.ea(!0,A.r(d3,A.bi(h,A.c(i?"Saving Template...":"Save Template Settings",d3,d3,d3,d3,d3,B.e_,d3,d3,d3),k,j),B.m,d3,d3,new A.u(v.at,d3,d3,d3,b9,d3,B.p),d3,d3,d3,d3,B.lV,d3,d3,d3),!0,!1,B.ad,!0,!0),!1,d3,d3),new C.cKT(d8),y.K)},
a2t(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.z(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.eF8().$1$textStyle(v)
case"poppins":return A.Fq().$1$textStyle(v)
case"roboto_mono":return C.eF9().$1$textStyle(v)
default:return C.eF7().$1$textStyle(v)}},
oM(d,e,f){return this.a2t(d,null,e,null,f)},
bCH(d,e,f){return this.a2t(d,null,e,f,null)},
KI(d,e){return this.a2t(d,null,e,null,null)},
bCI(d,e,f){return this.a2t(null,d,e,null,f)},
aIq(d,e,f){var x=null,w=A.f3(d,x,x)
if(w==null)return A.bg(x,f,f)
return A.mL(B.a0,x,x,new C.cK_(f),B.dW,e,x,f,w,x,x,!1,B.dX,f)},
aIp(d,e){return this.aIq(d,B.jP,e)},
ZZ(d,e){var x,w=null,v=this.c
v.toString
v=A.r(w,w,B.m,w,w,new A.u(A.E(v).ax.b,w,w,w,w,w,B.ax),w,6,w,D.aMU,w,w,w,6)
x=this.c
x.toString
x=A.E(x)
return new A.P(B.ih,A.q(A.a([v,A.F(A.aFX(w,w,w,B.fY,w,w,!0,w,A.hn(A.a([A.hn(w,w,w,w,w,w,w,w,w,B.bJ,d+": "),A.hn(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.N,w,w,B.cp,B.d7),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["aq<~>()","S({background:v0?,backgroundColor:W?,color:W?,decoration:yD?,decorationColor:W?,decorationStyle:Kk?,decorationThickness:ao?,fontFeatures:R<CN>?,fontSize:ao?,fontStyle:Hy?,fontWeight:nC?,foreground:v0?,height:ao?,letterSpacing:ao?,locale:kW?,shadows:R<ou>?,textBaseline:wA?,textStyle:S?,wordSpacing:ao?})","B6(nT)","M(a0?)"])
C.bPt.prototype={
$1(d){var x=this.a
return this.b.$1(C.bPq(x.b,x.a.gPr()))},
$S(){return this.c.i("0/(nT)")}}
C.bPu.prototype={
$1(d){var x=this.a
return C.bPq(x.b,x.a.gPr())},
$S:z+2}
C.btG.prototype={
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
case 3:a6=new a8.xE(a9+b1,B.eU).a8M()
u=5
g=new A.m4(A.hg(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cf(g.G(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.ga1()
p=D.cla[J.o(q,"taskState")]
if(p===B.RX){a4.c=!0
o=A.cQ(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.A7}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.og("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.L(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a2Y()
a0=new C.Pn(d,a0,p,a0)
a2=$.dT()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.au(A.bb("Future already completed"))
f.jO(A.pA(m,null))}x=12
break}if(p===B.A7){a4.c=!0
a0=A.cQ(J.o(q,"snapshot"),f,e)
a1=$.a2Y()
j=new C.Pn(d,a0,p,a0)
a0=$.dT()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.Hs||p===B.Hr||p===B.RW){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.A7}else a0=!1
x=a0?14:15
break
case 14:k=A.cQ(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a2Y()
a3=new C.Pn(d,a0,p,a0)
a0=$.dT()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cf(A.i5(j),$async$$0,w)
case 16:case 15:if(p===B.Hs){a4.c=!0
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
h=A.bn(a7)
C.e3M(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cf(null,0,w)
case 2:return A.cf(t.at(-1),1,w)}})
var x=0,w=A.rz($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.rA(w)},
$S:1939}
C.btE.prototype={
$1(d){return d.iV()},
$S:628}
C.btF.prototype={
$1(d){return d.aJ()},
$S:628}
C.btH.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e8(x,y.i)},
$S:1941}
C.dwV.prototype={
$1(d){return C.lO(d.b,J.o(this.a,d.a))},
$S:165}
C.cJG.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cJH.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cJF.prototype={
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
p.fr=A.dKV(A.Q(o.h(0,"fontFamily")))
x=A.Q(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d7("FF"+x,q,16)
p.fx=A.bD(B.l.a7(w,24)&255,B.l.a7(w,16)&255,B.l.a7(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.ef(n,n.r,n.e,A.I(n).i("ef<1>"));s.G();){r=s.d
if(o.aq(r))n.j(0,r,A.iL(o.h(0,r)))}p.Q=!1},
$S:0}
C.cJM.prototype={
$1(d){var x=null,w=A.a([A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_c,x,x,x,x,new C.cJJ(d),!1,x,x,x,x,x,x,x,x,D.diQ,x,x,x),A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b8Q,x,x,x,x,new C.cJK(d),!1,x,x,x,x,x,x,x,x,B.HI,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c0(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_J,x,x,x,x,new C.cJL(v,d),!1,x,x,x,x,x,x,x,x,D.drm,x,x,x))
return A.ea(!0,A.br(B.O,w,B.aL,B.O,0,0),!0,!1,B.ad,!0,!0)},
$S:41}
C.cJJ.prototype={
$0(){A.a4(this.a,!1).M(B.jz)
return null},
$S:0}
C.cJK.prototype={
$0(){A.a4(this.a,!1).M(B.k5)
return null},
$S:0}
C.cJL.prototype={
$0(){A.a4(this.b,!1).M(null)
var x=this.a
x.q(new C.cJI(x))},
$S:0}
C.cJI.prototype={
$0(){return this.a.as=null},
$S:0}
C.cJN.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cJO.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cJP.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cJV.prototype={
$1(d){var x,w=null,v=A.a([A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.Di,w,w,w,w,new C.cJR(d),!1,w,w,w,w,w,w,w,w,B.Sr,w,w,w),A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.yq,w,w,w,w,new C.cJS(d),!1,w,w,w,w,w,w,w,w,D.d5m,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,D.b8q,w,w,w,w,new C.cJT(d),!1,w,w,w,w,w,D.dlA,w,w,D.d7P,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c0(!1,w,w,w,!0,w,w,w,!0,w,w,B.pJ,w,w,w,w,new C.cJU(u,d),!1,w,w,w,w,w,w,w,w,D.daq,w,w,w))
return A.ea(!0,A.br(B.O,v,B.aL,B.O,0,0),!0,!1,B.ad,!0,!0)},
$S:41}
C.cJR.prototype={
$0(){A.a4(this.a,!1).M("gallery")
return null},
$S:0}
C.cJS.prototype={
$0(){A.a4(this.a,!1).M("camera")
return null},
$S:0}
C.cJT.prototype={
$0(){A.a4(this.a,!1).M("use_library_logo")
return null},
$S:0}
C.cJU.prototype={
$0(){A.a4(this.b,!1).M(null)
var x=this.a
x.q(new C.cJQ(x))},
$S:0}
C.cJQ.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cJW.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cJX.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cJY.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cJZ.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cK1.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cK2.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cK0.prototype={
$1(d){return this.aYP(d)},
aYP(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:251}
C.cKz.prototype={
$2(d,e){if(d!=e&&e!=null&&e.length!==0)this.a.Kr()},
$S:94}
C.cKA.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.ayO(x)},
$S:1942}
C.cKT.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a8(x).c
w===$&&A.b()
if(w.bX())A.a8(x).M(null)
else A.a8(x).aI("/admin/more",null)},
$S:12}
C.cKS.prototype={
$2(d,e){var x=null,w=A.E(d),v=A.E(d).ax,u=v.bD
v=u==null?v.b:u
u=y.p
return A.a([A.K5(A.a([A.aL(x,x,x,B.yu,x,x,this.a.gaIr(),x,x,x,"Preview PDF Receipt",x)],u),!0,w.ax.k2,x,x,100,new A.ff(new C.cK5(this.b),x),x,!0,v,x)],u)},
$S:125}
C.cK5.prototype={
$2(d,e){var x,w,v,u,t=null,s=A.aE(d,t,y.w).w.r.b,r=56+s
A.at(1/0,e.a,e.b)
x=B.l.a4((A.at(1/0,e.c,e.d)-r)/B.l.a4(100+s-r,1,1/0),0,1)
w=A.E(d)
v=A.a([],y.p)
if(x<0.35){u=w.ok.w
u=u==null?t:u.aV(B.w)
v.push(A.dP(0,new A.e1(B.cw,t,t,A.c(this.a,t,1,B.R,t,t,u,t,t,t),t),56,t,56,56,t,t))}u=w.ok.f
u=u==null?t:u.Mi(22,B.w,1.15)
v.push(A.dP(12,A.kB(A.c(this.a,t,2,B.R,t,t,u,t,t,t),x),t,t,16,16,t,t))
return new A.cD(B.bN,t,B.oI,B.y,v,t)},
$S:152}
C.cKB.prototype={
$1(d){var x=this.a
return x.q(new C.cKr(x))},
$S:8}
C.cKr.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cKM.prototype={
$1(d){var x=this.a
return x.q(new C.cKq(x,d))},
$S:2}
C.cKq.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cKU.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:n=s.a
m=n.gL().E($.aD(),y.T)
l=m==null?A.d8():m
n.q(new C.cKo(n))
v=3
q=$.f
p=(q==null?$.f=$.J():q).C("[DEFAULT]")
A.C(p,$.a5(),!0)
q=A.a1(new A.H(p))
x=6
return A.d(new A.nN(q).DC(l),$async$$0)
case 6:r=e
q=s.b
if(q.e!=null)q.J(y.q).f.a0(A.aN(null,null,null,B.Y,B.a9,B.y,null,A.c("Synced counter to #"+B.c.dU(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
k=u.pop()
q=s.b
if(q.e!=null)q.J(y.q).f.a0(D.cTy)
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(n.c!=null)n.q(new C.cKp(n))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cKo.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cKp.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cKV.prototype={
$1(d){var x=null,w=this.a,v=A.a_(w.fx.t(0,d)?B.B:B.aq,3),u=w.fx.t(0,d)?A.a([new A.b8(1,B.an,d.k(0.5),B.a2,8)],y.V):x,t=w.fx.t(0,d)?D.aZi:x
return A.fo(x,A.kt(t,x,B.bx,new A.u(d,x,v,x,u,x,B.ax),B.jU,x,36,D.aMC,x,36),B.F,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cKn(w,d),x,x,x,x,x,x,!1,B.cn)},
$S:1943}
C.cKn.prototype={
$0(){var x=this.a
return x.q(new C.cK4(x,this.b))},
$S:0}
C.cK4.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cKW.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b67(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.q(new C.cKm(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cKm.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cKX.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.ee(x,x,x,A.c(d.b,x,x,x,x,x,w.bCI(v,12,u?B.w:B.b2),x,x,x),x,x,new C.cKl(w,d),x,u,x,x,x)},
$S:1944}
C.cKl.prototype={
$1(d){var x=this.a
x.q(new C.cK3(x,this.b))},
$S:2}
C.cK3.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cKY.prototype={
$1(d){var x=this.a
return x.q(new C.cKk(x,d))},
$S:2}
C.cKk.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cKZ.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.q(new C.cKg(q))
try{s=q.as
s.toString
t=A.dK3(s,225)
q.q(new C.cKh(q,t))
if(q.c!=null)u.b.J(y.q).f.a0(D.cRZ)}catch(p){if(q.c!=null)u.b.J(y.q).f.a0(D.asc)}finally{if(q.c!=null)q.q(new C.cKj(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cKg.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cKh.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cKj.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cL_.prototype={
$0(){var x=this.a
return x.q(new C.cKf(x))},
$S:0}
C.cKf.prototype={
$0(){return this.a.as=null},
$S:0}
C.cKC.prototype={
$1(d){var x=this.a
return x.q(new C.cKe(x,d))},
$S:52}
C.cKe.prototype={
$0(){return this.a.ax=A.z4(B.l.P(this.b,1))},
$S:0}
C.cKD.prototype={
$1(d){var x=this.a
return x.q(new C.cKd(x,this.b))},
$S:2}
C.cKd.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cKE.prototype={
$1(d){var x=this.a
return x.q(new C.cKc(x,d))},
$S:52}
C.cKc.prototype={
$0(){return this.a.ay=A.z4(B.l.P(this.b,2))},
$S:0}
C.cKF.prototype={
$1(d){var x=this.a
return x.q(new C.cKb(x,d))},
$S:2}
C.cKb.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cKG.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:r=u.a
r.q(new C.cK8(r))
try{t=A.dK3(u.b,225)
r.q(new C.cK9(r,t))
if(r.c!=null)u.c.J(y.q).f.a0(D.cUh)}catch(q){if(r.c!=null)u.c.J(y.q).f.a0(D.asc)}finally{if(r.c!=null)r.q(new C.cKa(r))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cK8.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cK9.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cKa.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cKH.prototype={
$0(){var x=this.a
return x.q(new C.cKy(x))},
$S:0}
C.cKy.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cKI.prototype={
$1(d){var x=this.a
return x.q(new C.cKx(x,d))},
$S:52}
C.cKx.prototype={
$0(){return this.a.cx=A.z4(B.l.P(this.b,2))},
$S:0}
C.cKJ.prototype={
$1(d){var x=this.a
return x.q(new C.cKw(x,d))},
$S:52}
C.cKw.prototype={
$0(){return this.a.cy=A.z4(B.l.P(this.b,2))},
$S:0}
C.cKK.prototype={
$1(d){var x=this.a
return x.q(new C.cKv(x,d))},
$S:2}
C.cKv.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cKL.prototype={
$1(d){var x=this.a
return x.q(new C.cKu(x,d))},
$S:2}
C.cKu.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cKN.prototype={
$1(d){var x=this.a
return x.q(new C.cKt(x,d))},
$S:2}
C.cKt.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cKO.prototype={
$1(d){var x=this.a
return x.q(new C.cKs(x,d))},
$S:2}
C.cKs.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cKP.prototype={
$1(d){var x=this.a
return x.q(new C.cKi(x,d))},
$S:2}
C.cKi.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cKQ.prototype={
$1(d){var x=this.a
return x.q(new C.cK7(x))},
$S:8}
C.cK7.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cKR.prototype={
$1(d){var x=this.a
return x.q(new C.cK6(x))},
$S:8}
C.cK6.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cK_.prototype={
$3(d,e,f){var x=this.a
return A.bg(null,x,x)},
$S:1945};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"eEM","Ff",3)
var u
w(u=C.al9.prototype,"gaI9","Fu",0)
w(u,"gaIa","Fv",0)
w(u,"gbGt","L0",0)
w(u,"gaIr","Sh",0)
v(C,"eF7",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hC",function(){var t=null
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
v(C,"eF8",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hD",function(){var t=null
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
v(C,"eF9",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$3$color$fontWeight$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$2$decoration$fontWeight","$3$color$fontSize$height","$1$fontFeatures"],["hI",function(){var t=null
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
x(C.VV,A.ax5)
w(A.a0,[C.abH,C.aIi,C.B6,C.OS,C.I4,C.WF,C.a8i,C.WK,C.a8o,C.a8j,C.biy])
w(A.iD,[C.bPt,C.bPu,C.btE,C.btF,C.btH,C.dwV,C.cJM,C.cJV,C.cK0,C.cKB,C.cKM,C.cKV,C.cKX,C.cKl,C.cKY,C.cKC,C.cKD,C.cKE,C.cKF,C.cKI,C.cKJ,C.cKK,C.cKL,C.cKN,C.cKO,C.cKP,C.cKQ,C.cKR,C.cK_])
x(C.aJ6,C.aIi)
x(C.a9s,A.ax8)
x(C.aCg,A.ym)
x(C.btD,A.aIj)
w(A.jt,[C.btG,C.cJG,C.cJH,C.cJF,C.cJJ,C.cJK,C.cJL,C.cJI,C.cJN,C.cJO,C.cJP,C.cJR,C.cJS,C.cJT,C.cJU,C.cJQ,C.cJW,C.cJX,C.cJY,C.cJZ,C.cK1,C.cK2,C.cKr,C.cKq,C.cKU,C.cKo,C.cKp,C.cKn,C.cK4,C.cKW,C.cKm,C.cK3,C.cKk,C.cKZ,C.cKg,C.cKh,C.cKj,C.cL_,C.cKf,C.cKe,C.cKd,C.cKc,C.cKb,C.cKG,C.cK8,C.cK9,C.cKa,C.cKH,C.cKy,C.cKx,C.cKw,C.cKv,C.cKu,C.cKt,C.cKs,C.cKi,C.cK7,C.cK6])
x(C.bts,C.btD)
x(C.Pn,A.nT)
x(C.Aa,A.yT)
x(C.cFk,A.ZN)
x(C.Ja,A.jV)
x(C.al9,A.jK)
w(A.ju,[C.cKz,C.cKA,C.cKT,C.cKS,C.cK5])})()
A.k7(b.typeUniverse,JSON.parse('{"aIi":{"aq":["B6"]},"aJ6":{"aq":["B6"]},"aCg":{"ym":[]},"Pn":{"nT":[]},"Ja":{"aj":[],"v":[]},"al9":{"an":["Ja"]}}'))
var y=(function rtii(){var x=A.av
return{J:x("i7"),P:x("bS<ej?>"),U:x("bS<a9<e,@>?>"),I:x("i9<a0?>"),Q:x("oc"),L:x("ct"),r:x("c3"),D:x("lz"),g:x("OH"),Y:x("Aa"),V:x("a3<b8>"),O:x("a3<W>"),R:x("a3<mN>"),p:x("a3<v>"),j:x("R<@>"),W:x("R<a0?>"),f:x("a9<@,@>"),E:x("T<W,v>"),w:x("kf"),K:x("a0"),N:x("e"),h:x("B6"),i:x("nT"),F:x("ev"),l:x("v"),M:x("bQ<nT>"),u:x("aV<nT>"),q:x("kF"),y:x("m4<@>"),v:x("ab"),z:x("@"),S:x("WF?"),x:x("I4?"),A:x("R<a0?>?"),n:x("a9<a0?,a0?>?"),X:x("a0?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.Vo=new C.cFk()
D.b0R=new A.A(B.yp,36,B.aS,null,null,null)
D.aDn=new A.df(B.a0,null,null,D.b0R,null)
D.b2D=new A.A(B.a_r,36,B.aS,null,null,null)
D.aDT=new A.df(B.a0,null,null,D.b2D,null)
D.aK2=new A.kR(28,null,null,null,null,null)
D.aMC=new A.ai(0,0,10,0)
D.aMU=new A.ai(0,5,8,0)
D.aUi=new A.a7(62848,"MaterialIcons",null,!1)
D.aW0=new A.a7(983528,"MaterialIcons",null,!1)
D.aWN=new A.A(B.nk,16,B.bt,null,null,null)
D.aZi=new A.A(B.oi,18,B.B,null,null,null)
D.aSL=new A.a7(57648,"MaterialIcons",null,!1)
D.b_c=new A.A(D.aSL,null,null,null,null,null)
D.b_J=new A.A(B.Mo,null,B.a3,null,null,null)
D.b_K=new A.A(B.uL,18,null,null,null,null)
D.a1D=new A.A(B.Mp,10,B.B,null,null,null)
D.b3f=new A.A(B.a0g,null,null,null,null,null)
D.b8q=new A.A(B.y7,null,B.bt,null,null,null)
D.aT9=new A.a7(58554,"MaterialIcons",null,!1)
D.b8Q=new A.A(D.aT9,null,null,null,null,null)
D.baS=new A.aU(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.aSZ=new A.a7(58044,"MaterialIcons",null,!1)
D.aZc=new A.A(D.aSZ,null,null,null,null,null)
D.bbH=new A.aU(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aZc,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.bcW=new C.Aa(0,"paused")
D.bcX=new C.Aa(1,"running")
D.bcY=new C.Aa(2,"success")
D.bcZ=new C.Aa(3,"canceled")
D.bd_=new C.Aa(4,"error")
D.c0d=x([D.bcW,D.bcX,D.bcY,D.bcZ,D.bd_],A.av("a3<Aa>"))
D.cL1=new A.bf(-12,"-12\xb0 (Authentic)")
D.cKZ=new A.bf(0,"0\xb0 (Straight)")
D.cKC=new A.bf(-20,"-20\xb0 (Tilt)")
D.cKp=new A.bf(12,"+12\xb0 (Right)")
D.c2u=x([D.cL1,D.cKZ,D.cKC,D.cKp],A.av("a3<+(ao,e)>"))
D.cla=x([B.RW,B.Hr,B.Hs,B.A7,B.RX],A.av("a3<El>"))
D.aOS=new A.ai(4,0,0,8)
D.dhq=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.l1,null,null,null,null,null,null,null,null)
D.cD2=new A.P(D.aOS,D.dhq,null)
D.dsa=new A.h("Could not save template right now. Please check your connection and try again.",null,null,null,null,null,null,null,null,null,null)
D.cRY=new A.bs(D.dsa,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d9o=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cRZ=new A.bs(D.d9o,B.Y,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d62=new A.h("Could not generate receipt preview right now. Please try again.",null,null,null,null,null,null,null,null,null,null)
D.cSa=new A.bs(D.d62,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dqT=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cSA=new A.bs(D.dqT,B.Y,null,null,null,null,null,null,B.a9,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dpg=new A.h("Could not repair template settings right now. Please try again.",null,null,null,null,null,null,null,null,null,null)
D.cTy=new A.bs(D.dpg,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d8B=new A.h("Could not remove image background right now. Please try a different image.",null,null,null,null,null,null,null,null,null,null)
D.asc=new A.bs(D.d8B,null,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dqa=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cUh=new A.bs(D.dqa,B.Y,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d5m=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d6j=new A.h("Show Helpline & Email",null,B.hs,null,null,null,null,null,null,null,null)
D.d6k=new A.h("Stamp Rotation Angle",null,B.hL,null,null,null,null,null,null,null,null)
D.d7l=new A.h("Renders transparent high-res logo alongside title",null,B.cB,null,null,null,null,null,null,null,null)
D.d7P=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d8G=new A.h("Show Terms & Conditions",null,B.hs,null,null,null,null,null,null,null,null)
D.dak=new A.h("Presets: ",null,B.qr,null,null,null,null,null,null,null,null)
D.daq=new A.h("Remove Custom Watermark",null,B.jJ,null,null,null,null,null,null,null,null)
D.dbj=new A.h("Background Watermark Logo",null,B.fJ,null,null,null,null,null,null,null,null)
D.dbX=new A.h("Show Library Logo in Header",null,B.hs,null,null,null,null,null,null,null,null)
D.dc6=new A.h("Show Allocated Seat & Hall",null,B.hs,null,null,null,null,null,null,null,null)
D.dcV=new A.h("A4 Full Sheet",null,B.HC,null,null,null,null,null,null,null,null)
D.de1=new A.h("Watermark Faintness / Opacity",null,B.hL,null,null,null,null,null,null,null,null)
D.cY6=new A.S(!0,B.bt,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.den=new A.h("Revert to Main Logo",null,D.cY6,null,null,null,null,null,null,null,null)
D.dfY=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cB,null,null,null,null,null,null,null,null)
D.dha=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cB,null,null,null,null,null,null,null,null)
D.dio=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.e9,null,null,null,null,null,null,null,null)
D.diQ=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.diX=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.hs,null,null,null,null,null,null,null,null)
D.dkS=new A.h("Includes authorized signature line below the official seal",null,B.cB,null,null,null,null,null,null,null,null)
D.dlA=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dmv=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.auG=new A.h("Auto-Remove Paper Background",null,B.bu,null,null,null,null,null,null,null,null)
D.doU=new A.h("Remove Stamp",null,B.HH,null,null,null,null,null,null,null,null)
D.dqC=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.qr,null,null,null,null,null,null,null,null)
D.drm=new A.h("Remove Stamp",null,B.jJ,null,null,null,null,null,null,null,null)
D.drF=new A.h("Watermark Size / Coverage",null,B.hL,null,null,null,null,null,null,null,null)
D.dsA=new A.h("Show Authorized Signatory Line",null,B.hs,null,null,null,null,null,null,null,null)
D.dtz=new A.h("Prints official helpline and reception email under title",null,B.cB,null,null,null,null,null,null,null,null)
D.dtO=new A.h("Stamp Size / Scale",null,B.hL,null,null,null,null,null,null,null,null)
D.dvV=A.cm("VV")
D.dwj=A.cm("abH")
D.dwr=A.cm("B6")})();(function staticFields(){$.dJA=A.K(y.N,A.av("VV"))
$.elu=A.K(y.N,A.av("a9s"))
$.dWX=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eMk","dPR",()=>new C.biy(B.c.gc9("")?".":""))})()};
(a=>{a["Tg5yNV22T1y66EKgVKhBABC/t4s="]=a.current})($__dart_deferred_initializers__);