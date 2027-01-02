((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
ee9(){return new C.FM(null)},
FM:function FM(d){this.a=d},
agx:function agx(){this.d=$
this.c=this.a=null},
c1W:function c1W(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c1T:function c1T(){},
c1U:function c1U(d){this.a=d},
c1V:function c1V(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
c1S:function c1S(d,e){this.a=d
this.b=e},
c1Q:function c1Q(d){this.a=d},
c1R:function c1R(d,e,f){this.a=d
this.b=e
this.c=f},
c20:function c20(d){this.a=d},
c1Z:function c1Z(d){this.a=d},
c2_:function c2_(d,e,f){this.a=d
this.b=e
this.c=f},
c1Y:function c1Y(d,e,f){this.a=d
this.b=e
this.c=f},
c1X:function c1X(d,e){this.a=d
this.b=e},
eeb(){var x=$.b1x().dT()
return new A.cP(new C.b2K(),x,x.$ti.i("cP<aS.T,R<a8<e,@>>>"))},
b2K:function b2K(){},
b2J:function b2J(){}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[28],C)
D=c[41]
C.FM.prototype={
aa(){return new C.agx()}}
C.agx.prototype={
bIv(){var x=null,w=$.aA(),v=this.c
v.toString
A.by(x,x,!0,x,new C.c1W(this,new A.ce(x,y.w),new A.az(B.aw,w),new A.az(B.aw,w)),v,x,!0,!0,y.z)},
bis(d){var x=null,w=this.c
w.toString
A.by(x,x,!0,x,new C.c1S(this,d),w,x,!0,!0,y.z)},
R(d){var x,w,v=null,u=A.D(d),t=$.f,s=(t==null?$.f=$.H():t).C("[DEFAULT]")
A.C(s,$.a3(),!0)
t=A.b_(new A.G(s)).gbr()
if(t==null)x=v
else{t=t.a.c.a.b
x=t==null?v:t.toLowerCase()}t=A.aJ(v,v,v,B.c0,v,v,new C.c1Z(d),v,v,v,"Back",v)
w=A.ar(d,B.Q,y.J)
w=w==null?v:w.galB()
t=A.df(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,A.c(w==null?"Authorized Admin Emails":w,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0)
w=A.O8(v,v,D.b0V,D.d77,this.gbIu())
return A.e3(!1,A.ct(t,v,A.h6(new C.c2_(this,u,x),v,C.eeb(),y.D),v,!1,w,v),new C.c20(d),y.K)}}
var z=a.updateTypes(["~()"])
C.c1W.prototype={
$1(d){var x=this,w=null,v=x.b,u=x.c,t=x.d,s=y.p,r=A.mi(w,A.y(A.a([D.dcy,B.S,A.c9(w,!1,w,u,D.bck,w,!1,w,w,w,w,B.l1,w,1,w,!1,w,w,w,w,!1,w,w,B.O,w,B.P,w,new C.c1T()),B.E,A.c9(w,!1,w,t,D.bcN,w,!1,w,w,w,w,w,w,1,w,!1,w,w,w,w,!1,w,w,B.O,w,B.P,w,w)],s),B.k,w,B.f,B.C,0,B.n),v)
return A.bS(A.a([A.b3(B.aY,w,w,w,new C.c1U(d),w,w),A.c_(D.dfo,new C.c1V(x.a,v,u,t,d),w)],s),w,w,r,w,w,w,w,D.cMz,w)},
$S:6}
C.c1T.prototype={
$1(d){if(d==null||B.c.l(d).length===0)return"Email is required"
if(!B.c.m(d,"@")||!B.c.m(d,"."))return"Enter a valid email"
return null},
$S:5}
C.c1U.prototype={
$0(){A.a5(this.a,!1).M(null)
return null},
$S:0}
C.c1V.prototype={
$0(){var x=0,w=A.n(y.H),v,u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:if(!u.b.gaK().jJ()){x=1
break}t=$.f
s=(t==null?$.f=$.H():t).C("[DEFAULT]")
A.C(s,$.a3(),!0)
t=A.b_(new A.G(s)).gbr()
r=t==null?null:t.a.c.a.b
if(r==null)r="owner"
q=B.c.l(u.c.a.a).toLowerCase()
x=3
return A.d(A.arn(q,r,B.c.l(u.d.a.a)),$async$$0)
case 3:t=u.e
if(t.e!=null){A.a5(t,!1).M(null)
t=u.a.c
if(t==null){x=1
break}t.J(y.q).f.a0(A.aM(null,null,null,B.Y,null,B.y,null,A.c(q+" is now authorized as an administrator!",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}case 1:return A.l(v,w)}})
return A.m($async$$0,w)},
$S:1}
C.c1S.prototype={
$1(d){var x,w,v=null,u=this.a,t=u.c
t.toString
t=A.ar(t,B.Q,y.J)
t=t==null?v:t.gatx()
t=A.c(t==null?"Revoke Admin Authorization?":t,v,v,v,v,v,v,v,v,v)
x=this.b
w=A.c('Are you sure you want to remove "'+x+'"? They will no longer be able to log in to administrative portals.',v,v,v,v,v,v,v,v,v)
return A.bS(A.a([A.b3(B.aY,v,v,v,new C.c1Q(d),v,v),A.c_(D.drn,new C.c1R(u,x,d),A.aX(B.a3,v,v,v,v,v,v,v,v,v))],y.p),v,v,w,v,v,v,v,t,v)},
$S:6}
C.c1Q.prototype={
$0(){A.a5(this.a,!1).M(null)
return null},
$S:0}
C.c1R.prototype={
$0(){var x=0,w=A.n(y.H),v,u=this,t,s
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:s=u.b
x=3
return A.d(A.aro(s),$async$$0)
case 3:t=u.c
if(t.e!=null){A.a5(t,!1).M(null)
t=u.a.c
if(t==null){x=1
break}t.J(y.q).f.a0(A.aM(null,null,null,null,null,B.y,null,A.c("Revoked admin access for "+s,null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}case 1:return A.l(v,w)}})
return A.m($async$$0,w)},
$S:1}
C.c20.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bX())A.a9(x).M(null)
else A.a9(x).aI("/admin/home",null)},
$S:12}
C.c1Z.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bX()?A.a9(x).M(null):A.a9(x).aI("/admin/home",null)},
$S:0}
C.c2_.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p=null
if(e.a===B.fj)return B.bm
x=e.b
if(x==null)x=A.a([],y.t)
w=this.b
v=w.ax
u=v.d
u=(u==null?v.b:u).k(0.5)
t=A.i(12)
s=w.ok
r=y.p
t=A.r(p,A.q(A.a([A.V(B.ot,v.b,p,p,p,28),B.dA,A.F(A.c("Only emails listed here can access library setup and management features. Unauthorized Google sign-ins are restricted.",p,p,p,p,p,s.z,p,p,p),1,p)],r),B.k,B.f,B.i,0,p,p),B.m,p,p,new A.u(u,p,p,t,p,p,B.p),p,p,p,p,B.az,p,p,p)
u=J.aR(x)
q=u.gH(x)
s=s.w
s=s==null?p:s.aV(B.w)
s=A.a([t,B.bq,A.c("Approved Admin Accounts ("+q+")",p,p,p,p,p,s,p,p,p),B.E],r)
if(u.gai(x)){w=v.ry
if(w==null){w=v.D
if(w==null)w=v.k3}s.push(A.bI(new A.P(B.fl,A.aF(A.y(A.a([A.V(B.kI,w,p,p,p,48),B.E,D.d93],r),B.k,p,B.f,B.i,0,B.n),p,p),p),p,p,p,p,p,p))}else B.h.B(s,u.f3(x,new C.c1Y(this.a,this.c,w),y.l))
s.push(B.Hi)
return A.fj(s,p,p,B.az,p,p,!1)},
$S:2002}
C.c1Y.prototype={
$1(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m=A.Q(d.h(0,"email")),l=m==null?A.Q(d.h(0,"id")):m
if(l==null)l=""
x=A.Q(d.h(0,"notes"))
if(x==null)x=""
w=A.Q(d.h(0,"addedBy"))
if(w==null)w=""
v=l===o.b
m=A.i(12)
if(v)u=B.Y.k(0.15)
else{u=o.c.ax
t=u.d
u=t==null?u.b:t}t=v?B.io:B.pA
u=A.dm(u,n,A.V(t,v?B.Y:o.c.ax.b,n,n,n,n),n,n,n)
t=y.p
s=A.a([new A.d4(1,B.bf,A.c(l,n,n,B.R,n,n,B.bL,n,n,n),n)],t)
if(v)B.h.B(s,A.a([B.D,A.r(n,D.dln,B.m,n,n,new A.u(B.Y.k(0.15),n,n,A.i(8),n,n,B.p),n,n,n,n,B.fn,n,n,n)],t))
s=A.q(s,B.k,B.f,B.i,0,n,n)
t=A.a([],t)
if(x.length!==0)t.push(A.c(x,n,n,n,n,n,B.lC,n,n,n))
if(w.length!==0){r=o.c
q=r.ok.Q
if(q==null)r=n
else{r=r.ax
p=r.ry
if(p==null){p=r.D
r=p==null?r.k3:p}else r=p
r=q.bk(r)}t.push(A.c("Added by: "+w,n,n,n,n,n,r,n,n,n))}t=A.y(t,B.x,n,B.f,B.i,0,B.n)
return A.bI(A.c0(!1,n,n,n,!0,n,n,n,!0,n,n,u,n,n,n,n,n,!1,n,n,n,n,n,t,n,n,s,n,v?n:A.aJ(n,n,n,B.pN,n,n,new C.c1X(o.a,l),n,n,n,"Revoke Admin Access",n),n),n,n,n,n,B.f8,new A.ap(m,B.G))},
$S:569}
C.c1X.prototype={
$0(){return this.a.bis(this.b)},
$S:0}
C.b2K.prototype={
$1(d){var x=d.ga3(),w=A.ad(x).i("T<1,a8<e,@>>")
x=A.W(new A.T(x,new C.b2J(),w),w.i("aG.E"))
return x},
$S:637}
C.b2J.prototype={
$1(d){var x=A.cH(d.F(),y.N,y.z)
x.j(0,"id",d.gad())
return x},
$S:113};(function installTearOffs(){var x=a._instance_0u
x(C.agx.prototype,"gbIu","bIv",0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.FM,A.jW)
x(C.agx,A.jM)
w(A.iv,[C.c1W,C.c1T,C.c1S,C.c1Y,C.b2K,C.b2J])
w(A.ju,[C.c1U,C.c1V,C.c1Q,C.c1R,C.c1Z,C.c1X])
w(A.jv,[C.c20,C.c2_])})()
A.k9(b.typeUniverse,JSON.parse('{"FM":{"aj":[],"v":[]},"agx":{"an":["FM"]}}'))
var y=(function rtii(){var x=A.av
return{J:x("i7"),t:x("a4<a8<e,@>>"),p:x("a4<v>"),w:x("ce<HE>"),D:x("R<a8<e,@>>"),K:x("a0"),N:x("e"),l:x("v"),q:x("kG"),z:x("@"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.b0V=new A.A(B.N_,null,null,null,null,null)
D.bck=new A.aU(null,null,null,"Google Email",null,null,null,null,null,null,"admin@gmail.com",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.pO,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.bcN=new A.aU(null,null,null,"Designation / Note (Optional)",null,null,null,null,null,null,"e.g. Branch Co-Owner, Manager",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.ow,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.T,!0,null,null,null,null)
D.b0i=new A.A(B.pA,null,B.eT,null,null,null)
D.d6w=new A.h("Add Admin Email",null,null,null,null,null,null,null,null,null,null)
D.cdK=x([D.b0i,B.aj,D.d6w],y.p)
D.cMz=new A.c8(B.am,B.f,B.i,B.k,null,B.n,null,0,D.cdK,null)
D.d77=new A.h("Authorize Email",null,null,null,null,null,null,null,null,null,null)
D.d93=new A.h("No additional admin emails whitelisted yet.",null,null,null,null,null,null,null,null,null,null)
D.dcy=new A.h("Enter the Google account email address of the person you want to authorize as an administrator.",null,B.fK,null,null,null,null,null,null,null,null)
D.dfo=new A.h("Authorize Admin",null,null,null,null,null,null,null,null,null,null)
D.dln=new A.h("You",null,B.wb,null,null,null,null,null,null,null,null)
D.drn=new A.h("Revoke Access",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["LOB/98X9/g1JuMtXwU6UEtqFt9U="]=a.current})($__dart_deferred_initializers__);