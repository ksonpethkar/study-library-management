((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
ec3(){return new C.FH(null)},
FH:function FH(d){this.a=d},
agm:function agm(){this.d=$
this.c=this.a=null},
c1f:function c1f(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c1c:function c1c(){},
c1d:function c1d(d){this.a=d},
c1e:function c1e(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
c1b:function c1b(d,e){this.a=d
this.b=e},
c19:function c19(d){this.a=d},
c1a:function c1a(d,e,f){this.a=d
this.b=e
this.c=f},
c1k:function c1k(d){this.a=d},
c1i:function c1i(d){this.a=d},
c1j:function c1j(d,e,f){this.a=d
this.b=e
this.c=f},
c1h:function c1h(d,e,f){this.a=d
this.b=e
this.c=f},
c1g:function c1g(d,e){this.a=d
this.b=e},
ec5(){var x=$.b1f().dS()
return new A.cU(new C.b2t(),x,x.$ti.i("cU<aS.T,R<a8<e,@>>>"))},
b2t:function b2t(){},
b2s:function b2s(){}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[28],C)
D=c[41]
C.FH.prototype={
aa(){return new C.agm()}}
C.agm.prototype={
bId(){var x=null,w=$.aA(),v=this.c
v.toString
A.bw(x,x,!0,x,new C.c1f(this,new A.cd(x,y.w),new A.az(B.au,w),new A.az(B.au,w)),v,x,!0,!0,y.z)},
bib(d){var x=null,w=this.c
w.toString
A.bw(x,x,!0,x,new C.c1b(this,d),w,x,!0,!0,y.z)},
R(d){var x,w,v=null,u=A.D(d),t=$.f,s=(t==null?$.f=$.J():t).C("[DEFAULT]")
A.C(s,$.a5(),!0)
t=A.b1(new A.H(s)).gbs()
if(t==null)x=v
else{t=t.a.c.a.b
x=t==null?v:t.toLowerCase()}t=A.aL(v,v,v,B.c0,v,v,new C.c1i(d),v,v,v,"Back",v)
w=A.ar(d,B.Q,y.J)
w=w==null?v:w.galn()
t=A.dc(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,A.c(w==null?"Authorized Admin Emails":w,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0)
w=A.NZ(v,v,D.b0x,D.d6y,this.gbIc())
return A.e1(!1,A.cs(t,v,A.h1(new C.c1j(this,u,x),v,C.ec5(),y.D),v,!1,w,v),new C.c1k(d),y.K)}}
var z=a.updateTypes(["~()"])
C.c1f.prototype={
$1(d){var x=this,w=null,v=x.b,u=x.c,t=x.d,s=y.p,r=A.mh(w,A.y(A.a([D.dbX,B.S,A.c8(w,!1,w,u,D.bbV,w,!1,w,w,w,w,B.l_,w,1,w,!1,w,w,w,w,!1,w,w,B.N,w,B.P,w,new C.c1c()),B.E,A.c8(w,!1,w,t,D.bcn,w,!1,w,w,w,w,w,w,1,w,!1,w,w,w,w,!1,w,w,B.N,w,B.P,w,w)],s),B.k,w,B.f,B.C,0,B.n),v)
return A.bR(A.a([A.b2(B.aY,w,w,w,new C.c1d(d),w,w),A.c_(D.deM,new C.c1e(x.a,v,u,t,d),w)],s),w,w,r,w,w,w,w,D.cM8,w)},
$S:6}
C.c1c.prototype={
$1(d){if(d==null||B.c.l(d).length===0)return"Email is required"
if(!B.c.m(d,"@")||!B.c.m(d,"."))return"Enter a valid email"
return null},
$S:5}
C.c1d.prototype={
$0(){A.a4(this.a,!1).M(null)
return null},
$S:0}
C.c1e.prototype={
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
break}t.J(y.q).f.a0(A.aO(null,null,null,B.Y,null,B.y,null,A.c(q+" is now authorized as an administrator!",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}case 1:return A.l(v,w)}})
return A.m($async$$0,w)},
$S:1}
C.c1b.prototype={
$1(d){var x,w,v=null,u=this.a,t=u.c
t.toString
t=A.ar(t,B.Q,y.J)
t=t==null?v:t.gatk()
t=A.c(t==null?"Revoke Admin Authorization?":t,v,v,v,v,v,v,v,v,v)
x=this.b
w=A.c('Are you sure you want to remove "'+x+'"? They will no longer be able to log in to administrative portals.',v,v,v,v,v,v,v,v,v)
return A.bR(A.a([A.b2(B.aY,v,v,v,new C.c19(d),v,v),A.c_(D.dqB,new C.c1a(u,x,d),A.aX(B.a5,v,v,v,v,v,v,v,v,v))],y.p),v,v,w,v,v,v,v,t,v)},
$S:6}
C.c19.prototype={
$0(){A.a4(this.a,!1).M(null)
return null},
$S:0}
C.c1a.prototype={
$0(){var x=0,w=A.n(y.H),v,u=this,t,s
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:s=u.b
x=3
return A.d(A.ara(s),$async$$0)
case 3:t=u.c
if(t.e!=null){A.a4(t,!1).M(null)
t=u.a.c
if(t==null){x=1
break}t.J(y.q).f.a0(A.aO(null,null,null,null,null,B.y,null,A.c("Revoked admin access for "+s,null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}case 1:return A.l(v,w)}})
return A.m($async$$0,w)},
$S:1}
C.c1k.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bW())A.a9(x).M(null)
else A.a9(x).aH("/admin/home",null)},
$S:12}
C.c1i.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bW()?A.a9(x).M(null):A.a9(x).aH("/admin/home",null)},
$S:0}
C.c1j.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p=null
if(e.a===B.f0)return B.bo
x=e.b
if(x==null)x=A.a([],y.t)
w=this.b
v=w.ax
u=v.d
u=(u==null?v.b:u).k(0.5)
t=A.i(12)
s=w.ok
r=y.p
t=A.r(p,A.q(A.a([A.V(B.oo,v.b,p,p,p,28),B.dy,A.F(A.c("Only emails listed here can access library setup and management features. Unauthorized Google sign-ins are restricted.",p,p,p,p,p,s.z,p,p,p),1,p)],r),B.k,B.f,B.i,0,p,p),B.m,p,p,new A.u(u,p,p,t,p,p,B.p),p,p,p,p,B.ay,p,p,p)
u=J.aR(x)
q=u.gH(x)
s=s.w
s=s==null?p:s.aT(B.w)
s=A.a([t,B.bn,A.c("Approved Admin Accounts ("+q+")",p,p,p,p,p,s,p,p,p),B.E],r)
if(u.gai(x)){w=v.ry
if(w==null){w=v.D
if(w==null)w=v.k3}s.push(A.bI(new A.P(B.fu,A.aF(A.y(A.a([A.V(B.kG,w,p,p,p,48),B.E,D.d8t],r),B.k,p,B.f,B.i,0,B.n),p,p),p),p,p,p,p,p,p))}else B.h.B(s,u.f3(x,new C.c1h(this.a,this.c,w),y.l))
s.push(B.Ha)
return A.fj(s,p,p,B.ay,p,p,!1)},
$S:1993}
C.c1h.prototype={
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
if(v)B.h.B(s,A.a([B.D,A.r(n,D.dkG,B.m,n,n,new A.u(B.Y.k(0.15),n,n,A.i(8),n,n,B.p),n,n,n,n,B.fw,n,n,n)],t))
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
return A.bI(A.c1(!1,n,n,n,!0,n,n,n,!0,n,n,u,n,n,n,n,n,!1,n,n,n,n,n,t,n,n,s,n,v?n:A.aL(n,n,n,B.pI,n,n,new C.c1g(o.a,l),n,n,n,"Revoke Admin Access",n),n),n,n,n,n,B.fs,new A.ao(m,B.G))},
$S:430}
C.c1g.prototype={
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
x(C.agm.prototype,"gbIc","bId",0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.FH,A.jV)
x(C.agm,A.jK)
w(A.iB,[C.c1f,C.c1c,C.c1b,C.c1h,C.b2t,C.b2s])
w(A.js,[C.c1d,C.c1e,C.c19,C.c1a,C.c1i,C.c1g])
w(A.jt,[C.c1k,C.c1j])})()
A.k7(b.typeUniverse,JSON.parse('{"FH":{"aj":[],"v":[]},"agm":{"am":["FH"]}}'))
var y=(function rtii(){var x=A.av
return{J:x("i6"),t:x("a3<a8<e,@>>"),p:x("a3<v>"),w:x("cd<Hy>"),D:x("R<a8<e,@>>"),K:x("a_"),N:x("e"),l:x("v"),q:x("kF"),z:x("@"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.b0x=new A.A(B.MS,null,null,null,null,null)
D.bbV=new A.aU(null,null,null,"Google Email",null,null,null,null,null,null,"admin@gmail.com",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.pJ,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.R,!0,null,null,null,null)
D.bcn=new A.aU(null,null,null,"Designation / Note (Optional)",null,null,null,null,null,null,"e.g. Branch Co-Owner, Manager",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.or,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.R,!0,null,null,null,null)
D.b_V=new A.A(B.pw,null,B.fO,null,null,null)
D.d5X=new A.h("Add Admin Email",null,null,null,null,null,null,null,null,null,null)
D.cdl=x([D.b_V,B.aj,D.d5X],y.p)
D.cM8=new A.c7(B.am,B.f,B.i,B.k,null,B.n,null,0,D.cdl,null)
D.d6y=new A.h("Authorize Email",null,null,null,null,null,null,null,null,null,null)
D.d8t=new A.h("No additional admin emails whitelisted yet.",null,null,null,null,null,null,null,null,null,null)
D.dbX=new A.h("Enter the Google account email address of the person you want to authorize as an administrator.",null,B.fF,null,null,null,null,null,null,null,null)
D.deM=new A.h("Authorize Admin",null,null,null,null,null,null,null,null,null,null)
D.dkG=new A.h("You",null,B.w7,null,null,null,null,null,null,null,null)
D.dqB=new A.h("Revoke Access",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["7F66eque1cora6w9bELP8vSj12g="]=a.current})($__dart_deferred_initializers__);