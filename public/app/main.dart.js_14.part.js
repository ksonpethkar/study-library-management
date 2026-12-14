((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
e9M(d){var x,w,v,u,t=d.a,s=t.b.r
if(s==null){x=t.a
if(x==="[DEFAULT]")C.dVr("No default storage bucket could be found. Ensure you have correctly followed the Getting Started guide.")
else C.dVr("No storage bucket could be found for the app '"+x+"'. Ensure you have set the [storageBucket] on [FirebaseOptions] whilst initializing the secondary Firebase app.")}s.toString
if(B.c.aL(s,"gs://"))w=B.c.ik(s,"gs://","")
else w=s
t=t.a
v=t+"|"+w
if($.dB8.ap(v)){t=$.dB8.h(0,v)
t.toString
return t}u=new C.UZ(d,w,t,"plugins.flutter.io/firebase_storage")
$.dB8.j(0,v,u)
return u},
dVr(d){throw A.w(A.e9E("no-bucket",d,"firebase_storage",null))},
aaK(d,e){A.C(e,$.dyI(),!0)
return new C.aaJ(e,d)},
bN2(d,e){A.C(e,$.a2_(),!0)
return new C.AN(e,d)},
UZ:function UZ(d,e,f,g){var _=this
_.c=null
_.d=d
_.e=e
_.a=f
_.b=g},
aaJ:function aaJ(d,e){this.a=d
this.b=e},
aH6:function aH6(){},
bN5:function bN5(d,e,f){this.a=d
this.b=e
this.c=f},
bN6:function bN6(d){this.a=d},
aHP:function aHP(d,e){this.a=d
this.b=e},
AN:function AN(d,e){this.a=d
this.b=e},
ecj(d){return new C.VQ(d.a,d.b,d.c,d.d,d.e,d.f)},
a8r:function a8r(d,e,f,g,h){var _=this
_.e=d
_.f=e
_.r=f
_.a=g
_.b=h},
dOm(d,e){var x=A.dCH(e),w=$.dyI()
x=new C.aB7(x,d)
$.e2().j(0,x,w)
return x},
aB7:function aB7(d,e){this.a=d
this.b=e},
ecl(d,e,f,g,h){var x,w,v=e.b
v=$.dHm().a80(new C.NV(e.ght().a.a,null,v),new C.HD(v,f,"putData"),g,C.ecj(h),d)
x=$.dyK()
w=new C.brp(v,e)
$.e2().j(0,w,x)
w.b7l(d,e,f,v)
return w},
brA:function brA(){},
brD:function brD(d,e){this.a=d
this.b=e},
brB:function brB(){},
brC:function brC(){},
brE:function brE(d){this.a=d},
brp:function brp(d,e){var _=this
_.b=null
_.c=!1
_.d=null
_.e=$
_.f=d
_.w=e
_.x=$},
ecn(d,e,f){var x=$.a2_(),w=new C.Op(d,f,e,f)
$.e2().j(0,w,x)
return w},
Op:function Op(d,e,f,g){var _=this
_.c=d
_.d=e
_.a=f
_.b=g},
dUv(d,e,f){var x,w,v,u=null
if(d==null)throw A.w(A.mW("channel-error",u,'Unable to establish connection on channel: "'+e+'".',u))
else{x=J.aS(d)
if(x.gH(d)>1){w=x.h(d,0)
w.toString
A.bg(w)
v=A.Q(x.h(d,1))
throw A.w(A.mW(w,x.h(d,2),v,u))}else if(x.gck(d)&&x.h(d,0)==null)throw A.w(A.mW("null-error",u,"Host platform returned null value for non-null return value.",u))}return A.dm(d)},
ln(d,e){var x,w,v,u,t,s
if(d==null?e==null:d===e)return!0
if(typeof d=="number"&&typeof e=="number"){if(isNaN(d)&&isNaN(e))return!0
return!1}x=y.j
if(x.b(d)&&x.b(e))return J.aa(d)===J.aa(e)&&A.NO(d,0,y.z).hh(0,new C.dp4(e))
x=y.f
if(x.b(d)&&x.b(e)){if(d.gH(d)!==e.gH(e))return!1
for(x=d.geY(),x=x.gaf(x);x.F();){w=x.ga1()
u=e.geY()
u=u.gaf(u)
t=w.a
for(;;){if(!u.F()){v=!1
break}s=u.ga1()
if(C.ln(t,s.a))if(C.ln(w.b,s.b)){v=!0
break}else return!1}if(!v)return!1}return!0}return J.p(d,e)},
EQ(d){var x,w,v
if(y.j.b(d))return A.bs(J.f0(d,C.eum(),y.X))
if(y.f.b(d)){for(x=d.geY(),x=x.gaf(x),w=0;x.F();){v=x.ga1()
w+=(C.EQ(v.a)*31^C.EQ(v.b))>>>0}return w}x=typeof d=="number"
if(x&&isNaN(d))return B.j.gJ(9221120237041091e3)
if(x&&d===0)return B.j.gJ(0)
return J.aL(d)},
dp4:function dp4(d){this.a=d},
zV:function zV(d,e){this.a=d
this.b=e},
NV:function NV(d,e,f){this.a=d
this.b=e
this.c=f},
HD:function HD(d,e,f){this.a=d
this.b=e
this.c=f},
VL:function VL(d){this.a=d},
a7h:function a7h(d,e){this.a=d
this.b=e},
VQ:function VQ(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
a7n:function a7n(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
a7i:function a7i(d,e,f){this.a=d
this.b=e
this.c=f},
cAm:function cAm(){},
bgx:function bgx(d){this.b=d},
ef5(){return new C.ID(null)},
ID:function ID(d){this.a=d},
ak9:function ak9(d,e,f,g,h){var _=this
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
cE6:function cE6(d){this.a=d},
cE7:function cE7(d){this.a=d},
cE5:function cE5(d,e){this.a=d
this.b=e},
cEc:function cEc(d){this.a=d},
cE9:function cE9(d){this.a=d},
cEa:function cEa(d){this.a=d},
cEb:function cEb(d,e){this.a=d
this.b=e},
cE8:function cE8(d){this.a=d},
cEd:function cEd(d){this.a=d},
cEe:function cEe(d,e){this.a=d
this.b=e},
cEf:function cEf(d){this.a=d},
cEl:function cEl(d,e){this.a=d
this.b=e},
cEh:function cEh(d){this.a=d},
cEi:function cEi(d){this.a=d},
cEj:function cEj(d){this.a=d},
cEk:function cEk(d,e){this.a=d
this.b=e},
cEg:function cEg(d){this.a=d},
cEm:function cEm(d,e){this.a=d
this.b=e},
cEn:function cEn(d){this.a=d},
cEo:function cEo(d,e){this.a=d
this.b=e},
cEp:function cEp(d){this.a=d},
cEs:function cEs(d){this.a=d},
cEt:function cEt(d){this.a=d},
cEr:function cEr(d){this.a=d},
cEZ:function cEZ(d){this.a=d},
cF_:function cF_(d){this.a=d},
cER:function cER(d){this.a=d},
cF0:function cF0(d){this.a=d},
cEQ:function cEQ(d,e){this.a=d
this.b=e},
cFb:function cFb(d,e){this.a=d
this.b=e},
cEO:function cEO(d){this.a=d},
cEP:function cEP(d){this.a=d},
cFg:function cFg(d){this.a=d},
cEN:function cEN(d,e){this.a=d
this.b=e},
cEv:function cEv(d,e){this.a=d
this.b=e},
cFh:function cFh(d,e){this.a=d
this.b=e},
cEM:function cEM(d,e){this.a=d
this.b=e},
cFi:function cFi(d){this.a=d},
cEL:function cEL(d,e){this.a=d
this.b=e},
cEu:function cEu(d,e){this.a=d
this.b=e},
cFj:function cFj(d){this.a=d},
cEK:function cEK(d,e){this.a=d
this.b=e},
cFk:function cFk(d,e){this.a=d
this.b=e},
cEG:function cEG(d){this.a=d},
cEH:function cEH(d,e){this.a=d
this.b=e},
cEI:function cEI(d){this.a=d},
cFl:function cFl(d){this.a=d},
cEF:function cEF(d){this.a=d},
cFm:function cFm(d){this.a=d},
cEE:function cEE(d,e){this.a=d
this.b=e},
cF1:function cF1(d,e){this.a=d
this.b=e},
cED:function cED(d,e){this.a=d
this.b=e},
cF2:function cF2(d){this.a=d},
cEC:function cEC(d,e){this.a=d
this.b=e},
cF3:function cF3(d){this.a=d},
cEB:function cEB(d,e){this.a=d
this.b=e},
cF4:function cF4(d,e,f){this.a=d
this.b=e
this.c=f},
cEY:function cEY(d){this.a=d},
cEz:function cEz(d,e){this.a=d
this.b=e},
cEA:function cEA(d){this.a=d},
cF5:function cF5(d){this.a=d},
cEX:function cEX(d){this.a=d},
cF6:function cF6(d){this.a=d},
cEW:function cEW(d,e){this.a=d
this.b=e},
cF7:function cF7(d){this.a=d},
cEV:function cEV(d,e){this.a=d
this.b=e},
cF8:function cF8(d){this.a=d},
cEU:function cEU(d,e){this.a=d
this.b=e},
cF9:function cF9(d){this.a=d},
cET:function cET(d,e){this.a=d
this.b=e},
cFa:function cFa(d){this.a=d},
cES:function cES(d,e){this.a=d
this.b=e},
cFc:function cFc(d){this.a=d},
cEJ:function cEJ(d,e){this.a=d
this.b=e},
cFd:function cFd(d){this.a=d},
cEy:function cEy(d,e){this.a=d
this.b=e},
cFe:function cFe(d){this.a=d},
cEx:function cEx(d){this.a=d},
cFf:function cFf(d){this.a=d},
cEw:function cEw(d){this.a=d},
cEq:function cEq(d){this.a=d},
dVS(d,e){if(!y.L.b(d)||!(d instanceof A.qJ))A.oJ(d,e)
A.oJ(new A.o2("firebase_storage",d.b,d.a,null),e)},
ers(d,e,f){var x=A.pf(d,e),w=new A.aT($.b1,f.i("aT<0>"))
w.nf(x)
return w},
hU(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KT(d,e,f,g,h,i,j,"NotoSans",k,l,m,n,A.K([B.ra,new A.bY("6d4604afa5f04060d950a66a87213263b042aae55facf737c91367cddaebe0ce",555852),B.nS,new A.bY("ed433ee86e1204a87c81a316e6354d12e6da0366cc5161a5af6cbb1dba42dd2d",557112),B.nT,new A.bY("8510ce55560568b5ef3bcd837ad99fc5dff9183339a20d9e9128ae23ae945e24",556896),B.nU,new A.bY("61ea1e781b9d7b10db9b4a6aa2d855cf2215c316c7cb700aeb067a0440d031e0",556300),B.nV,new A.bY("86553647e178b7a8f5f613ef27d057b69168db555caa4235d1bfee92d01d0273",558152),B.nW,new A.bY("6c302f0c3ac2c7afcfde0f124337360cdceda4f28564fab69d39460e5ecb4392",558384),B.nX,new A.bY("1c657f0687537f6987bb0db652a59dbf90843778c641a0a53ac020372cac10d1",557984),B.pf,new A.bY("942cf876c28c70221162855a2526ead64a9549179ba686215318a5b5216d40a8",558296),B.rh,new A.bY("88894fb78c78bacbfcd1cc7c042abdeb3a9b8039b0cfdef3e745dd4c6b560002",557188),B.xy,new A.bY("ad2425f33f14dd5f7830c02c40ade2d521ea8df3466655fbe55e18ad92e76bb9",571668),B.rb,new A.bY("a30d921dd9f291bbf8a782833570fee090922303f0f730dbe6ca79d0e39da4cf",572400),B.rc,new A.bY("b6b6e33dc999dff2af1ca927ae7ae9a77ddbac8c518a5c9d0b28921debe0533a",572404),B.rd,new A.bY("9f15655bceebde7d143c5985eb8b26d73df858dd35578a65c332fd1a8bd7ebc0",570360),B.re,new A.bY("23fbd5464cde824423f0661dea66de6ebd5e97d5056ccfb11852761dae75e714",575076),B.rf,new A.bY("4adf048b950f3de6fa34525b5758442b3225169672c0c5642f8510a5a9e280f5",572368),B.rg,new A.bY("ffff9b7a49b243730ebe3341b16d008a72dc3af1c5a761fc9b77a272f229ee5a",572228),B.um,new A.bY("c937ff3fbf103d2abd2a1180cd8cd77ca8599c6684a57e30149bee8582343558",572316),B.xz,new A.bY("2aa705c8678c53e12eab4b6b1e0aba10b6586b272b55e117f69183aad168b567",571024)],y.D,y.r),o,p,q,r,s,t,u,v)},
hV(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KT(d,e,f,g,h,i,j,"NotoSerif",k,l,m,n,A.K([B.ra,new A.bY("b74191583800ec43403f0f36ea56fc9f8410cf71fabd95ed9dafa0d155ead0dd",444480),B.nS,new A.bY("83bde39565b5439caf4a5f3c617f8f3073a7f1d4263d94b9981bff28a3a2e9dc",444976),B.nT,new A.bY("6ecad1000f222bbecd26506dbbca1a075d09dceac3d2766fa5bc2f0470e25786",445012),B.nU,new A.bY("a6e0283968e506c67c3d4ff94093e3ff9f4d7ec3c704ff1cb51382f1e45b66b9",444040),B.nV,new A.bY("573f2e6c8b0eb3d8c159af7700b9968a51fec14d596c7bd81cd62dea6a7f9eb2",445424),B.nW,new A.bY("468d67b7f26a6f8ab83cf43a71de164d1580f62b0c36403e56d5e2963a275d6b",445580),B.nX,new A.bY("1cff8098b873570abf5e194f781e85078d6b250ef5b95eb1e03c390f2ab223e2",445524),B.pf,new A.bY("fb0883890d17c808beb303f586ce302c0d880707fc3ba429cc13111d48670795",446164),B.rh,new A.bY("8f3875c332a4be851f3f6e36410ec41991da972980150a87bfbb24728c1ea0d3",445544),B.xy,new A.bY("6195294f9ca19ef58580818ecf172b3091633d13f44d939ca4cc3772ae8656dc",477936),B.rb,new A.bY("7fe8c904cb3028bc9a106c95f71b3c66d8830cc38d44182499ae55bea5ad74a2",478460),B.rc,new A.bY("79f28a2889179ab380349d59c99406378967fb49b88c9874ca6fa055f4a20856",478108),B.rd,new A.bY("5b92042eafecb92afc515cd3507891dfb3cb7e66aa7feb0f0ac4c94d5106b606",476376),B.re,new A.bY("5199f10b31e173eaf9289dce837f135565aa196c3c0f0b7421ecf788ae6952f5",477184),B.rf,new A.bY("7cb14d1062b02ca48ba571545c882ab9227b9fd40c5e78fb941dc0cdd2c15f19",477244),B.rg,new A.bY("7c7f44785dfaca5808d42ab219acdd42a19a0a68bae142084b594263bc47b1eb",476572),B.um,new A.bY("06bb97c589242764bcde8d3714a775440a5772d9cc2e76bf8849d7bda4c9cb47",477852),B.xz,new A.bY("9445924a035b0eca9646e2e766e9ba9a0908573c8350b2a509067b9c011b756d",477688)],y.D,y.r),o,p,q,r,s,t,u,v)},
i_(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v){return A.KT(d,e,f,g,h,i,j,"RobotoMono",k,l,m,n,A.K([B.ra,new A.bY("66fb0366a5fd5462019e22f6ae0a30741dc8f27c0474ff3901dab196212bc956",79984),B.nS,new A.bY("63e70a90afce275e05c817eb2ffffadc2e2daf1073d6cea50181c0f8dc89b6cc",79916),B.nT,new A.bY("0707339daafe005a4f25ffb35c018208ac02f1c35b14405773f36d88a9aad07e",79684),B.nU,new A.bY("c75c21ddc0cad53a5651e0cbb4a0184d71f0b72d05405d2e4121f637479da64e",78924),B.nV,new A.bY("54baeda3df34bf23cfdbdb1a5f162649b8c1ef120944956e9947df76748a384d",78912),B.nW,new A.bY("6693e9456a6412291b6ef0b72b5db1f562392e7f75a7e1665235c48687925d14",79180),B.nX,new A.bY("45c45339ebd8a59b3fc2b1570f504590bb38c546a73d4fc5a98c3f113a0cedb6",79100),B.xy,new A.bY("73bc8efc8111f9ef7909f0d2fbfe8052cd2342f5a84946633ec03e47d887173b",84908),B.rb,new A.bY("4777918f2e0d08fc113e3ee2759623d3bb44feb7434b6432b8fcab21ddad9c85",85280),B.rc,new A.bY("8add2d7b1ee8fca607961238f84c1bd980f5e817cb19d45b70f62b1f6399c25c",85556),B.rd,new A.bY("fe328c08d828298532dac394416685cb4cd6d16dfc3d95e943e13f2683c40aee",85632),B.re,new A.bY("faadce56c40af2eceb8c364613d8d5d987fe1ec50974af0c4be0a76c0b2a5992",85712),B.rf,new A.bY("2f71241c7ea4c844055ff35acbeba8cab989e938551cbaa2d2adb7cbcc8d8ded",85752),B.rg,new A.bY("3cd6f4b8ba5f447fafc30130d8c3277aa2f6b5ba5a7c23706ddb78394733a7cf",85892)],y.D,y.r),o,p,q,r,s,t,u,v)}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[5],C)
D=c[29]
E=c[26]
C.UZ.prototype={
t(d,e){if(e==null)return!1
return e instanceof C.UZ&&e.d.a.a===this.d.a.a&&e.e===this.e},
gJ(d){return A.aN(this.d.a.a,this.e,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dtn.p(0)+"(app: "+this.d.a.a+", bucket: "+this.e+")"}}
C.aaJ.prototype={
gdi(){return B.h.gak(this.a.a.a.split("/"))},
bKX(d){var x,w
if(d.e!=null)return d
x=B.h.gak(this.a.a.a.split("/"))
w=$.dyR().aoy(x,null)
if(w==null)return d
return new A.Yv(d.a,d.b,d.c,d.d,w,d.f)},
t(d,e){if(e==null)return!1
return e instanceof C.aaJ&&e.a.a.a===this.a.a.a&&e.b.t(0,this.b)},
gJ(d){return A.aN(this.b,this.a.a.a,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){return D.dtM.p(0)+"(app: "+this.b.d.a.a+", fullPath: "+this.a.a.a+")"}}
C.aH6.prototype={
p7(d,e){return this.bNT(d,e)},
cU(d){return this.p7(d,null)},
bNT(d,e){var x=0,w=A.n(y.h),v,u=this,t
var $async$p7=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHH().p7(d,e),$async$p7)
case 3:v=C.bN2(u.b,t.gP_())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$p7,w)},
eB(d,e,f){return this.a.gHH().eB(new C.bN5(this,d,f),e,f)},
bt(d,e){return this.eB(d,null,e)},
jt(d){var x=0,w=A.n(y.h),v,u=this,t
var $async$jt=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:t=u.a
x=3
return A.d(t.gHH().jt(d),$async$jt)
case 3:v=C.bN2(u.b,t.gP_())
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$jt,w)},
lF(d,e){return this.a.gHH().bt(new C.bN6(this),y.h).lF(d,e)},
hR(d){return this.lF(d,null)},
$ias:1}
C.aHP.prototype={}
C.AN.prototype={
t(d,e){var x,w
if(e==null)return!1
if(e instanceof C.AN){x=e.b
w=this.b
x=C.aaK(x,e.a.gN()).t(0,C.aaK(w,this.a.gN()))&&x.t(0,w)}else x=!1
return x},
gJ(d){var x=this.b
return A.aN(x,C.aaK(x,this.a.gN()),B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b,B.b)},
p(d){var x=this.a
return D.dtU.p(0)+"(ref: "+C.aaK(this.b,x.gN()).p(0)+", state: "+x.gbl().p(0)+")"}}
C.a8r.prototype={
aOu(d,e){var x,w=d.a.a+"|"+e,v=$.eci,u=v.h(0,w)
if(u==null){u=$.b0a()
x=new C.a8r(12e4,6e5,6e5,d,e)
$.e2().j(0,x,u)
v.j(0,w,x)
v=x}else v=u
return v},
aqz(d){return C.dOm(this,d)}}
C.aB7.prototype={
gc0Q(){var x=this.b
return new C.NV(x.ght().a.a,null,x.b)},
gc0R(){var x=this.a.a
return new C.HD(this.b.b,x,B.h.gak(x.split("/")))},
v0(){var x=0,w=A.n(y.N),v,u=2,t=[],s=this,r,q,p,o,n
var $async$v0=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d($.dHm().a8_(s.gc0Q(),s.gc0R()),$async$v0)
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
p=A.bm(n)
C.dVS(q,p)
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$v0,w)},
aq_(d,e){var x=$.dOi
$.dOi=x+1
return C.ecl(x,this.b,this.a.a,d,e)}}
C.brA.prototype={
b7l(d,e,f,g){var x=this,w=new C.brD(x,f).$0()
x.e=A.i3(w,new C.brB(),new C.brC(),A.D(w).i("aR.T"))
x.x=C.ecn(x.w,B.GX,A.K(["path",f,"bytesTransferred",0,"totalBytes",1],y.N,y.z))},
gP_(){var x=this.x
x===$&&A.b()
return x},
gHH(){var x=0,w=A.n(y.i),v,u=this,t
var $async$gHH=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:t=u.c
if(t&&u.b==null){t=u.x
t===$&&A.b()
v=A.e6(t,y.i)
x=1
break}else if(t&&u.b!=null){t=u.b
t.toString
v=C.ers(t,A.pS(),y.i)
x=1
break}else{t=u.e
t===$&&A.b()
t.gak(0).cU(new C.brE(u))
t=u.d
v=(t==null?u.d=new A.bL(new A.aT($.b1,y.u),y.M):t).a
x=1
break}case 1:return A.l(v,w)}})
return A.m($async$gHH,w)}}
C.brp.prototype={}
C.Op.prototype={
gN(){return C.dOm(this.c,this.d.h(0,"path"))}}
C.zV.prototype={
X(){return"InternalStorageTaskState."+this.b}}
C.NV.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.NV)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ln(x.a,e.a)&&C.ln(x.b,e.b)&&C.ln(x.c,e.c)},
gJ(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.EQ(w)}}
C.HD.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.HD)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ln(x.a,e.a)&&C.ln(x.b,e.b)&&C.ln(x.c,e.c)},
gJ(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.EQ(w)},
gdi(){return this.c}}
C.VL.prototype={
t(d,e){if(e==null)return!1
if(!(e instanceof C.VL)||A.af(e)!==A.af(this))return!1
if(this===e)return!0
return C.ln(this.a,e.a)},
gJ(d){var x=[A.af(this)]
B.h.B(x,[this.a])
return C.EQ(x)}}
C.a7h.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7h)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ln(x.a,e.a)&&C.ln(x.b,e.b)},
gJ(d){var x=[A.af(this)]
B.h.B(x,[this.a,this.b])
return C.EQ(x)}}
C.VQ.prototype={
Rl(){var x=this
return[x.a,x.b,x.c,x.d,x.e,x.f]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.VQ)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ln(x.a,e.a)&&C.ln(x.b,e.b)&&C.ln(x.c,e.c)&&C.ln(x.d,e.d)&&C.ln(x.e,e.e)&&C.ln(x.f,e.f)},
gJ(d){var x=[A.af(this)]
B.h.B(x,this.Rl())
return C.EQ(x)}}
C.a7n.prototype={
Rl(){var x=this
return[x.a,x.b,x.c,x.d]},
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7n)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ln(x.a,e.a)&&C.ln(x.b,e.b)&&C.ln(x.c,e.c)&&C.ln(x.d,e.d)},
gJ(d){var x=[A.af(this)]
B.h.B(x,this.Rl())
return C.EQ(x)}}
C.a7i.prototype={
t(d,e){var x=this
if(e==null)return!1
if(!(e instanceof C.a7i)||A.af(e)!==A.af(x))return!1
if(x===e)return!0
return C.ln(x.a,e.a)&&C.ln(x.b,e.b)&&C.ln(x.c,e.c)},
gJ(d){var x=this,w=[A.af(x)]
B.h.B(w,[x.a,x.b,x.c])
return C.EQ(w)}}
C.cAm.prototype={
d0(d,e){var x=this
if(A.fY(e)){d.cX(4)
d.AB(e)}else if(e instanceof C.zV){d.cX(129)
x.d0(d,e.a)}else if(e instanceof C.NV){d.cX(130)
x.d0(d,[e.a,e.b,e.c])}else if(e instanceof C.HD){d.cX(131)
x.d0(d,[e.a,e.b,e.c])}else if(e instanceof C.VL){d.cX(132)
x.d0(d,[e.a])}else if(e instanceof C.a7h){d.cX(133)
x.d0(d,[e.a,e.b])}else if(e instanceof C.VQ){d.cX(134)
x.d0(d,e.Rl())}else if(e instanceof C.a7n){d.cX(135)
x.d0(d,e.Rl())}else if(e instanceof C.a7i){d.cX(136)
x.d0(d,[e.a,e.b,e.c])}else x.EH(d,e)},
nD(d,e){var x,w,v,u,t,s,r,q,p=this
switch(d){case 129:x=A.d3(p.eA(e))
return x==null?null:D.bZR[x]
case 130:w=p.eA(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.bg(u)
t=A.Q(v.h(w,1))
w=v.h(w,2)
w.toString
return new C.NV(u,t,A.bg(w))
case 131:w=p.eA(e)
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
return new C.HD(u,t,A.bg(w))
case 132:w=p.eA(e)
w.toString
w=y.n.a(J.o(y.W.a(w),0))
return new C.VL(w==null?null:w.ic(0,y.T,y.X))
case 133:w=p.eA(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
return new C.a7h(A.cB(u),A.Q(v.h(w,1)))
case 134:w=p.eA(e)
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
v=w.ic(0,v,v)
w=v}return new C.VQ(u,t,s,r,q,w)
case 135:w=p.eA(e)
w.toString
y.W.a(w)
v=J.aS(w)
u=v.h(w,0)
u.toString
A.cB(u)
t=y.S.a(v.h(w,1))
s=v.h(w,2)
s.toString
y.Y.a(s)
w=v.h(w,3)
w.toString
return new C.a7n(u,t,s,A.cB(w))
case 136:w=p.eA(e)
w.toString
v=y.W
v.a(w)
u=J.aS(w)
t=u.h(w,0)
t.toString
s=y.w
t=J.iX(v.a(t),s)
r=A.Q(u.h(w,1))
w=u.h(w,2)
w.toString
return new C.a7i(t,r,J.iX(v.a(w),s))
default:return p.J8(d,e)}}}
C.bgx.prototype={
a8_(d,e){return this.c1U(d,e)},
c1U(d,e){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a8_=A.j(function(f,g){if(f===1)return A.k(g,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referenceGetDownloadURL"+u.b
r=C
q=y.A
x=3
return A.d(new A.io(t,D.V8,null,y.I).hz([d,e]),$async$a8_)
case 3:s=r.dUv(q.a(g),t,!1)
s.toString
v=A.bg(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a8_,w)},
a80(d,e,f,g,h){return this.c1V(d,e,f,g,h)},
c1V(d,e,f,g,h){var x=0,w=A.n(y.N),v,u=this,t,s,r,q
var $async$a80=A.j(function(i,j){if(i===1)return A.k(j,w)
for(;;)switch(x){case 0:t="dev.flutter.pigeon.firebase_storage_platform_interface.FirebaseStorageHostApi.referencePutData"+u.b
r=C
q=y.A
x=3
return A.d(new A.io(t,D.V8,null,y.I).hz([d,e,f,g,h]),$async$a80)
case 3:s=r.dUv(q.a(j),t,!1)
s.toString
v=A.bg(s)
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$a80,w)}}
C.ID.prototype={
aa(){var x=A.K(["Logo",!0,"Org Name",!0,"Address",!0,"Contact",!0,"Tagline",!1,"Receipt #",!0,"Date",!0,"Student Name",!0,"Terms",!0,"Signature",!0,"Seat Number",!0,"Plan Name",!0,"Valid From",!0,"Valid To",!0,"Next Due Date",!1,"Payment Method",!0,"Security Deposit",!0],y.N,y.v),w=$.ay()
return new C.ak9(x,new A.ax(new A.aY("REC",B.al,B.ad),w),new A.ax(B.at,w),new A.ax(new A.aY("Thank you for your payment! \ud83d\udcda",B.al,B.ad),w),B.kj)}}
C.ak9.prototype={
av(){this.aF()
this.Rg()},
u(){var x=this,w=x.x,v=w.U$=$.ay()
w.Z$=0
w=x.y
w.U$=v
w.Z$=0
w=x.z
w.U$=v
w.Z$=0
x.az()},
Rg(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h
var $async$Rg=A.j(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:l=r.gN()
k=$.aA()
j=y.T
i=l.E(k,j)
if(i==null||i.length===0){p=l.E($.cg(),y.P).gA()
i=p==null?null:p.a}x=i==null||i.length===0?3:4
break
case 3:x=5
return A.d(A.h5(B.je,null,y.z),$async$Rg)
case 5:if(r.c==null){x=1
break}k=l.E(k,j)
if(k==null){l=l.E($.cg(),y.P).gA()
l=l==null?null:l.a
o=l}else o=k
i=o==null?A.dg():o
case 4:if(i.length===0){r.q(new C.cE6(r))
x=1
break}u=7
l=$.e
n=(l==null?$.e=$.F():l).D("[DEFAULT]")
A.C(n,$.a5(),!0)
x=10
return A.d(A.a_(new A.E(n)).m("libraries").v(i).m("settings").v("receipt_template").W(),$async$Rg)
case 10:q=e
if(q.gaU()&&r.c!=null){l=q.G()
r.awc(l==null?A.J(y.N,y.z):l)}s.push(9)
x=8
break
case 7:u=6
h=t.pop()
s.push(9)
x=8
break
case 6:s=[2]
case 8:u=2
if(r.c!=null)r.q(new C.cE7(r))
x=s.pop()
break
case 9:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Rg,w)},
awc(d){this.q(new C.cE5(this,d))},
Kr(d,e,f){return this.bzl(d,e,f)},
bzl(d,e,f){var x=0,w=A.n(y.N),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j
var $async$Kr=A.j(function(g,h){if(g===1){t.push(h)
x=u}for(;;)switch(x){case 0:k=f
try{s=A.Sz(f)
if(s!=null){r=s
if(r.gbQ()>300||r.gb2()>300){p=r
o=r.gbQ()>=r.gb2()?300:null
r=A.EZ(p,r.gb2()>r.gbQ()?300:null,B.yj,o)}k=new Uint8Array(A.cE(A.b_C(r,9)))
if(J.aa(k)>102400){r=A.EZ(r,220,B.yj,220)
k=new Uint8Array(A.cE(A.b_C(r,9)))}}}catch(i){k=f}u=4
p=$.e
m=(p==null?$.e=$.F():p).D("[DEFAULT]")
A.C(m,$.a5(),!0)
p=C.e9M(new A.E(m))
o=p.c
if(o==null){o=$.dB7
if(o==null){o=$.b0a()
l=new C.a8r(12e4,6e5,6e5,null,"")
$.e2().j(0,l,o)
$.dB7=l
o=l}o=p.c=o.aOu(p.d,p.e)}p=C.aaK(p,o.aqz("/"))
o=p.a
q=C.aaK(p.b,o.b.aqz(o.a.bO9("libraries/"+d+"/receipt_template/"+e+".png")))
o=q
p=k
l=o.b
o=o.a.aq_(p,o.bKX(new A.Yv(null,null,null,null,"image/png",null)))
A.C(o,$.dyK(),!0)
x=7
return A.d(new C.aHP(o,l),$async$Kr)
case 7:x=8
return A.d(q.a.v0(),$async$Kr)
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
v="data:image/png;base64,"+B.eQ.gjL().bw(p)
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Kr,w)},
Fo(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e
var $async$Fo=A.j(function(d,a0){if(d===1){t.push(a0)
x=u}for(;;)switch(x){case 0:g=r.gN()
f=g.E($.aA(),y.T)
if(f==null){g=g.E($.cg(),y.P).gA()
g=g==null?null:g.a
i=g}else i=f
q=i==null?A.dg():i
if(J.aa(q)===0){x=1
break}g=r.c
g.toString
x=3
return A.d(A.dI(null,new C.cEc(r),g,!1,null,!1,!1,y.g),$async$Fo)
case 3:p=a0
if(p==null){x=1
break}r.q(new C.cEd(r))
$.jX=!0
u=5
o=new A.Ho()
x=8
return A.d(o.Wh(80,800,p),$async$Fo)
case 8:n=a0
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.kl(),$async$Fo)
case 9:m=a0
l=A.blj(m,220)
x=10
return A.d(r.Kr(q,"stamp",l),$async$Fo)
case 10:k=a0
if(r.c!=null){r.q(new C.cEe(r,k))
g=r.c
g.toString
A.b25(g,"\u2728 Stamp uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
e=t.pop()
j=A.ac(e)
g=r.c
if(g!=null)A.T_(g,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jX=!1
$.qz=new A.ad(Date.now(),0,!1)
$.qA=null
A.rH()
if(r.c!=null)r.q(new C.cEf(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fo,w)},
Fp(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0
var $async$Fp=A.j(function(a1,a2){if(a1===1){t.push(a2)
x=u}for(;;)switch(x){case 0:e=r.gN()
d=e.E($.aA(),y.T)
if(d==null){d=e.E($.cg(),y.P).gA()
d=d==null?null:d.a
i=d}else i=d
q=i==null?A.dg():i
if(J.aa(q)===0){x=1
break}e=e.E($.cg(),y.P).gA()
h=e==null?null:e.d
e=r.c
e.toString
x=3
return A.d(A.dI(null,new C.cEl(r,h),e,!1,null,!1,!1,y.N),$async$Fp)
case 3:g=a2
if(g==null){x=1
break}if(g==="use_library_logo"&&h!=null){e={}
e.a=h
if(B.c.aL(h,"data:image")||h.length>2000)e.a=r.acV(h,250)
if(r.c!=null){r.q(new C.cEm(e,r))
e=r.c
e.toString
A.b25(e,"\u2728 Set library profile logo as watermark! Remember to save settings.")}x=1
break}p=g==="camera"?B.jk:B.jV
r.q(new C.cEn(r))
$.jX=!0
u=5
o=new A.Ho()
x=8
return A.d(o.Wh(80,800,p),$async$Fp)
case 8:n=a2
if(n==null||r.c==null){s=[1]
x=6
break}x=9
return A.d(n.kl(),$async$Fp)
case 9:m=a2
l=A.blj(m,235)
x=10
return A.d(r.Kr(q,"watermark",l),$async$Fp)
case 10:k=a2
if(r.c!=null){r.q(new C.cEo(r,k))
e=r.c
e.toString
A.b25(e,"\u2728 Background watermark uploaded with transparent background! Remember to save settings.")}s.push(7)
x=6
break
case 5:u=4
a0=t.pop()
j=A.ac(a0)
e=r.c
if(e!=null)A.T_(e,j)
s.push(7)
x=6
break
case 4:s=[2]
case 6:u=2
$.jX=!1
$.qz=new A.ad(Date.now(),0,!1)
$.qA=null
A.rH()
if(r.c!=null)r.q(new C.cEp(r))
x=s.pop()
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$Fp,w)},
acV(d,e){var x,w,v,u,t,s,r,q,p
try{x=B.c.l(d,",")?d.split(",")[1]:d
r=J.vr(x)
r=A.az(r,"\n","")
w=A.az(r,"\r","")
v=B.fM.bw(w)
u=A.Sz(v)
if(u==null)return d
t=u
if(t.gbQ()>e||t.gb2()>e){r=t
q=t.gbQ()>=t.gb2()?e:null
t=A.EZ(r,t.gb2()>t.gbQ()?e:null,B.yj,q)}s=new Uint8Array(A.cE(A.b_C(t,9)))
if(J.aa(s)>61440){t=A.EZ(t,180,B.yj,180)
s=new Uint8Array(A.cE(A.b_C(t,9)))}r=s
r=B.eQ.gjL().bw(r)
return"data:image/png;base64,"+r}catch(p){return d}},
KJ(){var x=0,w=A.n(y.H),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4
var $async$KJ=A.j(function(a5,a6){if(a5===1){t.push(a6)
x=u}for(;;)switch(x){case 0:a1=r.gN()
a2=a1.E($.aA(),y.T)
if(a2==null||a2.length===0){i=a1.E($.cg(),y.P).gA()
h=i==null?null:i.a
a2=h==null?A.dg():h}if(a2.length===0){x=1
break}r.q(new C.cEs(r))
u=4
q=r.ch
if(q!=null&&q.length!==0){if(B.c.aL(q,"data:image")||q.length>2000){q=r.acV(q,512)
r.ch=q}if(q.length>256e3){q=""
r.ch=null}}p=r.as
if(p!=null&&p.length!==0){if(B.c.aL(p,"data:image")||p.length>2000){p=r.acV(p,512)
r.as=p}if(p.length>256e3){p=""
r.as=null}}g=B.c.n(r.x.a.a)
o=g.length===0?"REC":g
i=y.N
f=y.z
n=A.cM(r.w,i,f)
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
J.N(n,"primaryColor",B.c.br(B.c.ej(B.j.ip(r.fx.T(),16),8,"0"),2).toUpperCase())
m=n
n=$.e
d=(n==null?$.e=$.F():n).D("[DEFAULT]")
A.C(d,$.a5(),!0)
n=A.a_(new A.E(d)).m("libraries").v(a2).m("settings").v("receipt_template")
l=A.cM(m,i,f)
f=$.aG().a8()
J.N(l,"updatedAt",new A.a6(f,f))
f=A.cS(!0)
l=A.dp(l)
l.toString
x=7
return A.d(n.a.bb(l,f),$async$KJ)
case 7:u=9
x=12
return A.d(A.c9(),$async$KJ)
case 12:k=a6
x=13
return A.d(k.bh("String","cached_receipt_template_"+a2,B.c8.ki(m,null)),$async$KJ)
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
a1.bY($.a29())
n=r.c
if(n!=null)n.K(y.q).f.a0(D.cQE)
s.push(6)
x=5
break
case 4:u=3
a4=t.pop()
j=A.ac(a4)
n=r.c
if(n!=null)n.K(y.q).f.a0(A.aK(null,null,null,null,null,B.y,null,A.c("Error saving template: "+A.q(j),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
s.push(6)
x=5
break
case 3:s=[2]
case 5:u=2
if(r.c!=null)r.q(new C.cEt(r))
x=s.pop()
break
case 6:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$KJ,w)},
RI(){var x=0,w=A.n(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$RI=A.j(function(b0,b1){if(b0===1){u.push(b1)
x=v}for(;;)switch(x){case 0:d=t.gN().E($.cg(),y.P).gA()
a0=d==null?A.dBW(4280171146,"Station Road, City Centre","","","",B.Fg,"+91 9800000000",new A.ad(Date.now(),0,!1),"",!1,B.akp,B.Fa,B.iU,null,"","",18,"","+91 9800000000","preview_lib","",null,null,null,"","","",1,0,0,0,"CC","Study Library Center",null,"6 AM - 11 PM","","preview_admin","",null,null,null,"",B.Eh,7,"Maintain silence.","founder","999293",10,"",B.hu,"active","","en",null,new A.ad(Date.now(),0,!1),"",!0,24,B.tg,"","Your Peaceful Study Haven","","","","","","","",B.PR,"","",""):d
a1=a0.dx.length!==0?a0.dx:"CC"
a2=a1+A.bb(new A.ad(Date.now(),0,!1))+"0002"
a3=A.aGM(null,"Main Street, Parli",null,null,null,"City College","Pharmacy",new A.ad(Date.now(),0,!1),null,B.fG,null,null,null,null,null,"ashish@example.com","+91 73858 17571","Wagesh Choudhari",null,null,null,B.jg,null,null,"","XXXX-XXXX-1234",null,null,B.dF,null,!1,a2,null,!1,!1,!1,!1,null,null,null,null,a2,B.cr,"Ashish Wagesh Choudhari",null,null,null,"+91 73858 17571","",!1,"431515",null,null,null,null,null,null,B.a7,null,null,null,"seat_2",null,null,null,null,null,null,0,"Completed")
a4=A.uD(null,null,null,null,"AC Study Hall Access \u2022 Reserved Desk \u2022 High-Speed Wi-Fi \u2022 Power Backup",1,1,B.ex,3,!1,"PLAN-001",!0,!1,a0.a,"Monthly Dedicated Seat Plan",null,1500,null,null)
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
f=new A.ad(Date.now(),0,!1).cW(2592e9)
s=A.w9(i,null,new A.ad(Date.now(),0,!1),B.fG,null,null,null,null,a6+A.bb(new A.ad(n,0,!1))+"-0001",null,null,!1,!1,m,null,"UPI",null,j,a6+A.bb(new A.ad(l,0,!1))+"-0001",null,null,h,null,B.ia,k,null,null,null,null,new A.ad(g,0,!1),f)
v=3
r=A.cM(a5,y.N,y.X)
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
J.N(r,"primaryColor",B.c.br(B.c.ej(B.j.ip(t.fx.T(),16),8,"0"),2).toUpperCase())
J.N(r,"footerText",B.c.n(t.z.a.a))
q=r
x=6
return A.d(new A.D4().aWW(s,a3,a4,a0,q,"12"),$async$RI)
case 6:p=b1
x=7
return A.d(A.byO(!0,B.ok,"Fee_Receipt_Sample.pdf",new C.cEr(p),!1),$async$RI)
case 7:v=1
x=5
break
case 3:v=2
a9=u.pop()
o=A.ac(a9)
r=t.c
if(r!=null)r.K(y.q).f.a0(A.aK(null,null,null,null,null,B.y,null,A.c("Could not generate preview: "+A.q(o),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
x=5
break
case 2:x=1
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$RI,w)},
R(d8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8=this,c9=null,d0="Receipt Template",d1="Seat Number",d2="Signature",d3=A.I(d8),d4=c8.gN(),d5=d4.a_($.cg(),y.P).gA(),d6=d5==null,d7=d6?c9:d5.d
if(d7==null)d7=""
x=c8.ch
x=x!=null&&x.length!==0?x:d7
d4.nv($.a29(),new C.cEZ(c8),y.U)
if(c8.fy){d4=A.aJ(d8,B.ag,y.J)
d4=d4==null?c9:d4.ga7U()
return A.ck(A.cO(c9,c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9,1,c9,!0),c9,B.bj,c9,!1,c9,c9)}d4=A.aJ(d8,B.ag,y.J)
d4=d4==null?c9:d4.ga7U()
d4=A.c(d4==null?d0:d4,c9,c9,c9,c9,c9,c9,c9,c9,c9)
w=c8.gbzg()
v=A.aO(c9,c9,c9,B.y4,c9,c9,w,c9,c9,c9,"Preview PDF Receipt",c9)
u=c8.go
t=u?B.iE:B.oa
s=y.p
d4=A.cO(A.a([v,A.aO(c9,c9,c9,t,c9,c9,u?c9:c8.gaH8(),c9,c9,c9,"Save Settings",c9)],s),c9,c9,!0,!0,c9,c9,1,c9,c9,c9,!1,c9,!1,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,d4,c9,c9,c9,1,c9,!0)
r=A.I(d8)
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
b0=c8.fx.uj()<0.45?B.B:B.d_
b1=c8.fx.k(0.08)
b2=c8.fx.k(0.35)
a8=A.i(16)
b3=A.Y(B.MZ,c8.fx,c9,c9,c9,18)
b4=r.ok.x
w=A.r(A.a([b3,B.D,A.G(A.c("Live Instant Receipt Preview (A4)",c9,1,B.U,c9,c9,b4==null?c9:b4.aX(B.w),c9,c9,c9),1,c9),A.dQ(B.a26,D.dk3,w,A.dV(c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,B.af))],s),B.k,B.f,B.i,0,c9,c9)
b3=A.i(12)
b4=A.a1(B.bO,1)
b5=y.V
b6=A.a([new A.b5(0,B.ak,B.Y.k(0.05),B.ep,10)],b5)
b7=A.i(12)
b8=A.a([],s)
if(c8.CW&&x.length!==0){b9=B.l.a4(c8.cx,0.02,0.35)
c0=B.l.a4(c8.cy,0.4,1.05)
b8.push(A.ms(0,A.aD(A.mV(A.AQ(B.a1,c8.aFH(x,150),c0,c9,c9,!0),b9),c9,c9)))}b9=A.a([],s)
if(t!==!1){t=A.i(8)
c0=A.a1(b2,1)
c1=p.length!==0?A.j0(A.i(7),c8.aFI(p,B.dk,36),B.c1):A.Y(B.Ck,c8.fx,c9,c9,c9,20)
B.h.B(b9,A.a([A.t(c9,c1,B.m,c9,c9,new A.u(b1,c9,c0,t,c9,c9,B.p),c9,36,c9,c9,c9,c9,c9,36),B.ai],s))}t=A.a([],s)
if(k!==!1)t.push(A.c(q.toUpperCase(),c9,1,B.U,c9,c9,c8.oN(c8.fx,B.l.a4(c8.db*0.56,11,16),B.b9),c9,c9,c9))
if(h===!0)t.push(A.c(m,c9,c9,c9,c9,c9,c8.bze(B.bL,8.5,B.hb),c9,c9,c9))
if(j!==!1)t.push(A.c(o,c9,1,B.U,c9,c9,c8.Kp(B.aD,8.5),c9,c9,c9))
if(i!==!1)t.push(A.c("Helpline: "+n,c9,c9,c9,c9,c9,c8.oN(B.bL,8.5,B.W),c9,c9,c9))
b9.push(A.G(A.y(t,B.x,c9,B.f,B.i,0,B.o),1,c9))
t=A.i(12)
k=A.a1(b2,1)
b9.push(A.y(A.a([A.t(c9,A.c("\u2022 PAYMENT CONFIRMED",c9,c9,c9,c9,c9,c8.oN(c8.fx,7.5,B.w),c9,c9,c9),B.m,c9,c9,new A.u(b1,c9,k,t,c9,c9,B.p),c9,c9,c9,c9,B.u5,c9,c9,c9),B.aO,A.c("ORIGINAL STUDENT COPY",c9,c9,c9,c9,c9,c8.oN(B.e9,6.5,B.w),c9,c9,c9)],s),B.f7,c9,B.f,B.i,0,B.o))
b9=A.r(b9,B.x,B.f,B.i,0,c9,c9)
t=A.qo(b2,c9,14,c9,c9)
k=A.i(6)
j=A.a1(b2,1)
i=A.a([A.c("RECEIPT INFO",c9,c9,c9,c9,c9,c8.oN(c8.fx,7,B.w),c9,c9,c9),B.de],s)
if(g!==!1)i.push(A.c("No: "+(l+"-"+A.bb(new A.ad(v,0,!1))+"-0001"),c9,c9,c9,c9,c9,c8.oN(B.bN,8,B.w),c9,c9,c9))
if(f!==!1)i.push(A.c("Date: 28 Nov 2026",c9,c9,c9,c9,c9,c8.Kp(B.bN,8),c9,c9,c9))
if(a2!==!1)i.push(A.c("Mode: UPI",c9,c9,c9,c9,c9,c8.oN(c8.fx,8,B.w),c9,c9,c9))
v=A.G(A.t(c9,A.y(i,B.x,c9,B.f,B.i,0,B.o),B.m,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,B.u6,c9,c9,c9),1,c9)
k=A.i(6)
j=A.a1(b2,1)
i=A.a([A.c("STUDENT & DESK",c9,c9,c9,c9,c9,c8.oN(c8.fx,7,B.w),c9,c9,c9),B.de],s)
if(e!==!1)i.push(A.c("Ashish Wagesh Chaudhari",c9,c9,c9,c9,c9,c8.oN(B.bN,8,B.w),c9,c9,c9))
if(d!==!1)i.push(A.c("Seat #12",c9,c9,c9,c9,c9,c8.oN(c8.fx,8,B.w),c9,c9,c9))
v=A.r(A.a([v,B.D,A.G(A.t(c9,A.y(i,B.x,c9,B.f,B.i,0,B.o),B.m,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,B.u6,c9,c9,c9),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
k=A.i(6)
j=A.a1(B.bO,1)
i=c8.fx
i=A.t(c9,A.r(A.a([A.G(A.c("PLAN / SERVICE",c9,c9,c9,c9,c9,c8.oN(b0,7,B.w),c9,c9,c9),1,c9),A.c("AMOUNT",c9,c9,c9,c9,c9,c8.oN(b0,7,B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.m,i,c9,c9,c9,c9,c9,c9,B.u7,c9,c9,c9)
h=a0!==!1?"Monthly Dedicated Seat Plan":"Library Membership"
h=A.a([A.c(h,c9,c9,c9,c9,c9,c8.oN(B.bN,9.5,B.w),c9,c9,c9)],s)
if(a1!==!1)h.push(A.c("Valid: 01 Dec \u2013 31 Dec 2026",c9,c9,c9,c9,c9,c8.Kp(B.bL,8),c9,c9,c9))
if(a4)h.push(A.c("+ Security Deposit: \u20b9500",c9,c9,c9,c9,c9,c8.Kp(B.bL,8),c9,c9,c9))
if(a3===!0)h.push(A.c("Next Due: 01 Jan 2027",c9,c9,c9,c9,c9,c8.oN(c8.fx,8,B.W),c9,c9,c9))
h=A.G(A.y(h,B.x,c9,B.f,B.i,0,B.o),1,c9)
g=c8.fx
f=A.i(6)
e=a4?"\u20b91,500":"\u20b91,000"
k=A.t(c9,A.y(A.a([i,new A.P(B.Yt,A.r(A.a([h,A.t(c9,A.c(e,c9,c9,c9,c9,c9,c8.oN(b0,10.5,B.b9),c9,c9,c9),B.m,c9,c9,new A.u(g,c9,c9,f,c9,c9,B.p),c9,c9,c9,c9,B.cY,c9,c9,c9)],s),B.k,B.az,B.i,0,c9,c9),c9)],s),B.k,c9,B.f,B.i,0,B.o),B.c1,c9,c9,new A.u(c9,c9,j,k,c9,c9,B.p),c9,c9,c9,c9,c9,c9,c9,c9)
j=A.a([],s)
if(a5!==!1){i=B.c.n(c8.y.a.a)
i=i.length!==0?i:"\u2022 Fees once paid are non-refundable."
j.push(A.c(i,c9,2,B.U,c9,c9,c8.Kp(B.bL,7.8),c9,c9,c9))}j.push(B.aO)
j.push(A.c(a9,c9,1,B.U,c9,c9,c8.oN(c8.fx,8,B.W),c9,c9,c9))
j=A.a([A.G(A.y(j,B.x,c9,B.f,B.i,0,B.o),1,c9)],s)
if(c8.at||a7){i=A.a([],s)
if(c8.at){h=c8.as
h=h!=null&&h.length!==0}else h=!1
if(h){h=a7?10:0
g=c8.ax
f=B.l.a4(c8.ay*0.8,0.45,1.15)
e=c8.as
e.toString
i.push(new A.P(new A.ai(0,0,0,h),A.JJ(g*3.14159/180,A.AQ(B.a1,c8.aFH(e,44),f,c9,c9,!0)),c9))}if(a7)i.push(A.y(A.a([A.t(c9,c9,B.m,B.aD,c9,c9,c9,1,c9,c9,c9,c9,c9,72),B.aO,A.c("Authorized",c9,c9,c9,c9,c9,c8.Kp(B.ek,7.5),c9,c9,c9)],s),B.k,c9,B.f,B.C,0,B.o))
B.h.B(j,A.a([B.D,new A.cN(B.j8,c9,B.be,B.y,i,c9)],s))}b8.push(new A.P(B.bB,A.y(A.a([b9,t,v,B.N,k,B.N,A.r(j,B.f7,B.az,B.i,0,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),c9))
w=A.bM(new A.P(B.bB,A.y(A.a([w,B.a8,A.t(c9,A.j0(b7,new A.cN(B.c0,c9,B.be,B.y,b8,c9),B.c1),B.m,c9,c9,new A.u(B.B,c9,b4,b3,b6,c9,B.p),c9,c9,c9,c9,c9,c9,c9,1/0)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(a8,new A.aM(b2,1.4,B.V,-1)))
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
f=A.t(c9,A.Y(D.aVc,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(f,c9,c9,e,c9,c9,B.p),c9,c9,c9,c9,B.aS,c9,c9,c9)
e=d3.ok
a1=e.w
a2=a1==null
a3=A.c("Layout & Branding Identity",c9,1,B.U,c9,c9,a2?c9:a1.aX(B.w),c9,c9,c9)
a5=e.Q
a8=a5==null
if(a8)b3=c9
else{b3=t.ry
if(b3==null){b3=t.C
if(b3==null)b3=t.k3}b3=a5.bn(b3)}b3=A.r(A.a([f,B.a6,A.G(A.y(A.a([a3,A.c("Receipt architecture, paper standard and brand accent",c9,2,B.U,c9,c9,b3,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
a3=t.RG
f=a3==null
b4=(f?t.k2:a3).k(0.4)
b6=A.i(12)
if(j){b7=t.C
if(b7==null)b7=t.k3}else b7=k
b7=A.a1(b7.k(0.7),1)
b8=g?t.b:h
b9=A.i(10)
b8=A.t(c9,A.Y(B.cZ,a0?t.c:d,c9,c9,c9,22),B.m,c9,c9,new A.u(b8,c9,c9,b9,c9,c9,B.p),c9,c9,c9,c9,B.ch,c9,c9,c9)
e=e.x
b9=e==null
c0=A.G(A.c("Modern Business Standard",c9,1,B.U,c9,c9,b9?c9:e.aX(B.w),c9,c9,c9),1,c9)
c1=B.X.k(0.15)
c2=A.i(10)
c2=A.r(A.a([c0,B.D,A.t(c9,D.dau,B.m,c9,c9,new A.u(c1,c9,A.a1(B.X.k(0.35),1),c2,c9,c9,B.p),c9,c9,c9,c9,B.ha,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
if(a8)c0=c9
else{c0=t.rx
c0=a5.pd(c0==null?t.k3:c0,1.35)}b6=A.t(c9,A.r(A.a([b8,B.a6,A.G(A.y(A.a([c2,B.aE,A.c("Universal institutional invoice format: 2-column metadata, itemized fee table with seat & validity badges, balance due status, digital stamp, watermark, and QR verification. Standardized for A4 paper and high-clarity PDF sharing via WhatsApp.",c9,c9,c9,c9,c9,c0,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9),B.m,c9,c9,new A.u(b4,c9,b7,b6,c9,c9,B.p),c9,c9,c9,c9,B.bB,c9,c9,c9)
b4=A.c("Receipt Number Prefix & Series",c9,c9,c9,c9,c9,b9?c9:e.aX(B.w),c9,c9,c9)
b7=B.c.n(d6.a.a)
if(b7.length===0)b7="REC"
d6=A.bo(c9,B.a7,!1,c9,!0,B.y,c9,A.bq(),d6,c9,c9,c9,c9,c9,2,A.c4(c9,B.S,c9,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,"Sample: "+A.dD7(1,b7,c8.k1?A.bBQ(new A.ad(Date.now(),0,!1)):B.j.p(A.bb(new A.ad(Date.now(),0,!1))))+" (GST 16-char compliant)",c9,c9,c9,c9,"e.g. REC, INV, CC",c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,!0,!1,c9,B.uL,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9),B.F,!0,c9,!0,c9,!1,c9,B.an,c9,c9,c9,c9,c9,c9,6,c9,1,c9,c9,!1,"\u2022",c9,new C.cF_(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.a5,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.M,c9,B.kI,c9,c9,c9,c9)
b7=c8.k1?"Resets sequence to 0001 each Apr 1 ("+A.bBQ(new A.ad(Date.now(),0,!1))+")":"Uses calendar year ("+A.bb(new A.ad(Date.now(),0,!1))+")"
b8=t.rx
b7=A.kk(c9,B.a9,c9,new C.cF0(c8),c9,A.c(b7,c9,c9,c9,c9,c9,A.A(c9,c9,b8==null?t.k3:b8,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,c9,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),D.dgv,c8.k1)
b8=c8.id
c0=b8?c9:new C.cFb(c8,d8)
c1=b8?B.kG:D.aZQ
c0=A.bP(c1,A.c(b8?"Syncing Counter...":"Repair Legacy Names & Sync Counter",c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)
b8=A.c("Receipt Brand Accent Color",c9,c9,c9,c9,c9,b9?c9:e.aX(B.w),c9,c9,c9)
c1=A.X(new A.U(A.a([B.lw,B.kj,B.fi,B.bH,B.h7,B.qM,B.WA,B.Jo],y.O),new C.cFg(c8),y.E),y.l)
c1.push(B.ay)
c2=f?t.k2:a3
c3=A.i(20)
if(j){c4=t.C
if(c4==null)c4=t.k3}else c4=k
c4=A.a1(c4,1)
c5=c8.fx
c1.push(A.fn(c9,A.t(c9,A.r(A.a([A.Y(B.xL,c5,c9,c9,c9,16),B.ao,A.c("#"+B.c.br(B.c.ej(B.j.ip(c5.T(),16),8,"0"),2).toUpperCase(),c9,c9,c9,c9,c9,B.cc,c9,c9,c9)],s),B.k,B.f,B.C,0,c9,c9),B.m,c9,c9,new A.u(c2,c9,c4,c3,c9,c9,B.p),c9,c9,c9,c9,B.cA,c9,c9,c9),B.F,!1,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,new C.cFh(c8,d8),c9,c9,c9,c9,c9,c9,!1,B.cj))
c1=A.bQ(A.r(c1,B.k,B.f,B.i,0,c9,c9),c9,B.F,c9,c9,c9,c9,B.aj)
c2=A.c("Receipt Typography & Font",c9,c9,c9,c9,c9,b9?c9:e.aX(B.w),c9,c9,c9)
c3=B.akg.geY()
i=A.bM(new A.P(B.eH,A.y(A.a([b3,B.f_,b6,B.Q,b4,B.N,d6,b7,new A.eP(B.cX,c9,c9,c0,c9),B.Q,b8,B.N,c1,B.Q,c2,B.N,A.bx(B.O,c3.f_(c3,new C.cFi(c8),y.Q).e_(0),B.aP,B.O,8,8)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aM(i,1,B.V,-1)))
v=A.i(16)
if(j){d6=t.C
if(d6==null)d6=t.k3}else d6=k
d6=d6.k(0.6)
b3=g?t.b:h
b4=A.i(10)
b3=A.t(c9,A.Y(B.i7,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(b3,c9,c9,b4,c9,c9,B.p),c9,c9,c9,c9,B.aS,c9,c9,c9)
b4=A.c("Official Stamp & Watermark",c9,c9,c9,c9,c9,a2?c9:a1.aX(B.w),c9,c9,c9)
if(a8)b6=c9
else{b6=t.ry
if(b6==null){b6=t.C
if(b6==null)b6=t.k3}b6=a5.bn(b6)}b6=A.r(A.a([A.r(A.a([b3,B.a6,A.G(A.y(A.a([b4,A.c("Anti-counterfeiting security and authentication",c9,c9,B.U,c9,c9,b6,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9),A.DW(c9,c9,c9,c9,!1,B.F,c9,c9,c9,c9,c9,c9,new C.cFj(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.at)],s),B.k,B.az,B.i,0,c9,c9)
b3=c8.k2?c9:c8.gaFr()
b4=A.i(10)
b7=c8.as
b8=A.a1(b7!=null&&b7.length!==0?t.b.k(0.5):B.bO,1.5)
c0=A.i(10)
c1=A.a([],s)
b7=c8.as
if(b7!=null&&b7.length!==0){b7=B.l.a4(c8.ay*0.85,0.55,1.15)
c2=c8.ax
c3=c8.as
c3.toString
c1.push(new A.P(B.fo,A.AQ(B.a1,A.JJ(c2*3.14159/180,A.CF(c3,B.kc,c9,c9)),b7,c9,c9,!0),c9))}else c1.push(D.aDu)
b7=t.b
c1.push(A.ec(4,A.t(c9,D.a1p,B.m,c9,c9,new A.u(b7,c9,c9,c9,c9,c9,B.au),c9,c9,c9,c9,B.is,c9,c9,c9),c9,c9,c9,4,c9,c9))
b3=A.kW(A.bf(!1,b4,!0,A.t(c9,new A.cN(B.a1,c9,B.be,B.y,c1,c9),B.m,c9,c9,new A.u(B.hn,c9,b8,c0,c9,c9,B.p),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b3,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or change stamp image",c9,c9,c9,c9,c9,c9)
b4=c8.k2
b8=b4?c9:c8.gaFr()
b4=b4?B.k5:D.b2d
c0=c8.as
b4=A.a([A.bP(b4,A.c(c0!=null&&c0.length!==0?"Change Stamp":"Upload Official Stamp",c9,c9,c9,c9,c9,c9,c9,c9,c9),b8,c9)],s)
b8=c8.as
if(b8!=null&&b8.length!==0)B.h.B(b4,A.a([B.aE,A.bx(B.O,A.a([A.dQ(E.Ny,D.auj,c8.k2?c9:new C.cFk(c8,d8),c9),A.dQ(B.a0u,D.dmp,new C.cFl(c8),c9)],s),B.aP,B.O,4,8)],s))
b4.push(B.aO)
b8=c8.as
b4.push(A.c(b8!=null&&b8.length!==0?"Stamp will appear rotated "+B.l.M(c8.ax)+"\xb0 overlapping signature":"Upload library seal or stamp image to authenticate receipts",c9,c9,c9,c9,c9,B.kL,c9,c9,c9))
b3=A.a([b6,B.ab,A.r(A.a([b3,B.dH,A.G(A.y(b4,B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9)],s)
if(c8.at){b4=g?b7:h
b6=A.i(6)
b8=B.l.M(c8.ax)
b4=A.r(A.a([D.d3V,B.ck,A.t(c9,A.c(""+b8+"\xb0",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b4,c9,c9,b6,c9,c9,B.p),c9,c9,c9,c9,B.fU,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a4(c8.ax,-45,45)
b6=A.DL(90,""+B.l.M(c8.ax)+"\xb0",45,-45,new C.cFm(c8),b6)
b8=A.a([D.d7R,B.ay],s)
for(c6=0;c6<4;++c6){c7=D.c14[c6]
b8.push(new A.P(B.mF,A.ep(c9,c9,c9,A.c(c7.b,c9,c9,c9,c9,c9,B.c7,c9,c9,c9),c9,c9,new C.cF1(c8,c7),c9,Math.abs(c8.ax-c7.a)<1,c9,c9,B.af),c9))}b8=A.bQ(A.r(b8,B.k,B.f,B.i,0,c9,c9),c9,B.F,c9,c9,c9,c9,B.aj)
c0=g?b7:h
c1=A.i(6)
c2=B.l.M(c8.ay*100)
c0=A.r(A.a([D.drf,B.ck,A.t(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(c0,c9,c9,c1,c9,c9,B.p),c9,c9,c9,c9,B.fU,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a4(c8.ay,0.6,1.6)
B.h.B(b3,A.a([B.ab,b4,b6,b8,B.a8,c0,A.DL(10,""+B.l.M(c8.ay*100)+"%",1.6,0.6,new C.cF2(c8),c1)],s))}b3.push(D.aJB)
b3.push(A.r(A.a([A.r(A.a([A.Y(B.a_F,b7,c9,c9,c9,18),B.D,D.d8T],s),B.k,B.f,B.i,0,c9,c9),A.DW(c9,c9,c9,c9,!1,B.F,c9,c9,c9,c9,c9,c9,new C.cF3(c8),c9,c9,c9,c9,c9,c9,c9,c9,c8.CW)],s),B.k,B.az,B.i,0,c9,c9))
b3.push(B.aE)
b3.push(D.dfY)
if(c8.CW){b4=c8.k3?c9:c8.gaFs()
b6=A.i(10)
b8=x.length!==0
c0=A.a1(b8?b7.k(0.5):B.bO,1.5)
c1=A.i(10)
c2=A.a([],s)
if(b8){c3=A.i(9)
c4=B.l.a4(c8.cx*4,0.25,1)
c2.push(A.j0(c3,A.mV(A.CF(x,B.kc,c9,c9),c4),B.c1))}else c2.push(D.aD1)
c2.push(A.ec(4,A.t(c9,D.a1p,B.m,c9,c9,new A.u(b7,c9,c9,c9,c9,c9,B.au),c9,c9,c9,c9,B.is,c9,c9,c9),c9,c9,c9,4,c9,c9))
b4=A.kW(A.bf(!1,b6,!0,A.t(c9,new A.cN(B.a1,c9,B.be,B.y,c2,c9),B.m,c9,c9,new A.u(B.hn,c9,c0,c1,c9,c9,B.p),c9,80,c9,c9,c9,c9,c9,80),c9,!0,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,b4,c9,c9,c9,c9,c9,c9,c9),c9,c9,"Click to upload or select watermark logo",c9,c9,c9,c9,c9,c9)
b6=c8.k3
c0=b6?c9:c8.gaFs()
b6=b6?B.k5:B.y8
c1=c8.ch
if(c1!=null&&c1.length!==0)c1="Change Watermark Logo"
else c1=d7.length!==0?"Upload Custom Logo":"Upload Watermark Logo"
c0=A.a([A.bP(b6,A.c(c1,c9,c9,c9,c9,c9,c9,c9,c9,c9),c0,c9)],s)
if(b8){b6=A.a([],s)
if(B.c.aL(x,"data:"))b6.push(A.dQ(E.Ny,D.auj,c8.k3?c9:new C.cF4(c8,x,d8),c9))
b8=c8.ch
if(b8!=null&&b8.length!==0)b6.push(A.dQ(D.aVZ,D.dbW,new C.cF5(c8),c9))
B.h.B(c0,A.a([B.aE,A.bx(B.O,b6,B.aP,B.O,4,8)],s))}c0.push(B.aO)
b6=c8.ch
b8=b6!=null
if(b8&&b6.length!==0)c1="Custom watermark logo active"
else c1=d7.length!==0?"Using Main Library Logo as watermark":"No logo set yet. Tap to upload or sync with Library Logo."
if(b8&&b6.length!==0)b6=A.I(d8).ax.a===B.ax?B.i1:B.bK
else if(d7.length!==0)b6=A.I(d8).ax.a===B.ax?B.tK:B.kX
else b6=A.I(d8).ax.a===B.ax?B.oU:B.f4
c0.push(A.c(c1,c9,c9,c9,c9,c9,A.A(c9,c9,b6,c9,c9,c9,c9,c9,c9,c9,c9,11,c9,c9,B.aZ,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9))
c0=A.r(A.a([b4,B.dH,A.G(A.y(c0,B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.x,B.f,B.i,0,c9,c9)
b4=g?b7:h
b6=A.i(6)
b8=B.l.M(c8.cx*100)
b4=A.r(A.a([D.dbB,B.ck,A.t(c9,A.c(""+b8+"%",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b4,c9,c9,b6,c9,c9,B.p),c9,c9,c9,c9,B.fU,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
b6=B.l.a4(c8.cx,0.02,0.3)
b6=A.DL(28,""+B.l.M(c8.cx*100)+"%",0.3,0.02,new C.cF6(c8),b6)
b8=g?b7:h
c1=A.i(6)
c2=B.l.M(c8.cy*100)
b8=A.r(A.a([D.dpb,B.ck,A.t(c9,A.c(""+c2+"%",c9,c9,c9,c9,c9,A.A(c9,c9,a0?t.c:d,c9,c9,c9,c9,c9,c9,c9,c9,12,c9,c9,B.w,c9,c9,!0,c9,c9,c9,c9,c9,c9,c9,c9),c9,c9,c9),B.m,c9,c9,new A.u(b8,c9,c9,c1,c9,c9,B.p),c9,c9,c9,c9,B.fU,c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9)
c1=B.l.a4(c8.cy,0.4,1)
B.h.B(b3,A.a([B.ab,c0,B.ab,b4,b6,D.cB3,b8,A.DL(12,""+B.l.M(c8.cy*100)+"%",1,0.4,new C.cF7(c8),c1)],s))}d6=A.bM(new A.P(B.eH,A.y(b3,B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aM(d6,1,B.V,-1)))
v=A.i(16)
if(j){k=t.C
if(k==null)k=t.k3}k=k.k(0.6)
j=g?b7:h
h=A.i(10)
j=A.t(c9,A.Y(D.aTt,a0?t.c:d,c9,c9,c9,20),B.m,c9,c9,new A.u(j,c9,c9,h,c9,c9,B.p),c9,c9,c9,c9,B.aS,c9,c9,c9)
h=A.c("Receipt Details & Policies",c9,c9,c9,c9,c9,a2?c9:a1.aX(B.w),c9,c9,c9)
if(a8)g=c9
else{g=t.ry
if(g==null){g=t.C
if(g==null)g=t.k3}g=a5.bn(g)}g=A.r(A.a([j,B.a6,A.G(A.y(A.a([h,A.c("Display toggles, student code of conduct and footer",c9,c9,B.U,c9,c9,g,c9,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),1,c9)],s),B.k,B.f,B.i,0,c9,c9)
h=u.h(0,d1)
j=A.fl(B.a9,!0,new C.cF8(c8),c9,D.ddy,D.d9F,h!==!1)
h=u.h(0,"Terms")
h=A.fl(B.a9,!0,new C.cF9(c8),c9,D.deK,D.d69,h!==!1)
d=u.h(0,d2)
d=A.fl(B.a9,!0,new C.cFa(c8),c9,D.dip,D.dq3,d!==!1)
a0=u.h(0,"Logo")
a0=A.fl(B.a9,!0,new C.cFc(c8),c9,D.d4S,D.d9u,a0!==!1)
u=u.h(0,"Contact")
u=A.fl(B.a9,!0,new C.cFd(c8),c9,D.dr1,D.d3U,u!==!1)
a1=A.c("Custom Terms & Policies (Optional)",c9,c9,c9,c9,c9,b9?c9:e.aX(B.w),c9,c9,c9)
a2=A.bo(c9,B.a7,!1,c9,!0,B.y,c9,A.bq(),c8.y,c9,c9,c9,c9,c9,2,D.b9C,B.F,!0,c9,!0,c9,!1,c9,B.an,c9,c9,c9,c9,c9,c9,c9,c9,4,c9,c9,!1,"\u2022",c9,new C.cFe(c8),c9,c9,c9,!1,c9,c9,!1,c9,!0,c9,B.a5,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,c9,!0,B.M,c9,B.P,c9,c9,c9,c9)
v=A.bM(new A.P(B.eH,A.y(A.a([g,B.ab,j,h,d,a0,u,B.eF,a1,B.aE,D.do4,B.N,a2,B.Q,A.c("Receipt Footer Note",c9,c9,c9,c9,c9,b9?c9:e.aX(B.w),c9,c9,c9),B.N,A.c3(c9,!1,c9,a6,D.baq,c9,!1,c9,c9,c9,c9,c9,c9,2,c9,!1,new C.cFf(c8),c9,c9,c9,!1,c9,c9,B.M,c9,B.P,c9,c9)],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,c9,0,c9,c9,new A.aq(v,new A.aM(k,1,B.V,-1)))
u=(f?t.k2:a3).k(0.35)
t=A.i(12)
b7=A.Y(B.dt,b7,c9,c9,c9,20)
d6=A.aD(new A.cy(B.oO,A.ff(A.a([w,B.Q,i,B.Q,d6,B.Q,v,B.Q,A.bM(new A.P(B.aw,A.y(A.a([A.r(A.a([b7,B.D,A.c("Where Branding Elements Are Used",c9,c9,c9,c9,c9,b9?c9:e.aX(B.w),c9,c9,c9)],s),B.k,B.f,B.i,0,c9,c9),B.a8,c8.Zh("Official Logo","Browser tab favicon, fee receipt top header, student ID card front, and student portal navigation."),c8.Zh("Official Stamp","Fee receipts (Authorized Signatory seal) and student ID card back (Authorized Stamp / Seal verification box)."),c8.Zh("Watermark","Faintly behind fee receipts and student ID card backgrounds (anti-forgery authenticity)."),c8.Zh("Org Name & Contact","Receipts, ID cards, emergency cards, WhatsApp confirmation receipts, and public seat occupancy page.")],s),B.x,c9,B.f,B.i,0,B.o),c9),c9,u,c9,c9,c9,new A.aq(t,B.G)),D.cPD],s),c9,c9,B.aw,c9,c9,!1),c9),c9,c9)
w=A.I(d8)
b5=A.a([new A.b5(0,B.ak,B.Y.k(0.08),B.vt,8)],b5)
v=c8.go?c9:c8.gaH8()
u=A.b0(c9,c9,c9,B.k4,c9,new A.aq(A.i(12),B.G),c9,c9,c9)
t=c8.go
s=t?B.iE:B.uK
return A.ck(d4,c9,d6,A.ed(!0,A.t(c9,A.bl(s,A.c(t?"Saving Template...":"Save Template Settings",c9,c9,c9,c9,c9,B.dT,c9,c9,c9),v,u),B.m,c9,c9,new A.u(w.at,c9,c9,c9,b5,c9,B.p),c9,c9,c9,c9,B.nI,c9,c9,c9),!0,!1,B.a9,!0,!0),!1,c9,c9)},
a1z(d,e,f,g,h){var x=null,w=e==null?this.fr:e,v=A.A(x,x,d,x,x,x,x,x,x,x,x,f,g,x,h,x,x,!0,x,x,x,x,x,x,x,x)
switch(w){case"noto_serif":return C.euI().$1$textStyle(v)
case"poppins":return A.F2().$1$textStyle(v)
case"roboto_mono":return C.euJ().$1$textStyle(v)
default:return C.euH().$1$textStyle(v)}},
oN(d,e,f){return this.a1z(d,null,e,null,f)},
bze(d,e,f){return this.a1z(d,null,e,f,null)},
Kp(d,e){return this.a1z(d,null,e,null,null)},
bzf(d,e,f){return this.a1z(null,d,e,null,f)},
aFI(d,e,f){var x=null,w=A.f2(d,x,x)
if(w==null)return A.bj(x,f,f)
return A.mO(B.a1,x,x,new C.cEq(f),B.dQ,e,x,f,w,x,x,!1,B.dR,f)},
aFH(d,e){return this.aFI(d,B.kc,e)},
Zh(d,e){var x,w=null,v=this.c
v.toString
v=A.t(w,w,B.m,w,w,new A.u(A.I(v).ax.b,w,w,w,w,w,B.au),w,6,w,D.aMm,w,w,w,6)
x=this.c
x.toString
x=A.I(x)
return new A.P(B.hI,A.r(A.a([v,A.G(A.aEO(w,w,w,B.h_,w,w,!0,w,A.ha(A.a([A.ha(w,w,w,w,w,w,w,w,w,B.bD,d+": "),A.ha(w,w,w,w,w,w,w,w,w,w,e)],y.R),w,w,w,w,w,w,w,w,x.ok.Q,w),B.M,w,w,B.cl,B.d4),1,w)],y.p),B.x,B.f,B.i,0,w,w),w)}}
var z=a.updateTypes(["as<~>()","S({background:uA?,backgroundColor:V?,color:V?,decoration:ym?,decorationColor:V?,decorationStyle:JD?,decorationThickness:an?,fontFeatures:T<Cr>?,fontSize:an?,fontStyle:H9?,fontWeight:nj?,foreground:uA?,height:an?,letterSpacing:an?,locale:lu?,shadows:T<oe>?,textBaseline:wj?,textStyle:S?,wordSpacing:an?})","AN(nB)","L(a3?)"])
C.bN5.prototype={
$1(d){var x=this.a
return this.b.$1(C.bN2(x.b,x.a.gP_()))},
$S(){return this.c.i("0/(nB)")}}
C.bN6.prototype={
$1(d){var x=this.a
return C.bN2(x.b,x.a.gP_())},
$S:z+2}
C.brD.prototype={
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
case 3:a6=new a8.xl(a9+b1,B.eM).a7V()
u=5
g=new A.lG(A.hF(a6,"stream",y.K),y.y)
u=8
f=y.N,e=y.z,d=a4.w
case 11:x=13
return A.cs(g.F(),$async$$0,w)
case 13:if(!b1){x=12
break}q=g.ga1()
p=D.cjA[J.o(q,"taskState")]
if(p===B.RL){a4.c=!0
o=A.d2(J.o(q,"error"),f,e)
n=J.o(o,"code")
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=a0.a===B.zC}else a0=!1
if(a0)n="canceled"
a0=n
a1=J.o(o,"message")
m=new A.o2("firebase_storage",a1,a0==null?"unknown":a0,null)
if(!J.p(n,"canceled")){a0=a4.x
a0===$&&A.b()
a0=A.K(["path",r.b,"bytesTransferred",a0.b.h(0,"bytesTransferred"),"totalBytes",a4.x.b.h(0,"totalBytes"),"metadata",a5],f,e)
a1=$.a2_()
a0=new C.Op(d,a0,p,a0)
a2=$.e2()
a2.a.set(a0,a1)
a4.x=a0}a4.b=m
f=a4.d
if(f!=null){if((f.a.a&30)!==0)A.at(A.b9("Future already completed"))
f.jJ(A.pf(m,null))}x=12
break}if(p===B.zC){a4.c=!0
a0=A.d2(J.o(q,"snapshot"),f,e)
a1=$.a2_()
j=new C.Op(d,a0,p,a0)
a0=$.e2()
a0.a.set(j,a1)
l=j
a4.x=l
x=12
break}if(p===B.GY||p===B.GX||p===B.RK){a0=a4.x
a0===$&&A.b()
a0=a0.a!==B.zC}else a0=!1
x=a0?14:15
break
case 14:k=A.d2(J.o(q,"snapshot"),f,e)
a5=J.o(k,"metadata")
a0=k
a1=$.a2_()
a3=new C.Op(d,a0,p,a0)
a0=$.e2()
a0.a.set(a3,a1)
j=a3
a4.x=j
x=16
v=[1,9]
return A.cs(A.iV(j),$async$$0,w)
case 16:case 15:if(p===B.GY){a4.c=!0
f=a4.d
if(f!=null){e=a4.x
e===$&&A.b()
a4=f.a
if((a4.a&30)!==0)A.at(A.b9("Future already completed"))
a4.oz(e)}x=12
break}x=11
break
case 12:s.push(10)
x=9
break
case 8:s=[5]
case 9:u=5
x=17
return A.cs(g.aG(),$async$$0,w)
case 17:x=s.pop()
break
case 10:u=2
x=7
break
case 5:u=4
a7=t.pop()
i=A.ac(a7)
h=A.bm(a7)
C.dVS(i,h)
x=7
break
case 4:x=2
break
case 7:case 1:return A.cs(null,0,w)
case 2:return A.cs(t.at(-1),1,w)}})
var x=0,w=A.tz($async$$0,y.i),v,u=2,t=[],s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
return A.tB(w)},
$S:1922}
C.brB.prototype={
$1(d){return d.iN()},
$S:630}
C.brC.prototype={
$1(d){return d.aG()},
$S:630}
C.brE.prototype={
$1(d){var x=this.a.x
x===$&&A.b()
return A.e6(x,y.i)},
$S:1924}
C.dp4.prototype={
$1(d){return C.ln(d.b,J.o(this.a,d.a))},
$S:192}
C.cE6.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cE7.prototype={
$0(){return this.a.fy=!1},
$S:0}
C.cE5.prototype={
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
n=A.bc(o.h(0,"stampRotation"))
if(n==null)n=q
p.ax=n==null?-12:n
n=A.bc(o.h(0,"stampScale"))
if(n==null)n=q
p.ay=n==null?1:n
p.ch=A.Q(o.h(0,"watermarkUrl"))
n=A.bC(o.h(0,"watermarkEnabled"))
p.CW=n!==!1
n=A.bc(o.h(0,"watermarkOpacity"))
if(n==null)n=q
p.cx=B.l.a4(n==null?0.08:n,0.02,0.4)
n=A.bc(o.h(0,"watermarkScale"))
if(n==null)n=q
p.cy=B.l.a4(n==null?0.88:n,0.1,0.98)
n=A.bc(o.h(0,"headerFontSize"))
if(n==null)n=q
p.db=n==null?22:n
v=A.Q(o.h(0,"receiptStyle"))
if(v==null)v="classic"
p.dx=v==="compact"?"classic":v
u=A.Q(o.h(0,"pageSize"))
if(u==null)u="a4"
p.dy=u.toLowerCase()==="a5"?"a4":u
p.fr=A.dCw(A.Q(o.h(0,"fontFamily")))
x=A.Q(o.h(0,"primaryColor"))
if(x!=null&&x.length!==0)try{w=A.d6("FF"+x,q,16)
p.fx=A.by(B.l.a7(w,24)&255,B.l.a7(w,16)&255,B.l.a7(w,8)&255,w&255)}catch(t){}for(n=p.w,s=new A.e3(n,n.r,n.e,A.D(n).i("e3<1>"));s.F();){r=s.d
if(o.ap(r))n.j(0,r,A.iw(o.h(0,r)))}p.Q=!1},
$S:0}
C.cEc.prototype={
$1(d){var x=null,w=A.a([A.bZ(!1,x,x,x,!0,x,x,x,!0,x,x,D.aZi,x,x,x,x,new C.cE9(d),!1,x,x,x,x,x,x,x,x,D.dgo,x,x,x),A.bZ(!1,x,x,x,!0,x,x,x,!0,x,x,D.b7B,x,x,x,x,new C.cEa(d),!1,x,x,x,x,x,x,x,x,B.Hf,x,x,x)],y.p),v=this.a,u=v.as
if(u!=null&&u.length!==0)w.push(A.bZ(!1,x,x,x,!0,x,x,x,!0,x,x,D.aZP,x,x,x,x,new C.cEb(v,d),!1,x,x,x,x,x,x,x,x,D.doR,x,x,x))
return A.ed(!0,A.bx(B.O,w,B.aP,B.O,0,0),!0,!1,B.a9,!0,!0)},
$S:39}
C.cE9.prototype={
$0(){A.a4(this.a,!1).P(B.jk)
return null},
$S:0}
C.cEa.prototype={
$0(){A.a4(this.a,!1).P(B.jV)
return null},
$S:0}
C.cEb.prototype={
$0(){A.a4(this.b,!1).P(null)
var x=this.a
x.q(new C.cE8(x))},
$S:0}
C.cE8.prototype={
$0(){return this.a.as=null},
$S:0}
C.cEd.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cEe.prototype={
$0(){var x=this.a
x.as=this.b
x.at=!0},
$S:0}
C.cEf.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cEl.prototype={
$1(d){var x,w=null,v=A.a([A.bZ(!1,w,w,w,!0,w,w,w,!0,w,w,B.CK,w,w,w,w,new C.cEh(d),!1,w,w,w,w,w,w,w,w,B.Sf,w,w,w),A.bZ(!1,w,w,w,!0,w,w,w,!0,w,w,B.y0,w,w,w,w,new C.cEi(d),!1,w,w,w,w,w,w,w,w,D.d30,w,w,w)],y.p),u=this.b
if(u!=null&&u.length!==0)v.push(A.bZ(!1,w,w,w,!0,w,w,w,!0,w,w,D.b7g,w,w,w,w,new C.cEj(d),!1,w,w,w,w,w,D.dj9,w,w,D.d5l,w,w,w))
u=this.a
x=u.ch
if(x!=null&&x.length!==0)v.push(A.bZ(!1,w,w,w,!0,w,w,w,!0,w,w,B.ob,w,w,w,w,new C.cEk(u,d),!1,w,w,w,w,w,w,w,w,D.d7X,w,w,w))
return A.ed(!0,A.bx(B.O,v,B.aP,B.O,0,0),!0,!1,B.a9,!0,!0)},
$S:39}
C.cEh.prototype={
$0(){A.a4(this.a,!1).P("gallery")
return null},
$S:0}
C.cEi.prototype={
$0(){A.a4(this.a,!1).P("camera")
return null},
$S:0}
C.cEj.prototype={
$0(){A.a4(this.a,!1).P("use_library_logo")
return null},
$S:0}
C.cEk.prototype={
$0(){A.a4(this.b,!1).P(null)
var x=this.a
x.q(new C.cEg(x))},
$S:0}
C.cEg.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cEm.prototype={
$0(){var x=this.b
x.ch=this.a.a
x.CW=!0},
$S:0}
C.cEn.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cEo.prototype={
$0(){var x=this.a
x.ch=this.b
x.CW=!0},
$S:0}
C.cEp.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cEs.prototype={
$0(){return this.a.go=!0},
$S:0}
C.cEt.prototype={
$0(){return this.a.go=!1},
$S:0}
C.cEr.prototype={
$1(d){return this.aW5(d)},
aW5(d){var x=0,w=A.n(y.F),v,u=this
var $async$$1=A.j(function(e,f){if(e===1)return A.k(f,w)
for(;;)switch(x){case 0:v=u.a
x=1
break
case 1:return A.l(v,w)}})
return A.m($async$$1,w)},
$S:247}
C.cEZ.prototype={
$2(d,e){var x=e.gA(),w=this.a
if(!w.fy&&!w.go&&!w.Q&&x!=null)w.awc(x)},
$S:1925}
C.cF_.prototype={
$1(d){var x=this.a
return x.q(new C.cER(x))},
$S:7}
C.cER.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cF0.prototype={
$1(d){var x=this.a
return x.q(new C.cEQ(x,d))},
$S:2}
C.cEQ.prototype={
$0(){var x=this.a
x.k1=this.b
x.Q=!0},
$S:0}
C.cFb.prototype={
$0(){var x=0,w=A.n(y.H),v=1,u=[],t=[],s=this,r,q,p,o,n,m,l,k,j
var $async$$0=A.j(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:m=s.a
l=m.gN().E($.aA(),y.T)
k=l==null?A.dg():l
m.q(new C.cEO(m))
v=3
p=$.e
o=(p==null?$.e=$.F():p).D("[DEFAULT]")
A.C(o,$.a5(),!0)
p=A.a_(new A.E(o))
x=6
return A.d(new A.nu(p).Dz(k),$async$$0)
case 6:r=e
p=s.b
if(p.e!=null)p.K(y.q).f.a0(A.aK(null,null,null,B.X,B.aa,B.y,null,A.c("Synced counter to #"+B.c.ej(B.j.p(r.b),4,"0")+" \u2022 Fixed "+r.a+" missing student name(s)",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 3:v=2
j=u.pop()
q=A.ac(j)
p=s.b
if(p.e!=null)p.K(y.q).f.a0(A.aK(null,null,null,null,null,B.y,null,A.c("Repair failed: "+A.q(q),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))
t.push(5)
x=4
break
case 2:t=[1]
case 4:v=1
if(m.c!=null)m.q(new C.cEP(m))
x=t.pop()
break
case 5:return A.l(null,w)
case 1:return A.k(u.at(-1),w)}})
return A.m($async$$0,w)},
$S:1}
C.cEO.prototype={
$0(){return this.a.id=!0},
$S:0}
C.cEP.prototype={
$0(){return this.a.id=!1},
$S:0}
C.cFg.prototype={
$1(d){var x=null,w=this.a,v=A.a1(w.fx.t(0,d)?B.B:B.aq,3),u=w.fx.t(0,d)?A.a([new A.b5(1,B.ak,d.k(0.5),B.a0,8)],y.V):x,t=w.fx.t(0,d)?D.aYr:x
return A.fn(x,A.k9(t,x,B.bn,new A.u(d,x,v,x,u,x,B.au),B.jF,x,36,D.aM5,x,36),B.F,!1,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,new C.cEN(w,d),x,x,x,x,x,x,!1,B.cj)},
$S:1926}
C.cEN.prototype={
$0(){var x=this.a
return x.q(new C.cEv(x,this.b))},
$S:0}
C.cEv.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cFh.prototype={
$0(){var x=0,w=A.n(y.H),v=this,u,t
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:u=v.a
x=2
return A.d(A.b4r(v.b,u.fx,"Pick Custom Receipt Accent Color"),$async$$0)
case 2:t=e
if(t!=null&&u.c!=null)u.q(new C.cEM(u,t))
return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cEM.prototype={
$0(){var x=this.a
x.fx=this.b
x.Q=!0},
$S:0}
C.cFi.prototype={
$1(d){var x=null,w=this.a,v=d.a,u=w.fr===v
return A.ep(x,x,x,A.c(d.b,x,x,x,x,x,w.bzf(v,12,u?B.w:B.aZ),x,x,x),x,x,new C.cEL(w,d),x,u,x,x,x)},
$S:1927}
C.cEL.prototype={
$1(d){var x=this.a
x.q(new C.cEu(x,this.b))},
$S:2}
C.cEu.prototype={
$0(){var x=this.a
x.fr=this.b.a
x.Q=!0},
$S:0}
C.cFj.prototype={
$1(d){var x=this.a
return x.q(new C.cEK(x,d))},
$S:2}
C.cEK.prototype={
$0(){return this.a.at=this.b},
$S:0}
C.cFk.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q,p
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:p=u.a
p.q(new C.cEG(p))
try{r=p.as
r.toString
t=A.dBD(r,225)
p.q(new C.cEH(p,t))
if(p.c!=null)u.b.K(y.q).f.a0(D.cQb)}catch(o){s=A.ac(o)
if(p.c!=null)u.b.K(y.q).f.a0(A.aK(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}finally{if(p.c!=null)p.q(new C.cEI(p))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cEG.prototype={
$0(){return this.a.k2=!0},
$S:0}
C.cEH.prototype={
$0(){return this.a.as=this.b},
$S:0}
C.cEI.prototype={
$0(){return this.a.k2=!1},
$S:0}
C.cFl.prototype={
$0(){var x=this.a
return x.q(new C.cEF(x))},
$S:0}
C.cEF.prototype={
$0(){return this.a.as=null},
$S:0}
C.cFm.prototype={
$1(d){var x=this.a
return x.q(new C.cEE(x,d))},
$S:51}
C.cEE.prototype={
$0(){return this.a.ax=A.yO(B.l.O(this.b,1))},
$S:0}
C.cF1.prototype={
$1(d){var x=this.a
return x.q(new C.cED(x,this.b))},
$S:2}
C.cED.prototype={
$0(){return this.a.ax=this.b.a},
$S:0}
C.cF2.prototype={
$1(d){var x=this.a
return x.q(new C.cEC(x,d))},
$S:51}
C.cEC.prototype={
$0(){return this.a.ay=A.yO(B.l.O(this.b,2))},
$S:0}
C.cF3.prototype={
$1(d){var x=this.a
return x.q(new C.cEB(x,d))},
$S:2}
C.cEB.prototype={
$0(){return this.a.CW=this.b},
$S:0}
C.cF4.prototype={
$0(){var x=0,w=A.n(y.H),v=[],u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:q=u.a
q.q(new C.cEY(q))
try{t=A.dBD(u.b,225)
q.q(new C.cEz(q,t))
if(q.c!=null)u.c.K(y.q).f.a0(D.cSc)}catch(p){s=A.ac(p)
if(q.c!=null)u.c.K(y.q).f.a0(A.aK(null,null,null,null,null,B.y,null,A.c("Could not remove background: "+A.q(s),null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}finally{if(q.c!=null)q.q(new C.cEA(q))}return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
C.cEY.prototype={
$0(){return this.a.k3=!0},
$S:0}
C.cEz.prototype={
$0(){return this.a.ch=this.b},
$S:0}
C.cEA.prototype={
$0(){return this.a.k3=!1},
$S:0}
C.cF5.prototype={
$0(){var x=this.a
return x.q(new C.cEX(x))},
$S:0}
C.cEX.prototype={
$0(){return this.a.ch=null},
$S:0}
C.cF6.prototype={
$1(d){var x=this.a
return x.q(new C.cEW(x,d))},
$S:51}
C.cEW.prototype={
$0(){return this.a.cx=A.yO(B.l.O(this.b,2))},
$S:0}
C.cF7.prototype={
$1(d){var x=this.a
return x.q(new C.cEV(x,d))},
$S:51}
C.cEV.prototype={
$0(){return this.a.cy=A.yO(B.l.O(this.b,2))},
$S:0}
C.cF8.prototype={
$1(d){var x=this.a
return x.q(new C.cEU(x,d))},
$S:2}
C.cEU.prototype={
$0(){var x=this.b
this.a.w.j(0,"Seat Number",x)
return x},
$S:0}
C.cF9.prototype={
$1(d){var x=this.a
return x.q(new C.cET(x,d))},
$S:2}
C.cET.prototype={
$0(){var x=this.b
this.a.w.j(0,"Terms",x)
return x},
$S:0}
C.cFa.prototype={
$1(d){var x=this.a
return x.q(new C.cES(x,d))},
$S:2}
C.cES.prototype={
$0(){var x=this.b
this.a.w.j(0,"Signature",x)
return x},
$S:0}
C.cFc.prototype={
$1(d){var x=this.a
return x.q(new C.cEJ(x,d))},
$S:2}
C.cEJ.prototype={
$0(){var x=this.b
this.a.w.j(0,"Logo",x)
return x},
$S:0}
C.cFd.prototype={
$1(d){var x=this.a
return x.q(new C.cEy(x,d))},
$S:2}
C.cEy.prototype={
$0(){var x=this.b
this.a.w.j(0,"Contact",x)
return x},
$S:0}
C.cFe.prototype={
$1(d){var x=this.a
return x.q(new C.cEx(x))},
$S:7}
C.cEx.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cFf.prototype={
$1(d){var x=this.a
return x.q(new C.cEw(x))},
$S:7}
C.cEw.prototype={
$0(){return this.a.Q=!0},
$S:0}
C.cEq.prototype={
$3(d,e,f){var x=this.a
return A.bj(null,x,x)},
$S:1928};(function installTearOffs(){var x=a._static_1,w=a._instance_0u,v=a.installStaticTearOff
x(C,"eum","EQ",3)
var u
w(u=C.ak9.prototype,"gaFr","Fo",0)
w(u,"gaFs","Fp",0)
w(u,"gaH8","KJ",0)
w(u,"gbzg","RI",0)
v(C,"euH",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hU",function(){var t=null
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
v(C,"euI",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["hV",function(){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,a0){return C.hV(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,null,a0)},function(d,e){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,d,t,t,e,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,f,g,t,t,t,t,t)},function(d,e,f,g){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,g,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,t,t,d,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,f,t,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,d,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,e,t,t,t,t,t,t,f,t,t,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,t,t,t,t,t,t,d,t,e,t,t,f,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,d,t,t,t,t,t,t,t,t,t,t,e,t,t,t,t,t)},function(d,e){var t=null
return C.hV(t,t,t,t,t,t,t,t,t,t,d,t,e,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d,e,f){var t=null
return C.hV(t,t,d,t,t,t,t,t,e,t,t,t,f,t,t,t,t,t,t)},function(d){var t=null
return C.hV(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)
v(C,"euJ",0,null,["$19$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$textStyle$wordSpacing","$0","$3$fontSize$fontWeight$letterSpacing","$18$background$backgroundColor$color$decoration$decorationColor$decorationStyle$decorationThickness$fontFeatures$fontSize$fontStyle$fontWeight$foreground$height$letterSpacing$locale$shadows$textBaseline$wordSpacing","$2$fontWeight$letterSpacing","$1$color","$1$fontWeight","$2$fontSize$fontWeight","$3$color$fontSize$height","$4$fontSize$fontWeight$height$letterSpacing","$4$color$fontSize$height$letterSpacing","$2$color$height","$2$color$fontSize","$2$color$fontWeight","$1$height","$2$color$fontSize","$3$color$fontWeight$letterSpacing","$2$color$fontWeight","$1$fontSize","$2$fontSize$fontWeight","$3$fontSize$fontWeight$height","$3$color$fontWeight$letterSpacing","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontWeight","$3$color$fontWeight$letterSpacing","$3$color$fontSize$fontStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$fontWeight","$1$textStyle","$3$color$fontSize$fontWeight","$3$color$fontSize$height","$3$color$decoration$fontWeight","$3$fontSize$fontWeight$letterSpacing","$3$color$fontSize$height","$2$color$letterSpacing","$2$fontWeight$height","$3$color$fontSize$height","$3$color$fontSize$height","$1$fontFeatures"],["i_",function(){var t=null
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
return C.i_(t,t,t,t,t,t,t,d,t,t,t,t,t,t,t,t,t,t,t)}],1,0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.UZ,A.aw1)
w(A.a3,[C.aaJ,C.aH6,C.AN,C.NV,C.HD,C.VL,C.a7h,C.VQ,C.a7n,C.a7i,C.bgx])
w(A.nW,[C.bN5,C.bN6,C.brB,C.brC,C.brE,C.dp4,C.cEc,C.cEl,C.cEr,C.cF_,C.cF0,C.cFg,C.cFi,C.cEL,C.cFj,C.cFm,C.cF1,C.cF2,C.cF3,C.cF6,C.cF7,C.cF8,C.cF9,C.cFa,C.cFc,C.cFd,C.cFe,C.cFf,C.cEq])
x(C.aHP,C.aH6)
x(C.a8r,A.aw4)
x(C.aB7,A.y1)
x(C.brA,A.aH7)
w(A.rt,[C.brD,C.cE6,C.cE7,C.cE5,C.cE9,C.cEa,C.cEb,C.cE8,C.cEd,C.cEe,C.cEf,C.cEh,C.cEi,C.cEj,C.cEk,C.cEg,C.cEm,C.cEn,C.cEo,C.cEp,C.cEs,C.cEt,C.cER,C.cEQ,C.cFb,C.cEO,C.cEP,C.cEN,C.cEv,C.cFh,C.cEM,C.cEu,C.cEK,C.cFk,C.cEG,C.cEH,C.cEI,C.cFl,C.cEF,C.cEE,C.cED,C.cEC,C.cEB,C.cF4,C.cEY,C.cEz,C.cEA,C.cF5,C.cEX,C.cEW,C.cEV,C.cEU,C.cET,C.cES,C.cEJ,C.cEy,C.cEx,C.cEw])
x(C.brp,C.brA)
x(C.Op,A.nB)
x(C.zV,A.Eo)
x(C.cAm,A.YQ)
x(C.ID,A.rv)
x(C.ak9,A.qk)
x(C.cEZ,A.ru)})()
A.Bi(b.typeUniverse,JSON.parse('{"aH6":{"as":["AN"]},"aHP":{"as":["AN"]},"aB7":{"y1":[]},"Op":{"nB":[]},"ID":{"ak":[],"v":[]},"ak9":{"am":["ID"]}}'))
var y=(function rtii(){var x=A.aC
return{J:x("ow"),P:x("cx<eR?>"),U:x("cx<ab<f,@>?>"),I:x("io<a3?>"),Q:x("l2"),L:x("cm"),r:x("bY"),D:x("la"),g:x("NK"),Y:x("zV"),V:x("a7<b5>"),O:x("a7<V>"),R:x("a7<mn>"),p:x("a7<v>"),j:x("T<@>"),W:x("T<a3?>"),f:x("ab<@,@>"),E:x("U<V,v>"),K:x("a3"),N:x("f"),h:x("AN"),i:x("nB"),F:x("el"),l:x("v"),M:x("bL<nB>"),u:x("aT<nB>"),q:x("rc"),y:x("lG<@>"),v:x("a9"),z:x("@"),S:x("VL?"),w:x("HD?"),A:x("T<a3?>?"),n:x("ab<a3?,a3?>?"),X:x("a3?"),T:x("f?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.V8=new C.cAm()
D.b_U=new A.z(B.y_,36,B.aQ,null,null,null)
D.aD1=new A.da(B.a1,null,null,D.b_U,null)
D.b1E=new A.z(B.a_f,36,B.aQ,null,null,null)
D.aDu=new A.da(B.a1,null,null,D.b1E,null)
D.aJB=new A.mg(28,null,null,null,null,null)
D.aM5=new A.ai(0,0,10,0)
D.aMm=new A.ai(0,5,8,0)
D.aTt=new A.a2(62848,"MaterialIcons",null,!1)
D.aVc=new A.a2(983528,"MaterialIcons",null,!1)
D.aVZ=new A.z(B.pq,16,B.bw,null,null,null)
D.aYr=new A.z(B.nZ,18,B.B,null,null,null)
D.aRS=new A.a2(57648,"MaterialIcons",null,!1)
D.aZi=new A.z(D.aRS,null,null,null,null,null)
D.aZP=new A.z(B.M7,null,B.a4,null,null,null)
D.aZQ=new A.z(B.ut,18,null,null,null,null)
D.a1p=new A.z(B.M8,10,B.B,null,null,null)
D.b2d=new A.z(B.a00,null,null,null,null,null)
D.b7g=new A.z(B.ux,null,B.bw,null,null,null)
D.aSj=new A.a2(58554,"MaterialIcons",null,!1)
D.b7B=new A.z(D.aSj,null,null,null,null,null)
D.b9C=new A.aU(null,null,null,null,null,null,null,null,null,null,"\u2022 Fees once paid are non-refundable.\n\u2022 Preserving receipt is mandatory for library access.\n\u2022 Maintain strict silence in study halls.",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.aS5=new A.a2(58044,"MaterialIcons",null,!1)
D.aYl=new A.z(D.aS5,null,null,null,null,null)
D.baq=new A.aU(null,null,null,null,null,null,null,null,null,null,"Thank you for choosing {libraryName} \u2022 Computer-generated receipt",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,D.aYl,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.bbD=new C.zV(0,"paused")
D.bbE=new C.zV(1,"running")
D.bbF=new C.zV(2,"success")
D.bbG=new C.zV(3,"canceled")
D.bbH=new C.zV(4,"error")
D.bZR=x([D.bbD,D.bbE,D.bbF,D.bbG,D.bbH],A.aC("a7<zV>"))
D.cJ8=new A.ba(-12,"-12\xb0 (Authentic)")
D.cJ2=new A.ba(0,"0\xb0 (Straight)")
D.cIC=new A.ba(-20,"-20\xb0 (Tilt)")
D.cIo=new A.ba(12,"+12\xb0 (Right)")
D.c14=x([D.cJ8,D.cJ2,D.cIC,D.cIo],A.aC("a7<+(an,f)>"))
D.cjA=x([B.RK,B.GX,B.GY,B.zC,B.RL],A.aC("a7<DY>"))
D.aOi=new A.ai(4,0,0,8)
D.df2=new A.h("Tip: Faint (6% - 10%) is recommended for clear reading of printed text without distraction.",null,B.kL,null,null,null,null,null,null,null,null)
D.cB3=new A.P(D.aOi,D.df2,null)
D.cPD=new A.cT(null,120,null,null)
D.d6U=new A.h("\u2728 White paper background removed! Stamp is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cQb=new A.bJ(D.d6U,B.X,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dop=new A.h("Receipt template settings saved!",null,null,null,null,null,null,null,null,null,null)
D.cQE=new A.bJ(D.dop,B.X,null,null,null,null,null,null,B.aa,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.dnB=new A.h("\u2728 White paper background removed! Watermark is now a crisp transparent PNG.",null,null,null,null,null,null,null,null,null,null)
D.cSc=new A.bJ(D.dnB,B.X,null,null,null,null,null,null,null,null,null,null,null,B.H,!1,null,null,null,B.y,null)
D.d30=new A.h("Take Photo of Logo",null,null,null,null,null,null,null,null,null,null)
D.d3U=new A.h("Show Helpline & Email",null,B.h2,null,null,null,null,null,null,null,null)
D.d3V=new A.h("Stamp Rotation Angle",null,B.ie,null,null,null,null,null,null,null,null)
D.d4S=new A.h("Renders transparent high-res logo alongside title",null,B.cN,null,null,null,null,null,null,null,null)
D.d5l=new A.h("Use Main Library Logo",null,null,null,null,null,null,null,null,null,null)
D.d69=new A.h("Show Terms & Conditions",null,B.h2,null,null,null,null,null,null,null,null)
D.d7R=new A.h("Presets: ",null,B.qf,null,null,null,null,null,null,null,null)
D.d7X=new A.h("Remove Custom Watermark",null,B.j3,null,null,null,null,null,null,null,null)
D.d8T=new A.h("Background Watermark Logo",null,B.fK,null,null,null,null,null,null,null,null)
D.d9u=new A.h("Show Library Logo in Header",null,B.h2,null,null,null,null,null,null,null,null)
D.d9F=new A.h("Show Allocated Seat & Hall",null,B.h2,null,null,null,null,null,null,null,null)
D.dau=new A.h("A4 Full Sheet",null,B.H7,null,null,null,null,null,null,null,null)
D.dbB=new A.h("Watermark Faintness / Opacity",null,B.ie,null,null,null,null,null,null,null,null)
D.cW6=new A.S(!0,B.bw,null,null,null,null,12,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.dbW=new A.h("Revert to Main Logo",null,D.cW6,null,null,null,null,null,null,null,null)
D.ddy=new A.h("Prints assigned seat number (e.g. Seat #2 (Main Hall))",null,B.cN,null,null,null,null,null,null,null,null)
D.deK=new A.h("Includes non-refundable policy and silent decorum rules",null,B.cN,null,null,null,null,null,null,null,null)
D.dfY=new A.h("Faintly prints your library logo in the center of every receipt to prevent forgery.",null,B.eh,null,null,null,null,null,null,null,null)
D.dgo=new A.h("Take Photo of Stamp",null,null,null,null,null,null,null,null,null,null)
D.dgv=new A.h("Financial Year Series (Apr 1 \u2013 Mar 31)",null,B.h2,null,null,null,null,null,null,null,null)
D.dip=new A.h("Includes authorized signature line below the official seal",null,B.cN,null,null,null,null,null,null,null,null)
D.dj9=new A.h("Syncs watermark with library profile logo",null,null,null,null,null,null,null,null,null,null)
D.dk3=new A.h("Full PDF",null,null,null,null,null,null,null,null,null,null)
D.auj=new A.h("Auto-Remove Paper Background",null,B.bI,null,null,null,null,null,null,null,null)
D.dmp=new A.h("Remove Stamp",null,B.Sa,null,null,null,null,null,null,null,null)
D.do4=new A.h("Leave blank to use the standard library non-refundable policy and silent study guidelines.",null,B.qf,null,null,null,null,null,null,null,null)
D.doR=new A.h("Remove Stamp",null,B.j3,null,null,null,null,null,null,null,null)
D.dpb=new A.h("Watermark Size / Coverage",null,B.ie,null,null,null,null,null,null,null,null)
D.dq3=new A.h("Show Authorized Signatory Line",null,B.h2,null,null,null,null,null,null,null,null)
D.dr1=new A.h("Prints official helpline and reception email under title",null,B.cN,null,null,null,null,null,null,null,null)
D.drf=new A.h("Stamp Size / Scale",null,B.ie,null,null,null,null,null,null,null,null)
D.dtn=A.ce("UZ")
D.dtM=A.ce("aaJ")
D.dtU=A.ce("AN")})();(function staticFields(){$.dB8=A.J(y.N,A.aC("UZ"))
$.eci=A.J(y.N,A.aC("a8r"))
$.dOi=0})();(function lazyInitializers(){var x=a.lazyFinal
x($,"eBR","dHm",()=>new C.bgx(B.c.gck("")?".":""))})()};
(a=>{a["rGwlXcCmPHYpeNxhWuwsmdShO2I="]=a.current})($__dart_deferred_initializers__);