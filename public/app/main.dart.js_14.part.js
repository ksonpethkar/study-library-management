((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
e66(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.dRQ("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.dRQ("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.d.aO(s,"gs://"))w=B.d.ih(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dxA.aq(v)){t=$.dxA.h(0,v)
t.toString
return t}u=new C.UG(d,w,t,"plugins.flutter.io/firebase_storage")
$.dxA.j(0,v,u)
return u},
dRQ(d){throw A.v(A.e5Z("no-bucket",d,"firebase_storage",null))},
aaq(d,e){A.C(e,$.dv9(),!0)
return new C.aap(e,d)},
bM2(d,e){A.C(e,$.a1G(),!0)
return new C.AE(e,d)},
UG:function UG(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
aap:function aap(d,e){this.a=d
this.b=e},
aGE:function aGE(){},
bM5:function bM5(d,e,f){this.a=d
this.b=e
this.c=f},
bM6:function bM6(d){this.a=d},
aHm:function aHm(d,e){this.a=d
this.b=e},
AE:function AE(d,e){this.a=d
this.b=e},
e8E(d){return new C.Vy(d.a,d.b,d.c,d.d,d.e,d.f)},
a88:function a88(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dKJ(d,e){var x=A.dza(e),w=$.dv9()
x=new C.aAG(x,d)
$.e2().j(0,x,w)
return x},
aAG:function aAG(d,e){this.a=d
this.b=e},
e8G(d,e,f,g,h){var x,w,v=e.b
v=$.dDM().a7I(new C.NK(e.ghq().a.a,null,v),new C.Hs(v,f,"putData"),g,C.e8E(h),d)
x=$.dvb()
w=new C.bqI(v,e)
$.e2().j(0,w,x)
w.b71(d,e,f,v)
return w},
bqT:function bqT(){},
bqW:function bqW(d,e){this.a=d
this.b=e},
bqU:function bqU(){},
bqV:function bqV(){},
bqX:function bqX(d){this.a=d},
bqI:function bqI(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
e8I(d,e,f){var x=$.a1G(),w=new C.Od(d,f,e,f)
$.e2().j(0,w,x)
return w},
Od:function Od(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
dQU(d,e,f){var x,w,v,u=null
if(d==null)throw A.v(A.mT("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aS(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bd(w)
v=A.P(x.h(d,1))
throw A.v(A.mT(w,x.h(d,2),v,u))}else if(x.gcs(d)&&x.h(d,0)==null)throw A.v(A.mT("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.dm(d)},
ll(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.a9(d)===J.a9(e)&&A.ND(d,0,y.z).hd(0,new C.dlT(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gH(d)!==e.gH(e))return!1
for(x=d.geY(),x=x.gad(x);x.F();){w=x.gZ()
u=e.geY()
u=u.gad(u)
t=w.a
for(;;){if(!u.F()){v=!1
break}s=u.gZ()
if(C.ll(t,s.a))if(C.ll(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
EF(d){var x,w,v
if(y.j.b(d))return A.bq(J.eX(d,C.eqB(),y.X))
if(y.f.b(d)){for(x=d.geY(),x=x.gad(x),w=0;x.F();){v=x.gZ()
w+=(C.EF(v.a)*31^C.EF(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gJ(9221120237041091e3)
if(x&&d===0)return B.j.gJ(0)
return J.aJ(d)},
dlT:function dlT(d){this.a=d},
zJ:function zJ(d,e){this.a=d
this.b=e},
NK:function NK(d,e,f){this.a=d
this.b=e
this.c=f},
Hs:function Hs(d,e,f){this.a=d
this.b=e
this.c=f},
Vt:function Vt(d){this.a=d},
a6Y:function a6Y(d,e){this.a=d
this.b=e},
Vy:function Vy(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a73:function a73(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a6Z:function a6Z(d,e,f){this.a=d
this.b=e
this.c=f},
cxL:function cxL(){},
bfT:function bfT(d){this.b=d},
ebp(){return new C.Is(null)},
Is:function Is(d){this.a=d},
ajM:function ajM(d,e,f,g,h){var _=this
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
cBv:function cBv(d){this.a=d},
cBw:function cBw(d){this.a=d},
cBu:function cBu(d,e){this.a=d
this.b=e},
cBB:function cBB(d){this.a=d},
cBy:function cBy(d){this.a=d},
cBz:function cBz(d){this.a=d},
cBA:function cBA(d,e){this.a=d
this.b=e},
cBx:function cBx(d){this.a=d},
cBC:function cBC(d){this.a=d},
cBD:function cBD(d,e){this.a=d
this.b=e},
cBE:function cBE(d){this.a=d},
cBK:function cBK(d,e){this.a=d
this.b=e},
cBG:function cBG(d){this.a=d},
cBH:function cBH(d){this.a=d},
cBI:function cBI(d){this.a=d},
cBJ:function cBJ(d,e){this.a=d
this.b=e},
cBF:function cBF(d){this.a=d},
cBL:function cBL(d,e){this.a=d
this.b=e},
cBM:function cBM(d){this.a=d},
cBN:function cBN(d,e){this.a=d
this.b=e},
cBO:function cBO(d){this.a=d},
cBR:function cBR(d){this.a=d},
cBS:function cBS(d){this.a=d},
cBQ:function cBQ(d){this.a=d},
cCn:function cCn(d){this.a=d},
cCo:function cCo(d){this.a=d},
cCf:function cCf(d){this.a=d},
cCp:function cCp(d){this.a=d},
cCe:function cCe(d,e){this.a=d
this.b=e},
cCA:function cCA(d,e){this.a=d
this.b=e},
cCc:function cCc(d){this.a=d},
cCd:function cCd(d){this.a=d},
cCF:function cCF(d){this.a=d},
cCb:function cCb(d,e){this.a=d
this.b=e},
cBU:function cBU(d,e){this.a=d
this.b=e},
cCG:function cCG(d,e){this.a=d
this.b=e},
cCa:function cCa(d,e){this.a=d
this.b=e},
cCH:function cCH(d){this.a=d},
cC9:function cC9(d,e){this.a=d
this.b=e},
cBT:function cBT(d,e){this.a=d
this.b=e},
cCI:function cCI(d){this.a=d},
cC8:function cC8(d,e){this.a=d
this.b=e},
cCJ:function cCJ(d,e){this.a=d
this.b=e},
cC4:function cC4(d){this.a=d},
cC5:function cC5(d,e){this.a=d
this.b=e},
cC6:function cC6(d){this.a=d},
cCK:function cCK(d){this.a=d},
cC3:function cC3(d){this.a=d},
cCL:function cCL(d){this.a=d},
cC2:function cC2(d,e){this.a=d
this.b=e},
cCq:function cCq(d,e){this.a=d
this.b=e},
cC1:function cC1(d,e){this.a=d
this.b=e},
cCr:function cCr(d){this.a=d},
cC0:function cC0(d,e){this.a=d
this.b=e},
cCs:function cCs(d){this.a=d},
cC_:function cC_(d,e){this.a=d
this.b=e},
cCt:function cCt(d,e,f){this.a=d
this.b=e
this.c=f},
cCm:function cCm(d){this.a=d},
cBY:function cBY(d,e){this.a=d
this.b=e},
cBZ:function cBZ(d){this.a=d},
cCu:function cCu(d){this.a=d},
cCl:function cCl(d){this.a=d},
cCv:function cCv(d){this.a=d},
cCk:function cCk(d,e){this.a=d
this.b=e},
cCw:function cCw(d){this.a=d},
cCj:function cCj(d,e){this.a=d
this.b=e},
cCx:function cCx(d){this.a=d},
cCi:function cCi(d,e){this.a=d
this.b=e},
cCy:function cCy(d){this.a=d},
cCh:function cCh(d,e){this.a=d
this.b=e},
cCz:function cCz(d){this.a=d},
cCg:function cCg(d,e){this.a=d
this.b=e},
cCB:function cCB(d){this.a=d},
cC7:function cC7(d,e){this.a=d
this.b=e},
cCC:function cCC(d){this.a=d},
cBX:function cBX(d,e){this.a=d
this.b=e},
cCD:function cCD(d){this.a=d},
cBW:function cBW(d){this.a=d},
cCE:function cCE(d){this.a=d},
cBV:function cBV(d){this.a=d},
cBP:function cBP(d){this.a=d},
dSg(d,e){if(!y.L.b(d)||!(d instanceof A.qF))A.oG(d,e)
A.oG(new A.nZ("firebase_storage",d.b,d.a,null),e)},
enH(d,e,f){var x=A.pc(d,e),w=new A.aT($.aZ,f.i("aT<0>"))
w.nf(x)
return w},
hS(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KJ(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.K([B.r3,new A.bY("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.nO,new A.bY("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.nP,new A.bY("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.nQ,new A.bY("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.nR,new A.bY("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.nS,new A.bY("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.nT,new A.bY("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.p7,new A.bY("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.ra,new A.bY("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xv,new A.bY("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.r4,new A.bY("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.r5,new A.bY("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.r6,new A.bY("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.r7,new A.bY("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.r8,new A.bY("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.r9,new A.bY("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.ug,new A.bY("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xw,new A.bY("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hT(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KJ(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.K([B.r3,new A.bY("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.nO,new A.bY("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.nP,new A.bY("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.nQ,new A.bY("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.nR,new A.bY("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.nS,new A.bY("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.nT,new A.bY("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.p7,new A.bY("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.ra,new A.bY("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xv,new A.bY("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.r4,new A.bY("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.r5,new A.bY("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.r6,new A.bY("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.r7,new A.bY("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.r8,new A.bY("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.r9,new A.bY("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.ug,new A.bY("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xw,new A.bY("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
hY(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KJ(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.K([B.r3,new A.bY("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.nO,new A.bY("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.nP,new A.bY("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.nQ,new A.bY("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.nR,new A.bY("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.nS,new A.bY("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.nT,new A.bY("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xv,new A.bY("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.r4,new A.bY("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.r5,new A.bY("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.r6,new A.bY("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.r7,new A.bY("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.r8,new A.bY("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.r9,new A.bY("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[5],C)
D=c[29]
E=c[26]
C.UG.prototype={
q(d,e){if(e==null)return!1
return e instanceof C.UG&&e.d.a.a===this.d.a.a&&e.e===this.e},
gJ(d){return A.aL(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dpU.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.aap.prototype={
gdj(){return B.h.gam(this.a.a.a.split("/"))},
bKe(d){var x,w
if(d.e!=null)return d
x=B.h.gam(this.a.a.a.split("/"))
w=$.dvi().aof(x,null)
if(w==null)return d
return new A.Ya(d.a,d.b,d.c,d.d,w,d.f)},
q(d,e){if(e==null)return!1
return e instanceof C.aap&&e.a.a.a===this.a.a.a&&e.b.q(0,this.b)},
gJ(d){return A.aL(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dqi.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aGE.prototype={
oZ(d,e){return this.bNa(d,e)},
cX(d){return this.oZ(d,null)},
bNa(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$oZ=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHB().oZ(d,e),$async$oZ)
case 3:v=C.bM2(u.b,t.gOR())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$oZ,w)},
ex(d,e,f){return this.a.gHB().ex(new C.bM5(this,d,f),e,f)},
br(d,e){return this.ex(d,null,e)},
jt(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$jt=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHB().jt(d),$async$jt)
case 3:v=C.bM2(u.b,t.gOR())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$jt,w)},
lD(d,e){return this.a.gHB().br(new C.bM6(this),y.h).lD(d,e)},
hO(d){return this.lD(d,null)},
$iat:1}
C.aHm.prototype={}
C.AE.prototype={
q(d,e){var x,w
if(e==null)return!1
if(e instanceof C.AE){x=e.b
w=this.b
x=C.aaq(x,e.a.gO()).q(0,C.aaq(w,this.a.gO()))&&x.q(0,w)}else x=!1
return x},
gJ(d){var x=this.b
return A.aL(x,C.aaq(x,this.a.gO()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dqq.p(0)+"(ref: "+C.aaq(this.b,x.gO()).p(0)+", state: "+x.gbl().p(0)+")"}}
C.a88.prototype={
aOc(d,e){var x,w=d.a.a+"|"+e,v=$.e8D,u=v.h(0,w)
if(u==null){u=$.b_E()
x=new C.a88(12e4,6e5,6e5,d,e)
$.e2().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
aqh(d){return C.dKJ(this,d)}}
C.aAG.prototype={
gc03(){var x=this.b
return new C.NK(x.ghq().a.a,null,x.b)},
gc04(){var x=this.a.a
return new C.Hs(this.b.b,x,B.h.gam(x.split("/")))},
uY(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$uY=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dDM().a7H(s.gc03(),s.gc04()),$async$uY)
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
C.dSg(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$uY,w)},
apI(d,e){var x=$.dKF
$.dKF=x+1
return C.e8G(x,this.b,this.a.a,d,e)}}
C.bqT.prototype={
b71(d,e,f,g){var x=this,w=new C.bqW(x,f).$0()
x.e=A.i9(w,new C.bqU(),new C.bqV(),A.D(w).i("aR.T"))
x.x=C.e8I(x.w,B.GO,A.K(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gOR(){var x=this.x
x===$&&A.b()
return x},
gHB(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHB=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e6(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.enH(t,A.pM(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gam(0).cX(new C.bqX(u))
t=u.d
v=(t==null?u.d=new A.bK(new A.aT($.aZ,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHB,w)}}
C.bqI.prototype={}
C.Od.prototype={
gO(){return C.dKJ(this.c,this.d.h(0,"path"))}}
C.zJ.prototype={
V(){return"InternalStorageTaskState."+this.b}}
C.NK.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.NK)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)&&C.ll(x.c,e.c)},
gJ(d){var x=this,w=[A.ab(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.EF(w)}}
C.Hs.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.Hs)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)&&C.ll(x.c,e.c)},
gJ(d){var x=this,w=[A.ab(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.EF(w)},
gdj(){return this.c}}
C.Vt.prototype={
q(d,e){if(e==null)return!1
if(!(e instanceof C.Vt)||A.ab(e)!==A.ab(this))return!1
if(this===e)return!0
return C.ll(this.a,e.a)},
gJ(d){var x=[A.ab(this)]
B.h.B(x,[this.a])
return C.EF(x)}}
C.a6Y.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a6Y)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)},
gJ(d){var x=[A.ab(this)]
B.h.B(x,[this.a,this.b])
return C.EF(x)}}
C.Vy.prototype={
Ra(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.Vy)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)&&C.ll(x.c,e.c)&&C.ll(x.d,e.d)&&C.ll(x.e,e.e)&&C.ll(x.f,e.f)},
gJ(d){var x=[A.ab(this)]
B.h.B(x,this.Ra())
return C.EF(x)}}
C.a73.prototype={
Ra(){var x=this
return[x.a,x.b,x.c,x.d]},
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a73)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)&&C.ll(x.c,e.c)&&C.ll(x.d,e.d)},
gJ(d){var x=[A.ab(this)]
B.h.B(x,this.Ra())
return C.EF(x)}}
C.a6Z.prototype={
q(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a6Z)||A.ab(e)!==A.ab(x))return!1
if(x===e)return!0
return C.ll(x.a,e.a)&&C.ll(x.b,e.b)&&C.ll(x.c,e.c)},
gJ(d){var x=this,w=[A.ab(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.EF(w)}}
C.cxL.prototype={
cY(d,e){var x=this
if(A.fV(e)){d.cU(4)
d.Az(e)}else if(e instanceof C.zJ){d.cU(129)
x.cY(d,e.a)}else if(e instanceof C.NK){d.cU(130)
x.cY(d,[e.a,e.b,e.c])}else if(e instanceof C.Hs){d.cU(131)
x.cY(d,[e.a,e.b,e.c])}else if(e instanceof C.Vt){d.cU(132)
x.cY(d,[e.a])}else if(e instanceof C.a6Y){d.cU(133)
x.cY(d,[e.a,e.b])}else if(e instanceof C.Vy){d.cU(134)
x.cY(d,e.Ra())}else if(e instanceof C.a73){d.cU(135)
x.cY(d,e.Ra())}else if(e instanceof C.a6Z){d.cU(136)
x.cY(d,[e.a,e.b,e.c])}else x.ED(d,e)},
nz(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.d_(p.ew(e))
return x==null?null:D.bYk[x]
case 130:w=p.ew(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bd(u)
t=A.P(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.NK(u,t,A.bd(w))
case 131:w=p.ew(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bd(u)
t=v.h(w,1)
t.toString
A.bd(t)
w=v.h(w,2)
w.toString
return new C.Hs(u,t,A.bd(w))
case 132:w=p.ew(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.Vt(w==null?null:w.ia(0,y.T,y.X))
case 133:w=p.ew(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
return new C.a6Y(A.cz(u),A.P(v.h(w,1)))
case 134:w=p.ew(e)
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
v=w.ia(0,v,v)
w=v}return new C.Vy(u,t,s,r,q,w)
case 135:w=p.ew(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.cz(u)
t=y.S.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a73(u,t,s,A.cz(w))
case 136:w=p.ew(e)
w.toString
v=y.W
v.a(w)
u=J.aS(w)
t=u.h(w,0)
t.toString
s=y.w
t=J.iV(v.a(t),s)
r=A.P(u.h(w,1))
w=u.h(w,2)
w.toString
return new C.a6Z(t,r,J.iV(v.a(w),s))
default:return p.J3(d,e)}}}
C.bfT.prototype={
a7H(d,e){return this.c17(d,e)},
c17(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a7H=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.il(t,D.UN,null,y.I).hx([d,e]),$async$a7H)
case 3:s=r.dQU(q.a(g),t,!1)
s.toString
v=A.bd(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a7H,w)},
a7I(d,e,f,g,h){return this.c18(d,e,f,g,h)},
c18(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a7I=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.il(t,D.UN,null,y.I).hx([d,e,f,g,h]),$async$a7I)
case 3:s=r.dQU(q.a(j),t,!1)
s.toString
v=A.bd(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a7I,w)}}
C.Is.prototype={
ab(){var x=A.K(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.ax()
return new C.ajM(x,new A.ay(new A.b0("REC",B.ap,B.ae),w),new A.ay(B.au,w),new A.ay(new A.b0("Thank you for your payment! \ud83d\udcda",B.ap,B.ae),w),B.kg)}}
C.ajM.prototype={
aw(){this.aF()
this.R4()},
u(){var x=this,w=x.x,v=w.W$=$.ax()
w.a_$=0
w=x.y
w.W$=v
w.a_$=0
w=x.z
w.W$=v
w.a_$=0
x.aA()},
R4(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$R4=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gO()
k=$.aA()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.cx(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h1(B.ja,null,y.z),$async$R4)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.cx(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.dj():o
case 4:if(i.length===0){r.t(new C.cBv(r))
x=1
break}u=7
l=$.f
n=(l==null?$.f=$.J():l).D("[DEFAULT]")
A.C(n,$.a7(),!0)
x=10
return A.d(A.a2(new A.I(n)).m("libraries").v(i).m("settings").v("receipt_template").X(),$async$R4)
case 10:q=e
if(q.gaT()&&r.c!=null){l=q.G()
r.avV(l==null?A.F(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.t(new C.cBw(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$R4,w)},
avV(d){this.t(new C.cBu(this,d))},
Kl(d,e,f){return this.byR(d,e,f)},
byR(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$Kl=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.Sh(f)
if(s!=null){r=s
if(r.gbO()>300||r.gb0()>300){p=r
o=r.gbO()>=r.gb0()?300:null
r=A.EO(p,r.gb0()>r.gbO()?300:null,B.yg,o)}k=new Uint8Array(A.cC(A.b_5(r,9)))
if(J.a9(k)>102400){r=A.EO(r,220,B.yg,220)
k=new Uint8Array(A.cC(A.b_5(r,9)))}}}catch(i){k=f}u=4
p=$.f
m=(p==null?$.f=$.J():p).D("[DEFAULT]")
A.C(m,$.a7(),!0)
p=C.e66(new A.I(m))
o=p.c
if(o==null){o=$.dxz
if(o==null){o=$.b_E()
l=new C.a88(12e4,6e5,6e5,null,"")
$.e2().j(0,l,o)
$.dxz=l
o=l}o=p.c=o.aOc(p.d,p.e)}p=C.aaq(p,o.aqh("/"))
o=p.a
q=C.aaq(p.b,o.b.aqh(o.a.bNr("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.apI(p,o.bKe(new A.Ya(null,null,null,null,"image/png",null)))
A.C(o,$.dvb(),!0)
x=7
return A.d(new C.aHm(o,l),$async$Kl)
case 7:x=8
return A.d(q.a.uY(),$async$Kl)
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
v="data:image/png;base64,"+B.eO.gjK().bt(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kl,w)},
Fj(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Fj=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gO()
f=g.E($.aA(),y.T)
if(f==null){g=g.E($.cx(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.dj():i
if(J.a9(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dN(null,new C.cBB(r),g,!1,null,!1,!1,y.g),$async$Fj)
case 3:p=a0
if(p==null){x=1
break}r.t(new C.cBC(r))
$.jW=!0
u=5
o=new A.Hd()
x=8
return A.d(o.W3(80,800,p),$async$Fj)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ki(),$async$Fj)
case 9:m=a0
l=A.bkE(m,220)
x=10
return A.d(r.Kl(q,"stamp",l),$async$Fj)
case 10:k=a0
if(r.c!=null){r.t(new C.cBD(r,k))
g=r.c
g.toString
A.aqf(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ac(e)
g=r.c
if(g!=null)A.SI(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jW=!1
$.qu=new A.af(Date.now(),0,!1)
$.qv=null
A.rD()
if(r.c!=null)r.t(new C.cBE(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fj,w)},
Fk(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Fk=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gO()
d=e.E($.aA(),y.T)
if(d==null){d=e.E($.cx(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.dj():i
if(J.a9(q)===0){x=1
break}e=e.E($.cx(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dN(null,new C.cBK(r,h),e,!1,null,!1,!1,y.N),$async$Fk)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.d.aO(h,"data:image")||h.length>2000)e.a=r.acC(h,250)
if(r.c!=null){r.t(new C.cBL(e,r))
e=r.c
e.toString
A.aqf(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.jh:B.jS
r.t(new C.cBM(r))
$.jW=!0
u=5
o=new A.Hd()
x=8
return A.d(o.W3(80,800,p),$async$Fk)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.ki(),$async$Fk)
case 9:m=a2
l=A.bkE(m,235)
x=10
return A.d(r.Kl(q,"watermark",l),$async$Fk)
case 10:k=a2
if(r.c!=null){r.t(new C.cBN(r,k))
e=r.c
e.toString
A.aqf(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ac(a0)
e=r.c
if(e!=null)A.SI(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jW=!1
$.qu=new A.af(Date.now(),0,!1)
$.qv=null
A.rD()
if(r.c!=null)r.t(new C.cBO(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fk,w)},
acC(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.d.l(d,",")?d.split(",")[1]:d
r=J.vi(x)
r=A.az(r,"\n","")
w=A.az(r,"\r","")
v=B.fG.bt(w)
u=A.Sh(v)
if(u==null)return d
t=u
if(t.gbO()>e||t.gb0()>e){r=t
q=t.gbO()>=t.gb0()?e:null
t=A.EO(r,t.gb0()>t.gbO()?e:null,B.yg,q)}s=new Uint8Array(A.cC(A.b_5(t,9)))
if(J.a9(s)>61440){t=A.EO(t,180,B.yg,180)
s=new Uint8Array(A.cC(A.b_5(t,9)))}r=s
r=B.eO.gjK().bt(r)
return"data:image/png;base64,"+r}catch(p){return d}},
KB(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4
var $async$KB=A.j(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:a1=r.gO()
a2=a1.E($.aA(),y.T)
if(a2==null||a2.length===0){i=a1.E($.cx(),y.P).gA()
h=i==null?null:i.a
a2=h==null?A.dj():h}if(a2.length===0){x=1
break}r.t(new C.cBR(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.d.aO(q,"data:image")||q.length>2000){q=r.acC(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.d.aO(p,"data:image")||p.length>2000){p=r.acC(p,512)
r.as=p}if(p.length>256e3){p=""
r.as=null}}g=B.d.n(r.x.a.a)
o=g.length===0?"REC":g
i=y.N
f=y.z
n=A.cQ(r.w,i,f)
J.N(n,"prefix",o)
J.N(n,"resetOnFinancialYear",r.k1)
J.N(n,"customTerms",B.d.n(r.y.a.a))
J.N(n,"footerText",B.d.n(r.z.a.a))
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
J.N(n,"primaryColor",B.d.bp(B.d.eh(B.j.im(r.fx.T(),16),8,"0"),2).toUpperCase())
m=n
n=$.f
d=(n==null?$.f=$.J():n).D("[DEFAULT]")
A.C(d,$.a7(),!0)
n=A.a2(new A.I(d)).m("libraries").v(a2).m("settings").v("receipt_template")
l=A.cQ(m,i,f)
f=$.aM().ac()
J.N(l,"updatedAt",new A.aa(f,f))
f=A.dh(!0)
l=A.dr(l)
l.toString
x=7
return A.d(n.a.bd(l,f),$async$KB)
case 7:u=9
x=12
return A.d(A.c8(),$async$KB)
case 12:k=a6
x=13
return A.d(k.bh("String","cached_receipt_template_"+a2,B.cc.ks(m,null)),$async$KB)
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
a1.c0($.a1Q())
n=r.c
if(n!=null)n.K(y.q).f.a1(D.cOn)
s.push(6)
x=5
break
case 4:u=3
a4=t.pop()
j=A.ac(a4)
n=r.c
if(n!=null)n.K(y.q).f.a1(A.aQ(null,null,null,null,null,B.y,null,A.c("Error saving template: "+A.q(j),null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.t(new C.cBS(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KB,w)},
Rw(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$Rw=A.j(function(b0,b1){if(b0===1){u.push(b1)
x=v}for(;;)switch(x){case 0:d=t.gO().E($.cx(),y.P).gA()
a0=d==null?A.dyo(4280171146,"Station Road, City Centre","","","",B.Fa,"+91 9800000000",new A.af(Date.now(),0,!1),"",!1,B.F4,B.jV,"","",18,"","+91 9800000000","preview_lib",null,null,"","","","CC","Study Library Center","6 AM - 11 PM","","preview_admin","",null,"",B.Eb,7,"Maintain silence.","999293",10,B.hr,"","en",new A.af(Date.now(),0,!1),"",!0,24,B.t8,"","Your Peaceful Study Haven","","","","","","","",B.Pw,"","",""):d
a1=a0.dx.length!==0?a0.dx:"CC"
a2=a1+A.ba(new A.af(Date.now(),0,!1))+"0002"
a3=A.aGk(null,"Main Street, Parli",null,null,null,"City College","Pharmacy",new A.af(Date.now(),0,!1),null,B.fQ,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.jc,null,null,"","XXXX-XXXX-1234",null,null,B.dD,null,!1,a2,null,!1,!1,!1,!1,null,null,null,null,a2,B.cr,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.af,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a4=A.ux(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.ev,3,!1,"PLAN-001",!0,!1,a0.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
a5=t.w
a6=a5.h(0,"Security Deposit")
a7=a6!==!1
a8=B.d.n(t.x.a.a)
a6=(a8.length!==0?a8:"REC")+"-"
n=Date.now()
m=a0.a
l=Date.now()
k=a3.a
j=a4.a
i=a7?1500:1000
h=a7?500:null
g=Date.now()
f=new A.af(Date.now(),0,!1).dI(2592e9)
s=A.w0(i,null,new A.af(Date.now(),0,!1),B.fQ,null,null,null,null,a6+A.ba(new A.af(n,0,!1))+"-0001",null,null,!1,!1,m,null,"UPI",null,j,a6+A.ba(new A.af(l,0,!1))+"-0001",null,null,h,null,B.i4,k,null,null,null,null,new A.af(g,0,!1),f)
v=3
r=A.cQ(a5,y.N,y.X)
J.N(r,"customTerms",B.d.n(t.y.a.a))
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
J.N(r,"primaryColor",B.d.bp(B.d.eh(B.j.im(t.fx.T(),16),8,"0"),2).toUpperCase())
J.N(r,"footerText",B.d.n(t.z.a.a))
q=r
x=6
return A.d(new A.CW().aWD(s,a3,a4,a0,q,"12"),$async$Rw)
case 6:p=b1
x=7
return A.d(A.by5(!0,B.od,"Fee_Receipt_Sample.pdf",new C.cBQ(p),!1),$async$Rw)
case 7:v=1
x=5
break
case 3:v=2
a9=u.pop()
o=A.ac(a9)
r=t.c
if(r!=null)r.K(y.q).f.a1(A.aQ(null,null,null,null,null,B.y,null,A.c("Could not generate preview: "+A.q(o),null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$Rw,w)},
R(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8=this,c9=null,d0="Receipt Template",d1="Seat Number",d2="Signature",d3=A.G(d8),d4=c8.gO(),d5=d4.a0($.cx(),y.P).gA(),d6=d5==null,d7=d6?c9:d5.d
if(d7==null)d7=""
x=c8.ch
x=x!=null&&x.length!==0?x:d7
d4.pu($.a1Q(),new C.cCn(c8),y.U)
if(c8.fy){d4=A.aG(d8,B.ag,y.J)
d4=d4==null?c9:d4.ga7B()
return A.cp(A.cX(c9,c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9,1,c9,!0),c9,B.bk,c9,!1,c9,c9)}d4=A.aG(d8,B.ag,y.J)
d4=d4==null?c9:d4.ga7B()
d4=A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9)
w=c8.gbyM()
v=A.aO(c9,c9,c9,B.y3,c9,c9,w,c9,c9,c9,"Preview PDF Receipt",c9)
u=c8.go
t=u?B.iX:B.pn
s=y.p
d4=A.cX(A.a([v,A.aO(c9,c9,c9,t,c9,c9,u?c9:c8.gaGP(),c9,c9,c9,"Save Settings",c9)],s),c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,d4,c9,c9,c9,1,c9,!0)
r=A.G(d8)
q=(d6?c9:B.d.n(d5.b).length!==0)===!0?B.d.n(d5.b):"The Cozy Corner Study Centre"
p=d6?c9:d5.d
if(p==null)p=""
o=(d6?c9:B.d.n(d5.c).length!==0)===!0?B.d.n(d5.c):"Station Road, City Centre"
if(d6)v=c9
else{v=d5.e
v=B.d.n(v).length!==0}if(v===!0){v=d5.e
n=B.d.n(v)}else n="+91 98000 00000"
m=(d6?c9:B.d.n(d5.dy).length!==0)===!0?B.d.n(d5.dy):"Your Peaceful Study Haven"
d6=c8.x
v=B.d.n(d6.a.a)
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
a8=B.d.n(a6.a.a)
if(a8.length!==0)a9=A.az(a8,"{libraryName}",q)
else a9="Thank you for choosing "+q
b0=c8.fx.ug()<0.45?B.B:B.cZ
b1=c8.fx.k(0.08)
b2=c8.fx.k(0.35)
a8=A.i(16)
b3=A.X(B.MK,c8.fx,c9,c9,c9,18)
b4=r.ok.x
w=A.r(A.a([b3,B.D,A.H(A.c("Live Instant Receipt Preview (A4)",c9,1,B.U,c9,c9,b4==null?c9:b4.b1(B.w),c9,c9,c9),1,c9),A.dT(B.a1D,D.dgI,w,A.dU(c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,B.ac))],s),B.k,B.f,B.i,0,c9,c9)
b3=A.i(12)
b4=A.a_(B.bL,1)
b5=y.V
b6=A.a([new A.b4(0,B.ai,B.Y.k(0.05),B.em,10)],b5)
b7=A.i(12)
b8=A.a([],s)
if(c8.CW&&x.length!==0){b9=B.l.a5(c8.cx,0.02,0.35)
c0=B.l.a5(c8.cy,0.4,1.05)
b8.push(A.mn(0,A.aE(A.mS(A.AH(B.a2,c8.aFn(x,150),c0,c9,c9,!0),b9),c9,c9)))}b9=A.a([],s)
if(t!==!1){t=A.i(8)
c0=A.a_(b2,1)
c1=p.length!==0?A.iZ(A.i(7),c8.aFo(p,B.di,36),B.c0):A.X(B.Cf,c8.fx,c9,c9,c9,20)
B.h.B(b9,A.a([A.t(c9,c1,B.m,c9,c9,new A.u(b1,c9,c0,t,c9,c9,B.p),c9,36,c9,c9,c9,c9,c9,36),B.ak],s))}t=A.a([],s)
if(k!==!1)t.push(A.c(q.toUpperCase(),c9,1,B.U,c9,c9,c8.oI(c8.fx,B.l.a5(c8.db*0.56,11,16),B.b9),c9,c9,c9))
if(h===!0)t.push(A.c(m,c9,c9,c9,c9,c9,c8.byK(B.bH,8.5,B.h2),c9,c9,c9))
if(j!==!1)t.push(A.c(o,c9,1,B.U,c9,c9,c8.Kj(B.aC,8.5),c9,c9,c9))
if(i!==!1)t.push(A.c("Helpline: "+n,c9,c9,c9,c9,c9,c8.oI(B.bH,8.5,B.X),c9,c9,c9))
b9.push(A.H(A.y(t,B.x,c9,B.f,B.i,0,B.o),1,c9))
t=A.i(12)
k=A.a_(b2,1)
b9.push(A.y(A.a([A.t(c9,A.c("\u2022 PAYMENT CONFIRMED",c9,c9,c9,c9,c9,c8.oI(c8.fx,7.5,B.w),c9,c9,c9),B.m,c9,c9,new A.u(b1,c9,k,t,c9,c9,B.p),c9,c9,c9,c9,B.u_,c9,c9,c9),B.aN,A.c("ORIGINAL STUDENT COPY",c9,c9,c9,c9,c9,c8.oI(B.e5,6.5,B.w),c9,c9,c9)],s),B.f4,c9,B.f,B.i,0,B.o))
b9=A.r(b9,B.x,B.f,B.i,0,c9,c9)
t=A.rv(b2,c9,14,c9,c9)
k=A.i(6)
j=A.a_(b2,1)
i=A.a([A.c("RECEIPT INFO",c9,c9,c9,c9,c9,c8.oI(c8.fx,7,B.w),c9,c9,c9),B.dd],s)
if(g!==!1)i.push(A.c("No: "+(l+"-"+A.ba(new A.af(v,0,!1))+"-0001"),c9,c9,c9,c9,c9,c8.oI(B.bN,8,B.w),c9,c9,c9))
if(f!==!1)i.push(A.c("Date: 28 Nov 2026",c9,c9,c9,c9,c9,c8.Kj(B.bN,8),c9,c9,c9))
if(a2!==!1)i.push(A.c("Mode: UPI",c9,c9,c9,c9,c9,c8.oI(c8.fx,8,B.w),c9,c9,c9))
v=A.H(A.t(c9,A.y(i,B.x,c9,B.f,B.i,0,B.o),B.m,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,B.u0,c9,c9,c9),1,c9)
k=A.i(6)
j=A.a_(b2,1)
i=A.a([A.c("STUDENT & DESK",c9,c9,c9,c9,c9,c8.oI(c8.fx,7,B.w),c9,c9,c9),B.dd],s)
if(e!==!1)i.push(A.c("Ashish Wagesh Chaudhari",c9,c9,c9,c9,c9,c8.oI(B.bN,8,B.w),c9,c9,c9))
if(d!==!1)i.push(A.c("Seat #12",c9,c9,c9,c9,c9,c8.oI(c8.fx,8,B.w),c9,c9,c9))
v=A.r(A.a([v,B.D,A.H(A.t(c9,A.y(i,B.x,c9,B.f,B.i,0,B.o),B.m,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,B.u0,c9,c9,c9),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
k=A.i(6)
j=A.a_(B.bL,1)
i=c8.fx
i=A.t(c9,A.r(A.a([A.H(A.c("PLAN / SERVICE",c9,c9,c9,c9,c9,c8.oI(b0,7,B.w),c9,c9,c9),1,c9),A.c("AMOUNT",c9,c9,c9,c9,c9,c8.oI(b0,7,B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.m,i,c9,c9,c9,c9,c9,c9,B.u1,c9,c9,c9)
h=a0!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
h=A.a([A.c(h,c9,c9,c9,c9,c9,c8.oI(B.bN,9.5,B.w),c9,c9,c9)],s)
if(a1!==!1)h.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",c9,c9,c9,c9,c9,c8.Kj(B.bH,8),c9,c9,c9))
if(a4)h.push(A.c("+ Security Deposit: \u20b9500",c9,c9,c9,c9,c9,c8.Kj(B.bH,8),c9,c9,c9))
if(a3===!0)h.push(A.c("Next Due: 01 Jan 2027",c9,c9,c9,c9,c9,c8.oI(c8.fx,8,B.X),c9,c9,c9))
h=A.H(A.y(h,B.x,c9,B.f,B.i,0,B.o),1,c9)
g=c8.fx
f=A.i(6)
e=a4?"\u20b91,500":"\u20b91,000"
k=A.t(c9,A.y(A.a([i,new A.Q(B.Y7,A.r(A.a([h,A.t(c9,A.c(e,c9,c9,c9,c9,c9,c8.oI(b0,10.5,B.b9),c9,c9,c9),B.m,c9,c9,new A.u(g,c9,c9,f,c9,c9,B.p),c9,c9,c9,c9,B.cY,c9,c9,c9)],s),B.k,B.az,B.i,0,c9,c9),c9)],s),B.k,c9,B.f,B.i,0,B.o),B.c0,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,c9,c9,c9,c9)
j=A.a([],s)
if(a5!==!1){i=B.d.n(c8.y.a.a)
i=i.length!==0?i:"\u2022 Fees once paid are non-refundable."
j.push(A.c(i,c9,2,B.U,c9,c9,c8.Kj(B.bH,7.8),c9,c9,c9))}j.push(B.aN)
j.push(A.c(a9,c9,1,B.U,c9,c9,c8.oI(c8.fx,8,B.X),c9,c9,c9))
j=A.a([A.H(A.y(j,B.x,c9,B.f,B.i,0,B.o),1,c9)],s)
if(c8.at||a7){i=A.a([],s)
if(c8.at){h=c8.as
h=h!=null&&h.length!==0}else h=!1
if(h){h=a7?10:0
g=c8.ax
f=B.l.a5(c8.ay*0.8,0.45,1.15)
e=c8.as
e.toString
i.push(new A.Q(new A.ai(0,0,0,h),A.Jz(g*3.14159/180,A.AH(B.a2,c8.aFn(e,44),f,c9,c9,!0)),c9))}if(a7)i.push(A.y(A.a([A.t(c9,c9,B.m,B.aC,c9,c9,c9,1,c9,c9,c9,c9,c9,72),B.aN,A.c("Authorized",c9,c9,c9,c9,c9,c8.Kj(B.ee,7.5),c9,c9,c9)],s),B.k,c9,B.f,B.C,0,B.o))
B.h.B(j,A.a([B.D,new A.cL(B.j3,c9,B.bd,B.y,i,c9)],s))}b8.push(new A.Q(B.bG,A.y(A.a([b9,t,v,B.M,k,B.M,A.r(j,B.f4,B.az,B.i,0,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),c9))
w=A.bW(new A.Q(B.bG,A.y(A.a([w,B.ad,A.t(c9,A.iZ(b7,new A.cL(B.c_,c9,B.bd,B.y,b8,c9),B.c0),B.m,c9,c9,new A.u(B.B,c9,b4,b3,b6,c9,B.p),c9,c9,c9,c9,c9,c9,c9,1/0)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(a8,new A.aK(b2,1.4,B.V,-1)))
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
f=A.t(c9,A.X(D.aUe,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(f,c9,c9,e,c9,c9,B.p),c9,c9,c9,c9,B.aQ,c9,c9,c9)
e=d3.ok
a1=e.w
a2=a1==null
a3=A.c("Layout & Branding Identity",c9,1,B.U,c9,c9,a2?c9:a1.b1(B.w),c9,c9,c9)
a5=e.Q
a8=a5==null
if(a8)b3=c9
else{b3=t.ry
if(b3==null){b3=t.C
if(b3==null)b3=t.k3}b3=a5.bn(b3)}b3=A.r(A.a([f,B.a4,A.H(A.y(A.a([a3,A.c("Receipt architecture, paper standard and brand accent",c9,2,B.U,c9,c9,b3,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
a3=t.RG
f=a3==null
b4=(f?t.k2:a3).k(0.4)
b6=A.i(12)
if(j){b7=t.C
if(b7==null)b7=t.k3}else b7=k
b7=A.a_(b7.k(0.7),1)
b8=g?t.b:h
b9=A.i(10)
b8=A.t(c9,A.X(B.d1,a0?t.c:d,c9,c9,c9,22),B.m,c9,c9,new A.u(b8,c9,c9,b9,c9,c9,B.p),c9,c9,c9,c9,B.ch,c9,c9,c9)
e=e.x
b9=e==null
c0=A.H(A.c("Modern Business Standard",c9,1,B.U,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9),1,c9)
c1=B.W.k(0.15)
c2=A.i(10)
c2=A.r(A.a([c0,B.D,A.t(c9,D.d7y,B.m,c9,c9,new A.u(c1,c9,A.a_(B.W.k(0.35),1),c2,c9,c9,B.p),c9,c9,c9,c9,B.h1,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
if(a8)c0=c9
else{c0=t.rx
c0=a5.p8(c0==null?t.k3:c0,1.35)}b6=A.t(c9,A.r(A.a([b8,B.a4,A.H(A.y(A.a([c2,B.aE,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",c9,c9,c9,c9,c9,c0,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9),B.m,c9,c9,new A.u(b4,c9,b7,b6,c9,c9,B.p),c9,c9,c9,c9,B.bG,c9,c9,c9)
b4=A.c("Receipt Number Prefix & Series",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9)
b7=B.d.n(d6.a.a)
if(b7.length===0)b7="REC"
d6=A.bF(c9,B.af,!1,c9,!0,B.y,c9,A.bH(),d6,c9,c9,c9,c9,c9,2,A.c7(c9,B.T,c9,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,"Sample: "+A.dzB(1,b7,c8.k1?A.bAW(new A.af(Date.now(),0,!1)):B.j.p(A.ba(new A.af(Date.now(),0,!1))))+" (GST 16-char compliant)",c9,c9,c9,c9,"e.g. REC, INV, CC",c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,!0,!1,c9,B.uH,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9),B.G,!0,c9,!0,c9,!1,c9,B.as,c9,c9,c9,c9,c9,c9,6,c9,1,c9,c9,!1,"\u2022",c9,new C.cCo(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.aa,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.N,c9,B.oo,c9,c9,c9,c9)
b7=c8.k1?"Resets sequence to 0001 each Apr 1 ("+A.bAW(new A.af(Date.now(),0,!1))+")":"Uses calendar year ("+A.ba(new A.af(Date.now(),0,!1))+")"
b8=t.rx
b7=A.mr(c9,B.a9,c9,new C.cCp(c8),c9,A.c(b7,c9,c9,c9,c9,c9,A.z(c9,c9,b8==null?t.k3:b8,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),D.ddi,c8.k1)
b8=c8.id
c0=b8?c9:new C.cCA(c8,d8)
c1=b8?B.kD:D.aYL
c0=A.bX(c1,A.c(b8?"Syncing Counter...":"Repair Legacy Names & Sync Counter",c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)
b8=A.c("Receipt Brand Accent Color",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9)
c1=A.Y(new A.V(A.a([B.ls,B.kg,B.ff,B.bD,B.fY,B.qE,B.Wf,B.Jc],y.O),new C.cCF(c8),y.E),y.l)
c1.push(B.aw)
c2=f?t.k2:a3
c3=A.i(20)
if(j){c4=t.C
if(c4==null)c4=t.k3}else c4=k
c4=A.a_(c4,1)
c5=c8.fx
c1.push(A.fk(c9,A.t(c9,A.r(A.a([A.X(B.xI,c5,c9,c9,c9,16),B.ao,A.c("#"+B.d.bp(B.d.eh(B.j.im(c5.T(),16),8,"0"),2).toUpperCase(),c9,c9,c9,c9,c9,B.ca,c9,c9,c9)],s),B.k,B.f,B.C,0,c9,c9),B.m,c9,c9,new A.u(c2,c9,c4,c3,c9,c9,B.p),c9,c9,c9,c9,B.cz,c9,c9,c9),B.G,!1,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,new C.cCG(c8,d8),c9,c9,c9,c9,c9,c9,!1,B.ci))
c1=A.bO(A.r(c1,B.k,B.f,B.i,0,c9,c9),c9,B.G,c9,c9,c9,c9,B.aj)
c2=A.c("Receipt Typography & Font",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9)
c3=B.ajH.geY()
i=A.bW(new A.Q(B.eF,A.y(A.a([b3,B.f_,b6,B.R,b4,B.M,d6,b7,new A.eQ(B.cX,c9,c9,c0,c9),B.R,b8,B.M,c1,B.R,c2,B.M,A.bI(B.Q,c3.f1(c3,new C.cCH(c8),y.Q).e6(0),B.aX,B.Q,8,8)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aK(i,1,B.V,-1)))
v=A.i(16)
if(j){d6=t.C
if(d6==null)d6=t.k3}else d6=k
d6=d6.k(0.6)
b3=g?t.b:h
b4=A.i(10)
b3=A.t(c9,A.X(B.iu,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(b3,c9,c9,b4,c9,c9,B.p),c9,c9,c9,c9,B.aQ,c9,c9,c9)
b4=A.c("Official Stamp & Watermark",c9,c9,c9,c9,c9,a2?c9:a1.b1(B.w),c9,c9,c9)
if(a8)b6=c9
else{b6=t.ry
if(b6==null){b6=t.C
if(b6==null)b6=t.k3}b6=a5.bn(b6)}b6=A.r(A.a([A.r(A.a([b3,B.a4,A.H(A.y(A.a([b4,A.c("Anti-counterfeiting security and authentication",c9,c9,B.U,c9,c9,b6,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9),A.DL(c9,c9,c9,c9,!1,B.G,c9,c9,c9,c9,c9,c9,new C.cCI(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.at)],s),B.k,B.az,B.i,0,c9,c9)
b3=c8.k2?c9:c8.gaF7()
b4=A.i(10)
b7=c8.as
b8=A.a_(b7!=null&&b7.length!==0?t.b.k(0.5):B.bL,1.5)
c0=A.i(10)
c1=A.a([],s)
b7=c8.as
if(b7!=null&&b7.length!==0){b7=B.l.a5(c8.ay*0.85,0.55,1.15)
c2=c8.ax
c3=c8.as
c3.toString
c1.push(new A.Q(B.fn,A.AH(B.a2,A.Jz(c2*3.14159/180,A.Cv(c3,B.k9,c9,c9)),b7,c9,c9,!0),c9))}else c1.push(D.aCG)
b7=t.b
c1.push(A.ec(4,A.t(c9,D.a0V,B.m,c9,c9,new A.u(b7,c9,c9,c9,c9,c9,B.at),c9,c9,c9,c9,B.il,c9,c9,c9),c9,c9,c9,4,c9,c9))
b3=A.kV(A.be(!1,b4,!0,A.t(c9,new A.cL(B.a2,c9,B.bd,B.y,c1,c9),B.m,c9,c9,new A.u(B.hk,c9,b8,c0,c9,c9,B.p),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b3,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or change stamp image",c9,c9,c9,c9,c9,c9)
b4=c8.k2
b8=b4?c9:c8.gaF7()
b4=b4?B.k3:D.b11
c0=c8.as
b4=A.a([A.bX(b4,A.c(c0!=null&&c0.length!==0?"Change Stamp":"Upload Official Stamp",c9,c9,c9,c9,c9,c9,c9,c9,c9),b8,c9)],s)
b8=c8.as
if(b8!=null&&b8.length!==0)B.h.B(b4,A.a([B.aE,A.bI(B.Q,A.a([A.dT(E.Nj,D.atC,c8.k2?c9:new C.cCJ(c8,d8),c9),A.dT(B.a01,D.dj3,new C.cCK(c8),c9)],s),B.aX,B.Q,4,8)],s))
b4.push(B.aN)
b8=c8.as
b4.push(A.c(b8!=null&&b8.length!==0?"Stamp will appear rotated "+B.l.M(c8.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",c9,c9,c9,c9,c9,B.kI,c9,c9,c9))
b3=A.a([b6,B.ab,A.r(A.a([b3,B.dG,A.H(A.y(b4,B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9)],s)
if(c8.at){b4=g?b7:h
b6=A.i(6)
b8=B.l.M(c8.ax)
b4=A.r(A.a([D.d1j,B.cm,A.t(c9,A.c(""+b8+"\xb0",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b4,c9,c9,b6,c9,c9,B.p),c9,c9,c9,c9,B.fN,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a5(c8.ax,-45,45)
b6=A.aFz(90,""+B.l.M(c8.ax)+"\xb0",45,-45,new C.cCL(c8),b6)
b8=A.a([D.d54,B.aw],s)
for(c6=0;c6<4;++c6){c7=D.c_y[c6]
b8.push(new A.Q(B.my,A.eZ(c9,c9,c9,A.c(c7.b,c9,c9,c9,c9,c9,B.c3,c9,c9,c9),c9,c9,new C.cCq(c8,c7),c9,Math.abs(c8.ax-c7.a)<1,c9,c9,B.ac),c9))}b8=A.bO(A.r(b8,B.k,B.f,B.i,0,c9,c9),c9,B.G,c9,c9,c9,c9,B.aj)
c0=g?b7:h
c1=A.i(6)
c2=B.l.M(c8.ay*100)
c0=A.r(A.a([D.dnO,B.cm,A.t(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(c0,c9,c9,c1,c9,c9,B.p),c9,c9,c9,c9,B.fN,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a5(c8.ay,0.6,1.6)
B.h.B(b3,A.a([B.ab,b4,b6,b8,B.ad,c0,A.aFz(10,""+B.l.M(c8.ay*100)+"%",1.6,0.6,new C.cCr(c8),c1)],s))}b3.push(D.aIN)
b3.push(A.r(A.a([A.r(A.a([A.X(B.a_e,b7,c9,c9,c9,18),B.D,D.d61],s),B.k,B.f,B.i,0,c9,c9),A.DL(c9,c9,c9,c9,!1,B.G,c9,c9,c9,c9,c9,c9,new C.cCs(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.CW)],s),B.k,B.az,B.i,0,c9,c9))
b3.push(B.aE)
b3.push(D.dcL)
if(c8.CW){b4=c8.k3?c9:c8.gaF8()
b6=A.i(10)
b8=x.length!==0
c0=A.a_(b8?b7.k(0.5):B.bL,1.5)
c1=A.i(10)
c2=A.a([],s)
if(b8){c3=A.i(9)
c4=B.l.a5(c8.cx*4,0.25,1)
c2.push(A.iZ(c3,A.mS(A.Cv(x,B.k9,c9,c9),c4),B.c0))}else c2.push(D.aCe)
c2.push(A.ec(4,A.t(c9,D.a0V,B.m,c9,c9,new A.u(b7,c9,c9,c9,c9,c9,B.at),c9,c9,c9,c9,B.il,c9,c9,c9),c9,c9,c9,4,c9,c9))
b4=A.kV(A.be(!1,b6,!0,A.t(c9,new A.cL(B.a2,c9,B.bd,B.y,c2,c9),B.m,c9,c9,new A.u(B.hk,c9,c0,c1,c9,c9,B.p),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b4,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or select watermark logo",c9,c9,c9,c9,c9,c9)
b6=c8.k3
c0=b6?c9:c8.gaF8()
b6=b6?B.k3:B.y6
c1=c8.ch
if(c1!=null&&c1.length!==0)c1="Change Watermark Logo"
else c1=d7.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c0=A.a([A.bX(b6,A.c(c1,c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)],s)
if(b8){b6=A.a([],s)
if(B.d.aO(x,"data:"))b6.push(A.dT(E.Nj,D.atC,c8.k3?c9:new C.cCt(c8,x,d8),c9))
b8=c8.ch
if(b8!=null&&b8.length!==0)b6.push(A.dT(D.aUZ,D.d8U,new C.cCu(c8),c9))
B.h.B(c0,A.a([B.aE,A.bI(B.Q,b6,B.aX,B.Q,4,8)],s))}c0.push(B.aN)
b6=c8.ch
b8=b6!=null
if(b8&&b6.length!==0)c1="Custom watermark logo active"
else c1=d7.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(b8&&b6.length!==0)b6=A.G(d8).ax.a===B.av?B.hW:B.c6
else if(d7.length!==0)b6=A.G(d8).ax.a===B.av?B.tE:B.kT
else b6=A.G(d8).ax.a===B.av?B.oO:B.fZ
c0.push(A.c(c1,c9,c9,c9,c9,c9,A.z(c9,c9,b6,c9,c9,c9,c9,c9,c9,c9,c9,11,c9,c9,B.aZ,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9))
c0=A.r(A.a([b4,B.dG,A.H(A.y(c0,B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
b4=g?b7:h
b6=A.i(6)
b8=B.l.M(c8.cx*100)
b4=A.r(A.a([D.d8A,B.cm,A.t(c9,A.c(""+b8+"%",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b4,c9,c9,b6,c9,c9,B.p),c9,c9,c9,c9,B.fN,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a5(c8.cx,0.02,0.3)
b6=A.aFz(28,""+B.l.M(c8.cx*100)+"%",0.3,0.02,new C.cCv(c8),b6)
b8=g?b7:h
c1=A.i(6)
c2=B.l.M(c8.cy*100)
b8=A.r(A.a([D.dlK,B.cm,A.t(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.z(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b8,c9,c9,c1,c9,c9,B.p),c9,c9,c9,c9,B.fN,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a5(c8.cy,0.4,1)
B.h.B(b3,A.a([B.ab,c0,B.ab,b4,b6,D.czo,b8,A.aFz(12,""+B.l.M(c8.cy*100)+"%",1,0.4,new C.cCw(c8),c1)],s))}d6=A.bW(new A.Q(B.eF,A.y(b3,B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aK(d6,1,B.V,-1)))
v=A.i(16)
if(j){k=t.C
if(k==null)k=t.k3}k=k.k(0.6)
j=g?b7:h
h=A.i(10)
j=A.t(c9,A.X(D.aSu,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(j,c9,c9,h,c9,c9,B.p),c9,c9,c9,c9,B.aQ,c9,c9,c9)
h=A.c("Receipt Details & Policies",c9,c9,c9,c9,c9,a2?c9:a1.b1(B.w),c9,c9,c9)
if(a8)g=c9
else{g=t.ry
if(g==null){g=t.C
if(g==null)g=t.k3}g=a5.bn(g)}g=A.r(A.a([j,B.a4,A.H(A.y(A.a([h,A.c("Display toggles, student code of conduct and footer",c9,c9,B.U,c9,c9,g,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
h=u.h(0,d1)
j=A.fi(B.a9,!0,new C.cCx(c8),c9,D.dau,D.d6N,h!==!1)
h=u.h(0,"Terms")
h=A.fi(B.a9,!0,new C.cCy(c8),c9,D.dbD,D.d3t,h!==!1)
d=u.h(0,d2)
d=A.fi(B.a9,!0,new C.cCz(c8),c9,D.df9,D.dmC,d!==!1)
a0=u.h(0,"Logo")
a0=A.fi(B.a9,!0,new C.cCB(c8),c9,D.d2e,D.d6C,a0!==!1)
u=u.h(0,"Contact")
u=A.fi(B.a9,!0,new C.cCC(c8),c9,D.dnA,D.d1i,u!==!1)
a1=A.c("Custom Terms & Policies (Optional)",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9)
a2=A.bF(c9,B.af,!1,c9,!0,B.y,c9,A.bH(),c8.y,c9,c9,c9,c9,c9,2,D.b8e,B.G,!0,c9,!0,c9,!1,c9,B.as,c9,c9,c9,c9,c9,c9,c9,c9,4,c9,c9,!1,"\u2022",c9,new C.cCD(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.aa,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.N,c9,B.P,c9,c9,c9,c9)
v=A.bW(new A.Q(B.eF,A.y(A.a([g,B.ab,j,h,d,a0,u,B.eD,a1,B.aE,D.dkF,B.M,a2,B.R,A.c("Receipt Footer Note",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9),B.M,A.c2(c9,!1,c9,a6,D.b9_,c9,!1,c9,c9,c9,c9,c9,c9,2,c9,!1,new C.cCE(c8),c9,c9,c9,!1,c9,c9,B.N,c9,B.P,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aK(k,1,B.V,-1)))
u=(f?t.k2:a3).k(0.35)
t=A.i(12)
b7=A.X(B.dv,b7,c9,c9,c9,20)
d6=A.aE(new A.cE(B.oJ,A.fG(A.a([w,B.R,i,B.R,d6,B.R,v,B.R,A.bW(new A.Q(B.aD,A.y(A.a([A.r(A.a([b7,B.D,A.c("Where Branding Elements Are Used",c9,c9,c9,c9,c9,b9?c9:e.b1(B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.ad,c8.Z2("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),c8.Z2("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),c8.Z2("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),c8.Z2("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,u,c9,c9,c9,new A.aq(t,B.F)),D.cNp],s),c9,c9,B.aD,c9,c9,!1),c9),c9,c9)
w=A.G(d8)
b5=A.a([new A.b4(0,B.ai,B.Y.k(0.08),B.vp,8)],b5)
v=c8.go?c9:c8.gaGP()
u=A.b_(c9,c9,c9,B.k2,c9,new A.aq(A.i(12),B.F),c9,c9,c9)
t=c8.go
s=t?B.iX:B.uG
return A.cp(d4,c9,d6,A.ef(!0,A.t(c9,A.bn(s,A.c(t?"Saving Template...":"Save Template Settings",c9,c9,c9,c9,c9,B.dR,c9,c9,c9),v,u),B.m,c9,c9,new A.u(w.at,c9,c9,c9,b5,c9,B.p),c9,c9,c9,c9,B.nE,c9,c9,c9),!0,!1,B.a9,!0,!0),!1,c9,c9)},
a1i(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.z(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.eqX().$1$textStyle(v)
case"poppins":return A.ES().$1$textStyle(v)
case"roboto_mono":return C.eqY().$1$textStyle(v)
default:return C.eqW().$1$textStyle(v)}},
oI(d,e,f){return this.a1i(d,null,e,null,f)},
byK(d,e,f){return this.a1i(d,null,e,f,null)},
Kj(d,e){return this.a1i(d,null,e,null,null)},
byL(d,e,f){return this.a1i(null,d,e,null,f)},
aFo(d,e,f){var x=null,w=A.f_(d,x,x)
if(w==null)return A.bj(x,f,f)
return A.mL(B.a2,x,x,new C.cBP(f),B.dO,e,x,f,w,x,x,!1,B.dP,f)},
aFn(d,e){return this.aFo(d,B.k9,e)},
Z2(d,e){var x,w=null,v=this.c
v.toString
v=A.t(w,w,B.m,w,w,new A.u(A.G(v).ax.b,w,w,w,w,w,B.at),w,6,w,D.aLw,w,w,w,6)
x=this.c
x.toString
x=A.G(x)
return new A.Q(B.hY,A.r(A.a([v,A.H(A.aEm(w,w,w,B.hb,w,w,!0,w,A.h6(A.a([A.h6(w,w,w,w,w,w,w,w,w,B.bR,d+": "),A.h6(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.N,w,w,B.cj,B.d7),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["at<~>()","S({background:uu?,backgroundColor:U?,color:U?,decoration:yd?,decorationColor:U?,decorationStyle:Jt?,decorationThickness:am?,fontFeatures:T<Ch>?,fontSize:am?,fontStyle:GZ?,fontWeight:nf?,foreground:uu?,height:am?,letterSpacing:am?,locale:ls?,shadows:T<oa>?,textBaseline:wb?,textStyle:S?,wordSpacing:am?})","AE(nx)","L(a1?)"])
C.bM5.prototype={
$1(d){var x=this.a
return this.b.$1(C.bM2(x.b,x.a.gOR()))},
$S(){return this.c.i("0/(nx)")}}
C.bM6.prototype={
$1(d){var x=this.a
return C.bM2(x.b,x.a.gOR())},
$S:z+2}
C.bqW.prototype={
$0(){var $async$$0=A.j(function(b0,b1){switch(b0){case 2:s=v
x=s.pop()
break
case 1:t.push(b1)
x=u}for(;;)switch(x){case 0:a4=r.a
a5=null
a8=A
a9="plugins.flutter.io/firebase_storage/taskEvent/"
x=3
return A.cq(a4.f,$async$$0,w)
case 3:a6=new a8.xf(a9+b1,B.eK).a7C()
u=5
g=new A.lE(A.hB(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cq(g.F(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.gZ()
p=D.ci0[J.o(q,"taskState")]
if(p===B.Ro){a4.c=!0
o=A.d6(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.zy}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.nZ("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.K(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a1G()
a0=new C.Od(d,a0,p,a0)
a2=$.e2()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.as(A.b8("Future already completed"))
f.jJ(A.pc(m,null))}x=12
break}if(p===B.zy){a4.c=!0
a0=A.d6(J.o(q,"snapshot"),f,e)
a1=$.a1G()
j=new C.Od(d,a0,p,a0)
a0=$.e2()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.GP||p===B.GO||p===B.Rn){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.zy}else a0=!1
x=a0?14:15
break
case 14:k=A.d6(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a1G()
a3=new C.Od(d,a0,p,a0)
a0=$.e2()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cq(A.iT(j),$async$$0,w)
case 16:case 15:if(p===B.GP){a4.c=!0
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
return A.cq(g.aG(),$async$$0,w)
case 17:x=s.pop()
break
case 10:u=2
x=7
break
case 5:u=4
a7=t.pop()
i=A.ac(a7)
h=A.bl(a7)
C.dSg(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cq(null,0,w)
case 2:return A.cq(t.at(-1),1,w)}})
var x=0,w=A.tu($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.tw(w)},
$S:1893}
C.bqU.prototype={
$1(d){return d.iK()},
$S:614}
C.bqV.prototype={
$1(d){return d.aG()},
$S:614}
C.bqX.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e6(x,y.i)},
$S:1895}
C.dlT.prototype={
$1(d){return C.ll(d.b,J.o(this.a,d.a))},
$S:173}
C.cBv.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cBw.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cBu.prototype={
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
n=A.by(o.h(0,"stampEnabled"))
if(n==null){n=p.as
n=n!=null&&n.length!==0}p.at=n
n=A.bc(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.bc(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.P(o.h(0,"watermarkUrl"))
n=A.by(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.bc(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a5(n==null?0.08:n,0.02,0.4)
n=A.bc(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a5(n==null?0.88:n,0.1,0.98)
n=A.bc(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.P(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.P(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dz_(A.P(o.h(0,"fontFamily")))
x=A.P(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d2("FF"+x,q,16)
p.fx=A.bt(B.l.a6(w,24)&255,B.l.a6(w,16)&255,B.l.a6(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.e3(n,n.r,n.e,A.D(n).i("e3<1>"));s.F();){r=s.d
if(o.aq(r))n.j(0,r,A.is(o.h(0,r)))}p.Q=!1},
$S:0}
C.cBB.prototype={
$1(d){var x=null,w=A.a([A.c1(!1,x,x,x,!0,x,x,x,!0,x,x,D.aYd,x,x,x,x,new C.cBy(d),!1,x,x,x,x,x,x,x,x,D.ddb,x,x,x),A.c1(!1,x,x,x,!0,x,x,x,!0,x,x,D.b6l,x,x,x,x,new C.cBz(d),!1,x,x,x,x,x,x,x,x,B.H5,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.c1(!1,x,x,x,!0,x,x,x,!0,x,x,D.aYK,x,x,x,x,new C.cBA(v,d),!1,x,x,x,x,x,x,x,x,D.dlp,x,x,x))
return A.ef(!0,A.bI(B.Q,w,B.aX,B.Q,0,0),!0,!1,B.a9,!0,!0)},
$S:40}
C.cBy.prototype={
$0(){A.a4(this.a,!1).P(B.jh)
return null},
$S:0}
C.cBz.prototype={
$0(){A.a4(this.a,!1).P(B.jS)
return null},
$S:0}
C.cBA.prototype={
$0(){A.a4(this.b,!1).P(null)
var x=this.a
x.t(new C.cBx(x))},
$S:0}
C.cBx.prototype={
$0(){return this.a.as=null},
$S:0}
C.cBC.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cBD.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cBE.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cBK.prototype={
$1(d){var x,w=null,v=A.a([A.c1(!1,w,w,w,!0,w,w,w,!0,w,w,B.CD,w,w,w,w,new C.cBG(d),!1,w,w,w,w,w,w,w,w,B.RR,w,w,w),A.c1(!1,w,w,w,!0,w,w,w,!0,w,w,B.y_,w,w,w,w,new C.cBH(d),!1,w,w,w,w,w,w,w,w,D.d0r,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.c1(!1,w,w,w,!0,w,w,w,!0,w,w,D.b6_,w,w,w,w,new C.cBI(d),!1,w,w,w,w,w,D.dfS,w,w,D.d2G,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.c1(!1,w,w,w,!0,w,w,w,!0,w,w,B.po,w,w,w,w,new C.cBJ(u,d),!1,w,w,w,w,w,w,w,w,D.d5a,w,w,w))
return A.ef(!0,A.bI(B.Q,v,B.aX,B.Q,0,0),!0,!1,B.a9,!0,!0)},
$S:40}
C.cBG.prototype={
$0(){A.a4(this.a,!1).P("gallery")
return null},
$S:0}
C.cBH.prototype={
$0(){A.a4(this.a,!1).P("camera")
return null},
$S:0}
C.cBI.prototype={
$0(){A.a4(this.a,!1).P("use_library_logo")
return null},
$S:0}
C.cBJ.prototype={
$0(){A.a4(this.b,!1).P(null)
var x=this.a
x.t(new C.cBF(x))},
$S:0}
C.cBF.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cBL.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cBM.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cBN.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cBO.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cBR.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cBS.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cBQ.prototype={
$1(d){return this.aVO(d)},
aVO(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:224}
C.cCn.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.avV(x)},
$S:1896}
C.cCo.prototype={
$1(d){var x=this.a
return x.t(new C.cCf(x))},
$S:8}
C.cCf.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cCp.prototype={
$1(d){var x=this.a
return x.t(new C.cCe(x,d))},
$S:2}
C.cCe.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cCA.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k,j
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:m=s.a
l=m.gO().E($.aA(),y.T)
k=l==null?A.dj():l
m.t(new C.cCc(m))
v=3
p=$.f
o=(p==null?$.f=$.J():p).D("[DEFAULT]")
A.C(o,$.a7(),!0)
p=A.a2(new A.I(o))
x=6
return A.d(new A.nr(p).Du(k),$async$$0)
case 6:r=e
p=s.b
if(p.e!=null)p.K(y.q).f.a1(A.aQ(null,null,null,B.W,B.a6,B.y,null,A.c("Synced counter to #"+B.d.eh(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
j=u.pop()
q=A.ac(j)
p=s.b
if(p.e!=null)p.K(y.q).f.a1(A.aQ(null,null,null,null,null,B.y,null,A.c("Repair failed: "+A.q(q),null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(m.c!=null)m.t(new C.cCd(m))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cCc.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cCd.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cCF.prototype={
$1(d){var x=null,w=this.a,v=A.a_(w.fx.q(0,d)?B.B:B.an,3),u=w.fx.q(0,d)?A.a([new A.b4(1,B.ai,d.k(0.5),B.a0,8)],y.V):x,t=w.fx.q(0,d)?D.aXn:x
return A.fk(x,A.k9(t,x,B.bm,new A.u(d,x,v,x,u,x,B.at),B.jE,x,36,D.aLf,x,36),B.G,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cCb(w,d),x,x,x,x,x,x,!1,B.ci)},
$S:1897}
C.cCb.prototype={
$0(){var x=this.a
return x.t(new C.cBU(x,this.b))},
$S:0}
C.cBU.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cCG.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b3S(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.t(new C.cCa(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cCa.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cCH.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.eZ(x,x,x,A.c(d.b,x,x,x,x,x,w.byL(v,12,u?B.w:B.aZ),x,x,x),x,x,new C.cC9(w,d),x,u,x,x,x)},
$S:1898}
C.cC9.prototype={
$1(d){var x=this.a
x.t(new C.cBT(x,this.b))},
$S:2}
C.cBT.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cCI.prototype={
$1(d){var x=this.a
return x.t(new C.cC8(x,d))},
$S:2}
C.cC8.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cCJ.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q,p
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:p=u.a
p.t(new C.cC4(p))
try{r=p.as
r.toString
t=A.dy5(r,225)
p.t(new C.cC5(p,t))
if(p.c!=null)u.b.K(y.q).f.a1(D.cNW)}catch(o){s=A.ac(o)
if(p.c!=null)u.b.K(y.q).f.a1(A.aQ(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))}finally{if(p.c!=null)p.t(new C.cC6(p))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cC4.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cC5.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cC6.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cCK.prototype={
$0(){var x=this.a
return x.t(new C.cC3(x))},
$S:0}
C.cC3.prototype={
$0(){return this.a.as=null},
$S:0}
C.cCL.prototype={
$1(d){var x=this.a
return x.t(new C.cC2(x,d))},
$S:73}
C.cC2.prototype={
$0(){return this.a.ax=A.yF(B.l.N(this.b,1))},
$S:0}
C.cCq.prototype={
$1(d){var x=this.a
return x.t(new C.cC1(x,this.b))},
$S:2}
C.cC1.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cCr.prototype={
$1(d){var x=this.a
return x.t(new C.cC0(x,d))},
$S:73}
C.cC0.prototype={
$0(){return this.a.ay=A.yF(B.l.N(this.b,2))},
$S:0}
C.cCs.prototype={
$1(d){var x=this.a
return x.t(new C.cC_(x,d))},
$S:2}
C.cC_.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cCt.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.t(new C.cCm(q))
try{t=A.dy5(u.b,225)
q.t(new C.cBY(q,t))
if(q.c!=null)u.c.K(y.q).f.a1(D.cPS)}catch(p){s=A.ac(p)
if(q.c!=null)u.c.K(y.q).f.a1(A.aQ(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.K,null,null,null,null,null,null,null,null,null,null))}finally{if(q.c!=null)q.t(new C.cBZ(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cCm.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cBY.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cBZ.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cCu.prototype={
$0(){var x=this.a
return x.t(new C.cCl(x))},
$S:0}
C.cCl.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cCv.prototype={
$1(d){var x=this.a
return x.t(new C.cCk(x,d))},
$S:73}
C.cCk.prototype={
$0(){return this.a.cx=A.yF(B.l.N(this.b,2))},
$S:0}
C.cCw.prototype={
$1(d){var x=this.a
return x.t(new C.cCj(x,d))},
$S:73}
C.cCj.prototype={
$0(){return this.a.cy=A.yF(B.l.N(this.b,2))},
$S:0}
C.cCx.prototype={
$1(d){var x=this.a
return x.t(new C.cCi(x,d))},
$S:2}
C.cCi.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cCy.prototype={
$1(d){var x=this.a
return x.t(new C.cCh(x,d))},
$S:2}
C.cCh.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cCz.prototype={
$1(d){var x=this.a
return x.t(new C.cCg(x,d))},
$S:2}
C.cCg.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cCB.prototype={
$1(d){var x=this.a
return x.t(new C.cC7(x,d))},
$S:2}
C.cC7.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cCC.prototype={
$1(d){var x=this.a
return x.t(new C.cBX(x,d))},
$S:2}
C.cBX.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cCD.prototype={
$1(d){var x=this.a
return x.t(new C.cBW(x))},
$S:8}
C.cBW.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cCE.prototype={
$1(d){var x=this.a
return x.t(new C.cBV(x))},
$S:8}
C.cBV.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cBP.prototype={
$3(d,e,f){var x=this.a
return A.bj(null,x,x)},
$S:1899};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"eqB","EF",3)
var u
w(u=C.ajM.prototype,"gaF7","Fj",0)
w(u,"gaF8","Fk",0)
w(u,"gaGP","KB",0)
w(u,"gbyM","Rw",0)
v(C,"eqW",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hS",function(){var t=null
return C.hS(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hS(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hS(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hS(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hS(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hS(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hS(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hS(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hS(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hS(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hS(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hS(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hS(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hS(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hS(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hS(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hS(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hS(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"eqX",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hT",function(){var t=null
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
v(C,"eqY",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hY",function(){var t=null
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
return C.hY(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.UG,A.avB)
w(A.a1,[C.aap,C.aGE,C.AE,C.NK,C.Hs,C.Vt,C.a6Y,C.Vy,C.a73,C.a6Z,C.bfT])
w(A.nT,[C.bM5,C.bM6,C.bqU,C.bqV,C.bqX,C.dlT,C.cBB,C.cBK,C.cBQ,C.cCo,C.cCp,C.cCF,C.cCH,C.cC9,C.cCI,C.cCL,C.cCq,C.cCr,C.cCs,C.cCv,C.cCw,C.cCx,C.cCy,C.cCz,C.cCB,C.cCC,C.cCD,C.cCE,C.cBP])
x(C.aHm,C.aGE)
x(C.a88,A.avE)
x(C.aAG,A.xW)
x(C.bqT,A.aGF)
w(A.rp,[C.bqW,C.cBv,C.cBw,C.cBu,C.cBy,C.cBz,C.cBA,C.cBx,C.cBC,C.cBD,C.cBE,C.cBG,C.cBH,C.cBI,C.cBJ,C.cBF,C.cBL,C.cBM,C.cBN,C.cBO,C.cBR,C.cBS,C.cCf,C.cCe,C.cCA,C.cCc,C.cCd,C.cCb,C.cBU,C.cCG,C.cCa,C.cBT,C.cC8,C.cCJ,C.cC4,C.cC5,C.cC6,C.cCK,C.cC3,C.cC2,C.cC1,C.cC0,C.cC_,C.cCt,C.cCm,C.cBY,C.cBZ,C.cCu,C.cCl,C.cCk,C.cCj,C.cCi,C.cCh,C.cCg,C.cC7,C.cBX,C.cBW,C.cBV])
x(C.bqI,C.bqT)
x(C.Od,A.nx)
x(C.zJ,A.Ed)
x(C.cxL,A.Yv)
x(C.Is,A.rr)
x(C.ajM,A.qf)
x(C.cCn,A.rq)})()
A.B9(b.typeUniverse,JSON.parse('{"aGE":{"at":["AE"]},"aHm":{"at":["AE"]},"aAG":{"xW":[]},"Od":{"nx":[]},"Is":{"ak":[],"w":[]},"ajM":{"ap":["Is"]}}'))
var y=(function rtii(){var x=A.aC
return{J:x("os"),P:x("cy<hJ?>"),U:x("cy<ad<e,@>?>"),I:x("il<a1?>"),Q:x("qc"),L:x("ck"),r:x("bY"),D:x("l8"),g:x("NA"),Y:x("zJ"),V:x("a5<b4>"),O:x("a5<U>"),R:x("a5<mj>"),p:x("a5<w>"),j:x("T<@>"),W:x("T<a1?>"),f:x("ad<@,@>"),E:x("V<U,w>"),K:x("a1"),N:x("e"),h:x("AE"),i:x("nx"),F:x("el"),l:x("w"),M:x("bK<nx>"),u:x("aT<nx>"),q:x("r8"),y:x("lE<@>"),v:x("a8"),z:x("@"),S:x("Vt?"),w:x("Hs?"),A:x("T<a1?>?"),n:x("ad<a1?,a1?>?"),X:x("a1?"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.UN=new C.cxL()
D.aZN=new A.A(B.xZ,36,B.aO,null,null,null)
D.aCe=new A.db(B.a2,null,null,D.aZN,null)
D.b0u=new A.A(B.ZQ,36,B.aO,null,null,null)
D.aCG=new A.db(B.a2,null,null,D.b0u,null)
D.aIN=new A.mc(28,null,null,null,null,null)
D.aLf=new A.ai(0,0,10,0)
D.aLw=new A.ai(0,5,8,0)
D.aSu=new A.a3(62848,"MaterialIcons",null,!1)
D.aUe=new A.a3(983528,"MaterialIcons",null,!1)
D.aUZ=new A.A(B.ph,16,B.bv,null,null,null)
D.aXn=new A.A(B.nV,18,B.B,null,null,null)
D.aQX=new A.a3(57648,"MaterialIcons",null,!1)
D.aYd=new A.A(D.aQX,null,null,null,null,null)
D.aYK=new A.A(B.LU,null,B.a5,null,null,null)
D.aYL=new A.A(B.un,18,null,null,null,null)
D.a0V=new A.A(B.LV,10,B.B,null,null,null)
D.b11=new A.A(B.a_z,null,null,null,null,null)
D.b6_=new A.A(B.us,null,B.bv,null,null,null)
D.aRo=new A.a3(58554,"MaterialIcons",null,!1)
D.b6l=new A.A(D.aRo,null,null,null,null,null)
D.b8e=new A.aV(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.aRa=new A.a3(58044,"MaterialIcons",null,!1)
D.aXi=new A.A(D.aRa,null,null,null,null,null)
D.b9_=new A.aV(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aXi,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.ba6=new C.zJ(0,"paused")
D.ba7=new C.zJ(1,"running")
D.ba8=new C.zJ(2,"success")
D.ba9=new C.zJ(3,"canceled")
D.baa=new C.zJ(4,"error")
D.bYk=x([D.ba6,D.ba7,D.ba8,D.ba9,D.baa],A.aC("a5<zJ>"))
D.cHe=new A.bh(-12,"-12\xb0 (Authentic)")
D.cHb=new A.bh(0,"0\xb0 (Straight)")
D.cGR=new A.bh(-20,"-20\xb0 (Tilt)")
D.cGG=new A.bh(12,"+12\xb0 (Right)")
D.c_y=x([D.cHe,D.cHb,D.cGR,D.cGG],A.aC("a5<+(am,e)>"))
D.ci0=x([B.Rn,B.GO,B.GP,B.zy,B.Ro],A.aC("a5<DN>"))
D.aNn=new A.ai(4,0,0,8)
D.dbU=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.kI,null,null,null,null,null,null,null,null)
D.czo=new A.Q(D.aNn,D.dbU,null)
D.cNp=new A.cR(null,120,null,null)
D.d4b=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cNW=new A.bL(D.d4b,B.W,null,null,null,null,null,null,null,null,null,null,null,B.K,!1,null,null,null,B.y,null)
D.dkZ=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cOn=new A.bL(D.dkZ,B.W,null,null,null,null,null,null,B.a6,null,null,null,null,B.K,!1,null,null,null,B.y,null)
D.dke=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cPS=new A.bL(D.dke,B.W,null,null,null,null,null,null,null,null,null,null,null,B.K,!1,null,null,null,B.y,null)
D.d0r=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d1i=new A.h("Show Helpline & Email",null,B.i7,null,null,null,null,null,null,null,null)
D.d1j=new A.h("Stamp Rotation Angle",null,B.iA,null,null,null,null,null,null,null,null)
D.d2e=new A.h("Renders transparent high-res logo alongside title",null,B.cN,null,null,null,null,null,null,null,null)
D.d2G=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d3t=new A.h("Show Terms & Conditions",null,B.i7,null,null,null,null,null,null,null,null)
D.d54=new A.h("Presets: ",null,B.q5,null,null,null,null,null,null,null,null)
D.d5a=new A.h("Remove Custom Watermark",null,B.js,null,null,null,null,null,null,null,null)
D.d61=new A.h("Background Watermark Logo",null,B.fT,null,null,null,null,null,null,null,null)
D.d6C=new A.h("Show Library Logo in Header",null,B.i7,null,null,null,null,null,null,null,null)
D.d6N=new A.h("Show Allocated Seat & Hall",null,B.i7,null,null,null,null,null,null,null,null)
D.d7y=new A.h("A4 Full Sheet",null,B.GZ,null,null,null,null,null,null,null,null)
D.d8A=new A.h("Watermark Faintness / Opacity",null,B.iA,null,null,null,null,null,null,null,null)
D.cTB=new A.S(!0,B.bv,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.d8U=new A.h("Revert to Main Logo",null,D.cTB,null,null,null,null,null,null,null,null)
D.dau=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cN,null,null,null,null,null,null,null,null)
D.dbD=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cN,null,null,null,null,null,null,null,null)
D.dcL=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.eb,null,null,null,null,null,null,null,null)
D.ddb=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.ddi=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.i7,null,null,null,null,null,null,null,null)
D.df9=new A.h("Includes authorized signature line below the official seal",null,B.cN,null,null,null,null,null,null,null,null)
D.dfS=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dgI=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.atC=new A.h("Auto-Remove Paper Background",null,B.bJ,null,null,null,null,null,null,null,null)
D.dj3=new A.h("Remove Stamp",null,B.RM,null,null,null,null,null,null,null,null)
D.dkF=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.q5,null,null,null,null,null,null,null,null)
D.dlp=new A.h("Remove Stamp",null,B.js,null,null,null,null,null,null,null,null)
D.dlK=new A.h("Watermark Size / Coverage",null,B.iA,null,null,null,null,null,null,null,null)
D.dmC=new A.h("Show Authorized Signatory Line",null,B.i7,null,null,null,null,null,null,null,null)
D.dnA=new A.h("Prints official helpline and reception email under title",null,B.cN,null,null,null,null,null,null,null,null)
D.dnO=new A.h("Stamp Size / Scale",null,B.iA,null,null,null,null,null,null,null,null)
D.dpU=A.ce("UG")
D.dqi=A.ce("aap")
D.dqq=A.ce("AE")})();(function staticFields(){$.dxA=A.F(y.N,A.aC("UG"))
$.e8D=A.F(y.N,A.aC("a88"))
$.dKF=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"ey5","dDM",()=>new C.bfT(B.d.gcs("")?".":""))})()};
(a=>{a["PemwIMQaL3tnpsuN0PXA8qG7MK0="]=a.current})($__dart_deferred_initializers__);