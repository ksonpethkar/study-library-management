((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
eca(){return new C.FH(null)},
FH:function FH(d){this.a=d},
agn:function agn(){this.d=$
this.c=this.a=null},
c1g:function c1g(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c1d:function c1d(){},
c1e:function c1e(d){this.a=d},
c1f:function c1f(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
c1c:function c1c(d,e){this.a=d
this.b=e},
c1a:function c1a(d){this.a=d},
c1b:function c1b(d,e,f){this.a=d
this.b=e
this.c=f},
c1l:function c1l(d){this.a=d},
c1j:function c1j(d){this.a=d},
c1k:function c1k(d,e,f){this.a=d
this.b=e
this.c=f},
c1i:function c1i(d,e,f){this.a=d
this.b=e
this.c=f},
c1h:function c1h(d,e){this.a=d
this.b=e},
ecc(){var x=$.b1f().dS()
return new A.cU(new C.b2t(),x,x.$ti.i("cU<aS.T,R<a8<e,@>>>"))},
b2t:function b2t(){},
b2s:function b2s(){}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[28],C)
D=c[41]
C.FH.prototype={
aa(){return new C.agn()}}
C.agn.prototype={
bId(){var x=null,w=$.aA(),v=this.c
v.toString
A.bw(x,x,!0,x,new C.c1g(this,new A.cd(x,y.w),new A.az(B.av,w),new A.az(B.av,w)),v,x,!0,!0,y.z)},
bib(d){var x=null,w=this.c
w.toString
A.bw(x,x,!0,x,new C.c1c(this,d),w,x,!0,!0,y.z)},
R(d){var x,w,v=null,u=A.E(d),t=$.f,s=(t==null?$.f=$.J():t).C("[DEFAULT]")
A.C(s,$.a5(),!0)
t=A.b1(new A.H(s)).gbs()
if(t==null)x=v
else{t=t.a.c.a.b
x=t==null?v:t.toLowerCase()}t=A.aL(v,v,v,B.c0,v,v,new C.c1j(d),v,v,v,"Back",v)
w=A.ar(d,B.Q,y.J)
w=w==null?v:w.galn()
t=A.dc(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,A.c(w==null?"Authorized Admin Emails":w,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0)
w=A.NZ(v,v,D.b0C,D.d6C,this.gbIc())
return A.e2(!1,A.cs(t,v,A.h2(new C.c1k(this,u,x),v,C.ecc(),y.D),v,!1,w,v),new C.c1l(d),y.K)}}
var z=a.updateTypes(["~()"])
C.c1g.prototype={
$1(d){var x=this,w=null,v=x.b,u=x.c,t=x.d,s=y.p,r=A.mh(w,A.y(A.a([D.dc0,B.R,A.c8(w,!1,w,u,D.bbZ,w,!1,w,w,w,w,B.l0,w,1,w,!1,w,w,w,w,!1,w,w,B.N,w,B.P,w,new C.c1d()),B.E,A.c8(w,!1,w,t,D.bcr,w,!1,w,w,w,w,w,w,1,w,!1,w,w,w,w,!1,w,w,B.N,w,B.P,w,w)],s),B.k,w,B.f,B.C,0,B.n),v)
return A.bR(A.a([A.b2(B.aY,w,w,w,new C.c1e(d),w,w),A.c_(D.deQ,new C.c1f(x.a,v,u,t,d),w)],s),w,w,r,w,w,w,w,D.cMc,w)},
$S:6}
C.c1d.prototype={
$1(d){if(d==null||B.c.l(d).length===0)return"Email is required"
if(!B.c.m(d,"@")||!B.c.m(d,"."))return"Enter a valid email"
return null},
$S:5}
C.c1e.prototype={
$0(){A.a4(this.a,!1).M(null)
return null},
$S:0}
C.c1f.prototype={
$0(){var x=0,w=A.n(y.H),v,u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:if(!u.b.gaK().jI()){x=1
break}t=$.f
s=(t==null?$.f=$.J():t).C("[DEFAULT]")
A.C(s,$.a5(),!0)
t=A.b1(new A.H(s)).gbs()
r=t==null?null:t.a.c.a.b
if(r==null)r="owner"
q=B.c.l(u.c.a.a).toLowerCase()
x=3
return A.d(A.ar9(q,r,B.c.l(u.d.a.a)),$async$$0)
case 3:t=u.e
if(t.e!=null){A.a4(t,!1).M(null)
t=u.a.c
if(t==null){x=1
break}t.J(y.q).f.a0(A.aN(null,null,null,B.Y,null,B.y,null,A.c(q+" is now authorized as an administrator!",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}case 1:return A.l(v,w)}})
return A.m($async$$0,w)},
$S:1}
C.c1c.prototype={
$1(d){var x,w,v=null,u=this.a,t=u.c
t.toString
t=A.ar(t,B.Q,y.J)
t=t==null?v:t.gatk()
t=A.c(t==null?"Revoke Admin Authorization?":t,v,v,v,v,v,v,v,v,v)
x=this.b
w=A.c('Are you sure you want to remove "'+x+'"? They will no longer be able to log in to administrative portals.',v,v,v,v,v,v,v,v,v)
return A.bR(A.a([A.b2(B.aY,v,v,v,new C.c1a(d),v,v),A.c_(D.dqJ,new C.c1b(u,x,d),A.aX(B.a5,v,v,v,v,v,v,v,v,v))],y.p),v,v,w,v,v,v,v,t,v)},
$S:6}
C.c1a.prototype={
$0(){A.a4(this.a,!1).M(null)
return null},
$S:0}
C.c1b.prototype={
$0(){var x=0,w=A.n(y.H),v,u=this,t,s
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:s=u.b
x=3
return A.d(A.ara(s),$async$$0)
case 3:t=u.c
if(t.e!=null){A.a4(t,!1).M(null)
t=u.a.c
if(t==null){x=1
break}t.J(y.q).f.a0(A.aN(null,null,null,null,null,B.y,null,A.c("Revoked admin access for "+s,null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}case 1:return A.l(v,w)}})
return A.m($async$$0,w)},
$S:1}
C.c1l.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bX())A.a9(x).M(null)
else A.a9(x).aH("/admin/home",null)},
$S:12}
C.c1j.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bX()?A.a9(x).M(null):A.a9(x).aH("/admin/home",null)},
$S:0}
C.c1k.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p=null
if(e.a===B.f0)return B.bp
x=e.b
if(x==null)x=A.a([],y.t)
w=this.b
v=w.ax
u=v.d
u=(u==null?v.b:u).k(0.5)
t=A.i(12)
s=w.ok
r=y.p
t=A.r(p,A.q(A.a([A.V(B.oo,v.b,p,p,p,28),B.dy,A.F(A.c("Only emails listed here can access library setup and management features. Unauthorized Google sign-ins are restricted.",p,p,p,p,p,s.z,p,p,p),1,p)],r),B.k,B.f,B.i,0,p,p),B.m,p,p,new A.u(u,p,p,t,p,p,B.p),p,p,p,p,B.az,p,p,p)
u=J.aR(x)
q=u.gH(x)
s=s.w
s=s==null?p:s.aU(B.w)
s=A.a([t,B.bo,A.c("Approved Admin Accounts ("+q+")",p,p,p,p,p,s,p,p,p),B.E],r)
if(u.gai(x)){w=v.ry
if(w==null){w=v.D
if(w==null)w=v.k3}s.push(A.bI(new A.P(B.fu,A.aF(A.y(A.a([A.V(B.kH,w,p,p,p,48),B.E,D.d8x],r),B.k,p,B.f,B.i,0,B.n),p,p),p),p,p,p,p,p,p))}else B.h.B(s,u.f3(x,new C.c1i(this.a,this.c,w),y.l))
s.push(B.Ha)
return A.fj(s,p,p,B.az,p,p,!1)},
$S:1993}
C.c1i.prototype={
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
u=t==null?u.b:t}t=v?B.il:B.pw
u=A.dh(u,n,A.V(t,v?B.Y:o.c.ax.b,n,n,n,n),n,n,n)
t=y.p
s=A.a([new A.d9(1,B.bf,A.c(l,n,n,B.T,n,n,B.bJ,n,n,n),n)],t)
if(v)B.h.B(s,A.a([B.D,A.r(n,D.dkL,B.m,n,n,new A.u(B.Y.k(0.15),n,n,A.i(8),n,n,B.p),n,n,n,n,B.fw,n,n,n)],t))
s=A.q(s,B.k,B.f,B.i,0,n,n)
t=A.a([],t)
if(x.length!==0)t.push(A.c(x,n,n,n,n,n,B.lA,n,n,n))
if(w.length!==0){r=o.c
q=r.ok.Q
if(q==null)r=n
else{r=r.ax
p=r.ry
if(p==null){p=r.D
r=p==null?r.k3:p}else r=p
r=q.bi(r)}t.push(A.c("Added by: "+w,n,n,n,n,n,r,n,n,n))}t=A.y(t,B.x,n,B.f,B.i,0,B.n)
return A.bI(A.c0(!1,n,n,n,!0,n,n,n,!0,n,n,u,n,n,n,n,n,!1,n,n,n,n,n,t,n,n,s,n,v?n:A.aL(n,n,n,B.pI,n,n,new C.c1h(o.a,l),n,n,n,"Revoke Admin Access",n),n),n,n,n,n,B.fs,new A.ao(m,B.G))},
$S:430}
C.c1h.prototype={
$0(){return this.a.bib(this.b)},
$S:0}
C.b2t.prototype={
$1(d){var x=d.ga3(),w=A.ad(x).i("U<1,a8<e,@>>")
x=A.X(new A.U(x,new C.b2s(),w),w.i("aG.E"))
return x},
$S:618}
C.b2s.prototype={
$1(d){var x=A.cJ(d.F(),y.N,y.z)
x.j(0,"id",d.gad())
return x},
$S:112};(function installTearOffs(){var x=a._instance_0u
x(C.agn.prototype,"gbIc","bId",0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.FH,A.jV)
x(C.agn,A.jK)
w(A.iB,[C.c1g,C.c1d,C.c1c,C.c1i,C.b2t,C.b2s])
w(A.js,[C.c1e,C.c1f,C.c1a,C.c1b,C.c1j,C.c1h])
w(A.jt,[C.c1l,C.c1k])})()
A.k7(b.typeUniverse,JSON.parse('{"FH":{"aj":[],"v":[]},"agn":{"am":["FH"]}}'))
var y=(function rtii(){var x=A.av
return{J:x("i7"),t:x("a3<a8<e,@>>"),p:x("a3<v>"),w:x("cd<Hy>"),D:x("R<a8<e,@>>"),K:x("a0"),N:x("e"),l:x("v"),q:x("kF"),z:x("@"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.b0C=new A.A(B.MS,null,null,null,null,null)
D.bbZ=new A.aU(null,null,null,"Google Email",null,null,null,null,null,null,"admin@gmail.com",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.pJ,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.bcr=new A.aU(null,null,null,"Designation / Note (Optional)",null,null,null,null,null,null,"e.g. Branch Co-Owner, Manager",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.or,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.b0_=new A.A(B.pw,null,B.fP,null,null,null)
D.d60=new A.h("Add Admin Email",null,null,null,null,null,null,null,null,null,null)
D.cdp=x([D.b0_,B.aj,D.d60],y.p)
D.cMc=new A.c7(B.am,B.f,B.i,B.k,null,B.n,null,0,D.cdp,null)
D.d6C=new A.h("Authorize Email",null,null,null,null,null,null,null,null,null,null)
D.d8x=new A.h("No additional admin emails whitelisted yet.",null,null,null,null,null,null,null,null,null,null)
D.dc0=new A.h("Enter the Google account email address of the person you want to authorize as an administrator.",null,B.fF,null,null,null,null,null,null,null,null)
D.deQ=new A.h("Authorize Admin",null,null,null,null,null,null,null,null,null,null)
D.dkL=new A.h("You",null,B.w7,null,null,null,null,null,null,null,null)
D.dqJ=new A.h("Revoke Access",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["+YF99J8zCdsdUwxKOVwmYHNNEZ8="]=a.current})($__dart_deferred_initializers__);