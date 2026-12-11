((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
e78(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.dSS("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.dSS("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.c.aL(s,"gs://"))w=B.c.ij(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dyD.ap(v)){t=$.dyD.h(0,v)
t.toString
return t}u=new C.UJ(d,w,t,"plugins.flutter.io/firebase_storage")
$.dyD.j(0,v,u)
return u},
dSS(d){throw A.v(A.e70("no-bucket",d,"firebase_storage",null))},
aav(d,e){A.C(e,$.dwb(),!0)
return new C.aau(e,d)},
bMu(d,e){A.C(e,$.a1K(),!0)
return new C.AH(e,d)},
UJ:function UJ(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
aau:function aau(d,e){this.a=d
this.b=e},
aGO:function aGO(){},
bMx:function bMx(d,e,f){this.a=d
this.b=e
this.c=f},
bMy:function bMy(d){this.a=d},
aHw:function aHw(d,e){this.a=d
this.b=e},
AH:function AH(d,e){this.a=d
this.b=e},
e9H(d){return new C.VB(d.a,d.b,d.c,d.d,d.e,d.f)},
a8d:function a8d(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dLL(d,e){var x=A.dAc(e),w=$.dwb()
x=new C.aAN(x,d)
$.e2().j(0,x,w)
return x},
aAN:function aAN(d,e){this.a=d
this.b=e},
e9J(d,e,f,g,h){var x,w,v=e.b
v=$.dEP().a7N(new C.NL(e.ghs().a.a,null,v),new C.Hu(v,f,"putData"),g,C.e9H(h),d)
x=$.dwd()
w=new C.bqY(v,e)
$.e2().j(0,w,x)
w.b76(d,e,f,v)
return w},
br8:function br8(){},
brb:function brb(d,e){this.a=d
this.b=e},
br9:function br9(){},
bra:function bra(){},
brc:function brc(d){this.a=d},
bqY:function bqY(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
e9L(d,e,f){var x=$.a1K(),w=new C.Oe(d,f,e,f)
$.e2().j(0,w,x)
return w},
Oe:function Oe(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
dRW(d,e,f){var x,w,v,u=null
if(d==null)throw A.v(A.mT("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aS(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bf(w)
v=A.P(x.h(d,1))
throw A.v(A.mT(w,x.h(d,2),v,u))}else if(x.gcf(d)&&x.h(d,0)==null)throw A.v(A.mT("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.dn(d)},
ll(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.a9(d)===J.a9(e)&&A.NE(d,0,y.z).hd(0,new C.dmO(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gH(d)!==e.gH(e))return!1
for(x=d.geY(),x=x.gae(x);x.F();){w=x.ga_()
u=e.geY()
u=u.gae(u)
t=w.a
for(;;){if(!u.F()){v=!1
break}s=u.ga_()
if(C.ll(t,s.a))if(C.ll(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
EJ(d){var x,w,v
if(y.j.b(d))return A.bq(J.eZ(d,C.erG(),y.X))
if(y.f.b(d)){for(x=d.geY(),x=x.gae(x),w=0;x.F();){v=x.ga_()
w+=(C.EJ(v.a)*31^C.EJ(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gJ(9221120237041091e3)
if(x&&d===0)return B.j.gJ(0)
return J.aK(d)},
dmO:function dmO(d){this.a=d},
zM:function zM(d,e){this.a=d
this.b=e},
NL:function NL(d,e,f){this.a=d
this.b=e
this.c=f},
Hu:function Hu(d,e,f){this.a=d
this.b=e
this.c=f},
Vw:function Vw(d){this.a=d},
a72:function a72(d,e){this.a=d
this.b=e},
VB:function VB(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a78:function a78(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a73:function a73(d,e,f){this.a=d
this.b=e
this.c=f},
cyv:function cyv(){},
bg5:function bg5(d){this.b=d},
ecs(){return new C.Iu(null)},
Iu:function Iu(d){this.a=d},
ajR:function ajR(d,e,f,g,h){var _=this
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
cCf:function cCf(d){this.a=d},
cCg:function cCg(d){this.a=d},
cCe:function cCe(d,e){this.a=d
this.b=e},
cCl:function cCl(d){this.a=d},
cCi:function cCi(d){this.a=d},
cCj:function cCj(d){this.a=d},
cCk:function cCk(d,e){this.a=d
this.b=e},
cCh:function cCh(d){this.a=d},
cCm:function cCm(d){this.a=d},
cCn:function cCn(d,e){this.a=d
this.b=e},
cCo:function cCo(d){this.a=d},
cCu:function cCu(d,e){this.a=d
this.b=e},
cCq:function cCq(d){this.a=d},
cCr:function cCr(d){this.a=d},
cCs:function cCs(d){this.a=d},
cCt:function cCt(d,e){this.a=d
this.b=e},
cCp:function cCp(d){this.a=d},
cCv:function cCv(d,e){this.a=d
this.b=e},
cCw:function cCw(d){this.a=d},
cCx:function cCx(d,e){this.a=d
this.b=e},
cCy:function cCy(d){this.a=d},
cCB:function cCB(d){this.a=d},
cCC:function cCC(d){this.a=d},
cCA:function cCA(d){this.a=d},
cD7:function cD7(d){this.a=d},
cD8:function cD8(d){this.a=d},
cD_:function cD_(d){this.a=d},
cD9:function cD9(d){this.a=d},
cCZ:function cCZ(d,e){this.a=d
this.b=e},
cDk:function cDk(d,e){this.a=d
this.b=e},
cCX:function cCX(d){this.a=d},
cCY:function cCY(d){this.a=d},
cDp:function cDp(d){this.a=d},
cCW:function cCW(d,e){this.a=d
this.b=e},
cCE:function cCE(d,e){this.a=d
this.b=e},
cDq:function cDq(d,e){this.a=d
this.b=e},
cCV:function cCV(d,e){this.a=d
this.b=e},
cDr:function cDr(d){this.a=d},
cCU:function cCU(d,e){this.a=d
this.b=e},
cCD:function cCD(d,e){this.a=d
this.b=e},
cDs:function cDs(d){this.a=d},
cCT:function cCT(d,e){this.a=d
this.b=e},
cDt:function cDt(d,e){this.a=d
this.b=e},
cCP:function cCP(d){this.a=d},
cCQ:function cCQ(d,e){this.a=d
this.b=e},
cCR:function cCR(d){this.a=d},
cDu:function cDu(d){this.a=d},
cCO:function cCO(d){this.a=d},
cDv:function cDv(d){this.a=d},
cCN:function cCN(d,e){this.a=d
this.b=e},
cDa:function cDa(d,e){this.a=d
this.b=e},
cCM:function cCM(d,e){this.a=d
this.b=e},
cDb:function cDb(d){this.a=d},
cCL:function cCL(d,e){this.a=d
this.b=e},
cDc:function cDc(d){this.a=d},
cCK:function cCK(d,e){this.a=d
this.b=e},
cDd:function cDd(d,e,f){this.a=d
this.b=e
this.c=f},
cD6:function cD6(d){this.a=d},
cCI:function cCI(d,e){this.a=d
this.b=e},
cCJ:function cCJ(d){this.a=d},
cDe:function cDe(d){this.a=d},
cD5:function cD5(d){this.a=d},
cDf:function cDf(d){this.a=d},
cD4:function cD4(d,e){this.a=d
this.b=e},
cDg:function cDg(d){this.a=d},
cD3:function cD3(d,e){this.a=d
this.b=e},
cDh:function cDh(d){this.a=d},
cD2:function cD2(d,e){this.a=d
this.b=e},
cDi:function cDi(d){this.a=d},
cD1:function cD1(d,e){this.a=d
this.b=e},
cDj:function cDj(d){this.a=d},
cD0:function cD0(d,e){this.a=d
this.b=e},
cDl:function cDl(d){this.a=d},
cCS:function cCS(d,e){this.a=d
this.b=e},
cDm:function cDm(d){this.a=d},
cCH:function cCH(d,e){this.a=d
this.b=e},
cDn:function cDn(d){this.a=d},
cCG:function cCG(d){this.a=d},
cDo:function cDo(d){this.a=d},
cCF:function cCF(d){this.a=d},
cCz:function cCz(d){this.a=d},
dTi(d,e){if(!y.L.b(d)||!(d instanceof A.qG))A.oI(d,e)
A.oI(new A.o_("firebase_storage",d.b,d.a,null),e)},
eoM(d,e,f){var x=A.pe(d,e),w=new A.aT($.b_,f.i("aT<0>"))
w.nf(x)
return w},
hT(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KL(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.K([B.r6,new A.bY("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.nQ,new A.bY("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.nR,new A.bY("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.nS,new A.bY("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.nT,new A.bY("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.nU,new A.bY("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.nV,new A.bY("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.p9,new A.bY("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.rd,new A.bY("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xw,new A.bY("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.r7,new A.bY("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.r8,new A.bY("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.r9,new A.bY("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.ra,new A.bY("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.rb,new A.bY("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.rc,new A.bY("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.uh,new A.bY("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xx,new A.bY("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hU(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KL(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.K([B.r6,new A.bY("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.nQ,new A.bY("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.nR,new A.bY("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.nS,new A.bY("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.nT,new A.bY("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.nU,new A.bY("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.nV,new A.bY("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.p9,new A.bY("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.rd,new A.bY("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xw,new A.bY("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.r7,new A.bY("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.r8,new A.bY("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.r9,new A.bY("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.ra,new A.bY("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.rb,new A.bY("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.rc,new A.bY("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.uh,new A.bY("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xx,new A.bY("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
hZ(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KL(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.K([B.r6,new A.bY("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.nQ,new A.bY("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.nR,new A.bY("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.nS,new A.bY("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.nT,new A.bY("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.nU,new A.bY("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.nV,new A.bY("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xw,new A.bY("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.r7,new A.bY("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.r8,new A.bY("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.r9,new A.bY("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.ra,new A.bY("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.rb,new A.bY("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.rc,new A.bY("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[5],C)
D=c[29]
E=c[26]
C.UJ.prototype={
q(d,e){if(e==null)return!1
return e instanceof C.UJ&&e.d.a.a===this.d.a.a&&e.e===this.e},
gJ(d){return A.aM(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dr7.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.aau.prototype={
gdk(){return B.h.gam(this.a.a.a.split("/"))},
bKm(d){var x,w
if(d.e!=null)return d
x=B.h.gam(this.a.a.a.split("/"))
w=$.dwk().aoj(x,null)
if(w==null)return d
return new A.Yf(d.a,d.b,d.c,d.d,w,d.f)},
q(d,e){if(e==null)return!1
return e instanceof C.aau&&e.a.a.a===this.a.a.a&&e.b.q(0,this.b)},
gJ(d){return A.aM(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.drw.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aGO.prototype={
oZ(d,e){return this.bNi(d,e)},
cT(d){return this.oZ(d,null)},
bNi(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$oZ=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHD().oZ(d,e),$async$oZ)
case 3:v=C.bMu(u.b,t.gOT())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$oZ,w)},
ey(d,e,f){return this.a.gHD().ey(new C.bMx(this,d,f),e,f)},
bt(d,e){return this.ey(d,null,e)},
jt(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$jt=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHD().jt(d),$async$jt)
case 3:v=C.bMu(u.b,t.gOT())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$jt,w)},
lF(d,e){return this.a.gHD().bt(new C.bMy(this),y.h).lF(d,e)},
hP(d){return this.lF(d,null)},
$iat:1}
C.aHw.prototype={}
C.AH.prototype={
q(d,e){var x,w
if(e==null)return!1
if(e instanceof C.AH){x=e.b
w=this.b
x=C.aav(x,e.a.gN()).q(0,C.aav(w,this.a.gN()))&&x.q(0,w)}else x=!1
return x},
gJ(d){var x=this.b
return A.aM(x,C.aav(x,this.a.gN()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.drE.p(0)+"(ref: "+C.aav(this.b,x.gN()).p(0)+", state: "+x.gbl().p(0)+")"}}
C.a8d.prototype={
aOg(d,e){var x,w=d.a.a+"|"+e,v=$.e9G,u=v.h(0,w)
if(u==null){u=$.b_P()
x=new C.a8d(12e4,6e5,6e5,d,e)
$.e2().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
aql(d){return C.dLL(this,d)}}
C.aAN.prototype={
gc0b(){var x=this.b
return new C.NL(x.ghs().a.a,null,x.b)},
gc0c(){var x=this.a.a
return new C.Hu(this.b.b,x,B.h.gam(x.split("/")))},
uZ(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$uZ=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dEP().a7M(s.gc0b(),s.gc0c()),$async$uZ)
case 7:r=e
v=r
x=1
break
u=2
x=6
break
case 4:u=3
n=t.pop()
q=A.af(n)
p=A.bl(n)
C.dTi(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$uZ,w)},
apM(d,e){var x=$.dLH
$.dLH=x+1
return C.e9J(x,this.b,this.a.a,d,e)}}
C.br8.prototype={
b76(d,e,f,g){var x=this,w=new C.brb(x,f).$0()
x.e=A.i2(w,new C.br9(),new C.bra(),A.D(w).i("aR.T"))
x.x=C.e9L(x.w,B.GT,A.K(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gOT(){var x=this.x
x===$&&A.b()
return x},
gHD(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHD=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e6(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.eoM(t,A.pP(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gam(0).cT(new C.brc(u))
t=u.d
v=(t==null?u.d=new A.bL(new A.aT($.b_,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHD,w)}}
C.bqY.prototype={}
C.Oe.prototype={
gN(){return C.dLL(this.c,this.d.h(0,"path"))}}
C.zM.prototype={
W(){return"InternalStorageTaskState."+this.b}}
C.NL.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.NL)||A.ac(e)!==A.ac(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)&&C.ll(x.c,e.c)},
gJ(d){var x=this,w=[A.ac(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.EJ(w)}}
C.Hu.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.Hu)||A.ac(e)!==A.ac(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)&&C.ll(x.c,e.c)},
gJ(d){var x=this,w=[A.ac(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.EJ(w)},
gdk(){return this.c}}
C.Vw.prototype={
q(d,e){if(e==null)return!1
if(!(e instanceof C.Vw)||A.ac(e)!==A.ac(this))return!1
if(this===e)return!0
return C.ll(this.a,e.a)},
gJ(d){var x=[A.ac(this)]
B.h.B(x,[this.a])
return C.EJ(x)}}
C.a72.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a72)||A.ac(e)!==A.ac(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)},
gJ(d){var x=[A.ac(this)]
B.h.B(x,[this.a,this.b])
return C.EJ(x)}}
C.VB.prototype={
Rc(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.VB)||A.ac(e)!==A.ac(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)&&C.ll(x.c,e.c)&&C.ll(x.d,e.d)&&C.ll(x.e,e.e)&&C.ll(x.f,e.f)},
gJ(d){var x=[A.ac(this)]
B.h.B(x,this.Rc())
return C.EJ(x)}}
C.a78.prototype={
Rc(){var x=this
return[x.a,x.b,x.c,x.d]},
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a78)||A.ac(e)!==A.ac(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)&&C.ll(x.c,e.c)&&C.ll(x.d,e.d)},
gJ(d){var x=[A.ac(this)]
B.h.B(x,this.Rc())
return C.EJ(x)}}
C.a73.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a73)||A.ac(e)!==A.ac(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)&&C.ll(x.c,e.c)},
gJ(d){var x=this,w=[A.ac(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.EJ(w)}}
C.cyv.prototype={
cY(d,e){var x=this
if(A.fW(e)){d.cV(4)
d.Az(e)}else if(e instanceof C.zM){d.cV(129)
x.cY(d,e.a)}else if(e instanceof C.NL){d.cV(130)
x.cY(d,[e.a,e.b,e.c])}else if(e instanceof C.Hu){d.cV(131)
x.cY(d,[e.a,e.b,e.c])}else if(e instanceof C.Vw){d.cV(132)
x.cY(d,[e.a])}else if(e instanceof C.a72){d.cV(133)
x.cY(d,[e.a,e.b])}else if(e instanceof C.VB){d.cV(134)
x.cY(d,e.Rc())}else if(e instanceof C.a78){d.cV(135)
x.cY(d,e.Rc())}else if(e instanceof C.a73){d.cV(136)
x.cY(d,[e.a,e.b,e.c])}else x.EE(d,e)},
nA(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.d1(p.ex(e))
return x==null?null:D.bYQ[x]
case 130:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bf(u)
t=A.P(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.NL(u,t,A.bf(w))
case 131:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bf(u)
t=v.h(w,1)
t.toString
A.bf(t)
w=v.h(w,2)
w.toString
return new C.Hu(u,t,A.bf(w))
case 132:w=p.ex(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.Vw(w==null?null:w.ib(0,y.T,y.X))
case 133:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
return new C.a72(A.cA(u),A.P(v.h(w,1)))
case 134:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=A.P(v.h(w,0))
t=A.P(v.h(w,1))
s=A.P(v.h(w,2))
r=A.P(v.h(w,3))
q=A.P(v.h(w,4))
w=y.n.a(v.h(w,5))
if(w==null)w=null
else{v=y.T
v=w.ib(0,v,v)
w=v}return new C.VB(u,t,s,r,q,w)
case 135:w=p.ex(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.cA(u)
t=y.S.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a78(u,t,s,A.cA(w))
case 136:w=p.ex(e)
w.toString
v=y.W
v.a(w)
u=J.aS(w)
t=u.h(w,0)
t.toString
s=y.w
t=J.iW(v.a(t),s)
r=A.P(u.h(w,1))
w=u.h(w,2)
w.toString
return new C.a73(t,r,J.iW(v.a(w),s))
default:return p.J5(d,e)}}}
C.bg5.prototype={
a7M(d,e){return this.c1f(d,e)},
c1f(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a7M=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.io(t,D.UW,null,y.I).hy([d,e]),$async$a7M)
case 3:s=r.dRW(q.a(g),t,!1)
s.toString
v=A.bf(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a7M,w)},
a7N(d,e,f,g,h){return this.c1g(d,e,f,g,h)},
c1g(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a7N=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.io(t,D.UW,null,y.I).hy([d,e,f,g,h]),$async$a7N)
case 3:s=r.dRW(q.a(j),t,!1)
s.toString
v=A.bf(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a7N,w)}}
C.Iu.prototype={
ac(){var x=A.K(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.ax()
return new C.ajR(x,new A.ay(new A.aY("REC",B.am,B.ae),w),new A.ay(B.au,w),new A.ay(new A.aY("Thank you for your payment! \ud83d\udcda",B.am,B.ae),w),B.kh)}}
C.ajR.prototype={
aw(){this.aF()
this.R6()},
u(){var x=this,w=x.x,v=w.X$=$.ax()
w.a0$=0
w=x.y
w.X$=v
w.a0$=0
w=x.z
w.X$=v
w.a0$=0
x.aA()},
R6(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$R6=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gN()
k=$.aA()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.ck(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h2(B.jb,null,y.z),$async$R6)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.ck(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.dg():o
case 4:if(i.length===0){r.t(new C.cCf(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.I():l).D("[DEFAULT]")
A.C(n,$.a5(),!0)
x=10
return A.d(A.a0(new A.F(n)).m("libraries").v(i).m("settings").v("receipt_template").V(),$async$R6)
case 10:q=e
if(q.gaT()&&r.c!=null){l=q.G()
r.avZ(l==null?A.H(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.t(new C.cCg(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$R6,w)},
avZ(d){this.t(new C.cCe(this,d))},
Kn(d,e,f){return this.byX(d,e,f)},
byX(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$Kn=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.Sj(f)
if(s!=null){r=s
if(r.gbP()>300||r.gb0()>300){p=r
o=r.gbP()>=r.gb0()?300:null
r=A.ES(p,r.gb0()>r.gbP()?300:null,B.yh,o)}k=new Uint8Array(A.cD(A.b_g(r,9)))
if(J.a9(k)>102400){r=A.ES(r,220,B.yh,220)
k=new Uint8Array(A.cD(A.b_g(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.I():p).D("[DEFAULT]")
A.C(m,$.a5(),!0)
p=C.e78(new A.F(m))
o=p.c
if(o==null){o=$.dyC
if(o==null){o=$.b_P()
l=new C.a8d(12e4,6e5,6e5,null,"")
$.e2().j(0,l,o)
$.dyC=l
o=l}o=p.c=o.aOg(p.d,p.e)}p=C.aav(p,o.aql("/"))
o=p.a
q=C.aav(p.b,o.b.aql(o.a.bNz("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.apM(p,o.bKm(new A.Yf(null,null,null,null,"image/png",null)))
A.C(o,$.dwd(),!0)
x=7
return A.d(new C.aHw(o,l),$async$Kn)
case 7:x=8
return A.d(q.a.uZ(),$async$Kn)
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
v="data:image/png;base64,"+B.eP.gjL().bv(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kn,w)},
Fl(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Fl=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gN()
f=g.E($.aA(),y.T)
if(f==null){g=g.E($.ck(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.dg():i
if(J.a9(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dN(null,new C.cCl(r),g,!1,null,!1,!1,y.g),$async$Fl)
case 3:p=a0
if(p==null){x=1
break}r.t(new C.cCm(r))
$.jW=!0
u=5
o=new A.Hf()
x=8
return A.d(o.W6(80,800,p),$async$Fl)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.kk(),$async$Fl)
case 9:m=a0
l=A.bkS(m,220)
x=10
return A.d(r.Kn(q,"stamp",l),$async$Fl)
case 10:k=a0
if(r.c!=null){r.t(new C.cCn(r,k))
g=r.c
g.toString
A.aqm(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.af(e)
g=r.c
if(g!=null)A.SL(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jW=!1
$.qw=new A.ae(Date.now(),0,!1)
$.qx=null
A.rE()
if(r.c!=null)r.t(new C.cCo(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fl,w)},
Fm(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Fm=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gN()
d=e.E($.aA(),y.T)
if(d==null){d=e.E($.ck(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.dg():i
if(J.a9(q)===0){x=1
break}e=e.E($.ck(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dN(null,new C.cCu(r,h),e,!1,null,!1,!1,y.N),$async$Fm)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.c.aL(h,"data:image")||h.length>2000)e.a=r.acH(h,250)
if(r.c!=null){r.t(new C.cCv(e,r))
e=r.c
e.toString
A.aqm(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.ji:B.jU
r.t(new C.cCw(r))
$.jW=!0
u=5
o=new A.Hf()
x=8
return A.d(o.W6(80,800,p),$async$Fm)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.kk(),$async$Fm)
case 9:m=a2
l=A.bkS(m,235)
x=10
return A.d(r.Kn(q,"watermark",l),$async$Fm)
case 10:k=a2
if(r.c!=null){r.t(new C.cCx(r,k))
e=r.c
e.toString
A.aqm(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.af(a0)
e=r.c
if(e!=null)A.SL(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jW=!1
$.qw=new A.ae(Date.now(),0,!1)
$.qx=null
A.rE()
if(r.c!=null)r.t(new C.cCy(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fm,w)},
acH(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.c.l(d,",")?d.split(",")[1]:d
r=J.vl(x)
r=A.az(r,"\n","")
w=A.az(r,"\r","")
v=B.fI.bv(w)
u=A.Sj(v)
if(u==null)return d
t=u
if(t.gbP()>e||t.gb0()>e){r=t
q=t.gbP()>=t.gb0()?e:null
t=A.ES(r,t.gb0()>t.gbP()?e:null,B.yh,q)}s=new Uint8Array(A.cD(A.b_g(t,9)))
if(J.a9(s)>61440){t=A.ES(t,180,B.yh,180)
s=new Uint8Array(A.cD(A.b_g(t,9)))}r=s
r=B.eP.gjL().bv(r)
return"data:image/png;base64,"+r}catch(p){return d}},
KD(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4
var $async$KD=A.j(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:a1=r.gN()
a2=a1.E($.aA(),y.T)
if(a2==null||a2.length===0){i=a1.E($.ck(),y.P).gA()
h=i==null?null:i.a
a2=h==null?A.dg():h}if(a2.length===0){x=1
break}r.t(new C.cCB(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.c.aL(q,"data:image")||q.length>2000){q=r.acH(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.c.aL(p,"data:image")||p.length>2000){p=r.acH(p,512)
r.as=p}if(p.length>256e3){p=""
r.as=null}}g=B.c.n(r.x.a.a)
o=g.length===0?"REC":g
i=y.N
f=y.z
n=A.cN(r.w,i,f)
J.N(n,"prefix",o)
J.N(n,"resetOnFinancialYear",r.k1)
J.N(n,"customTerms",B.c.n(r.y.a.a))
J.N(n,"footerText",B.c.n(r.z.a.a))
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
J.N(n,"primaryColor",B.c.bp(B.c.eh(B.j.io(r.fx.T(),16),8,"0"),2).toUpperCase())
m=n
n=$.f
d=(n==null?$.f=$.I():n).D("[DEFAULT]")
A.C(d,$.a5(),!0)
n=A.a0(new A.F(d)).m("libraries").v(a2).m("settings").v("receipt_template")
l=A.cN(m,i,f)
f=$.aJ().ab()
J.N(l,"updatedAt",new A.aa(f,f))
f=A.cY(!0)
l=A.dm(l)
l.toString
x=7
return A.d(n.a.bb(l,f),$async$KD)
case 7:u=9
x=12
return A.d(A.c9(),$async$KD)
case 12:k=a6
x=13
return A.d(k.bf("String","cached_receipt_template_"+a2,B.c8.kh(m,null)),$async$KD)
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
a1.bY($.a1U())
n=r.c
if(n!=null)n.K(y.q).f.a1(D.cP2)
s.push(6)
x=5
break
case 4:u=3
a4=t.pop()
j=A.af(a4)
n=r.c
if(n!=null)n.K(y.q).f.a1(A.aQ(null,null,null,null,null,B.y,null,A.c("Error saving template: "+A.q(j),null,null,null,null,null,null,null,null,null),null,B.I,null,null,null,null,null,null,null,null,null,null))
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.t(new C.cCC(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KD,w)},
Ry(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$Ry=A.j(function(b0,b1){if(b0===1){u.push(b1)
x=v}for(;;)switch(x){case 0:d=t.gN().E($.ck(),y.P).gA()
a0=d==null?A.dzq(4280171146,"Station Road, City Centre","","","",B.Ff,"+91 9800000000",new A.ae(Date.now(),0,!1),"",!1,B.ak3,B.F9,B.iP,null,"","",18,"","+91 9800000000","preview_lib","",null,null,null,"","","",1,0,0,0,"CC","Study Library Center",null,"6 AM - 11 PM","","preview_admin","",null,null,"",B.Eg,7,"Maintain silence.","founder","999293",10,"",B.hs,"active","","en",null,new A.ae(Date.now(),0,!1),"",!0,24,B.tb,"","Your Peaceful Study Haven","","","","","","","",B.PE,"","",""):d
a1=a0.dx.length!==0?a0.dx:"CC"
a2=a1+A.ba(new A.ae(Date.now(),0,!1))+"0002"
a3=A.aGt(null,"Main Street, Parli",null,null,null,"City College","Pharmacy",new A.ae(Date.now(),0,!1),null,B.fC,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.jd,null,null,"","XXXX-XXXX-1234",null,null,B.dE,null,!1,a2,null,!1,!1,!1,!1,null,null,null,null,a2,B.cr,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.ac,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a4=A.uy(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.ew,3,!1,"PLAN-001",!0,!1,a0.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
a5=t.w
a6=a5.h(0,"Security Deposit")
a7=a6!==!1
a8=B.c.n(t.x.a.a)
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
s=A.w2(i,null,new A.ae(Date.now(),0,!1),B.fC,null,null,null,null,a6+A.ba(new A.ae(n,0,!1))+"-0001",null,null,!1,!1,m,null,"UPI",null,j,a6+A.ba(new A.ae(l,0,!1))+"-0001",null,null,h,null,B.i6,k,null,null,null,null,new A.ae(g,0,!1),f)
v=3
r=A.cN(a5,y.N,y.X)
J.N(r,"customTerms",B.c.n(t.y.a.a))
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
J.N(r,"primaryColor",B.c.bp(B.c.eh(B.j.io(t.fx.T(),16),8,"0"),2).toUpperCase())
J.N(r,"footerText",B.c.n(t.z.a.a))
q=r
x=6
return A.d(new A.D_().aWI(s,a3,a4,a0,q,"12"),$async$Ry)
case 6:p=b1
x=7
return A.d(A.byl(!0,B.oe,"Fee_Receipt_Sample.pdf",new C.cCA(p),!1),$async$Ry)
case 7:v=1
x=5
break
case 3:v=2
a9=u.pop()
o=A.af(a9)
r=t.c
if(r!=null)r.K(y.q).f.a1(A.aQ(null,null,null,null,null,B.y,null,A.c("Could not generate preview: "+A.q(o),null,null,null,null,null,null,null,null,null),null,B.I,null,null,null,null,null,null,null,null,null,null))
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$Ry,w)},
R(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8=this,c9=null,d0="Receipt Template",d1="Seat Number",d2="Signature",d3=A.J(d8),d4=c8.gN(),d5=d4.Z($.ck(),y.P).gA(),d6=d5==null,d7=d6?c9:d5.d
if(d7==null)d7=""
x=c8.ch
x=x!=null&&x.length!==0?x:d7
d4.pu($.a1U(),new C.cD7(c8),y.U)
if(c8.fy){d4=A.aG(d8,B.ag,y.J)
d4=d4==null?c9:d4.ga7G()
return A.cn(A.cR(c9,c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9,1,c9,!0),c9,B.bk,c9,!1,c9,c9)}d4=A.aG(d8,B.ag,y.J)
d4=d4==null?c9:d4.ga7G()
d4=A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9)
w=c8.gbyS()
v=A.aO(c9,c9,c9,B.y4,c9,c9,w,c9,c9,c9,"Preview PDF Receipt",c9)
u=c8.go
t=u?B.iY:B.pq
s=y.p
d4=A.cR(A.a([v,A.aO(c9,c9,c9,t,c9,c9,u?c9:c8.gaGT(),c9,c9,c9,"Save Settings",c9)],s),c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,d4,c9,c9,c9,1,c9,!0)
r=A.J(d8)
q=(d6?c9:B.c.n(d5.b).length!==0)===!0?B.c.n(d5.b):"The Cozy Corner Study Centre"
p=d6?c9:d5.d
if(p==null)p=""
o=(d6?c9:B.c.n(d5.c).length!==0)===!0?B.c.n(d5.c):"Station Road, City Centre"
if(d6)v=c9
else{v=d5.e
v=B.c.n(v).length!==0}if(v===!0){v=d5.e
n=B.c.n(v)}else n="+91 98000 00000"
m=(d6?c9:B.c.n(d5.dy).length!==0)===!0?B.c.n(d5.dy):"Your Peaceful Study Haven"
d6=c8.x
v=B.c.n(d6.a.a)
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
a8=B.c.n(a6.a.a)
if(a8.length!==0)a9=A.az(a8,"{libraryName}",q)
else a9="Thank you for choosing "+q
b0=c8.fx.ug()<0.45?B.B:B.cZ
b1=c8.fx.k(0.08)
b2=c8.fx.k(0.35)
a8=A.i(16)
b3=A.X(B.MQ,c8.fx,c9,c9,c9,18)
b4=r.ok.x
w=A.r(A.a([b3,B.D,A.G(A.c("Live Instant Receipt Preview (A4)",c9,1,B.U,c9,c9,b4==null?c9:b4.b2(B.w),c9,c9,c9),1,c9),A.dQ(B.a1P,D.dhS,w,A.dU(c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,B.ad))],s),B.k,B.f,B.i,0,c9,c9)
b3=A.i(12)
b4=A.a_(B.bM,1)
b5=y.V
b6=A.a([new A.b4(0,B.ai,B.Y.k(0.05),B.em,10)],b5)
b7=A.i(12)
b8=A.a([],s)
if(c8.CW&&x.length!==0){b9=B.l.a5(c8.cx,0.02,0.35)
c0=B.l.a5(c8.cy,0.4,1.05)
b8.push(A.mn(0,A.aE(A.mS(A.AK(B.a1,c8.aFr(x,150),c0,c9,c9,!0),b9),c9,c9)))}b9=A.a([],s)
if(t!==!1){t=A.i(8)
c0=A.a_(b2,1)
c1=p.length!==0?A.j_(A.i(7),c8.aFs(p,B.dj,36),B.c0):A.X(B.Ck,c8.fx,c9,c9,c9,20)
B.h.B(b9,A.a([A.t(c9,c1,B.m,c9,c9,new A.u(b1,c9,c0,t,c9,c9,B.p),c9,36,c9,c9,c9,c9,c9,36),B.ak],s))}t=A.a([],s)
if(k!==!1)t.push(A.c(q.toUpperCase(),c9,1,B.U,c9,c9,c8.oI(c8.fx,B.l.a5(c8.db*0.56,11,16),B.b9),c9,c9,c9))
if(h===!0)t.push(A.c(m,c9,c9,c9,c9,c9,c8.byQ(B.bH,8.5,B.h8),c9,c9,c9))
if(j!==!1)t.push(A.c(o,c9,1,B.U,c9,c9,c8.Kl(B.aD,8.5),c9,c9,c9))
if(i!==!1)t.push(A.c("Helpline: "+n,c9,c9,c9,c9,c9,c8.oI(B.bH,8.5,B.X),c9,c9,c9))
b9.push(A.G(A.y(t,B.x,c9,B.f,B.i,0,B.o),1,c9))
t=A.i(12)
k=A.a_(b2,1)
b9.push(A.y(A.a([A.t(c9,A.c("\u2022 PAYMENT CONFIRMED",c9,c9,c9,c9,c9,c8.oI(c8.fx,7.5,B.w),c9,c9,c9),B.m,c9,c9,new A.u(b1,c9,k,t,c9,c9,B.p),c9,c9,c9,c9,B.u0,c9,c9,c9),B.aN,A.c("ORIGINAL STUDENT COPY",c9,c9,c9,c9,c9,c8.oI(B.e6,6.5,B.w),c9,c9,c9)],s),B.f5,c9,B.f,B.i,0,B.o))
b9=A.r(b9,B.x,B.f,B.i,0,c9,c9)
t=A.rw(b2,c9,14,c9,c9)
k=A.i(6)
j=A.a_(b2,1)
i=A.a([A.c("RECEIPT INFO",c9,c9,c9,c9,c9,c8.oI(c8.fx,7,B.w),c9,c9,c9),B.de],s)
if(g!==!1)i.push(A.c("No: "+(l+"-"+A.ba(new A.ae(v,0,!1))+"-0001"),c9,c9,c9,c9,c9,c8.oI(B.bL,8,B.w),c9,c9,c9))
if(f!==!1)i.push(A.c("Date: 28 Nov 2026",c9,c9,c9,c9,c9,c8.Kl(B.bL,8),c9,c9,c9))
if(a2!==!1)i.push(A.c("Mode: UPI",c9,c9,c9,c9,c9,c8.oI(c8.fx,8,B.w),c9,c9,c9))
v=A.G(A.t(c9,A.y(i,B.x,c9,B.f,B.i,0,B.o),B.m,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,B.u1,c9,c9,c9),1,c9)
k=A.i(6)
j=A.a_(b2,1)
i=A.a([A.c("STUDENT & DESK",c9,c9,c9,c9,c9,c8.oI(c8.fx,7,B.w),c9,c9,c9),B.de],s)
if(e!==!1)i.push(A.c("Ashish Wagesh Chaudhari",c9,c9,c9,c9,c9,c8.oI(B.bL,8,B.w),c9,c9,c9))
if(d!==!1)i.push(A.c("Seat #12",c9,c9,c9,c9,c9,c8.oI(c8.fx,8,B.w),c9,c9,c9))
v=A.r(A.a([v,B.D,A.G(A.t(c9,A.y(i,B.x,c9,B.f,B.i,0,B.o),B.m,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,B.u1,c9,c9,c9),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
k=A.i(6)
j=A.a_(B.bM,1)
i=c8.fx
i=A.t(c9,A.r(A.a([A.G(A.c("PLAN / SERVICE",c9,c9,c9,c9,c9,c8.oI(b0,7,B.w),c9,c9,c9),1,c9),A.c("AMOUNT",c9,c9,c9,c9,c9,c8.oI(b0,7,B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.m,i,c9,c9,c9,c9,c9,c9,B.u2,c9,c9,c9)
h=a0!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
h=A.a([A.c(h,c9,c9,c9,c9,c9,c8.oI(B.bL,9.5,B.w),c9,c9,c9)],s)
if(a1!==!1)h.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",c9,c9,c9,c9,c9,c8.Kl(B.bH,8),c9,c9,c9))
if(a4)h.push(A.c("+ Security Deposit: \u20b9500",c9,c9,c9,c9,c9,c8.Kl(B.bH,8),c9,c9,c9))
if(a3===!0)h.push(A.c("Next Due: 01 Jan 2027",c9,c9,c9,c9,c9,c8.oI(c8.fx,8,B.X),c9,c9,c9))
h=A.G(A.y(h,B.x,c9,B.f,B.i,0,B.o),1,c9)
g=c8.fx
f=A.i(6)
e=a4?"\u20b91,500":"\u20b91,000"
k=A.t(c9,A.y(A.a([i,new A.Q(B.Ye,A.r(A.a([h,A.t(c9,A.c(e,c9,c9,c9,c9,c9,c8.oI(b0,10.5,B.b9),c9,c9,c9),B.m,c9,c9,new A.u(g,c9,c9,f,c9,c9,B.p),c9,c9,c9,c9,B.cY,c9,c9,c9)],s),B.k,B.aB,B.i,0,c9,c9),c9)],s),B.k,c9,B.f,B.i,0,B.o),B.c0,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,c9,c9,c9,c9)
j=A.a([],s)
if(a5!==!1){i=B.c.n(c8.y.a.a)
i=i.length!==0?i:"\u2022 Fees once paid are non-refundable."
j.push(A.c(i,c9,2,B.U,c9,c9,c8.Kl(B.bH,7.8),c9,c9,c9))}j.push(B.aN)
j.push(A.c(a9,c9,1,B.U,c9,c9,c8.oI(c8.fx,8,B.X),c9,c9,c9))
j=A.a([A.G(A.y(j,B.x,c9,B.f,B.i,0,B.o),1,c9)],s)
if(c8.at||a7){i=A.a([],s)
if(c8.at){h=c8.as
h=h!=null&&h.length!==0}else h=!1
if(h){h=a7?10:0
g=c8.ax
f=B.l.a5(c8.ay*0.8,0.45,1.15)
e=c8.as
e.toString
i.push(new A.Q(new A.ai(0,0,0,h),A.JB(g*3.14159/180,A.AK(B.a1,c8.aFr(e,44),f,c9,c9,!0)),c9))}if(a7)i.push(A.y(A.a([A.t(c9,c9,B.m,B.aD,c9,c9,c9,1,c9,c9,c9,c9,c9,72),B.aN,A.c("Authorized",c9,c9,c9,c9,c9,c8.Kl(B.ee,7.5),c9,c9,c9)],s),B.k,c9,B.f,B.C,0,B.o))
B.h.B(j,A.a([B.D,new A.cL(B.j4,c9,B.bd,B.y,i,c9)],s))}b8.push(new A.Q(B.bG,A.y(A.a([b9,t,v,B.M,k,B.M,A.r(j,B.f5,B.aB,B.i,0,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),c9))
w=A.bP(new A.Q(B.bG,A.y(A.a([w,B.af,A.t(c9,A.j_(b7,new A.cL(B.c_,c9,B.bd,B.y,b8,c9),B.c0),B.m,c9,c9,new A.u(B.B,c9,b4,b3,b6,c9,B.p),c9,c9,c9,c9,c9,c9,c9,1/0)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(a8,new A.aL(b2,1.4,B.V,-1)))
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
f=A.t(c9,A.X(D.aUA,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(f,c9,c9,e,c9,c9,B.p),c9,c9,c9,c9,B.aR,c9,c9,c9)
e=d3.ok
a1=e.w
a2=a1==null
a3=A.c("Layout & Branding Identity",c9,1,B.U,c9,c9,a2?c9:a1.b2(B.w),c9,c9,c9)
a5=e.Q
a8=a5==null
if(a8)b3=c9
else{b3=t.ry
if(b3==null){b3=t.C
if(b3==null)b3=t.k3}b3=a5.bn(b3)}b3=A.r(A.a([f,B.a4,A.G(A.y(A.a([a3,A.c("Receipt architecture, paper standard and brand accent",c9,2,B.U,c9,c9,b3,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
a3=t.RG
f=a3==null
b4=(f?t.k2:a3).k(0.4)
b6=A.i(12)
if(j){b7=t.C
if(b7==null)b7=t.k3}else b7=k
b7=A.a_(b7.k(0.7),1)
b8=g?t.b:h
b9=A.i(10)
b8=A.t(c9,A.X(B.d1,a0?t.c:d,c9,c9,c9,22),B.m,c9,c9,new A.u(b8,c9,c9,b9,c9,c9,B.p),c9,c9,c9,c9,B.cg,c9,c9,c9)
e=e.x
b9=e==null
c0=A.G(A.c("Modern Business Standard",c9,1,B.U,c9,c9,b9?c9:e.b2(B.w),c9,c9,c9),1,c9)
c1=B.W.k(0.15)
c2=A.i(10)
c2=A.r(A.a([c0,B.D,A.t(c9,D.d8y,B.m,c9,c9,new A.u(c1,c9,A.a_(B.W.k(0.35),1),c2,c9,c9,B.p),c9,c9,c9,c9,B.h7,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
if(a8)c0=c9
else{c0=t.rx
c0=a5.p8(c0==null?t.k3:c0,1.35)}b6=A.t(c9,A.r(A.a([b8,B.a4,A.G(A.y(A.a([c2,B.aE,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",c9,c9,c9,c9,c9,c0,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9),B.m,c9,c9,new A.u(b4,c9,b7,b6,c9,c9,B.p),c9,c9,c9,c9,B.bG,c9,c9,c9)
b4=A.c("Receipt Number Prefix & Series",c9,c9,c9,c9,c9,b9?c9:e.b2(B.w),c9,c9,c9)
b7=B.c.n(d6.a.a)
if(b7.length===0)b7="REC"
d6=A.bx(c9,B.ac,!1,c9,!0,B.y,c9,A.bB(),d6,c9,c9,c9,c9,c9,2,A.c7(c9,B.T,c9,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,"Sample: "+A.dAD(1,b7,c8.k1?A.bBn(new A.ae(Date.now(),0,!1)):B.j.p(A.ba(new A.ae(Date.now(),0,!1))))+" (GST 16-char compliant)",c9,c9,c9,c9,"e.g. REC, INV, CC",c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,!0,!1,c9,B.uH,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9),B.F,!0,c9,!0,c9,!1,c9,B.as,c9,c9,c9,c9,c9,c9,6,c9,1,c9,c9,!1,"\u2022",c9,new C.cD8(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.a6,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.N,c9,B.ne,c9,c9,c9,c9)
b7=c8.k1?"Resets sequence to 0001 each Apr 1 ("+A.bBn(new A.ae(Date.now(),0,!1))+")":"Uses calendar year ("+A.ba(new A.ae(Date.now(),0,!1))+")"
b8=t.rx
b7=A.mr(c9,B.a8,c9,new C.cD9(c8),c9,A.c(b7,c9,c9,c9,c9,c9,A.A(c9,c9,b8==null?t.k3:b8,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),D.dep,c8.k1)
b8=c8.id
c0=b8?c9:new C.cDk(c8,d8)
c1=b8?B.kF:D.aZ7
c0=A.bV(c1,A.c(b8?"Syncing Counter...":"Repair Legacy Names & Sync Counter",c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)
b8=A.c("Receipt Brand Accent Color",c9,c9,c9,c9,c9,b9?c9:e.b2(B.w),c9,c9,c9)
c1=A.Y(new A.U(A.a([B.lu,B.kh,B.fg,B.bD,B.h1,B.qH,B.Wl,B.Ji],y.O),new C.cDp(c8),y.E),y.l)
c1.push(B.aw)
c2=f?t.k2:a3
c3=A.i(20)
if(j){c4=t.C
if(c4==null)c4=t.k3}else c4=k
c4=A.a_(c4,1)
c5=c8.fx
c1.push(A.fl(c9,A.t(c9,A.r(A.a([A.X(B.xJ,c5,c9,c9,c9,16),B.ao,A.c("#"+B.c.bp(B.c.eh(B.j.io(c5.T(),16),8,"0"),2).toUpperCase(),c9,c9,c9,c9,c9,B.cc,c9,c9,c9)],s),B.k,B.f,B.C,0,c9,c9),B.m,c9,c9,new A.u(c2,c9,c4,c3,c9,c9,B.p),c9,c9,c9,c9,B.cv,c9,c9,c9),B.F,!1,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,new C.cDq(c8,d8),c9,c9,c9,c9,c9,c9,!1,B.ci))
c1=A.bO(A.r(c1,B.k,B.f,B.i,0,c9,c9),c9,B.F,c9,c9,c9,c9,B.aj)
c2=A.c("Receipt Typography & Font",c9,c9,c9,c9,c9,b9?c9:e.b2(B.w),c9,c9,c9)
c3=B.ajV.geY()
i=A.bP(new A.Q(B.eG,A.y(A.a([b3,B.f0,b6,B.R,b4,B.M,d6,b7,new A.eS(B.cX,c9,c9,c0,c9),B.R,b8,B.M,c1,B.R,c2,B.M,A.bE(B.O,c3.f_(c3,new C.cDr(c8),y.Q).dZ(0),B.aU,B.O,8,8)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aL(i,1,B.V,-1)))
v=A.i(16)
if(j){d6=t.C
if(d6==null)d6=t.k3}else d6=k
d6=d6.k(0.6)
b3=g?t.b:h
b4=A.i(10)
b3=A.t(c9,A.X(B.iw,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(b3,c9,c9,b4,c9,c9,B.p),c9,c9,c9,c9,B.aR,c9,c9,c9)
b4=A.c("Official Stamp & Watermark",c9,c9,c9,c9,c9,a2?c9:a1.b2(B.w),c9,c9,c9)
if(a8)b6=c9
else{b6=t.ry
if(b6==null){b6=t.C
if(b6==null)b6=t.k3}b6=a5.bn(b6)}b6=A.r(A.a([A.r(A.a([b3,B.a4,A.G(A.y(A.a([b4,A.c("Anti-counterfeiting security and authentication",c9,c9,B.U,c9,c9,b6,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9),A.DP(c9,c9,c9,c9,!1,B.F,c9,c9,c9,c9,c9,c9,new C.cDs(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.at)],s),B.k,B.aB,B.i,0,c9,c9)
b3=c8.k2?c9:c8.gaFb()
b4=A.i(10)
b7=c8.as
b8=A.a_(b7!=null&&b7.length!==0?t.b.k(0.5):B.bM,1.5)
c0=A.i(10)
c1=A.a([],s)
b7=c8.as
if(b7!=null&&b7.length!==0){b7=B.l.a5(c8.ay*0.85,0.55,1.15)
c2=c8.ax
c3=c8.as
c3.toString
c1.push(new A.Q(B.fn,A.AK(B.a1,A.JB(c2*3.14159/180,A.Cz(c3,B.k9,c9,c9)),b7,c9,c9,!0),c9))}else c1.push(D.aCZ)
b7=t.b
c1.push(A.ec(4,A.t(c9,D.a16,B.m,c9,c9,new A.u(b7,c9,c9,c9,c9,c9,B.at),c9,c9,c9,c9,B.io,c9,c9,c9),c9,c9,c9,4,c9,c9))
b3=A.kV(A.be(!1,b4,!0,A.t(c9,new A.cL(B.a1,c9,B.bd,B.y,c1,c9),B.m,c9,c9,new A.u(B.hl,c9,b8,c0,c9,c9,B.p),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b3,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or change stamp image",c9,c9,c9,c9,c9,c9)
b4=c8.k2
b8=b4?c9:c8.gaFb()
b4=b4?B.jq:D.b1q
c0=c8.as
b4=A.a([A.bV(b4,A.c(c0!=null&&c0.length!==0?"Change Stamp":"Upload Official Stamp",c9,c9,c9,c9,c9,c9,c9,c9,c9),b8,c9)],s)
b8=c8.as
if(b8!=null&&b8.length!==0)B.h.B(b4,A.a([B.aE,A.bE(B.O,A.a([A.dQ(E.Np,D.atU,c8.k2?c9:new C.cDt(c8,d8),c9),A.dQ(B.a0b,D.dkd,new C.cDu(c8),c9)],s),B.aU,B.O,4,8)],s))
b4.push(B.aN)
b8=c8.as
b4.push(A.c(b8!=null&&b8.length!==0?"Stamp will appear rotated "+B.l.M(c8.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",c9,c9,c9,c9,c9,B.kJ,c9,c9,c9))
b3=A.a([b6,B.ab,A.r(A.a([b3,B.dG,A.G(A.y(b4,B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9)],s)
if(c8.at){b4=g?b7:h
b6=A.i(6)
b8=B.l.M(c8.ax)
b4=A.r(A.a([D.d2b,B.cm,A.t(c9,A.c(""+b8+"\xb0",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b4,c9,c9,b6,c9,c9,B.p),c9,c9,c9,c9,B.fQ,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a5(c8.ax,-45,45)
b6=A.aFI(90,""+B.l.M(c8.ax)+"\xb0",45,-45,new C.cDv(c8),b6)
b8=A.a([D.d6_,B.aw],s)
for(c6=0;c6<4;++c6){c7=D.c03[c6]
b8.push(new A.Q(B.mA,A.eN(c9,c9,c9,A.c(c7.b,c9,c9,c9,c9,c9,B.c5,c9,c9,c9),c9,c9,new C.cDa(c8,c7),c9,Math.abs(c8.ax-c7.a)<1,c9,c9,B.ad),c9))}b8=A.bO(A.r(b8,B.k,B.f,B.i,0,c9,c9),c9,B.F,c9,c9,c9,c9,B.aj)
c0=g?b7:h
c1=A.i(6)
c2=B.l.M(c8.ay*100)
c0=A.r(A.a([D.dp_,B.cm,A.t(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(c0,c9,c9,c1,c9,c9,B.p),c9,c9,c9,c9,B.fQ,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a5(c8.ay,0.6,1.6)
B.h.B(b3,A.a([B.ab,b4,b6,b8,B.af,c0,A.aFI(10,""+B.l.M(c8.ay*100)+"%",1.6,0.6,new C.cDb(c8),c1)],s))}b3.push(D.aJ8)
b3.push(A.r(A.a([A.r(A.a([A.X(B.a_p,b7,c9,c9,c9,18),B.D,D.d6Z],s),B.k,B.f,B.i,0,c9,c9),A.DP(c9,c9,c9,c9,!1,B.F,c9,c9,c9,c9,c9,c9,new C.cDc(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.CW)],s),B.k,B.aB,B.i,0,c9,c9))
b3.push(B.aE)
b3.push(D.ddR)
if(c8.CW){b4=c8.k3?c9:c8.gaFc()
b6=A.i(10)
b8=x.length!==0
c0=A.a_(b8?b7.k(0.5):B.bM,1.5)
c1=A.i(10)
c2=A.a([],s)
if(b8){c3=A.i(9)
c4=B.l.a5(c8.cx*4,0.25,1)
c2.push(A.j_(c3,A.mS(A.Cz(x,B.k9,c9,c9),c4),B.c0))}else c2.push(D.aCx)
c2.push(A.ec(4,A.t(c9,D.a16,B.m,c9,c9,new A.u(b7,c9,c9,c9,c9,c9,B.at),c9,c9,c9,c9,B.io,c9,c9,c9),c9,c9,c9,4,c9,c9))
b4=A.kV(A.be(!1,b6,!0,A.t(c9,new A.cL(B.a1,c9,B.bd,B.y,c2,c9),B.m,c9,c9,new A.u(B.hl,c9,c0,c1,c9,c9,B.p),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b4,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or select watermark logo",c9,c9,c9,c9,c9,c9)
b6=c8.k3
c0=b6?c9:c8.gaFc()
b6=b6?B.jq:B.y7
c1=c8.ch
if(c1!=null&&c1.length!==0)c1="Change Watermark Logo"
else c1=d7.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c0=A.a([A.bV(b6,A.c(c1,c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)],s)
if(b8){b6=A.a([],s)
if(B.c.aL(x,"data:"))b6.push(A.dQ(E.Np,D.atU,c8.k3?c9:new C.cDd(c8,x,d8),c9))
b8=c8.ch
if(b8!=null&&b8.length!==0)b6.push(A.dQ(D.aVk,D.d9X,new C.cDe(c8),c9))
B.h.B(c0,A.a([B.aE,A.bE(B.O,b6,B.aU,B.O,4,8)],s))}c0.push(B.aN)
b6=c8.ch
b8=b6!=null
if(b8&&b6.length!==0)c1="Custom watermark logo active"
else c1=d7.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(b8&&b6.length!==0)b6=A.J(d8).ax.a===B.av?B.hY:B.c9
else if(d7.length!==0)b6=A.J(d8).ax.a===B.av?B.tF:B.kU
else b6=A.J(d8).ax.a===B.av?B.oP:B.h4
c0.push(A.c(c1,c9,c9,c9,c9,c9,A.A(c9,c9,b6,c9,c9,c9,c9,c9,c9,c9,c9,11,c9,c9,B.aZ,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9))
c0=A.r(A.a([b4,B.dG,A.G(A.y(c0,B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
b4=g?b7:h
b6=A.i(6)
b8=B.l.M(c8.cx*100)
b4=A.r(A.a([D.d9C,B.cm,A.t(c9,A.c(""+b8+"%",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b4,c9,c9,b6,c9,c9,B.p),c9,c9,c9,c9,B.fQ,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a5(c8.cx,0.02,0.3)
b6=A.aFI(28,""+B.l.M(c8.cx*100)+"%",0.3,0.02,new C.cDf(c8),b6)
b8=g?b7:h
c1=A.i(6)
c2=B.l.M(c8.cy*100)
b8=A.r(A.a([D.dmV,B.cm,A.t(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b8,c9,c9,c1,c9,c9,B.p),c9,c9,c9,c9,B.fQ,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a5(c8.cy,0.4,1)
B.h.B(b3,A.a([B.ab,c0,B.ab,b4,b6,D.czY,b8,A.aFI(12,""+B.l.M(c8.cy*100)+"%",1,0.4,new C.cDg(c8),c1)],s))}d6=A.bP(new A.Q(B.eG,A.y(b3,B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aL(d6,1,B.V,-1)))
v=A.i(16)
if(j){k=t.C
if(k==null)k=t.k3}k=k.k(0.6)
j=g?b7:h
h=A.i(10)
j=A.t(c9,A.X(D.aSR,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(j,c9,c9,h,c9,c9,B.p),c9,c9,c9,c9,B.aR,c9,c9,c9)
h=A.c("Receipt Details & Policies",c9,c9,c9,c9,c9,a2?c9:a1.b2(B.w),c9,c9,c9)
if(a8)g=c9
else{g=t.ry
if(g==null){g=t.C
if(g==null)g=t.k3}g=a5.bn(g)}g=A.r(A.a([j,B.a4,A.G(A.y(A.a([h,A.c("Display toggles, student code of conduct and footer",c9,c9,B.U,c9,c9,g,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
h=u.h(0,d1)
j=A.fj(B.a8,!0,new C.cDh(c8),c9,D.dby,D.d7K,h!==!1)
h=u.h(0,"Terms")
h=A.fj(B.a8,!0,new C.cDi(c8),c9,D.dcI,D.d4n,h!==!1)
d=u.h(0,d2)
d=A.fj(B.a8,!0,new C.cDj(c8),c9,D.dgh,D.dnN,d!==!1)
a0=u.h(0,"Logo")
a0=A.fj(B.a8,!0,new C.cDl(c8),c9,D.d36,D.d7z,a0!==!1)
u=u.h(0,"Contact")
u=A.fj(B.a8,!0,new C.cDm(c8),c9,D.doM,D.d2a,u!==!1)
a1=A.c("Custom Terms & Policies (Optional)",c9,c9,c9,c9,c9,b9?c9:e.b2(B.w),c9,c9,c9)
a2=A.bx(c9,B.ac,!1,c9,!0,B.y,c9,A.bB(),c8.y,c9,c9,c9,c9,c9,2,D.b8F,B.F,!0,c9,!0,c9,!1,c9,B.as,c9,c9,c9,c9,c9,c9,c9,c9,4,c9,c9,!1,"\u2022",c9,new C.cDn(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.a6,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.N,c9,B.P,c9,c9,c9,c9)
v=A.bP(new A.Q(B.eG,A.y(A.a([g,B.ab,j,h,d,a0,u,B.eE,a1,B.aE,D.dlQ,B.M,a2,B.R,A.c("Receipt Footer Note",c9,c9,c9,c9,c9,b9?c9:e.b2(B.w),c9,c9,c9),B.M,A.c2(c9,!1,c9,a6,D.b9q,c9,!1,c9,c9,c9,c9,c9,c9,2,c9,!1,new C.cDo(c8),c9,c9,c9,!1,c9,c9,B.N,c9,B.P,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aL(k,1,B.V,-1)))
u=(f?t.k2:a3).k(0.35)
t=A.i(12)
b7=A.X(B.dt,b7,c9,c9,c9,20)
d6=A.aE(new A.cE(B.oJ,A.fv(A.a([w,B.R,i,B.R,d6,B.R,v,B.R,A.bP(new A.Q(B.ay,A.y(A.a([A.r(A.a([b7,B.D,A.c("Where Branding Elements Are Used",c9,c9,c9,c9,c9,b9?c9:e.b2(B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.af,c8.Z5("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),c8.Z5("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),c8.Z5("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),c8.Z5("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,u,c9,c9,c9,new A.aq(t,B.G)),D.cO2],s),c9,c9,B.ay,c9,c9,!1),c9),c9,c9)
w=A.J(d8)
b5=A.a([new A.b4(0,B.ai,B.Y.k(0.08),B.vp,8)],b5)
v=c8.go?c9:c8.gaGT()
u=A.b0(c9,c9,c9,B.k3,c9,new A.aq(A.i(12),B.G),c9,c9,c9)
t=c8.go
s=t?B.iY:B.uG
return A.cn(d4,c9,d6,A.ed(!0,A.t(c9,A.bn(s,A.c(t?"Saving Template...":"Save Template Settings",c9,c9,c9,c9,c9,B.dR,c9,c9,c9),v,u),B.m,c9,c9,new A.u(w.at,c9,c9,c9,b5,c9,B.p),c9,c9,c9,c9,B.nG,c9,c9,c9),!0,!1,B.a8,!0,!0),!1,c9,c9)},
a1m(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.A(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.es1().$1$textStyle(v)
case"poppins":return A.EW().$1$textStyle(v)
case"roboto_mono":return C.es2().$1$textStyle(v)
default:return C.es0().$1$textStyle(v)}},
oI(d,e,f){return this.a1m(d,null,e,null,f)},
byQ(d,e,f){return this.a1m(d,null,e,f,null)},
Kl(d,e){return this.a1m(d,null,e,null,null)},
byR(d,e,f){return this.a1m(null,d,e,null,f)},
aFs(d,e,f){var x=null,w=A.f0(d,x,x)
if(w==null)return A.bj(x,f,f)
return A.mL(B.a1,x,x,new C.cCz(f),B.dO,e,x,f,w,x,x,!1,B.dP,f)},
aFr(d,e){return this.aFs(d,B.k9,e)},
Z5(d,e){var x,w=null,v=this.c
v.toString
v=A.t(w,w,B.m,w,w,new A.u(A.J(v).ax.b,w,w,w,w,w,B.at),w,6,w,D.aLS,w,w,w,6)
x=this.c
x.toString
x=A.J(x)
return new A.Q(B.i_,A.r(A.a([v,A.G(A.aEu(w,w,w,B.hf,w,w,!0,w,A.h8(A.a([A.h8(w,w,w,w,w,w,w,w,w,B.bO,d+": "),A.h8(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.N,w,w,B.cj,B.d8),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["at<~>()","S({background:uv?,backgroundColor:V?,color:V?,decoration:ye?,decorationColor:V?,decorationStyle:Jv?,decorationThickness:am?,fontFeatures:T<Cl>?,fontSize:am?,fontStyle:H0?,fontWeight:nh?,foreground:uv?,height:am?,letterSpacing:am?,locale:lt?,shadows:T<ob>?,textBaseline:we?,textStyle:S?,wordSpacing:am?})","AH(nz)","L(a2?)"])
C.bMx.prototype={
$1(d){var x=this.a
return this.b.$1(C.bMu(x.b,x.a.gOT()))},
$S(){return this.c.i("0/(nz)")}}
C.bMy.prototype={
$1(d){var x=this.a
return C.bMu(x.b,x.a.gOT())},
$S:z+2}
C.brb.prototype={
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
case 3:a6=new a8.xh(a9+b1,B.eL).a7H()
u=5
g=new A.lF(A.hD(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cr(g.F(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.ga_()
p=D.cix[J.o(q,"taskState")]
if(p===B.Rx){a4.c=!0
o=A.d4(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.zA}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.o_("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.K(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a1K()
a0=new C.Oe(d,a0,p,a0)
a2=$.e2()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.as(A.b8("Future already completed"))
f.jJ(A.pe(m,null))}x=12
break}if(p===B.zA){a4.c=!0
a0=A.d4(J.o(q,"snapshot"),f,e)
a1=$.a1K()
j=new C.Oe(d,a0,p,a0)
a0=$.e2()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.GU||p===B.GT||p===B.Rw){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.zA}else a0=!1
x=a0?14:15
break
case 14:k=A.d4(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a1K()
a3=new C.Oe(d,a0,p,a0)
a0=$.e2()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cr(A.iU(j),$async$$0,w)
case 16:case 15:if(p===B.GU){a4.c=!0
f=a4.d
if(f!=null){e=a4.x
e===$&&A.b()
a4=f.a
if((a4.a&30)!==0)A.as(A.b8("Future already completed"))
a4.ou(e)}x=12
break}x=11
break
case 12:s.push(10)
x=9
break
case 8:s=[5]
case 9:u=5
x=17
return A.cr(g.aG(),$async$$0,w)
case 17:x=s.pop()
break
case 10:u=2
x=7
break
case 5:u=4
a7=t.pop()
i=A.af(a7)
h=A.bl(a7)
C.dTi(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cr(null,0,w)
case 2:return A.cr(t.at(-1),1,w)}})
var x=0,w=A.tv($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.tx(w)},
$S:1902}
C.br9.prototype={
$1(d){return d.iM()},
$S:616}
C.bra.prototype={
$1(d){return d.aG()},
$S:616}
C.brc.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e6(x,y.i)},
$S:1904}
C.dmO.prototype={
$1(d){return C.ll(d.b,J.o(this.a,d.a))},
$S:179}
C.cCf.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cCg.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cCe.prototype={
$0(){var x,w,v,u,t,s,r,q=null,p=this.a,o=this.b,n=A.P(o.h(0,"prefix"))
if(n==null)n="REC"
p.x.sai(n)
p.k1=J.p(o.h(0,"resetOnFinancialYear"),!0)
n=A.P(o.h(0,"customTerms"))
if(n==null)n=""
p.y.sai(n)
n=A.P(o.h(0,"footerText"))
if(n==null)n="Thank you for your payment! \ud83d\udcda"
p.z.sai(n)
p.as=A.P(o.h(0,"stampUrl"))
n=A.bA(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.bb(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.bb(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.P(o.h(0,"watermarkUrl"))
n=A.bA(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.bb(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a5(n==null?0.08:n,0.02,0.4)
n=A.bb(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a5(n==null?0.88:n,0.1,0.98)
n=A.bb(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.P(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.P(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dA1(A.P(o.h(0,"fontFamily")))
x=A.P(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d6("FF"+x,q,16)
p.fx=A.bv(B.l.a6(w,24)&255,B.l.a6(w,16)&255,B.l.a6(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.e3(n,n.r,n.e,A.D(n).i("e3<1>"));s.F();){r=s.d
if(o.ap(r))n.j(0,r,A.iu(o.h(0,r)))}p.Q=!1},
$S:0}
C.cCl.prototype={
$1(d){var x=null,w=A.a([A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.aYB,x,x,x,x,new C.cCi(d),!1,x,x,x,x,x,x,x,x,D.dei,x,x,x),A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.b6K,x,x,x,x,new C.cCj(d),!1,x,x,x,x,x,x,x,x,B.Ha,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c_(!1,x,x,x,!0,x,x,x,!0,x,x,D.aZ6,x,x,x,x,new C.cCk(v,d),!1,x,x,x,x,x,x,x,x,D.dmA,x,x,x))
return A.ed(!0,A.bE(B.O,w,B.aU,B.O,0,0),!0,!1,B.a8,!0,!0)},
$S:40}
C.cCi.prototype={
$0(){A.a4(this.a,!1).P(B.ji)
return null},
$S:0}
C.cCj.prototype={
$0(){A.a4(this.a,!1).P(B.jU)
return null},
$S:0}
C.cCk.prototype={
$0(){A.a4(this.b,!1).P(null)
var x=this.a
x.t(new C.cCh(x))},
$S:0}
C.cCh.prototype={
$0(){return this.a.as=null},
$S:0}
C.cCm.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cCn.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cCo.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cCu.prototype={
$1(d){var x,w=null,v=A.a([A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.CI,w,w,w,w,new C.cCq(d),!1,w,w,w,w,w,w,w,w,B.S0,w,w,w),A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.y0,w,w,w,w,new C.cCr(d),!1,w,w,w,w,w,w,w,w,D.d1h,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,D.b6o,w,w,w,w,new C.cCs(d),!1,w,w,w,w,w,D.dh0,w,w,D.d3z,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c_(!1,w,w,w,!0,w,w,w,!0,w,w,B.pr,w,w,w,w,new C.cCt(u,d),!1,w,w,w,w,w,w,w,w,D.d65,w,w,w))
return A.ed(!0,A.bE(B.O,v,B.aU,B.O,0,0),!0,!1,B.a8,!0,!0)},
$S:40}
C.cCq.prototype={
$0(){A.a4(this.a,!1).P("gallery")
return null},
$S:0}
C.cCr.prototype={
$0(){A.a4(this.a,!1).P("camera")
return null},
$S:0}
C.cCs.prototype={
$0(){A.a4(this.a,!1).P("use_library_logo")
return null},
$S:0}
C.cCt.prototype={
$0(){A.a4(this.b,!1).P(null)
var x=this.a
x.t(new C.cCp(x))},
$S:0}
C.cCp.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cCv.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cCw.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cCx.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cCy.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cCB.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cCC.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cCA.prototype={
$1(d){return this.aVT(d)},
aVT(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:227}
C.cD7.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.avZ(x)},
$S:1905}
C.cD8.prototype={
$1(d){var x=this.a
return x.t(new C.cD_(x))},
$S:8}
C.cD_.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cD9.prototype={
$1(d){var x=this.a
return x.t(new C.cCZ(x,d))},
$S:2}
C.cCZ.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cDk.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k,j
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:m=s.a
l=m.gN().E($.aA(),y.T)
k=l==null?A.dg():l
m.t(new C.cCX(m))
v=3
p=$.f
o=(p==null?$.f=$.I():p).D("[DEFAULT]")
A.C(o,$.a5(),!0)
p=A.a0(new A.F(o))
x=6
return A.d(new A.nt(p).Dw(k),$async$$0)
case 6:r=e
p=s.b
if(p.e!=null)p.K(y.q).f.a1(A.aQ(null,null,null,B.W,B.a7,B.y,null,A.c("Synced counter to #"+B.c.eh(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.I,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
j=u.pop()
q=A.af(j)
p=s.b
if(p.e!=null)p.K(y.q).f.a1(A.aQ(null,null,null,null,null,B.y,null,A.c("Repair failed: "+A.q(q),null,null,null,null,null,null,null,null,null),null,B.I,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(m.c!=null)m.t(new C.cCY(m))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cCX.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cCY.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cDp.prototype={
$1(d){var x=null,w=this.a,v=A.a_(w.fx.q(0,d)?B.B:B.ap,3),u=w.fx.q(0,d)?A.a([new A.b4(1,B.ai,d.k(0.5),B.a0,8)],y.V):x,t=w.fx.q(0,d)?D.aXK:x
return A.fl(x,A.k9(t,x,B.bm,new A.u(d,x,v,x,u,x,B.at),B.jG,x,36,D.aLB,x,36),B.F,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cCW(w,d),x,x,x,x,x,x,!1,B.ci)},
$S:1906}
C.cCW.prototype={
$0(){var x=this.a
return x.t(new C.cCE(x,this.b))},
$S:0}
C.cCE.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cDq.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b42(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.t(new C.cCV(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cCV.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cDr.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.eN(x,x,x,A.c(d.b,x,x,x,x,x,w.byR(v,12,u?B.w:B.aZ),x,x,x),x,x,new C.cCU(w,d),x,u,x,x,x)},
$S:1907}
C.cCU.prototype={
$1(d){var x=this.a
x.t(new C.cCD(x,this.b))},
$S:2}
C.cCD.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cDs.prototype={
$1(d){var x=this.a
return x.t(new C.cCT(x,d))},
$S:2}
C.cCT.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cDt.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q,p
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:p=u.a
p.t(new C.cCP(p))
try{r=p.as
r.toString
t=A.dz7(r,225)
p.t(new C.cCQ(p,t))
if(p.c!=null)u.b.K(y.q).f.a1(D.cOB)}catch(o){s=A.af(o)
if(p.c!=null)u.b.K(y.q).f.a1(A.aQ(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.I,null,null,null,null,null,null,null,null,null,null))}finally{if(p.c!=null)p.t(new C.cCR(p))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cCP.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cCQ.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cCR.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cDu.prototype={
$0(){var x=this.a
return x.t(new C.cCO(x))},
$S:0}
C.cCO.prototype={
$0(){return this.a.as=null},
$S:0}
C.cDv.prototype={
$1(d){var x=this.a
return x.t(new C.cCN(x,d))},
$S:75}
C.cCN.prototype={
$0(){return this.a.ax=A.yG(B.l.O(this.b,1))},
$S:0}
C.cDa.prototype={
$1(d){var x=this.a
return x.t(new C.cCM(x,this.b))},
$S:2}
C.cCM.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cDb.prototype={
$1(d){var x=this.a
return x.t(new C.cCL(x,d))},
$S:75}
C.cCL.prototype={
$0(){return this.a.ay=A.yG(B.l.O(this.b,2))},
$S:0}
C.cDc.prototype={
$1(d){var x=this.a
return x.t(new C.cCK(x,d))},
$S:2}
C.cCK.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cDd.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.t(new C.cD6(q))
try{t=A.dz7(u.b,225)
q.t(new C.cCI(q,t))
if(q.c!=null)u.c.K(y.q).f.a1(D.cQy)}catch(p){s=A.af(p)
if(q.c!=null)u.c.K(y.q).f.a1(A.aQ(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.I,null,null,null,null,null,null,null,null,null,null))}finally{if(q.c!=null)q.t(new C.cCJ(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cD6.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cCI.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cCJ.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cDe.prototype={
$0(){var x=this.a
return x.t(new C.cD5(x))},
$S:0}
C.cD5.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cDf.prototype={
$1(d){var x=this.a
return x.t(new C.cD4(x,d))},
$S:75}
C.cD4.prototype={
$0(){return this.a.cx=A.yG(B.l.O(this.b,2))},
$S:0}
C.cDg.prototype={
$1(d){var x=this.a
return x.t(new C.cD3(x,d))},
$S:75}
C.cD3.prototype={
$0(){return this.a.cy=A.yG(B.l.O(this.b,2))},
$S:0}
C.cDh.prototype={
$1(d){var x=this.a
return x.t(new C.cD2(x,d))},
$S:2}
C.cD2.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cDi.prototype={
$1(d){var x=this.a
return x.t(new C.cD1(x,d))},
$S:2}
C.cD1.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cDj.prototype={
$1(d){var x=this.a
return x.t(new C.cD0(x,d))},
$S:2}
C.cD0.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cDl.prototype={
$1(d){var x=this.a
return x.t(new C.cCS(x,d))},
$S:2}
C.cCS.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cDm.prototype={
$1(d){var x=this.a
return x.t(new C.cCH(x,d))},
$S:2}
C.cCH.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cDn.prototype={
$1(d){var x=this.a
return x.t(new C.cCG(x))},
$S:8}
C.cCG.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cDo.prototype={
$1(d){var x=this.a
return x.t(new C.cCF(x))},
$S:8}
C.cCF.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cCz.prototype={
$3(d,e,f){var x=this.a
return A.bj(null,x,x)},
$S:1908};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"erG","EJ",3)
var u
w(u=C.ajR.prototype,"gaFb","Fl",0)
w(u,"gaFc","Fm",0)
w(u,"gaGT","KD",0)
w(u,"gbyS","Ry",0)
v(C,"es0",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hT",function(){var t=null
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
return C.hT(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hT(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hT(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hT(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"es1",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hU",function(){var t=null
return C.hU(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hU(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hU(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hU(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hU(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hU(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hU(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hU(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hU(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hU(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hU(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hU(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hU(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hU(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hU(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hU(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hU(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hU(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"es2",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hZ",function(){var t=null
return C.hZ(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hZ(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hZ(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hZ(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hZ(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hZ(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hZ(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hZ(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hZ(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hZ(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hZ(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hZ(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hZ(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hZ(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hZ(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hZ(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hZ(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hZ(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.UJ,A.avH)
w(A.a2,[C.aau,C.aGO,C.AH,C.NL,C.Hu,C.Vw,C.a72,C.VB,C.a78,C.a73,C.bg5])
w(A.nU,[C.bMx,C.bMy,C.br9,C.bra,C.brc,C.dmO,C.cCl,C.cCu,C.cCA,C.cD8,C.cD9,C.cDp,C.cDr,C.cCU,C.cDs,C.cDv,C.cDa,C.cDb,C.cDc,C.cDf,C.cDg,C.cDh,C.cDi,C.cDj,C.cDl,C.cDm,C.cDn,C.cDo,C.cCz])
x(C.aHw,C.aGO)
x(C.a8d,A.avK)
x(C.aAN,A.xY)
x(C.br8,A.aGP)
w(A.rq,[C.brb,C.cCf,C.cCg,C.cCe,C.cCi,C.cCj,C.cCk,C.cCh,C.cCm,C.cCn,C.cCo,C.cCq,C.cCr,C.cCs,C.cCt,C.cCp,C.cCv,C.cCw,C.cCx,C.cCy,C.cCB,C.cCC,C.cD_,C.cCZ,C.cDk,C.cCX,C.cCY,C.cCW,C.cCE,C.cDq,C.cCV,C.cCD,C.cCT,C.cDt,C.cCP,C.cCQ,C.cCR,C.cDu,C.cCO,C.cCN,C.cCM,C.cCL,C.cCK,C.cDd,C.cD6,C.cCI,C.cCJ,C.cDe,C.cD5,C.cD4,C.cD3,C.cD2,C.cD1,C.cD0,C.cCS,C.cCH,C.cCG,C.cCF])
x(C.bqY,C.br8)
x(C.Oe,A.nz)
x(C.zM,A.Eh)
x(C.cyv,A.YA)
x(C.Iu,A.rs)
x(C.ajR,A.qi)
x(C.cD7,A.rr)})()
A.Bc(b.typeUniverse,JSON.parse('{"aGO":{"at":["AH"]},"aHw":{"at":["AH"]},"aAN":{"xY":[]},"Oe":{"nz":[]},"Iu":{"ak":[],"w":[]},"ajR":{"ap":["Iu"]}}'))
var y=(function rtii(){var x=A.aC
return{J:x("ot"),P:x("cy<fg?>"),U:x("cy<ab<e,@>?>"),I:x("io<a2?>"),Q:x("qf"),L:x("cl"),r:x("bY"),D:x("l8"),g:x("NB"),Y:x("zM"),V:x("a6<b4>"),O:x("a6<V>"),R:x("a6<mj>"),p:x("a6<w>"),j:x("T<@>"),W:x("T<a2?>"),f:x("ab<@,@>"),E:x("U<V,w>"),K:x("a2"),N:x("e"),h:x("AH"),i:x("nz"),F:x("el"),l:x("w"),M:x("bL<nz>"),u:x("aT<nz>"),q:x("r9"),y:x("lF<@>"),v:x("a8"),z:x("@"),S:x("Vw?"),w:x("Hu?"),A:x("T<a2?>?"),n:x("ab<a2?,a2?>?"),X:x("a2?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.UW=new C.cyv()
D.b_a=new A.z(B.y_,36,B.aO,null,null,null)
D.aCx=new A.db(B.a1,null,null,D.b_a,null)
D.b0T=new A.z(B.a__,36,B.aO,null,null,null)
D.aCZ=new A.db(B.a1,null,null,D.b0T,null)
D.aJ8=new A.lN(28,null,null,null,null,null)
D.aLB=new A.ai(0,0,10,0)
D.aLS=new A.ai(0,5,8,0)
D.aSR=new A.a3(62848,"MaterialIcons",null,!1)
D.aUA=new A.a3(983528,"MaterialIcons",null,!1)
D.aVk=new A.z(B.pk,16,B.bv,null,null,null)
D.aXK=new A.z(B.nX,18,B.B,null,null,null)
D.aRj=new A.a3(57648,"MaterialIcons",null,!1)
D.aYB=new A.z(D.aRj,null,null,null,null,null)
D.aZ6=new A.z(B.LZ,null,B.a5,null,null,null)
D.aZ7=new A.z(B.un,18,null,null,null,null)
D.a16=new A.z(B.M_,10,B.B,null,null,null)
D.b1q=new A.z(B.a_J,null,null,null,null,null)
D.b6o=new A.z(B.us,null,B.bv,null,null,null)
D.aRL=new A.a3(58554,"MaterialIcons",null,!1)
D.b6K=new A.z(D.aRL,null,null,null,null,null)
D.b8F=new A.aV(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.aRx=new A.a3(58044,"MaterialIcons",null,!1)
D.aXF=new A.z(D.aRx,null,null,null,null,null)
D.b9q=new A.aV(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aXF,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.baB=new C.zM(0,"paused")
D.baC=new C.zM(1,"running")
D.baD=new C.zM(2,"success")
D.baE=new C.zM(3,"canceled")
D.baF=new C.zM(4,"error")
D.bYQ=x([D.baB,D.baC,D.baD,D.baE,D.baF],A.aC("a6<zM>"))
D.cHP=new A.bh(-12,"-12\xb0 (Authentic)")
D.cHM=new A.bh(0,"0\xb0 (Straight)")
D.cHr=new A.bh(-20,"-20\xb0 (Tilt)")
D.cHg=new A.bh(12,"+12\xb0 (Right)")
D.c03=x([D.cHP,D.cHM,D.cHr,D.cHg],A.aC("a6<+(am,e)>"))
D.cix=x([B.Rw,B.GT,B.GU,B.zA,B.Rx],A.aC("a6<DR>"))
D.aNK=new A.ai(4,0,0,8)
D.dcZ=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.kJ,null,null,null,null,null,null,null,null)
D.czY=new A.Q(D.aNK,D.dcZ,null)
D.cO2=new A.cS(null,120,null,null)
D.d55=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cOB=new A.bK(D.d55,B.W,null,null,null,null,null,null,null,null,null,null,null,B.I,!1,null,null,null,B.y,null)
D.dm9=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cP2=new A.bK(D.dm9,B.W,null,null,null,null,null,null,B.a7,null,null,null,null,B.I,!1,null,null,null,B.y,null)
D.dlp=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cQy=new A.bK(D.dlp,B.W,null,null,null,null,null,null,null,null,null,null,null,B.I,!1,null,null,null,B.y,null)
D.d1h=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d2a=new A.h("Show Helpline & Email",null,B.i9,null,null,null,null,null,null,null,null)
D.d2b=new A.h("Stamp Rotation Angle",null,B.iC,null,null,null,null,null,null,null,null)
D.d36=new A.h("Renders transparent high-res logo alongside title",null,B.cN,null,null,null,null,null,null,null,null)
D.d3z=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d4n=new A.h("Show Terms & Conditions",null,B.i9,null,null,null,null,null,null,null,null)
D.d6_=new A.h("Presets: ",null,B.q8,null,null,null,null,null,null,null,null)
D.d65=new A.h("Remove Custom Watermark",null,B.ju,null,null,null,null,null,null,null,null)
D.d6Z=new A.h("Background Watermark Logo",null,B.fX,null,null,null,null,null,null,null,null)
D.d7z=new A.h("Show Library Logo in Header",null,B.i9,null,null,null,null,null,null,null,null)
D.d7K=new A.h("Show Allocated Seat & Hall",null,B.i9,null,null,null,null,null,null,null,null)
D.d8y=new A.h("A4 Full Sheet",null,B.H3,null,null,null,null,null,null,null,null)
D.d9C=new A.h("Watermark Faintness / Opacity",null,B.iC,null,null,null,null,null,null,null,null)
D.cUm=new A.S(!0,B.bv,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.d9X=new A.h("Revert to Main Logo",null,D.cUm,null,null,null,null,null,null,null,null)
D.dby=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cN,null,null,null,null,null,null,null,null)
D.dcI=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cN,null,null,null,null,null,null,null,null)
D.ddR=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.eb,null,null,null,null,null,null,null,null)
D.dei=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.dep=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.i9,null,null,null,null,null,null,null,null)
D.dgh=new A.h("Includes authorized signature line below the official seal",null,B.cN,null,null,null,null,null,null,null,null)
D.dh0=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dhS=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.atU=new A.h("Auto-Remove Paper Background",null,B.bJ,null,null,null,null,null,null,null,null)
D.dkd=new A.h("Remove Stamp",null,B.RW,null,null,null,null,null,null,null,null)
D.dlQ=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.q8,null,null,null,null,null,null,null,null)
D.dmA=new A.h("Remove Stamp",null,B.ju,null,null,null,null,null,null,null,null)
D.dmV=new A.h("Watermark Size / Coverage",null,B.iC,null,null,null,null,null,null,null,null)
D.dnN=new A.h("Show Authorized Signatory Line",null,B.i9,null,null,null,null,null,null,null,null)
D.doM=new A.h("Prints official helpline and reception email under title",null,B.cN,null,null,null,null,null,null,null,null)
D.dp_=new A.h("Stamp Size / Scale",null,B.iC,null,null,null,null,null,null,null,null)
D.dr7=A.ce("UJ")
D.drw=A.ce("aau")
D.drE=A.ce("AH")})();(function staticFields(){$.dyD=A.H(y.N,A.aC("UJ"))
$.e9G=A.H(y.N,A.aC("a8d"))
$.dLH=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eza","dEP",()=>new C.bg5(B.c.gcf("")?".":""))})()};
(a=>{a["usFaQzeI86eefcl+2QZrvdwE+LE="]=a.current})($__dart_deferred_initializers__);