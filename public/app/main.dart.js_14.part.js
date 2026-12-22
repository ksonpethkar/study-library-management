((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
edv(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.dZ3("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.dZ3("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.c.aM(s,"gs://"))w=B.c.i0(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dEK.ao(v)){t=$.dEK.h(0,v)
t.toString
return t}u=new C.Ve(d,w,t,"plugins.flutter.io/firebase_storage")
$.dEK.j(0,v,u)
return u},
dZ3(d){throw A.w(A.edn("no-bucket",d,"firebase_storage",null))},
abc(d,e){A.C(e,$.dCh(),!0)
return new C.abb(e,d)},
bOq(d,e){A.C(e,$.a2l(),!0)
return new C.B4(e,d)},
Ve:function Ve(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
abb:function abb(d,e){this.a=d
this.b=e},
aHK:function aHK(){},
bOt:function bOt(d,e,f){this.a=d
this.b=e
this.c=f},
bOu:function bOu(d){this.a=d},
aIt:function aIt(d,e){this.a=d
this.b=e},
B4:function B4(d,e){this.a=d
this.b=e},
eg4(d){return new C.W5(d.a,d.b,d.c,d.d,d.e,d.f)},
a8S:function a8S(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dS_(d,e){var x=A.dGf(e),w=$.dCh()
x=new C.aBF(x,d)
$.e_().j(0,x,w)
return x},
aBF:function aBF(d,e){this.a=d
this.b=e},
eg6(d,e,f,g,h){var x,w,v=e.b
v=$.dKX().a8f(new C.O9(e.ghy().a.a,null,v),new C.HR(v,f,"putData"),g,C.eg4(h),d)
x=$.dCj()
w=new C.bsp(v,e)
$.e_().j(0,w,x)
w.b7F(d,e,f,v)
return w},
bsA:function bsA(){},
bsD:function bsD(d,e){this.a=d
this.b=e},
bsB:function bsB(){},
bsC:function bsC(){},
bsE:function bsE(d){this.a=d},
bsp:function bsp(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
eg8(d,e,f){var x=$.a2l(),w=new C.OF(d,f,e,f)
$.e_().j(0,w,x)
return w},
OF:function OF(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
dY7(d,e,f){var x,w,v,u=null
if(d==null)throw A.w(A.n_("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aS(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bi(w)
v=A.Q(x.h(d,1))
throw A.w(A.n_(w,x.h(d,2),v,u))}else if(x.gcd(d)&&x.h(d,0)==null)throw A.w(A.n_("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.dk(d)},
lr(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.ab(d)===J.ab(e)&&A.O2(d,0,y.z).hh(0,new C.dsw(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gH(d)!==e.gH(e))return!1
for(x=d.geX(),x=x.gae(x);x.F();){w=x.ga1()
u=e.geX()
u=u.gae(u)
t=w.a
for(;;){if(!u.F()){v=!1
break}s=u.ga1()
if(C.lr(t,s.a))if(C.lr(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
F4(d){var x,w,v
if(y.j.b(d))return A.bu(J.eO(d,C.ey6(),y.X))
if(y.f.b(d)){for(x=d.geX(),x=x.gae(x),w=0;x.F();){v=x.ga1()
w+=(C.F4(v.a)*31^C.F4(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gK(9221120237041091e3)
if(x&&d===0)return B.j.gK(0)
return J.aM(d)},
dsw:function dsw(d){this.a=d},
Ab:function Ab(d,e){this.a=d
this.b=e},
O9:function O9(d,e,f){this.a=d
this.b=e
this.c=f},
HR:function HR(d,e,f){this.a=d
this.b=e
this.c=f},
W0:function W0(d){this.a=d},
a7J:function a7J(d,e){this.a=d
this.b=e},
W5:function W5(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a7P:function a7P(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a7K:function a7K(d,e,f){this.a=d
this.b=e
this.c=f},
cCk:function cCk(){},
bhv:function bhv(d){this.b=d},
eiR(){return new C.IP(null)},
IP:function IP(d){this.a=d},
akA:function akA(d,e,f,g,h){var _=this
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
cHv:function cHv(d){this.a=d},
cHw:function cHw(d){this.a=d},
cHu:function cHu(d,e){this.a=d
this.b=e},
cHB:function cHB(d){this.a=d},
cHy:function cHy(d){this.a=d},
cHz:function cHz(d){this.a=d},
cHA:function cHA(d,e){this.a=d
this.b=e},
cHx:function cHx(d){this.a=d},
cHC:function cHC(d){this.a=d},
cHD:function cHD(d,e){this.a=d
this.b=e},
cHE:function cHE(d){this.a=d},
cHK:function cHK(d,e){this.a=d
this.b=e},
cHG:function cHG(d){this.a=d},
cHH:function cHH(d){this.a=d},
cHI:function cHI(d){this.a=d},
cHJ:function cHJ(d,e){this.a=d
this.b=e},
cHF:function cHF(d){this.a=d},
cHL:function cHL(d,e){this.a=d
this.b=e},
cHM:function cHM(d){this.a=d},
cHN:function cHN(d,e){this.a=d
this.b=e},
cHO:function cHO(d){this.a=d},
cHR:function cHR(d){this.a=d},
cHS:function cHS(d){this.a=d},
cHQ:function cHQ(d){this.a=d},
cIn:function cIn(d){this.a=d},
cIo:function cIo(d){this.a=d},
cIp:function cIp(d){this.a=d},
cIf:function cIf(d){this.a=d},
cIA:function cIA(d){this.a=d},
cIe:function cIe(d,e){this.a=d
this.b=e},
cIG:function cIG(d,e){this.a=d
this.b=e},
cIc:function cIc(d){this.a=d},
cId:function cId(d){this.a=d},
cIH:function cIH(d){this.a=d},
cIb:function cIb(d,e){this.a=d
this.b=e},
cHU:function cHU(d,e){this.a=d
this.b=e},
cII:function cII(d,e){this.a=d
this.b=e},
cIa:function cIa(d,e){this.a=d
this.b=e},
cIJ:function cIJ(d){this.a=d},
cI9:function cI9(d,e){this.a=d
this.b=e},
cHT:function cHT(d,e){this.a=d
this.b=e},
cIK:function cIK(d){this.a=d},
cI8:function cI8(d,e){this.a=d
this.b=e},
cIL:function cIL(d,e){this.a=d
this.b=e},
cI4:function cI4(d){this.a=d},
cI5:function cI5(d,e){this.a=d
this.b=e},
cI6:function cI6(d){this.a=d},
cIM:function cIM(d){this.a=d},
cI3:function cI3(d){this.a=d},
cIq:function cIq(d){this.a=d},
cI2:function cI2(d,e){this.a=d
this.b=e},
cIr:function cIr(d,e){this.a=d
this.b=e},
cI1:function cI1(d,e){this.a=d
this.b=e},
cIs:function cIs(d){this.a=d},
cI0:function cI0(d,e){this.a=d
this.b=e},
cIt:function cIt(d){this.a=d},
cI_:function cI_(d,e){this.a=d
this.b=e},
cIu:function cIu(d,e,f){this.a=d
this.b=e
this.c=f},
cIm:function cIm(d){this.a=d},
cHY:function cHY(d,e){this.a=d
this.b=e},
cHZ:function cHZ(d){this.a=d},
cIv:function cIv(d){this.a=d},
cIl:function cIl(d){this.a=d},
cIw:function cIw(d){this.a=d},
cIk:function cIk(d,e){this.a=d
this.b=e},
cIx:function cIx(d){this.a=d},
cIj:function cIj(d,e){this.a=d
this.b=e},
cIy:function cIy(d){this.a=d},
cIi:function cIi(d,e){this.a=d
this.b=e},
cIz:function cIz(d){this.a=d},
cIh:function cIh(d,e){this.a=d
this.b=e},
cIB:function cIB(d){this.a=d},
cIg:function cIg(d,e){this.a=d
this.b=e},
cIC:function cIC(d){this.a=d},
cI7:function cI7(d,e){this.a=d
this.b=e},
cID:function cID(d){this.a=d},
cHX:function cHX(d,e){this.a=d
this.b=e},
cIE:function cIE(d){this.a=d},
cHW:function cHW(d){this.a=d},
cIF:function cIF(d){this.a=d},
cHV:function cHV(d){this.a=d},
cHP:function cHP(d){this.a=d},
dZv(d,e){if(!y.L.b(d)||!(d instanceof A.qQ))A.oR(d,e)
A.oR(new A.o9("firebase_storage",d.b,d.a,null),e)},
evc(d,e,f){var x=A.po(d,e),w=new A.aU($.b2,f.i("aU<0>"))
w.ni(x)
return w},
i_(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.L6(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.H([B.rk,new A.bY("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.o0,new A.bY("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.o1,new A.bY("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.o2,new A.bY("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.o3,new A.bY("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.o4,new A.bY("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.o5,new A.bY("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.pn,new A.bY("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.rr,new A.bY("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xQ,new A.bY("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.rl,new A.bY("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.rm,new A.bY("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.rn,new A.bY("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.ro,new A.bY("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.rp,new A.bY("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.rq,new A.bY("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.uu,new A.bY("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xR,new A.bY("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
i0(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.L6(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.H([B.rk,new A.bY("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.o0,new A.bY("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.o1,new A.bY("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.o2,new A.bY("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.o3,new A.bY("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.o4,new A.bY("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.o5,new A.bY("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.pn,new A.bY("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.rr,new A.bY("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xQ,new A.bY("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.rl,new A.bY("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.rm,new A.bY("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.rn,new A.bY("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.ro,new A.bY("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.rp,new A.bY("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.rq,new A.bY("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.uu,new A.bY("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xR,new A.bY("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
i5(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.L6(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.H([B.rk,new A.bY("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.o0,new A.bY("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.o1,new A.bY("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.o2,new A.bY("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.o3,new A.bY("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.o4,new A.bY("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.o5,new A.bY("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xQ,new A.bY("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.rl,new A.bY("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.rm,new A.bY("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.rn,new A.bY("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.ro,new A.bY("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.rp,new A.bY("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.rq,new A.bY("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[5],C)
D=c[29]
E=c[26]
C.Ve.prototype={
t(d,e){if(e==null)return!1
return e instanceof C.Ve&&e.d.a.a===this.d.a.a&&e.e===this.e},
gK(d){return A.aO(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dw1.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.abb.prototype={
gdi(){return B.h.gal(this.a.a.a.split("/"))},
bLr(d){var x,w
if(d.e!=null)return d
x=B.h.gal(this.a.a.a.split("/"))
w=$.dCr().aoJ(x,null)
if(w==null)return d
return new A.YO(d.a,d.b,d.c,d.d,w,d.f)},
t(d,e){if(e==null)return!1
return e instanceof C.abb&&e.a.a.a===this.a.a.a&&e.b.t(0,this.b)},
gK(d){return A.aO(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dwq.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aHK.prototype={
p8(d,e){return this.bOp(d,e)},
cT(d){return this.p8(d,null)},
bOp(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$p8=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHO().p8(d,e),$async$p8)
case 3:v=C.bOq(u.b,t.gPd())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$p8,w)},
ez(d,e,f){return this.a.gHO().ez(new C.bOt(this,d,f),e,f)},
bt(d,e){return this.ez(d,null,e)},
jt(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$jt=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHO().jt(d),$async$jt)
case 3:v=C.bOq(u.b,t.gPd())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$jt,w)},
lJ(d,e){return this.a.gHO().bt(new C.bOu(this),y.h).lJ(d,e)},
hu(d){return this.lJ(d,null)},
$ias:1}
C.aIt.prototype={}
C.B4.prototype={
t(d,e){var x,w
if(e==null)return!1
if(e instanceof C.B4){x=e.b
w=this.b
x=C.abc(x,e.a.gN()).t(0,C.abc(w,this.a.gN()))&&x.t(0,w)}else x=!1
return x},
gK(d){var x=this.b
return A.aO(x,C.abc(x,this.a.gN()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dwy.p(0)+"(ref: "+C.abc(this.b,x.gN()).p(0)+", state: "+x.gbo().p(0)+")"}}
C.a8S.prototype={
aOG(d,e){var x,w=d.a.a+"|"+e,v=$.eg3,u=v.h(0,w)
if(u==null){u=$.b0V()
x=new C.a8S(12e4,6e5,6e5,d,e)
$.e_().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
aqI(d){return C.dS_(this,d)}}
C.aBF.prototype={
gc1p(){var x=this.b
return new C.O9(x.ghy().a.a,null,x.b)},
gc1q(){var x=this.a.a
return new C.HR(this.b.b,x,B.h.gal(x.split("/")))},
v2(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$v2=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dKX().a8e(s.gc1p(),s.gc1q()),$async$v2)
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
p=A.bo(n)
C.dZv(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$v2,w)},
aq8(d,e){var x=$.dRW
$.dRW=x+1
return C.eg6(x,this.b,this.a.a,d,e)}}
C.bsA.prototype={
b7F(d,e,f,g){var x=this,w=new C.bsD(x,f).$0()
x.e=A.i8(w,new C.bsB(),new C.bsC(),A.E(w).i("aR.T"))
x.x=C.eg8(x.w,B.Hh,A.H(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gPd(){var x=this.x
x===$&&A.b()
return x},
gHO(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHO=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e7(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.evc(t,A.q0(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gal(0).cT(new C.bsE(u))
t=u.d
v=(t==null?u.d=new A.bN(new A.aU($.b2,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHO,w)}}
C.bsp.prototype={}
C.OF.prototype={
gN(){return C.dS_(this.c,this.d.h(0,"path"))}}
C.Ab.prototype={
X(){return"InternalStorageTaskState."+this.b}}
C.O9.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.O9)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lr(x.a,e.a)&&C.lr(x.b,e.b)&&C.lr(x.c,e.c)},
gK(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F4(w)}}
C.HR.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.HR)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lr(x.a,e.a)&&C.lr(x.b,e.b)&&C.lr(x.c,e.c)},
gK(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F4(w)},
gdi(){return this.c}}
C.W0.prototype={
t(d,e){if(e==null)return!1
if(!(e instanceof C.W0)||A.af(e)!==A.af(this))return!1
if(this===e)return!0
return C.lr(this.a,e.a)},
gK(d){var x=[A.af(this)]
B.h.B(x,[this.a])
return C.F4(x)}}
C.a7J.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7J)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lr(x.a,e.a)&&C.lr(x.b,e.b)},
gK(d){var x=[A.af(this)]
B.h.B(x,[this.a,this.b])
return C.F4(x)}}
C.W5.prototype={
RA(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.W5)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lr(x.a,e.a)&&C.lr(x.b,e.b)&&C.lr(x.c,e.c)&&C.lr(x.d,e.d)&&C.lr(x.e,e.e)&&C.lr(x.f,e.f)},
gK(d){var x=[A.af(this)]
B.h.B(x,this.RA())
return C.F4(x)}}
C.a7P.prototype={
RA(){var x=this
return[x.a,x.b,x.c,x.d]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7P)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lr(x.a,e.a)&&C.lr(x.b,e.b)&&C.lr(x.c,e.c)&&C.lr(x.d,e.d)},
gK(d){var x=[A.af(this)]
B.h.B(x,this.RA())
return C.F4(x)}}
C.a7K.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7K)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.lr(x.a,e.a)&&C.lr(x.b,e.b)&&C.lr(x.c,e.c)},
gK(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.F4(w)}}
C.cCk.prototype={
d1(d,e){var x=this
if(A.h0(e)){d.cY(4)
d.AF(e)}else if(e instanceof C.Ab){d.cY(129)
x.d1(d,e.a)}else if(e instanceof C.O9){d.cY(130)
x.d1(d,[e.a,e.b,e.c])}else if(e instanceof C.HR){d.cY(131)
x.d1(d,[e.a,e.b,e.c])}else if(e instanceof C.W0){d.cY(132)
x.d1(d,[e.a])}else if(e instanceof C.a7J){d.cY(133)
x.d1(d,[e.a,e.b])}else if(e instanceof C.W5){d.cY(134)
x.d1(d,e.RA())}else if(e instanceof C.a7P){d.cY(135)
x.d1(d,e.RA())}else if(e instanceof C.a7K){d.cY(136)
x.d1(d,[e.a,e.b,e.c])}else x.EM(d,e)},
nE(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.d4(p.ey(e))
return x==null?null:D.c0b[x]
case 130:w=p.ey(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bi(u)
t=A.Q(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.O9(u,t,A.bi(w))
case 131:w=p.ey(e)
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
return new C.HR(u,t,A.bi(w))
case 132:w=p.ey(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.W0(w==null?null:w.ih(0,y.T,y.X))
case 133:w=p.ey(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
return new C.a7J(A.cF(u),A.Q(v.h(w,1)))
case 134:w=p.ey(e)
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
w=v}return new C.W5(u,t,s,r,q,w)
case 135:w=p.ey(e)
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
return new C.a7P(u,t,s,A.cF(w))
case 136:w=p.ey(e)
w.toString
v=y.W
v.a(w)
u=J.aS(w)
t=u.h(w,0)
t.toString
s=y.w
t=J.j_(v.a(t),s)
r=A.Q(u.h(w,1))
w=u.h(w,2)
w.toString
return new C.a7K(t,r,J.j_(v.a(w),s))
default:return p.Jf(d,e)}}}
C.bhv.prototype={
a8e(d,e){return this.c2t(d,e)},
c2t(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8e=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.il(t,D.Vw,null,y.I).hv([d,e]),$async$a8e)
case 3:s=r.dY7(q.a(g),t,!1)
s.toString
v=A.bi(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8e,w)},
a8f(d,e,f,g,h){return this.c2u(d,e,f,g,h)},
c2u(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8f=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.il(t,D.Vw,null,y.I).hv([d,e,f,g,h]),$async$a8f)
case 3:s=r.dY7(q.a(j),t,!1)
s.toString
v=A.bi(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8f,w)}}
C.IP.prototype={
a9(){var x=A.H(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.ay()
return new C.akA(x,new A.ax(new A.aY("REC",B.am,B.ad),w),new A.ax(B.at,w),new A.ax(new A.aY("Thank you for your payment! \ud83d\udcda",B.am,B.ad),w),B.ko)}}
C.akA.prototype={
au(){this.aG()
this.Kk()},
u(){var x=this,w=x.x,v=w.U$=$.ay()
w.Z$=0
w=x.y
w.U$=v
w.Z$=0
w=x.z
w.U$=v
w.Z$=0
x.aA()},
Kk(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$Kk=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gN()
k=$.aA()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.cg(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h5(B.ks,null,y.z),$async$Kk)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.cg(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.dA():o
case 4:if(i.length===0){r.q(new C.cHv(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.G():l).D("[DEFAULT]")
A.C(n,$.a5(),!0)
x=10
return A.d(A.a0(new A.F(n)).n("libraries").v(i).n("settings").v("receipt_template").W(),$async$Kk)
case 10:q=e
if(q.gaO()&&r.c!=null){l=q.G()
r.awl(l==null?A.K(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.q(new C.cHw(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kk,w)},
awl(d){this.q(new C.cHu(this,d))},
KB(d,e,f){return this.bzO(d,e,f)},
bzO(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$KB=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.SQ(f)
if(s!=null){r=s
if(r.gbQ()>300||r.gb3()>300){p=r
o=r.gbQ()>=r.gb3()?300:null
r=A.Fd(p,r.gb3()>r.gbQ()?300:null,B.yB,o)}k=new Uint8Array(A.cG(A.b0m(r,9)))
if(J.ab(k)>102400){r=A.Fd(r,220,B.yB,220)
k=new Uint8Array(A.cG(A.b0m(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.G():p).D("[DEFAULT]")
A.C(m,$.a5(),!0)
p=C.edv(new A.F(m))
o=p.c
if(o==null){o=$.dEJ
if(o==null){o=$.b0V()
l=new C.a8S(12e4,6e5,6e5,null,"")
$.e_().j(0,l,o)
$.dEJ=l
o=l}o=p.c=o.aOG(p.d,p.e)}p=C.abc(p,o.aqI("/"))
o=p.a
q=C.abc(p.b,o.b.aqI(o.a.bOG("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.aq8(p,o.bLr(new A.YO(null,null,null,null,"image/png",null)))
A.C(o,$.dCj(),!0)
x=7
return A.d(new C.aIt(o,l),$async$KB)
case 7:x=8
return A.d(q.a.v2(),$async$KB)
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
v="data:image/png;base64,"+B.eS.gjL().bx(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KB,w)},
Fv(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Fv=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gN()
f=g.E($.aA(),y.T)
if(f==null){g=g.E($.cg(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.dA():i
if(J.ab(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dG(null,new C.cHB(r),g,!1,null,!0,!1,y.g),$async$Fv)
case 3:p=a0
if(p==null){x=1
break}r.q(new C.cHC(r))
$.jZ=!0
u=5
o=new A.HC()
x=8
return A.d(o.Wu(80,800,p),$async$Fv)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.kk(),$async$Fv)
case 9:m=a0
l=A.bmi(m,220)
x=10
return A.d(r.KB(q,"stamp",l),$async$Fv)
case 10:k=a0
if(r.c!=null){r.q(new C.cHD(r,k))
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
$.jZ=!1
$.pG=new A.ae(Date.now(),0,!1)
$.qG=null
A.rR()
if(r.c!=null)r.q(new C.cHE(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fv,w)},
Fw(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Fw=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gN()
d=e.E($.aA(),y.T)
if(d==null){d=e.E($.cg(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.dA():i
if(J.ab(q)===0){x=1
break}e=e.E($.cg(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dG(null,new C.cHK(r,h),e,!1,null,!0,!1,y.N),$async$Fw)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.c.aM(h,"data:image")||h.length>2000)e.a=r.ad6(h,250)
if(r.c!=null){r.q(new C.cHL(e,r))
e=r.c
e.toString
A.b2N(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.k_:B.kA
r.q(new C.cHM(r))
$.jZ=!0
u=5
o=new A.HC()
x=8
return A.d(o.Wu(80,800,p),$async$Fw)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.kk(),$async$Fw)
case 9:m=a2
l=A.bmi(m,235)
x=10
return A.d(r.KB(q,"watermark",l),$async$Fw)
case 10:k=a2
if(r.c!=null){r.q(new C.cHN(r,k))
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
$.jZ=!1
$.pG=new A.ae(Date.now(),0,!1)
$.qG=null
A.rR()
if(r.c!=null)r.q(new C.cHO(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fw,w)},
ad6(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.c.m(d,",")?d.split(",")[1]:d
r=J.vF(x)
r=A.az(r,"\n","")
w=A.az(r,"\r","")
v=B.fP.bx(w)
u=A.SQ(v)
if(u==null)return d
t=u
if(t.gbQ()>e||t.gb3()>e){r=t
q=t.gbQ()>=t.gb3()?e:null
t=A.Fd(r,t.gb3()>t.gbQ()?e:null,B.yB,q)}s=new Uint8Array(A.cG(A.b0m(t,9)))
if(J.ab(s)>61440){t=A.Fd(t,180,B.yB,180)
s=new Uint8Array(A.cG(A.b0m(t,9)))}r=s
r=B.eS.gjL().bx(r)
return"data:image/png;base64,"+r}catch(p){return d}},
KT(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4
var $async$KT=A.j(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:a1=r.gN()
a2=a1.E($.aA(),y.T)
if(a2==null||a2.length===0){i=a1.E($.cg(),y.P).gA()
h=i==null?null:i.a
a2=h==null?A.dA():h}if(a2.length===0){x=1
break}r.q(new C.cHR(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.c.aM(q,"data:image")||q.length>2000){q=r.ad6(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.c.aM(p,"data:image")||p.length>2000){p=r.ad6(p,512)
r.as=p}if(p.length>256e3){p=""
r.as=null}}g=B.c.l(r.x.a.a)
o=g.length===0?"REC":g
i=y.N
f=y.z
n=A.cO(r.w,i,f)
J.M(n,"prefix",o)
J.M(n,"resetOnFinancialYear",r.k1)
J.M(n,"customTerms",B.c.l(r.y.a.a))
J.M(n,"footerText",B.c.l(r.z.a.a))
e=p
if(e==null)e=""
J.M(n,"stampUrl",e)
J.M(n,"stampEnabled",r.at)
J.M(n,"stampRotation",r.ax)
J.M(n,"stampScale",r.ay)
e=q
if(e==null)e=""
J.M(n,"watermarkUrl",e)
J.M(n,"watermarkEnabled",r.CW)
J.M(n,"watermarkOpacity",r.cx)
J.M(n,"watermarkScale",r.cy)
J.M(n,"headerFontSize",r.db)
J.M(n,"receiptStyle",r.dx)
J.M(n,"pageSize",r.dy)
J.M(n,"fontFamily",r.fr)
J.M(n,"primaryColor",B.c.bq(B.c.e9(B.j.iq(r.fx.T(),16),8,"0"),2).toUpperCase())
m=n
n=$.f
d=(n==null?$.f=$.G():n).D("[DEFAULT]")
A.C(d,$.a5(),!0)
n=A.a0(new A.F(d)).n("libraries").v(a2).n("settings").v("receipt_template")
l=A.cO(m,i,f)
f=$.aG().a8()
J.M(l,"updatedAt",new A.a7(f,f))
f=A.cL(!0)
l=A.dm(l)
l.toString
x=7
return A.d(n.a.ba(l,f),$async$KT)
case 7:u=9
x=12
return A.d(A.c3(),$async$KT)
case 12:k=a6
x=13
return A.d(k.bd("String","cached_receipt_template_"+a2,B.c3.k5(m,null)),$async$KT)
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
a1.bV($.a2x())
n=r.c
if(n!=null)n.J(y.q).f.a0(D.cSz)
s.push(6)
x=5
break
case 4:u=3
a4=t.pop()
j=A.ad(a4)
n=r.c
if(n!=null)n.J(y.q).f.a0(A.aH(null,null,null,null,null,B.y,null,A.c("Error saving template: "+A.q(j),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.q(new C.cHS(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KT,w)},
RX(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$RX=A.j(function(b0,b1){if(b0===1){u.push(b1)
x=v}for(;;)switch(x){case 0:d=t.gN().E($.cg(),y.P).gA()
a0=d==null?A.dFv(4280171146,"Station Road, City Centre","","","",B.FB,"+91 9800000000",new A.ae(Date.now(),0,!1),"",!1,B.akX,B.Fv,B.iY,null,"","",18,"","+91 9800000000","preview_lib","",null,null,null,"","","",1,0,0,0,"CC","Study Library Center",null,72,"6 AM - 11 PM","","preview_admin","",null,null,null,"",B.EC,7,"Maintain silence.","founder","999293",10,"",B.hy,"active","","en",null,new A.ae(Date.now(),0,!1),"",!0,24,B.tq,"","Your Peaceful Study Haven","","","","","","","",B.Q5,"","",""):d
a1=a0.dx.length!==0?a0.dx:"CC"
a2=a1+A.bc(new A.ae(Date.now(),0,!1))+"0002"
a3=A.aHp(null,"Main Street, Parli",null,null,null,"City College","Pharmacy",new A.ae(Date.now(),0,!1),null,B.fu,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.jj,null,null,"","XXXX-XXXX-1234",null,null,B.dL,null,!1,a2,null,!1,!1,!1,!1,null,null,null,null,a2,B.ct,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.a7,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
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
f=new A.ae(Date.now(),0,!1).cS(2592e9)
s=A.wn(i,null,new A.ae(Date.now(),0,!1),B.fu,null,null,null,null,a6+A.bc(new A.ae(n,0,!1))+"-0001",null,null,!1,!1,m,null,"UPI",null,j,a6+A.bc(new A.ae(l,0,!1))+"-0001",null,null,h,null,B.ij,k,null,null,null,null,new A.ae(g,0,!1),f)
v=3
r=A.cO(a5,y.N,y.X)
J.M(r,"customTerms",B.c.l(t.y.a.a))
J.M(r,"stampUrl",t.as)
J.M(r,"stampEnabled",t.at)
J.M(r,"stampRotation",t.ax)
J.M(r,"stampScale",t.ay)
J.M(r,"watermarkUrl",t.ch)
J.M(r,"watermarkEnabled",t.CW)
J.M(r,"watermarkOpacity",t.cx)
J.M(r,"watermarkScale",t.cy)
J.M(r,"headerFontSize",t.db)
J.M(r,"receiptStyle",t.dx)
J.M(r,"pageSize",t.dy)
J.M(r,"fontFamily",t.fr)
J.M(r,"primaryColor",B.c.bq(B.c.e9(B.j.iq(t.fx.T(),16),8,"0"),2).toUpperCase())
J.M(r,"footerText",B.c.l(t.z.a.a))
q=r
x=6
return A.d(new A.Dl().aXc(s,a3,a4,a0,q,"12"),$async$RX)
case 6:p=b1
x=7
return A.d(A.bzR(!0,B.nk,"Fee_Receipt_Sample.pdf",new C.cHQ(p),!1),$async$RX)
case 7:v=1
x=5
break
case 3:v=2
a9=u.pop()
o=A.ad(a9)
r=t.c
if(r!=null)r.J(y.q).f.a0(A.aH(null,null,null,null,null,B.y,null,A.c("Could not generate preview: "+A.q(o),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$RX,w)},
R(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2=this,d3=null,d4="Receipt Template",d5="Seat Number",d6="Signature",d7=d2.gN()
d7.kV($.aA(),new C.cIn(d2),y.T)
x=A.I(d8)
w=d7.a_($.cg(),y.P).gA()
v=w==null
u=v?d3:w.d
if(u==null)u=""
t=d2.ch
t=t!=null&&t.length!==0?t:u
d7.kV($.a2x(),new C.cIo(d2),y.U)
if(d2.fy){d7=A.aL(d8,B.ah,y.J)
d7=d7==null?d3:d7.ga88()
return A.cj(A.cN(d3,d3,d3,!0,!0,d3,d3,1,d3,d3,d3,!1,d3,!1,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,A.c(d7==null?d4:d7,d3,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3,1,d3,!0),d3,B.bj,d3,!1,d3,d3)}d7=A.aL(d8,B.ah,y.J)
d7=d7==null?d3:d7.ga88()
d7=A.c(d7==null?d4:d7,d3,d3,d3,d3,d3,d3,d3,d3,d3)
s=d2.gbzJ()
r=A.aN(d3,d3,d3,B.yl,d3,d3,s,d3,d3,d3,"Preview PDF Receipt",d3)
q=d2.go
p=q?B.iH:B.oj
o=y.p
d7=A.cN(A.a([r,A.aN(d3,d3,d3,p,d3,d3,q?d3:d2.gaHk(),d3,d3,d3,"Save Settings",d3)],o),d3,d3,!0,!0,d3,d3,1,d3,d3,d3,!1,d3,!1,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d7,d3,d3,d3,1,d3,!0)
n=A.I(d8)
m=(v?d3:B.c.l(w.b).length!==0)===!0?B.c.l(w.b):"The Cozy Corner Study Centre"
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
b4=d2.fx.ul()<0.45?B.B:B.cE
b5=d2.fx.k(0.08)
b6=d2.fx.k(0.35)
b2=A.i(16)
b7=A.Y(B.Nb,d2.fx,d3,d3,d3,18)
b8=n.ok.x
s=A.r(A.a([b7,B.D,A.D(A.c("Live Instant Receipt Preview (A4)",d3,1,B.T,d3,d3,b8==null?d3:b8.aX(B.w),d3,d3,d3),1,d3),A.dM(B.a2A,D.dms,s,A.dW(d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,B.ae))],o),B.k,B.f,B.i,0,d3,d3)
b7=A.i(12)
b8=A.a1(B.bP,1)
b9=y.V
c0=A.a([new A.b6(0,B.aj,B.Y.k(0.05),B.eD,10)],b9)
c1=A.i(12)
c2=A.a([],o)
if(d2.CW&&t.length!==0){c3=B.l.a4(d2.cx,0.02,0.35)
c4=B.l.a4(d2.cy,0.4,1.05)
c2.push(A.mx(0,A.aF(A.ny(A.Ej(B.a1,d2.aFS(t,150),c4,d3,d3,!0),c3),d3,d3)))}c3=A.a([],o)
if(p!==!1){p=A.i(8)
c4=A.a1(b6,1)
c5=l.length!==0?A.iE(A.i(7),d2.aFT(l,B.dj,36),B.bY):A.Y(B.CD,d2.fx,d3,d3,d3,20)
B.h.B(c3,A.a([A.t(d3,c5,B.m,d3,d3,new A.u(b5,d3,c4,p,d3,d3,B.p),d3,36,d3,d3,d3,d3,d3,36),B.ak],o))}p=A.a([],o)
if(g!==!1)p.push(A.c(m.toUpperCase(),d3,1,B.T,d3,d3,d2.oO(d2.fx,B.l.a4(d2.db*0.56,11,16),B.b9),d3,d3,d3))
if(d===!0)p.push(A.c(i,d3,d3,d3,d3,d3,d2.bzH(B.bB,8.5,B.he),d3,d3,d3))
if(f!==!1)p.push(A.c(k,d3,1,B.T,d3,d3,d2.Kz(B.aC,8.5),d3,d3,d3))
if(e!==!1)p.push(A.c("Helpline: "+j,d3,d3,d3,d3,d3,d2.oO(B.bB,8.5,B.W),d3,d3,d3))
c3.push(A.D(A.y(p,B.x,d3,B.f,B.i,0,B.n),1,d3))
p=A.i(12)
g=A.a1(b6,1)
c3.push(A.y(A.a([A.t(d3,A.c("\u2022 PAYMENT CONFIRMED",d3,d3,d3,d3,d3,d2.oO(d2.fx,7.5,B.w),d3,d3,d3),B.m,d3,d3,new A.u(b5,d3,g,p,d3,d3,B.p),d3,d3,d3,d3,B.ud,d3,d3,d3),B.aM,A.c("ORIGINAL STUDENT COPY",d3,d3,d3,d3,d3,d2.oO(B.eb,6.5,B.w),d3,d3,d3)],o),B.fc,d3,B.f,B.i,0,B.n))
c3=A.r(c3,B.x,B.f,B.i,0,d3,d3)
p=A.qv(b6,d3,14,d3,d3)
g=A.i(6)
f=A.a1(b6,1)
e=A.a([A.c("RECEIPT INFO",d3,d3,d3,d3,d3,d2.oO(d2.fx,7,B.w),d3,d3,d3),B.db],o)
if(a0!==!1)e.push(A.c("No: "+(h+"-"+A.bc(new A.ae(r,0,!1))+"-0001"),d3,d3,d3,d3,d3,d2.oO(B.bO,8,B.w),d3,d3,d3))
if(a1!==!1)e.push(A.c("Date: 28 Nov 2026",d3,d3,d3,d3,d3,d2.Kz(B.bO,8),d3,d3,d3))
if(a6!==!1)e.push(A.c("Mode: UPI",d3,d3,d3,d3,d3,d2.oO(d2.fx,8,B.w),d3,d3,d3))
r=A.D(A.t(d3,A.y(e,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,f,g,d3,d3,B.p),d3,d3,d3,d3,B.ue,d3,d3,d3),1,d3)
g=A.i(6)
f=A.a1(b6,1)
e=A.a([A.c("STUDENT & DESK",d3,d3,d3,d3,d3,d2.oO(d2.fx,7,B.w),d3,d3,d3),B.db],o)
if(a2!==!1)e.push(A.c("Ashish Wagesh Chaudhari",d3,d3,d3,d3,d3,d2.oO(B.bO,8,B.w),d3,d3,d3))
if(a3!==!1)e.push(A.c("Seat #12",d3,d3,d3,d3,d3,d2.oO(d2.fx,8,B.w),d3,d3,d3))
r=A.r(A.a([r,B.D,A.D(A.t(d3,A.y(e,B.x,d3,B.f,B.i,0,B.n),B.m,d3,d3,new A.u(d3,d3,f,g,d3,d3,B.p),d3,d3,d3,d3,B.ue,d3,d3,d3),1,d3)],o),B.x,B.f,B.i,0,d3,d3)
g=A.i(6)
f=A.a1(B.bP,1)
e=d2.fx
e=A.t(d3,A.r(A.a([A.D(A.c("PLAN / SERVICE",d3,d3,d3,d3,d3,d2.oO(b4,7,B.w),d3,d3,d3),1,d3),A.c("AMOUNT",d3,d3,d3,d3,d3,d2.oO(b4,7,B.w),d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3),B.m,e,d3,d3,d3,d3,d3,d3,B.uf,d3,d3,d3)
d=a4!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
d=A.a([A.c(d,d3,d3,d3,d3,d3,d2.oO(B.bO,9.5,B.w),d3,d3,d3)],o)
if(a5!==!1)d.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",d3,d3,d3,d3,d3,d2.Kz(B.bB,8),d3,d3,d3))
if(a8)d.push(A.c("+ Security Deposit: \u20b9500",d3,d3,d3,d3,d3,d2.Kz(B.bB,8),d3,d3,d3))
if(a7===!0)d.push(A.c("Next Due: 01 Jan 2027",d3,d3,d3,d3,d3,d2.oO(d2.fx,8,B.W),d3,d3,d3))
d=A.D(A.y(d,B.x,d3,B.f,B.i,0,B.n),1,d3)
a0=d2.fx
a1=A.i(6)
a2=a8?"\u20b91,500":"\u20b91,000"
g=A.t(d3,A.y(A.a([e,new A.P(B.YS,A.r(A.a([d,A.t(d3,A.c(a2,d3,d3,d3,d3,d3,d2.oO(b4,10.5,B.b9),d3,d3,d3),B.m,d3,d3,new A.u(a0,d3,d3,a1,d3,d3,B.p),d3,d3,d3,d3,B.cW,d3,d3,d3)],o),B.k,B.aB,B.i,0,d3,d3),d3)],o),B.k,d3,B.f,B.i,0,B.n),B.bY,d3,d3,new A.u(d3,d3,f,g,d3,d3,B.p),d3,d3,d3,d3,d3,d3,d3,d3)
f=A.a([],o)
if(a9!==!1){e=B.c.l(d2.y.a.a)
e=e.length!==0?e:"\u2022 Fees once paid are non-refundable."
f.push(A.c(e,d3,2,B.T,d3,d3,d2.Kz(B.bB,7.8),d3,d3,d3))}f.push(B.aM)
f.push(A.c(b3,d3,1,B.T,d3,d3,d2.oO(d2.fx,8,B.W),d3,d3,d3))
f=A.a([A.D(A.y(f,B.x,d3,B.f,B.i,0,B.n),1,d3)],o)
if(d2.at||b1){e=A.a([],o)
if(d2.at){d=d2.as
d=d!=null&&d.length!==0}else d=!1
if(d){d=b1?10:0
a0=d2.ax
a1=B.l.a4(d2.ay*0.8,0.45,1.15)
a2=d2.as
a2.toString
e.push(new A.P(new A.ai(0,0,0,d),A.JW(a0*3.14159/180,A.Ej(B.a1,d2.aFS(a2,44),a1,d3,d3,!0)),d3))}if(b1)e.push(A.y(A.a([A.t(d3,d3,B.m,B.aC,d3,d3,d3,1,d3,d3,d3,d3,d3,72),B.aM,A.c("Authorized",d3,d3,d3,d3,d3,d2.Kz(B.en,7.5),d3,d3,d3)],o),B.k,d3,B.f,B.C,0,B.n))
B.h.B(f,A.a([B.D,new A.cT(B.jc,d3,B.bg,B.y,e,d3)],o))}c2.push(new A.P(B.by,A.y(A.a([c3,p,r,B.N,g,B.N,A.r(f,B.fc,B.aB,B.i,0,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),d3))
s=A.bK(new A.P(B.by,A.y(A.a([s,B.a8,A.t(d3,A.iE(c1,new A.cT(B.c2,d3,B.bg,B.y,c2,d3),B.bY),B.m,d3,d3,new A.u(B.B,d3,b8,b7,c0,d3,B.p),d3,d3,d3,d3,d3,d3,d3,1/0)],o),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ao(b2,new A.aJ(b6,1.4,B.V,-1)))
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
a1=A.t(d3,A.Y(D.aW4,a4?p.c:a3,d3,d3,d3,20),B.m,d3,d3,new A.u(a1,d3,d3,a2,d3,d3,B.p),d3,d3,d3,d3,B.aR,d3,d3,d3)
a2=x.ok
a5=a2.w
a6=a5==null
a7=A.c("Layout & Branding Identity",d3,1,B.T,d3,d3,a6?d3:a5.aX(B.w),d3,d3,d3)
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
c2=A.t(d3,A.Y(B.d1,a4?p.c:a3,d3,d3,d3,22),B.m,d3,d3,new A.u(c2,d3,d3,c3,d3,d3,B.p),d3,d3,d3,d3,B.cg,d3,d3,d3)
a2=a2.x
c3=a2==null
c4=A.D(A.c("Modern Business Standard",d3,1,B.T,d3,d3,c3?d3:a2.aX(B.w),d3,d3,d3),1,d3)
c5=B.X.k(0.15)
c6=A.i(10)
c6=A.r(A.a([c4,B.D,A.t(d3,D.dcK,B.m,d3,d3,new A.u(c5,d3,A.a1(B.X.k(0.35),1),c6,d3,d3,B.p),d3,d3,d3,d3,B.fH,d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3)
if(b2)c4=d3
else{c4=p.rx
c4=a9.pe(c4==null?p.k3:c4,1.35)}c0=A.t(d3,A.r(A.a([c2,B.a6,A.D(A.y(A.a([c6,B.aE,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",d3,d3,d3,d3,d3,c4,d3,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.x,B.f,B.i,0,d3,d3),B.m,d3,d3,new A.u(b8,d3,c1,c0,d3,d3,B.p),d3,d3,d3,d3,B.by,d3,d3,d3)
b8=A.c("Receipt Number Prefix & Series",d3,d3,d3,d3,d3,c3?d3:a2.aX(B.w),d3,d3,d3)
c1=B.c.l(v.a.a)
if(c1.length===0)c1="REC"
v=A.bl(d3,B.a7,!1,d3,!0,B.y,d3,A.bp(),v,d3,d3,d3,d3,d3,2,A.c4(d3,B.S,d3,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,"Sample: "+A.dGG(1,c1,d2.k1?A.bCU(new A.ae(Date.now(),0,!1)):B.j.p(A.bc(new A.ae(Date.now(),0,!1))))+" (GST 16-char compliant)",d3,d3,d3,d3,"e.g. REC, INV, CC",d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,!0,!1,d3,B.uU,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3),B.F,!0,d3,!0,d3,!1,d3,B.an,d3,d3,d3,d3,d3,d3,6,d3,1,d3,d3,!1,"\u2022",d3,new C.cIp(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a5,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.O,d3,B.kO,d3,d3,d3,d3)
c1=d2.k1?"Resets sequence to 0001 each Apr 1 ("+A.bCU(new A.ae(Date.now(),0,!1))+")":"Uses calendar year ("+A.bc(new A.ae(Date.now(),0,!1))+")"
c2=p.rx
c1=A.kk(d3,B.aa,d3,new C.cIA(d2),d3,A.c(c1,d3,d3,d3,d3,d3,A.A(d3,d3,c2==null?p.k3:c2,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,d3,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),D.diQ,d2.k1)
c2=d2.id
c4=c2?d3:new C.cIG(d2,d8)
c5=c2?B.kM:D.b_O
c4=A.bD(c5,A.c(c2?"Syncing Counter...":"Repair Legacy Names & Sync Counter",d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)
c2=A.c("Receipt Brand Accent Color",d3,d3,d3,d3,d3,c3?d3:a2.aX(B.w),d3,d3,d3)
c5=A.V(new A.S(A.a([B.lF,B.ko,B.fn,B.bH,B.hb,B.qV,B.WX,B.JI],y.O),new C.cIH(d2),y.E),y.l)
c5.push(B.ax)
c6=a1?p.k2:a7
c7=A.i(20)
if(f){c8=p.C
if(c8==null)c8=p.k3}else c8=g
c8=A.a1(c8,1)
c9=d2.fx
c5.push(A.fm(d3,A.t(d3,A.r(A.a([A.Y(B.y1,c9,d3,d3,d3,16),B.aq,A.c("#"+B.c.bq(B.c.e9(B.j.iq(c9.T(),16),8,"0"),2).toUpperCase(),d3,d3,d3,d3,d3,B.ca,d3,d3,d3)],o),B.k,B.f,B.C,0,d3,d3),B.m,d3,d3,new A.u(c6,d3,c8,c7,d3,d3,B.p),d3,d3,d3,d3,B.cB,d3,d3,d3),B.F,!1,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,new C.cII(d2,d8),d3,d3,d3,d3,d3,d3,!1,B.cm))
c5=A.bP(A.r(c5,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.al)
c6=A.c("Receipt Typography & Font",d3,d3,d3,d3,d3,c3?d3:a2.aX(B.w),d3,d3,d3)
c7=B.akO.geX()
e=A.bK(new A.P(B.e3,A.y(A.a([b7,B.eG,c0,B.Q,b8,B.N,v,c1,new A.eU(B.cS,d3,d3,c4,d3),B.Q,c2,B.N,c5,B.Q,c6,B.N,A.bm(B.M,c7.eZ(c7,new C.cIJ(d2),y.Q).e0(0),B.aG,B.M,8,8)],o),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ao(r,new A.aJ(e,1,B.V,-1)))
r=A.i(16)
if(f){v=p.C
if(v==null)v=p.k3}else v=g
v=v.k(0.6)
b7=a0?p.b:d
b8=A.i(10)
b7=A.t(d3,A.Y(B.ie,a4?p.c:a3,d3,d3,d3,20),B.m,d3,d3,new A.u(b7,d3,d3,b8,d3,d3,B.p),d3,d3,d3,d3,B.aR,d3,d3,d3)
b8=A.c("Official Stamp & Watermark",d3,d3,d3,d3,d3,a6?d3:a5.aX(B.w),d3,d3,d3)
if(b2)c0=d3
else{c0=p.ry
if(c0==null){c0=p.C
if(c0==null)c0=p.k3}c0=a9.bm(c0)}c0=A.r(A.a([A.r(A.a([b7,B.a6,A.D(A.y(A.a([b8,A.c("Anti-counterfeiting security and authentication",d3,d3,B.T,d3,d3,c0,d3,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.k,B.f,B.i,0,d3,d3),A.Ea(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cIK(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.at)],o),B.k,B.aB,B.i,0,d3,d3)
b7=d2.k2?d3:d2.gaFC()
b8=A.i(10)
c1=d2.as
c2=A.a1(c1!=null&&c1.length!==0?p.b.k(0.5):B.bP,1.5)
c4=A.i(10)
c5=A.a([],o)
c1=d2.as
if(c1!=null&&c1.length!==0){c1=B.l.a4(d2.ay*0.85,0.55,1.15)
c6=d2.ax
c7=d2.as
c7.toString
c5.push(new A.P(B.fq,A.Ej(B.a1,A.JW(c6*3.14159/180,A.CV(c7,B.ki,d3,d3)),c1,d3,d3,!0),d3))}else c5.push(D.aEh)
c1=p.b
c5.push(A.ef(4,A.t(d3,D.a1S,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.av),d3,d3,d3,d3,B.ib,d3,d3,d3),d3,d3,d3,4,d3,d3))
b7=A.ll(A.bf(!1,b8,!0,A.t(d3,new A.cT(B.a1,d3,B.bg,B.y,c5,d3),B.m,d3,d3,new A.u(B.hs,d3,c2,c4,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b7,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or change stamp image",d3,d3,d3,d3,d3,d3)
b8=d2.k2
c2=b8?d3:d2.gaFC()
b8=b8?B.ka:D.b3e
c4=d2.as
b8=A.a([A.bD(b8,A.c(c4!=null&&c4.length!==0?"Change Stamp":"Upload Official Stamp",d3,d3,d3,d3,d3,d3,d3,d3,d3),c2,d3)],o)
c2=d2.as
if(c2!=null&&c2.length!==0)B.h.B(b8,A.a([B.aE,A.bm(B.M,A.a([A.dM(E.NM,D.auZ,d2.k2?d3:new C.cIL(d2,d8),d3),A.dM(B.a0U,D.doR,new C.cIM(d2),d3)],o),B.aG,B.M,4,8)],o))
b8.push(B.aM)
c2=d2.as
b8.push(A.c(c2!=null&&c2.length!==0?"Stamp will appear rotated "+B.l.L(d2.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",d3,d3,d3,d3,d3,B.kP,d3,d3,d3))
b7=A.a([c0,B.ab,A.r(A.a([b7,B.dN,A.D(A.y(b8,B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.x,B.f,B.i,0,d3,d3)],o)
if(d2.at){b8=a0?c1:d
c0=A.i(6)
c2=B.l.L(d2.ax)
b8=A.r(A.a([D.d65,B.cn,A.t(d3,A.c(""+c2+"\xb0",d3,d3,d3,d3,d3,A.A(d3,d3,a4?p.c:a3,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fY,d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a4(d2.ax,-45,45)
c0=A.tg(90,""+B.l.L(d2.ax)+"\xb0",45,-45,new C.cIq(d2),c0)
c2=A.a([D.da5,B.ax],o)
for(d0=0;d0<4;++d0){d1=D.c2p[d0]
c2.push(new A.P(B.mM,A.eb(d3,d3,d3,A.c(d1.b,d3,d3,d3,d3,d3,B.c9,d3,d3,d3),d3,d3,new C.cIr(d2,d1),d3,Math.abs(d2.ax-d1.a)<1,d3,d3,B.ae),d3))}c2=A.bP(A.r(c2,B.k,B.f,B.i,0,d3,d3),d3,B.F,d3,d3,d3,d3,B.al)
c4=a0?c1:d
c5=A.i(6)
c6=B.l.L(d2.ay*100)
c4=A.r(A.a([D.dtT,B.cn,A.t(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.A(d3,d3,a4?p.c:a3,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c4,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fY,d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a4(d2.ay,0.6,1.6)
B.h.B(b7,A.a([B.ab,b8,c0,c2,B.a8,c4,A.tg(10,""+B.l.L(d2.ay*100)+"%",1.6,0.6,new C.cIs(d2),c5)],o))}b7.push(D.aKm)
b7.push(A.r(A.a([A.r(A.a([A.Y(B.a04,c1,d3,d3,d3,18),B.D,D.db7],o),B.k,B.f,B.i,0,d3,d3),A.Ea(d3,d3,d3,d3,!1,B.F,d3,d3,d3,d3,d3,d3,new C.cIt(d2),d3,d3,d3,d3,d3,d3,d3,d3,d2.CW)],o),B.k,B.aB,B.i,0,d3,d3))
b7.push(B.aE)
b7.push(D.dij)
if(d2.CW){b8=d2.k3?d3:d2.gaFD()
c0=A.i(10)
c2=t.length!==0
c4=A.a1(c2?c1.k(0.5):B.bP,1.5)
c5=A.i(10)
c6=A.a([],o)
if(c2){c7=A.i(9)
c8=B.l.a4(d2.cx*4,0.25,1)
c6.push(A.iE(c7,A.ny(A.CV(t,B.ki,d3,d3),c8),B.bY))}else c6.push(D.aDN)
c6.push(A.ef(4,A.t(d3,D.a1S,B.m,d3,d3,new A.u(c1,d3,d3,d3,d3,d3,B.av),d3,d3,d3,d3,B.ib,d3,d3,d3),d3,d3,d3,4,d3,d3))
b8=A.ll(A.bf(!1,c0,!0,A.t(d3,new A.cT(B.a1,d3,B.bg,B.y,c6,d3),B.m,d3,d3,new A.u(B.hs,d3,c4,c5,d3,d3,B.p),d3,80,d3,d3,d3,d3,d3,80),d3,!0,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,b8,d3,d3,d3,d3,d3,d3,d3),d3,d3,"Click to upload or select watermark logo",d3,d3,d3,d3,d3,d3)
c0=d2.k3
c4=c0?d3:d2.gaFD()
c0=c0?B.ka:B.yp
c5=d2.ch
if(c5!=null&&c5.length!==0)c5="Change Watermark Logo"
else c5=u.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c4=A.a([A.bD(c0,A.c(c5,d3,d3,d3,d3,d3,d3,d3,d3,d3),c4,d3)],o)
if(c2){c0=A.a([],o)
if(B.c.aM(t,"data:"))c0.push(A.dM(E.NM,D.auZ,d2.k3?d3:new C.cIu(d2,t,d8),d3))
c2=d2.ch
if(c2!=null&&c2.length!==0)c0.push(A.dM(D.aWT,D.dec,new C.cIv(d2),d3))
B.h.B(c4,A.a([B.aE,A.bm(B.M,c0,B.aG,B.M,4,8)],o))}c4.push(B.aM)
c0=d2.ch
c2=c0!=null
if(c2&&c0.length!==0)c5="Custom watermark logo active"
else c5=u.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(c2&&c0.length!==0)c0=A.I(d8).ax.a===B.ay?B.hI:B.bL
else if(u.length!==0)c0=A.I(d8).ax.a===B.ay?B.tT:B.l_
else c0=A.I(d8).ax.a===B.ay?B.nG:B.f9
c4.push(A.c(c5,d3,d3,d3,d3,d3,A.A(d3,d3,c0,d3,d3,d3,d3,d3,d3,d3,d3,11,d3,d3,B.aZ,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3))
c4=A.r(A.a([b8,B.dN,A.D(A.y(c4,B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.x,B.f,B.i,0,d3,d3)
b8=a0?c1:d
c0=A.i(6)
c2=B.l.L(d2.cx*100)
b8=A.r(A.a([D.ddS,B.cn,A.t(d3,A.c(""+c2+"%",d3,d3,d3,d3,d3,A.A(d3,d3,a4?p.c:a3,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(b8,d3,d3,c0,d3,d3,B.p),d3,d3,d3,d3,B.fY,d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3)
c0=B.l.a4(d2.cx,0.02,0.3)
c0=A.tg(28,""+B.l.L(d2.cx*100)+"%",0.3,0.02,new C.cIw(d2),c0)
c2=a0?c1:d
c5=A.i(6)
c6=B.l.L(d2.cy*100)
c2=A.r(A.a([D.drJ,B.cn,A.t(d3,A.c(""+c6+"%",d3,d3,d3,d3,d3,A.A(d3,d3,a4?p.c:a3,d3,d3,d3,d3,d3,d3,d3,d3,12,d3,d3,B.w,d3,d3,!0,d3,d3,d3,d3,d3,d3,d3,d3),d3,d3,d3),B.m,d3,d3,new A.u(c2,d3,d3,c5,d3,d3,B.p),d3,d3,d3,d3,B.fY,d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3)
c5=B.l.a4(d2.cy,0.4,1)
B.h.B(b7,A.a([B.ab,c4,B.ab,b8,c0,D.cCA,c2,A.tg(12,""+B.l.L(d2.cy*100)+"%",1,0.4,new C.cIx(d2),c5)],o))}v=A.bK(new A.P(B.e3,A.y(b7,B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ao(r,new A.aJ(v,1,B.V,-1)))
r=A.i(16)
if(f){g=p.C
if(g==null)g=p.k3}g=g.k(0.6)
f=a0?c1:d
d=A.i(10)
f=A.t(d3,A.Y(D.aUl,a4?p.c:a3,d3,d3,d3,20),B.m,d3,d3,new A.u(f,d3,d3,d,d3,d3,B.p),d3,d3,d3,d3,B.aR,d3,d3,d3)
d=A.c("Receipt Details & Policies",d3,d3,d3,d3,d3,a6?d3:a5.aX(B.w),d3,d3,d3)
if(b2)a0=d3
else{a0=p.ry
if(a0==null){a0=p.C
if(a0==null)a0=p.k3}a0=a9.bm(a0)}a0=A.r(A.a([f,B.a6,A.D(A.y(A.a([d,A.c("Display toggles, student code of conduct and footer",d3,d3,B.T,d3,d3,a0,d3,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),1,d3)],o),B.k,B.f,B.i,0,d3,d3)
d=q.h(0,d5)
f=A.fl(B.aa,!0,new C.cIy(d2),d3,D.dfQ,D.dbU,d!==!1)
d=q.h(0,"Terms")
d=A.fl(B.aa,!0,new C.cIz(d2),d3,D.dh4,D.d8n,d!==!1)
a3=q.h(0,d6)
a3=A.fl(B.aa,!0,new C.cIB(d2),d3,D.dkN,D.dsG,a3!==!1)
a4=q.h(0,"Logo")
a4=A.fl(B.aa,!0,new C.cIC(d2),d3,D.d74,D.dbJ,a4!==!1)
q=q.h(0,"Contact")
q=A.fl(B.aa,!0,new C.cID(d2),d3,D.dtF,D.d64,q!==!1)
a5=A.c("Custom Terms & Policies (Optional)",d3,d3,d3,d3,d3,c3?d3:a2.aX(B.w),d3,d3,d3)
a6=A.bl(d3,B.a7,!1,d3,!0,B.y,d3,A.bp(),d2.y,d3,d3,d3,d3,d3,2,D.baT,B.F,!0,d3,!0,d3,!1,d3,B.an,d3,d3,d3,d3,d3,d3,d3,d3,4,d3,d3,!1,"\u2022",d3,new C.cIE(d2),d3,d3,d3,!1,d3,d3,!1,d3,!0,d3,B.a5,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,d3,!0,B.O,d3,B.P,d3,d3,d3,d3)
r=A.bK(new A.P(B.e3,A.y(A.a([a0,B.ab,f,d,a3,a4,q,B.ez,a5,B.aE,D.dqC,B.N,a6,B.Q,A.c("Receipt Footer Note",d3,d3,d3,d3,d3,c3?d3:a2.aX(B.w),d3,d3,d3),B.N,A.c5(d3,!1,d3,b0,D.bbH,d3,!1,d3,d3,d3,d3,d3,d3,2,d3,!1,new C.cIF(d2),d3,d3,d3,!1,d3,d3,B.O,d3,B.P,d3,d3)],o),B.x,d3,B.f,B.i,0,B.n),d3),d3,d3,0,d3,d3,new A.ao(r,new A.aJ(g,1,B.V,-1)))
q=(a1?p.k2:a7).k(0.35)
p=A.i(12)
c1=A.Y(B.dz,c1,d3,d3,d3,20)
v=A.aF(new A.cr(B.oV,A.f6(A.a([s,B.Q,e,B.Q,v,B.Q,r,B.Q,A.bK(new A.P(B.aw,A.y(A.a([A.r(A.a([c1,B.D,A.c("Where Branding Elements Are Used",d3,d3,d3,d3,d3,c3?d3:a2.aX(B.w),d3,d3,d3)],o),B.k,B.f,B.i,0,d3,d3),B.a8,d2.Zw("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),d2.Zw("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),d2.Zw("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),d2.Zw("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],o),B.x,d3,B.f,B.i,0,B.n),d3),d3,q,d3,d3,d3,new A.ao(p,B.G)),D.cRw],o),d3,d3,B.aw,d3,d3,!1),d3),d3,d3)
s=A.I(d8)
b9=A.a([new A.b6(0,B.aj,B.Y.k(0.08),B.q4,8)],b9)
r=d2.go?d3:d2.gaHk()
q=A.aZ(d3,d3,d3,B.k8,d3,new A.ao(A.i(12),B.G),d3,d3,d3)
p=d2.go
o=p?B.iH:B.uT
return A.cj(d7,d3,v,A.ei(!0,A.t(d3,A.bd(o,A.c(p?"Saving Template...":"Save Template Settings",d3,d3,d3,d3,d3,B.dX,d3,d3,d3),r,q),B.m,d3,d3,new A.u(s.at,d3,d3,d3,b9,d3,B.p),d3,d3,d3,d3,B.nR,d3,d3,d3),!0,!1,B.aa,!0,!0),!1,d3,d3)},
a1N(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.A(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.eys().$1$textStyle(v)
case"poppins":return A.Fh().$1$textStyle(v)
case"roboto_mono":return C.eyt().$1$textStyle(v)
default:return C.eyr().$1$textStyle(v)}},
oO(d,e,f){return this.a1N(d,null,e,null,f)},
bzH(d,e,f){return this.a1N(d,null,e,f,null)},
Kz(d,e){return this.a1N(d,null,e,null,null)},
bzI(d,e,f){return this.a1N(null,d,e,null,f)},
aFT(d,e,f){var x=null,w=A.f5(d,x,x)
if(w==null)return A.bh(x,f,f)
return A.mT(B.a1,x,x,new C.cHP(f),B.dR,e,x,f,w,x,x,!1,B.dT,f)},
aFS(d,e){return this.aFT(d,B.ki,e)},
Zw(d,e){var x,w=null,v=this.c
v.toString
v=A.t(w,w,B.m,w,w,new A.u(A.I(v).ax.b,w,w,w,w,w,B.av),w,6,w,D.aNe,w,w,w,6)
x=this.c
x.toString
x=A.I(x)
return new A.P(B.hL,A.r(A.a([v,A.D(A.aFo(w,w,w,B.h3,w,w,!0,w,A.ha(A.a([A.ha(w,w,w,w,w,w,w,w,w,B.bF,d+": "),A.ha(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.O,w,w,B.co,B.d7),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["as<~>()","R({background:uO?,backgroundColor:W?,color:W?,decoration:yA?,decorationColor:W?,decorationStyle:JQ?,decorationThickness:aq?,fontFeatures:T<CH>?,fontSize:aq?,fontStyle:Hn?,fontWeight:np?,foreground:uO?,height:aq?,letterSpacing:aq?,locale:lf?,shadows:T<ol>?,textBaseline:wz?,textStyle:R?,wordSpacing:aq?})","B4(nI)","L(a3?)"])
C.bOt.prototype={
$1(d){var x=this.a
return this.b.$1(C.bOq(x.b,x.a.gPd()))},
$S(){return this.c.i("0/(nI)")}}
C.bOu.prototype={
$1(d){var x=this.a
return C.bOq(x.b,x.a.gPd())},
$S:z+2}
C.bsD.prototype={
$0(){var $async$$0=A.j(function(b0,b1){switch(b0){case 2:s=v
x=s.pop()
break
case 1:t.push(b1)
x=u}for(;;)switch(x){case 0:a4=r.a
a5=null
a8=A
a9="plugins.flutter.io/firebase_storage/taskEvent/"
x=3
return A.cm(a4.f,$async$$0,w)
case 3:a6=new a8.xz(a9+b1,B.eP).a89()
u=5
g=new A.lq(A.hp(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cm(g.F(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.ga1()
p=D.cl1[J.o(q,"taskState")]
if(p===B.S0){a4.c=!0
o=A.cB(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.zT}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.o9("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.H(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a2l()
a0=new C.OF(d,a0,p,a0)
a2=$.e_()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.at(A.b9("Future already completed"))
f.jJ(A.po(m,null))}x=12
break}if(p===B.zT){a4.c=!0
a0=A.cB(J.o(q,"snapshot"),f,e)
a1=$.a2l()
j=new C.OF(d,a0,p,a0)
a0=$.e_()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.Hi||p===B.Hh||p===B.S_){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.zT}else a0=!1
x=a0?14:15
break
case 14:k=A.cB(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a2l()
a3=new C.OF(d,a0,p,a0)
a0=$.e_()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cm(A.ir(j),$async$$0,w)
case 16:case 15:if(p===B.Hi){a4.c=!0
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
return A.cm(g.aJ(),$async$$0,w)
case 17:x=s.pop()
break
case 10:u=2
x=7
break
case 5:u=4
a7=t.pop()
i=A.ad(a7)
h=A.bo(a7)
C.dZv(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cm(null,0,w)
case 2:return A.cm(t.at(-1),1,w)}})
var x=0,w=A.tJ($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.tL(w)},
$S:1952}
C.bsB.prototype={
$1(d){return d.iQ()},
$S:630}
C.bsC.prototype={
$1(d){return d.aJ()},
$S:630}
C.bsE.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e7(x,y.i)},
$S:1954}
C.dsw.prototype={
$1(d){return C.lr(d.b,J.o(this.a,d.a))},
$S:215}
C.cHv.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cHw.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cHu.prototype={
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
n=A.bA(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.b0(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.b0(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.Q(o.h(0,"watermarkUrl"))
n=A.bA(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.b0(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a4(n==null?0.08:n,0.02,0.4)
n=A.b0(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a4(n==null?0.88:n,0.1,0.98)
n=A.b0(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.Q(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.Q(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dG4(A.Q(o.h(0,"fontFamily")))
x=A.Q(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d7("FF"+x,q,16)
p.fx=A.by(B.l.a7(w,24)&255,B.l.a7(w,16)&255,B.l.a7(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.e4(n,n.r,n.e,A.E(n).i("e4<1>"));s.F();){r=s.d
if(o.ao(r))n.j(0,r,A.iB(o.h(0,r)))}p.Q=!1},
$S:0}
C.cHB.prototype={
$1(d){var x=null,w=A.a([A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_g,x,x,x,x,new C.cHy(d),!1,x,x,x,x,x,x,x,x,D.diK,x,x,x),A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.b8Q,x,x,x,x,new C.cHz(d),!1,x,x,x,x,x,x,x,x,B.Sz,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.b_N,x,x,x,x,new C.cHA(v,d),!1,x,x,x,x,x,x,x,x,D.drp,x,x,x))
return A.ei(!0,A.bm(B.M,w,B.aG,B.M,0,0),!0,!1,B.aa,!0,!0)},
$S:44}
C.cHy.prototype={
$0(){A.a4(this.a,!1).O(B.k_)
return null},
$S:0}
C.cHz.prototype={
$0(){A.a4(this.a,!1).O(B.kA)
return null},
$S:0}
C.cHA.prototype={
$0(){A.a4(this.b,!1).O(null)
var x=this.a
x.q(new C.cHx(x))},
$S:0}
C.cHx.prototype={
$0(){return this.a.as=null},
$S:0}
C.cHC.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cHD.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cHE.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cHK.prototype={
$1(d){var x,w=null,v=A.a([A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.NE,w,w,w,w,new C.cHG(d),!1,w,w,w,w,w,w,w,w,B.Sx,w,w,w),A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.CV,w,w,w,w,new C.cHH(d),!1,w,w,w,w,w,w,w,w,D.d5a,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,D.b8t,w,w,w,w,new C.cHI(d),!1,w,w,w,w,w,D.dlx,w,w,D.d7y,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.ok,w,w,w,w,new C.cHJ(u,d),!1,w,w,w,w,w,w,w,w,D.dab,w,w,w))
return A.ei(!0,A.bm(B.M,v,B.aG,B.M,0,0),!0,!1,B.aa,!0,!0)},
$S:44}
C.cHG.prototype={
$0(){A.a4(this.a,!1).O("gallery")
return null},
$S:0}
C.cHH.prototype={
$0(){A.a4(this.a,!1).O("camera")
return null},
$S:0}
C.cHI.prototype={
$0(){A.a4(this.a,!1).O("use_library_logo")
return null},
$S:0}
C.cHJ.prototype={
$0(){A.a4(this.b,!1).O(null)
var x=this.a
x.q(new C.cHF(x))},
$S:0}
C.cHF.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cHL.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cHM.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cHN.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cHO.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cHR.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cHS.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cHQ.prototype={
$1(d){return this.aWk(d)},
aWk(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:273}
C.cIn.prototype={
$2(d,e){if(d!=e&&e!=null&&e.length!==0)this.a.Kk()},
$S:91}
C.cIo.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.awl(x)},
$S:1955}
C.cIp.prototype={
$1(d){var x=this.a
return x.q(new C.cIf(x))},
$S:7}
C.cIf.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cIA.prototype={
$1(d){var x=this.a
return x.q(new C.cIe(x,d))},
$S:2}
C.cIe.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cIG.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k,j
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:m=s.a
l=m.gN().E($.aA(),y.T)
k=l==null?A.dA():l
m.q(new C.cIc(m))
v=3
p=$.f
o=(p==null?$.f=$.G():p).D("[DEFAULT]")
A.C(o,$.a5(),!0)
p=A.a0(new A.F(o))
x=6
return A.d(new A.nB(p).DE(k),$async$$0)
case 6:r=e
p=s.b
if(p.e!=null)p.J(y.q).f.a0(A.aH(null,null,null,B.X,B.a9,B.y,null,A.c("Synced counter to #"+B.c.e9(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
j=u.pop()
q=A.ad(j)
p=s.b
if(p.e!=null)p.J(y.q).f.a0(A.aH(null,null,null,null,null,B.y,null,A.c("Repair failed: "+A.q(q),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(m.c!=null)m.q(new C.cId(m))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cIc.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cId.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cIH.prototype={
$1(d){var x=null,w=this.a,v=A.a1(w.fx.t(0,d)?B.B:B.ap,3),u=w.fx.t(0,d)?A.a([new A.b6(1,B.aj,d.k(0.5),B.a0,8)],y.V):x,t=w.fx.t(0,d)?D.aZo:x
return A.fm(x,A.ku(t,x,B.bx,new A.u(d,x,v,x,u,x,B.av),B.jL,x,36,D.aMY,x,36),B.F,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cIb(w,d),x,x,x,x,x,x,!1,B.cm)},
$S:1956}
C.cIb.prototype={
$0(){var x=this.a
return x.q(new C.cHU(x,this.b))},
$S:0}
C.cHU.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cII.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b5e(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.q(new C.cIa(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cIa.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cIJ.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.eb(x,x,x,A.c(d.b,x,x,x,x,x,w.bzI(v,12,u?B.w:B.aZ),x,x,x),x,x,new C.cI9(w,d),x,u,x,x,x)},
$S:1957}
C.cI9.prototype={
$1(d){var x=this.a
x.q(new C.cHT(x,this.b))},
$S:2}
C.cHT.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cIK.prototype={
$1(d){var x=this.a
return x.q(new C.cI8(x,d))},
$S:2}
C.cI8.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cIL.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q,p
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:p=u.a
p.q(new C.cI4(p))
try{r=p.as
r.toString
t=A.dQJ(r,225)
p.q(new C.cI5(p,t))
if(p.c!=null)u.b.J(y.q).f.a0(D.cS3)}catch(o){s=A.ad(o)
if(p.c!=null)u.b.J(y.q).f.a0(A.aH(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}finally{if(p.c!=null)p.q(new C.cI6(p))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cI4.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cI5.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cI6.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cIM.prototype={
$0(){var x=this.a
return x.q(new C.cI3(x))},
$S:0}
C.cI3.prototype={
$0(){return this.a.as=null},
$S:0}
C.cIq.prototype={
$1(d){var x=this.a
return x.q(new C.cI2(x,d))},
$S:43}
C.cI2.prototype={
$0(){return this.a.ax=A.z1(B.l.P(this.b,1))},
$S:0}
C.cIr.prototype={
$1(d){var x=this.a
return x.q(new C.cI1(x,this.b))},
$S:2}
C.cI1.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cIs.prototype={
$1(d){var x=this.a
return x.q(new C.cI0(x,d))},
$S:43}
C.cI0.prototype={
$0(){return this.a.ay=A.z1(B.l.P(this.b,2))},
$S:0}
C.cIt.prototype={
$1(d){var x=this.a
return x.q(new C.cI_(x,d))},
$S:2}
C.cI_.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cIu.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.q(new C.cIm(q))
try{t=A.dQJ(u.b,225)
q.q(new C.cHY(q,t))
if(q.c!=null)u.c.J(y.q).f.a0(D.cU7)}catch(p){s=A.ad(p)
if(q.c!=null)u.c.J(y.q).f.a0(A.aH(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}finally{if(q.c!=null)q.q(new C.cHZ(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cIm.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cHY.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cHZ.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cIv.prototype={
$0(){var x=this.a
return x.q(new C.cIl(x))},
$S:0}
C.cIl.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cIw.prototype={
$1(d){var x=this.a
return x.q(new C.cIk(x,d))},
$S:43}
C.cIk.prototype={
$0(){return this.a.cx=A.z1(B.l.P(this.b,2))},
$S:0}
C.cIx.prototype={
$1(d){var x=this.a
return x.q(new C.cIj(x,d))},
$S:43}
C.cIj.prototype={
$0(){return this.a.cy=A.z1(B.l.P(this.b,2))},
$S:0}
C.cIy.prototype={
$1(d){var x=this.a
return x.q(new C.cIi(x,d))},
$S:2}
C.cIi.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cIz.prototype={
$1(d){var x=this.a
return x.q(new C.cIh(x,d))},
$S:2}
C.cIh.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cIB.prototype={
$1(d){var x=this.a
return x.q(new C.cIg(x,d))},
$S:2}
C.cIg.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cIC.prototype={
$1(d){var x=this.a
return x.q(new C.cI7(x,d))},
$S:2}
C.cI7.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cID.prototype={
$1(d){var x=this.a
return x.q(new C.cHX(x,d))},
$S:2}
C.cHX.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cIE.prototype={
$1(d){var x=this.a
return x.q(new C.cHW(x))},
$S:7}
C.cHW.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cIF.prototype={
$1(d){var x=this.a
return x.q(new C.cHV(x))},
$S:7}
C.cHV.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cHP.prototype={
$3(d,e,f){var x=this.a
return A.bh(null,x,x)},
$S:1958};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"ey6","F4",3)
var u
w(u=C.akA.prototype,"gaFC","Fv",0)
w(u,"gaFD","Fw",0)
w(u,"gaHk","KT",0)
w(u,"gbzJ","RX",0)
v(C,"eyr",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["i_",function(){var t=null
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
v(C,"eys",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["i0",function(){var t=null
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
v(C,"eyt",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["i5",function(){var t=null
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
x(C.Ve,A.awz)
w(A.a3,[C.abb,C.aHK,C.B4,C.O9,C.HR,C.W0,C.a7J,C.W5,C.a7P,C.a7K,C.bhv])
w(A.o3,[C.bOt,C.bOu,C.bsB,C.bsC,C.bsE,C.dsw,C.cHB,C.cHK,C.cHQ,C.cIp,C.cIA,C.cIH,C.cIJ,C.cI9,C.cIK,C.cIq,C.cIr,C.cIs,C.cIt,C.cIw,C.cIx,C.cIy,C.cIz,C.cIB,C.cIC,C.cID,C.cIE,C.cIF,C.cHP])
x(C.aIt,C.aHK)
x(C.a8S,A.awC)
x(C.aBF,A.yg)
x(C.bsA,A.aHL)
w(A.rC,[C.bsD,C.cHv,C.cHw,C.cHu,C.cHy,C.cHz,C.cHA,C.cHx,C.cHC,C.cHD,C.cHE,C.cHG,C.cHH,C.cHI,C.cHJ,C.cHF,C.cHL,C.cHM,C.cHN,C.cHO,C.cHR,C.cHS,C.cIf,C.cIe,C.cIG,C.cIc,C.cId,C.cIb,C.cHU,C.cII,C.cIa,C.cHT,C.cI8,C.cIL,C.cI4,C.cI5,C.cI6,C.cIM,C.cI3,C.cI2,C.cI1,C.cI0,C.cI_,C.cIu,C.cIm,C.cHY,C.cHZ,C.cIv,C.cIl,C.cIk,C.cIj,C.cIi,C.cIh,C.cIg,C.cI7,C.cHX,C.cHW,C.cHV])
x(C.bsp,C.bsA)
x(C.OF,A.nI)
x(C.Ab,A.ED)
x(C.cCk,A.Z7)
x(C.IP,A.rE)
x(C.akA,A.qr)
w(A.rD,[C.cIn,C.cIo])})()
A.Bz(b.typeUniverse,JSON.parse('{"aHK":{"as":["B4"]},"aIt":{"as":["B4"]},"aBF":{"yg":[]},"OF":{"nI":[]},"IP":{"ak":[],"v":[]},"akA":{"am":["IP"]}}'))
var y=(function rtii(){var x=A.aD
return{J:x("oC"),P:x("ct<eJ?>"),U:x("ct<a6<e,@>?>"),I:x("il<a3?>"),Q:x("l3"),L:x("cp"),r:x("bY"),D:x("lb"),g:x("NZ"),Y:x("Ab"),V:x("a8<b6>"),O:x("a8<W>"),R:x("a8<ms>"),p:x("a8<v>"),j:x("T<@>"),W:x("T<a3?>"),f:x("a6<@,@>"),E:x("S<W,v>"),K:x("a3"),N:x("e"),h:x("B4"),i:x("nI"),F:x("en"),l:x("v"),M:x("bN<nI>"),u:x("aU<nI>"),q:x("rj"),y:x("lq<@>"),v:x("a9"),z:x("@"),S:x("W0?"),w:x("HR?"),A:x("T<a3?>?"),n:x("a6<a3?,a3?>?"),X:x("a3?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.Vw=new C.cCk()
D.b0Q=new A.z(B.yg,36,B.aQ,null,null,null)
D.aDN=new A.dd(B.a1,null,null,D.b0Q,null)
D.b2D=new A.z(B.a_F,36,B.aQ,null,null,null)
D.aEh=new A.dd(B.a1,null,null,D.b2D,null)
D.aKm=new A.ml(28,null,null,null,null,null)
D.aMY=new A.ai(0,0,10,0)
D.aNe=new A.ai(0,5,8,0)
D.aUl=new A.a2(62848,"MaterialIcons",null,!1)
D.aW4=new A.a2(983528,"MaterialIcons",null,!1)
D.aWT=new A.z(B.pA,16,B.bt,null,null,null)
D.aZo=new A.z(B.o7,18,B.B,null,null,null)
D.aSO=new A.a2(57648,"MaterialIcons",null,!1)
D.b_g=new A.z(D.aSO,null,null,null,null,null)
D.b_N=new A.z(B.Mo,null,B.a2,null,null,null)
D.b_O=new A.z(B.uD,18,null,null,null,null)
D.a1S=new A.z(B.Mp,10,B.B,null,null,null)
D.b3e=new A.z(B.a0s,null,null,null,null,null)
D.b8t=new A.z(B.uH,null,B.bt,null,null,null)
D.aTd=new A.a2(58554,"MaterialIcons",null,!1)
D.b8Q=new A.z(D.aTd,null,null,null,null,null)
D.baT=new A.aT(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.aT1=new A.a2(58044,"MaterialIcons",null,!1)
D.aZi=new A.z(D.aT1,null,null,null,null,null)
D.bbH=new A.aT(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aZi,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.bcW=new C.Ab(0,"paused")
D.bcX=new C.Ab(1,"running")
D.bcY=new C.Ab(2,"success")
D.bcZ=new C.Ab(3,"canceled")
D.bd_=new C.Ab(4,"error")
D.c0b=x([D.bcW,D.bcX,D.bcY,D.bcZ,D.bd_],A.aD("a8<Ab>"))
D.cKH=new A.bb(-12,"-12\xb0 (Authentic)")
D.cKB=new A.bb(0,"0\xb0 (Straight)")
D.cKa=new A.bb(-20,"-20\xb0 (Tilt)")
D.cJX=new A.bb(12,"+12\xb0 (Right)")
D.c2p=x([D.cKH,D.cKB,D.cKa,D.cJX],A.aD("a8<+(aq,e)>"))
D.cl1=x([B.S_,B.Hh,B.Hi,B.zT,B.S0],A.aD("a8<Ec>"))
D.aPa=new A.ai(4,0,0,8)
D.dhm=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.kP,null,null,null,null,null,null,null,null)
D.cCA=new A.P(D.aPa,D.dhm,null)
D.cRw=new A.cD(null,120,null,null)
D.d97=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cS3=new A.bG(D.d97,B.X,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dqX=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cSz=new A.bG(D.dqX,B.X,null,null,null,null,null,null,B.a9,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dq7=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cU7=new A.bG(D.dq7,B.X,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d5a=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d64=new A.h("Show Helpline & Email",null,B.h6,null,null,null,null,null,null,null,null)
D.d65=new A.h("Stamp Rotation Angle",null,B.hY,null,null,null,null,null,null,null,null)
D.d74=new A.h("Renders transparent high-res logo alongside title",null,B.cZ,null,null,null,null,null,null,null,null)
D.d7y=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d8n=new A.h("Show Terms & Conditions",null,B.h6,null,null,null,null,null,null,null,null)
D.da5=new A.h("Presets: ",null,B.qp,null,null,null,null,null,null,null,null)
D.dab=new A.h("Remove Custom Watermark",null,B.jx,null,null,null,null,null,null,null,null)
D.db7=new A.h("Background Watermark Logo",null,B.fN,null,null,null,null,null,null,null,null)
D.dbJ=new A.h("Show Library Logo in Header",null,B.h6,null,null,null,null,null,null,null,null)
D.dbU=new A.h("Show Allocated Seat & Hall",null,B.h6,null,null,null,null,null,null,null,null)
D.dcK=new A.h("A4 Full Sheet",null,B.Ht,null,null,null,null,null,null,null,null)
D.ddS=new A.h("Watermark Faintness / Opacity",null,B.hY,null,null,null,null,null,null,null,null)
D.cY_=new A.R(!0,B.bt,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.dec=new A.h("Revert to Main Logo",null,D.cY_,null,null,null,null,null,null,null,null)
D.dfQ=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cZ,null,null,null,null,null,null,null,null)
D.dh4=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cZ,null,null,null,null,null,null,null,null)
D.dij=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.ei,null,null,null,null,null,null,null,null)
D.diK=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.diQ=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.h6,null,null,null,null,null,null,null,null)
D.dkN=new A.h("Includes authorized signature line below the official seal",null,B.cZ,null,null,null,null,null,null,null,null)
D.dlx=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dms=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.auZ=new A.h("Auto-Remove Paper Background",null,B.bC,null,null,null,null,null,null,null,null)
D.doR=new A.h("Remove Stamp",null,B.Ss,null,null,null,null,null,null,null,null)
D.dqC=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.qp,null,null,null,null,null,null,null,null)
D.drp=new A.h("Remove Stamp",null,B.jx,null,null,null,null,null,null,null,null)
D.drJ=new A.h("Watermark Size / Coverage",null,B.hY,null,null,null,null,null,null,null,null)
D.dsG=new A.h("Show Authorized Signatory Line",null,B.h6,null,null,null,null,null,null,null,null)
D.dtF=new A.h("Prints official helpline and reception email under title",null,B.cZ,null,null,null,null,null,null,null,null)
D.dtT=new A.h("Stamp Size / Scale",null,B.hY,null,null,null,null,null,null,null,null)
D.dw1=A.cf("Ve")
D.dwq=A.cf("abb")
D.dwy=A.cf("B4")})();(function staticFields(){$.dEK=A.K(y.N,A.aD("Ve"))
$.eg3=A.K(y.N,A.aD("a8S"))
$.dRW=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eFB","dKX",()=>new C.bhv(B.c.gcd("")?".":""))})()};
(a=>{a["6bb9UwJck7uB1+bARg9/GmTmO0g="]=a.current})($__dart_deferred_initializers__);