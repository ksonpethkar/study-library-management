((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
ecu(){return new C.FI(null)},
FI:function FI(d){this.a=d},
agn:function agn(){this.d=$
this.c=this.a=null},
c1o:function c1o(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c1l:function c1l(){},
c1m:function c1m(d){this.a=d},
c1n:function c1n(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
c1k:function c1k(d,e){this.a=d
this.b=e},
c1i:function c1i(d){this.a=d},
c1j:function c1j(d,e,f){this.a=d
this.b=e
this.c=f},
c1t:function c1t(d){this.a=d},
c1r:function c1r(d){this.a=d},
c1s:function c1s(d,e,f){this.a=d
this.b=e
this.c=f},
c1q:function c1q(d,e,f){this.a=d
this.b=e
this.c=f},
c1p:function c1p(d,e){this.a=d
this.b=e},
ecw(){var x=$.b1h().dS()
return new A.cU(new C.b2v(),x,x.$ti.i("cU<aS.T,R<a8<e,@>>>"))},
b2v:function b2v(){},
b2u:function b2u(){}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[28],C)
D=c[41]
C.FI.prototype={
ab(){return new C.agn()}}
C.agn.prototype={
bId(){var x=null,w=$.aA(),v=this.c
v.toString
A.bw(x,x,!0,x,new C.c1o(this,new A.ce(x,y.w),new A.az(B.aw,w),new A.az(B.aw,w)),v,x,!0,!0,y.z)},
bib(d){var x=null,w=this.c
w.toString
A.bw(x,x,!0,x,new C.c1k(this,d),w,x,!0,!0,y.z)},
R(d){var x,w,v=null,u=A.D(d),t=$.f,s=(t==null?$.f=$.J():t).C("[DEFAULT]")
A.C(s,$.a5(),!0)
t=A.b1(new A.H(s)).gbs()
if(t==null)x=v
else{t=t.a.c.a.b
x=t==null?v:t.toLowerCase()}t=A.aM(v,v,v,B.c0,v,v,new C.c1r(d),v,v,v,"Back",v)
w=A.ar(d,B.Q,y.J)
w=w==null?v:w.galn()
t=A.dc(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,A.c(w==null?"Authorized Admin Emails":w,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0)
w=A.O_(v,v,D.b0I,D.d6N,this.gbIc())
return A.e4(!1,A.cs(t,v,A.h2(new C.c1s(this,u,x),v,C.ecw(),y.D),v,!1,w,v),new C.c1t(d),y.K)}}
var z=a.updateTypes(["~()"])
C.c1o.prototype={
$1(d){var x=this,w=null,v=x.b,u=x.c,t=x.d,s=y.p,r=A.mh(w,A.y(A.a([D.dcb,B.R,A.c9(w,!1,w,u,D.bc4,w,!1,w,w,w,w,B.l0,w,1,w,!1,w,w,w,w,!1,w,w,B.N,w,B.P,w,new C.c1l()),B.E,A.c9(w,!1,w,t,D.bcx,w,!1,w,w,w,w,w,w,1,w,!1,w,w,w,w,!1,w,w,B.N,w,B.P,w,w)],s),B.k,w,B.f,B.C,0,B.n),v)
return A.bR(A.a([A.b2(B.aY,w,w,w,new C.c1m(d),w,w),A.c_(D.df0,new C.c1n(x.a,v,u,t,d),w)],s),w,w,r,w,w,w,w,D.cMi,w)},
$S:6}
C.c1l.prototype={
$1(d){if(d==null||B.c.l(d).length===0)return"Email is required"
if(!B.c.m(d,"@")||!B.c.m(d,"."))return"Enter a valid email"
return null},
$S:5}
C.c1m.prototype={
$0(){A.a4(this.a,!1).M(null)
return null},
$S:0}
C.c1n.prototype={
$0(){var x=0,w=A.n(y.H),v,u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:if(!u.b.gaK().jJ()){x=1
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
C.c1k.prototype={
$1(d){var x,w,v=null,u=this.a,t=u.c
t.toString
t=A.ar(t,B.Q,y.J)
t=t==null?v:t.gatk()
t=A.c(t==null?"Revoke Admin Authorization?":t,v,v,v,v,v,v,v,v,v)
x=this.b
w=A.c('Are you sure you want to remove "'+x+'"? They will no longer be able to log in to administrative portals.',v,v,v,v,v,v,v,v,v)
return A.bR(A.a([A.b2(B.aY,v,v,v,new C.c1i(d),v,v),A.c_(D.dqX,new C.c1j(u,x,d),A.aX(B.a3,v,v,v,v,v,v,v,v,v))],y.p),v,v,w,v,v,v,v,t,v)},
$S:6}
C.c1i.prototype={
$0(){A.a4(this.a,!1).M(null)
return null},
$S:0}
C.c1j.prototype={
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
C.c1t.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bX())A.a9(x).M(null)
else A.a9(x).aH("/admin/home",null)},
$S:12}
C.c1r.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bX()?A.a9(x).M(null):A.a9(x).aH("/admin/home",null)},
$S:0}
C.c1s.prototype={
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
t=A.r(p,A.q(A.a([A.V(B.oo,v.b,p,p,p,28),B.dz,A.F(A.c("Only emails listed here can access library setup and management features. Unauthorized Google sign-ins are restricted.",p,p,p,p,p,s.z,p,p,p),1,p)],r),B.k,B.f,B.i,0,p,p),B.m,p,p,new A.u(u,p,p,t,p,p,B.p),p,p,p,p,B.az,p,p,p)
u=J.aR(x)
q=u.gH(x)
s=s.w
s=s==null?p:s.aU(B.w)
s=A.a([t,B.bo,A.c("Approved Admin Accounts ("+q+")",p,p,p,p,p,s,p,p,p),B.E],r)
if(u.gai(x)){w=v.ry
if(w==null){w=v.D
if(w==null)w=v.k3}s.push(A.bI(new A.P(B.fu,A.aG(A.y(A.a([A.V(B.kH,w,p,p,p,48),B.E,D.d8I],r),B.k,p,B.f,B.i,0,B.n),p,p),p),p,p,p,p,p,p))}else B.h.B(s,u.f3(x,new C.c1q(this.a,this.c,w),y.l))
s.push(B.Ha)
return A.fj(s,p,p,B.az,p,p,!1)},
$S:1995}
C.c1q.prototype={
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
u=t==null?u.b:t}t=v?B.il:B.px
u=A.dh(u,n,A.V(t,v?B.Y:o.c.ax.b,n,n,n,n),n,n,n)
t=y.p
s=A.a([new A.d9(1,B.bf,A.c(l,n,n,B.T,n,n,B.bJ,n,n,n),n)],t)
if(v)B.h.B(s,A.a([B.D,A.r(n,D.dkY,B.m,n,n,new A.u(B.Y.k(0.15),n,n,A.i(8),n,n,B.p),n,n,n,n,B.fw,n,n,n)],t))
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
return A.bI(A.c0(!1,n,n,n,!0,n,n,n,!0,n,n,u,n,n,n,n,n,!1,n,n,n,n,n,t,n,n,s,n,v?n:A.aM(n,n,n,B.pJ,n,n,new C.c1p(o.a,l),n,n,n,"Revoke Admin Access",n),n),n,n,n,n,B.f5,new A.ap(m,B.G))},
$S:569}
C.c1p.prototype={
$0(){return this.a.bib(this.b)},
$S:0}
C.b2v.prototype={
$1(d){var x=d.ga3(),w=A.ad(x).i("U<1,a8<e,@>>")
x=A.X(new A.U(x,new C.b2u(),w),w.i("aF.E"))
return x},
$S:638}
C.b2u.prototype={
$1(d){var x=A.cJ(d.F(),y.N,y.z)
x.j(0,"id",d.gad())
return x},
$S:106};(function installTearOffs(){var x=a._instance_0u
x(C.agn.prototype,"gbIc","bId",0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.FI,A.jV)
x(C.agn,A.jK)
w(A.iB,[C.c1o,C.c1l,C.c1k,C.c1q,C.b2v,C.b2u])
w(A.jt,[C.c1m,C.c1n,C.c1i,C.c1j,C.c1r,C.c1p])
w(A.ju,[C.c1t,C.c1s])})()
A.k7(b.typeUniverse,JSON.parse('{"FI":{"aj":[],"v":[]},"agn":{"am":["FI"]}}'))
var y=(function rtii(){var x=A.av
return{J:x("i7"),t:x("a3<a8<e,@>>"),p:x("a3<v>"),w:x("ce<Hz>"),D:x("R<a8<e,@>>"),K:x("a0"),N:x("e"),l:x("v"),q:x("kF"),z:x("@"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.b0I=new A.A(B.MS,null,null,null,null,null)
D.bc4=new A.aU(null,null,null,"Google Email",null,null,null,null,null,null,"admin@gmail.com",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.pK,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.bcx=new A.aU(null,null,null,"Designation / Note (Optional)",null,null,null,null,null,null,"e.g. Branch Co-Owner, Manager",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.or,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.b05=new A.A(B.px,null,B.fR,null,null,null)
D.d6b=new A.h("Add Admin Email",null,null,null,null,null,null,null,null,null,null)
D.cdv=x([D.b05,B.aj,D.d6b],y.p)
D.cMi=new A.c7(B.am,B.f,B.i,B.k,null,B.n,null,0,D.cdv,null)
D.d6N=new A.h("Authorize Email",null,null,null,null,null,null,null,null,null,null)
D.d8I=new A.h("No additional admin emails whitelisted yet.",null,null,null,null,null,null,null,null,null,null)
D.dcb=new A.h("Enter the Google account email address of the person you want to authorize as an administrator.",null,B.fF,null,null,null,null,null,null,null,null)
D.df0=new A.h("Authorize Admin",null,null,null,null,null,null,null,null,null,null)
D.dkY=new A.h("You",null,B.w7,null,null,null,null,null,null,null,null)
D.dqX=new A.h("Revoke Access",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["+QKu1DuW5CPVH3ffXLvByYm43+U="]=a.current})($__dart_deferred_initializers__);