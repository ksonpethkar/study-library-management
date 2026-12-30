((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
eaD(){return new C.Fz(null)},
Fz:function Fz(d){this.a=d},
ag6:function ag6(){this.d=$
this.c=this.a=null},
c0Q:function c0Q(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c0N:function c0N(){},
c0O:function c0O(d){this.a=d},
c0P:function c0P(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
c0M:function c0M(d,e){this.a=d
this.b=e},
c0K:function c0K(d){this.a=d},
c0L:function c0L(d,e,f){this.a=d
this.b=e
this.c=f},
c0V:function c0V(d){this.a=d},
c0T:function c0T(d){this.a=d},
c0U:function c0U(d,e,f){this.a=d
this.b=e
this.c=f},
c0S:function c0S(d,e,f){this.a=d
this.b=e
this.c=f},
c0R:function c0R(d,e){this.a=d
this.b=e},
eaF(){var x=$.b0X().di()
return new A.cG(new C.b2a(),x,x.$ti.i("cG<aR.T,R<a6<e,@>>>"))},
b2a:function b2a(){},
b29:function b29(){}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[28],C)
D=c[41]
C.Fz.prototype={
a8(){return new C.ag6()}}
C.ag6.prototype={
bHn(){var x=null,w=$.aA(),v=this.c
v.toString
A.bz(x,x,!0,x,new C.c0Q(this,new A.cc(x,y.w),new A.az(B.au,w),new A.az(B.au,w)),v,x,!0,!0,y.z)},
bhw(d){var x=null,w=this.c
w.toString
A.bz(x,x,!0,x,new C.c0M(this,d),w,x,!0,!0,y.z)},
R(d){var x,w,v=null,u=A.D(d),t=$.f,s=(t==null?$.f=$.I():t).D("[DEFAULT]")
A.C(s,$.a7(),!0)
t=A.b0(new A.G(s)).gbs()
if(t==null)x=v
else{t=t.a.c.a.b
x=t==null?v:t.toLowerCase()}t=A.aL(v,v,v,B.c0,v,v,new C.c0T(d),v,v,v,"Back",v)
w=A.au(d,B.U,y.J)
w=w==null?v:w.gal_()
t=A.dc(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,A.c(w==null?"Authorized Admin Emails":w,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0)
w=A.NR(v,v,D.b0r,D.d5R,this.gbHm())
return A.e_(!1,A.cq(t,v,A.h2(new C.c0U(this,u,x),v,C.eaF(),y.D),v,!1,w,v),new C.c0V(d),y.K)}}
var z=a.updateTypes(["~()"])
C.c0Q.prototype={
$1(d){var x=this,w=null,v=x.b,u=x.c,t=x.d,s=y.p,r=A.md(w,A.y(A.a([D.dbf,B.Q,A.c7(w,!1,w,u,D.bbH,w,!1,w,w,w,w,B.kU,w,1,w,!1,w,w,w,w,!1,w,w,B.M,w,B.P,w,new C.c0N()),B.E,A.c7(w,!1,w,t,D.bc8,w,!1,w,w,w,w,w,w,1,w,!1,w,w,w,w,!1,w,w,B.M,w,B.P,w,w)],s),B.k,w,B.f,B.C,0,B.n),v)
return A.bQ(A.a([A.b3(B.aY,w,w,w,new C.c0O(d),w,w),A.c2(D.de5,new C.c0P(x.a,v,u,t,d),w)],s),w,w,r,w,w,w,w,D.cLC,w)},
$S:6}
C.c0N.prototype={
$1(d){if(d==null||B.c.l(d).length===0)return"Email is required"
if(!B.c.m(d,"@")||!B.c.m(d,"."))return"Enter a valid email"
return null},
$S:5}
C.c0O.prototype={
$0(){A.a4(this.a,!1).N(null)
return null},
$S:0}
C.c0P.prototype={
$0(){var x=0,w=A.n(y.H),v,u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:if(!u.b.gaI().jI()){x=1
break}t=$.f
s=(t==null?$.f=$.I():t).D("[DEFAULT]")
A.C(s,$.a7(),!0)
t=A.b0(new A.G(s)).gbs()
r=t==null?null:t.a.c.a.b
if(r==null)r="owner"
q=B.c.l(u.c.a.a).toLowerCase()
x=3
return A.d(A.aqS(q,r,B.c.l(u.d.a.a)),$async$$0)
case 3:t=u.e
if(t.e!=null){A.a4(t,!1).N(null)
t=u.a.c
if(t==null){x=1
break}t.J(y.q).f.a0(A.aO(null,null,null,B.Y,null,B.y,null,A.c(q+" is now authorized as an administrator!",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}case 1:return A.l(v,w)}})
return A.m($async$$0,w)},
$S:1}
C.c0M.prototype={
$1(d){var x,w,v=null,u=this.a,t=u.c
t.toString
t=A.au(t,B.U,y.J)
t=t==null?v:t.gasT()
t=A.c(t==null?"Revoke Admin Authorization?":t,v,v,v,v,v,v,v,v,v)
x=this.b
w=A.c('Are you sure you want to remove "'+x+'"? They will no longer be able to log in to administrative portals.',v,v,v,v,v,v,v,v,v)
return A.bQ(A.a([A.b3(B.aY,v,v,v,new C.c0K(d),v,v),A.c2(D.dpP,new C.c0L(u,x,d),A.aY(B.a6,v,v,v,v,v,v,v,v,v))],y.p),v,v,w,v,v,v,v,t,v)},
$S:6}
C.c0K.prototype={
$0(){A.a4(this.a,!1).N(null)
return null},
$S:0}
C.c0L.prototype={
$0(){var x=0,w=A.n(y.H),v,u=this,t,s
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:s=u.b
x=3
return A.d(A.aqT(s),$async$$0)
case 3:t=u.c
if(t.e!=null){A.a4(t,!1).N(null)
t=u.a.c
if(t==null){x=1
break}t.J(y.q).f.a0(A.aO(null,null,null,null,null,B.y,null,A.c("Revoked admin access for "+s,null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}case 1:return A.l(v,w)}})
return A.m($async$$0,w)},
$S:1}
C.c0V.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bU())A.a9(x).N(null)
else A.a9(x).aK("/admin/home",null)},
$S:12}
C.c0T.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bU()?A.a9(x).N(null):A.a9(x).aK("/admin/home",null)},
$S:0}
C.c0U.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p=null
if(e.a===B.f_)return B.bm
x=e.b
if(x==null)x=A.a([],y.t)
w=this.b
v=w.ax
u=v.d
u=(u==null?v.b:u).k(0.5)
t=A.i(12)
s=w.ok
r=y.p
t=A.r(p,A.q(A.a([A.V(B.ol,v.b,p,p,p,28),B.dw,A.E(A.c("Only emails listed here can access library setup and management features. Unauthorized Google sign-ins are restricted.",p,p,p,p,p,s.z,p,p,p),1,p)],r),B.k,B.f,B.i,0,p,p),B.m,p,p,new A.u(u,p,p,t,p,p,B.p),p,p,p,p,B.ay,p,p,p)
u=J.aS(x)
q=u.gH(x)
s=s.w
s=s==null?p:s.aT(B.w)
s=A.a([t,B.bo,A.c("Approved Admin Accounts ("+q+")",p,p,p,p,p,s,p,p,p),B.E],r)
if(u.gah(x)){w=v.ry
if(w==null){w=v.C
if(w==null)w=v.k3}s.push(A.bJ(new A.P(B.fr,A.aF(A.y(A.a([A.V(B.kz,w,p,p,p,48),B.E,D.d7O],r),B.k,p,B.f,B.i,0,B.n),p,p),p),p,p,p,p,p,p))}else B.h.B(s,u.f1(x,new C.c0S(this.a,this.c,w),y.l))
s.push(B.H6)
return A.fh(s,p,p,B.ay,p,p,!1)},
$S:1985}
C.c0S.prototype={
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
u=t==null?u.b:t}t=v?B.ih:B.pr
u=A.dg(u,n,A.V(t,v?B.Y:o.c.ax.b,n,n,n,n),n,n,n)
t=y.p
s=A.a([new A.da(1,B.bg,A.c(l,n,n,B.R,n,n,B.bQ,n,n,n),n)],t)
if(v)B.h.B(s,A.a([B.D,A.r(n,D.djW,B.m,n,n,new A.u(B.Y.k(0.15),n,n,A.i(8),n,n,B.p),n,n,n,n,B.ft,n,n,n)],t))
s=A.q(s,B.k,B.f,B.i,0,n,n)
t=A.a([],t)
if(x.length!==0)t.push(A.c(x,n,n,n,n,n,B.lx,n,n,n))
if(w.length!==0){r=o.c
q=r.ok.Q
if(q==null)r=n
else{r=r.ax
p=r.ry
if(p==null){p=r.C
r=p==null?r.k3:p}else r=p
r=q.bf(r)}t.push(A.c("Added by: "+w,n,n,n,n,n,r,n,n,n))}t=A.y(t,B.x,n,B.f,B.i,0,B.n)
return A.bJ(A.c3(!1,n,n,n,!0,n,n,n,!0,n,n,u,n,n,n,n,n,!1,n,n,n,n,n,t,n,n,s,n,v?n:A.aL(n,n,n,B.pE,n,n,new C.c0R(o.a,l),n,n,n,"Revoke Admin Access",n),n),n,n,n,n,B.fG,new A.ao(m,B.G))},
$S:494}
C.c0R.prototype={
$0(){return this.a.bhw(this.b)},
$S:0}
C.b2a.prototype={
$1(d){var x=d.ga3(),w=A.ae(x).i("U<1,a6<e,@>>")
x=A.X(new A.U(x,new C.b29(),w),w.i("aG.E"))
return x},
$S:632}
C.b29.prototype={
$1(d){var x=A.cQ(d.G(),y.N,y.z)
x.j(0,"id",d.gac())
return x},
$S:108};(function installTearOffs(){var x=a._instance_0u
x(C.ag6.prototype,"gbHm","bHn",0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Fz,A.jT)
x(C.ag6,A.jJ)
w(A.iw,[C.c0Q,C.c0N,C.c0M,C.c0S,C.b2a,C.b29])
w(A.jq,[C.c0O,C.c0P,C.c0K,C.c0L,C.c0T,C.c0R])
w(A.jr,[C.c0V,C.c0U])})()
A.k4(b.typeUniverse,JSON.parse('{"Fz":{"aj":[],"v":[]},"ag6":{"am":["Fz"]}}'))
var y=(function rtii(){var x=A.aw
return{J:x("i4"),t:x("a3<a6<e,@>>"),p:x("a3<v>"),w:x("cc<Hs>"),D:x("R<a6<e,@>>"),K:x("Z"),N:x("e"),l:x("v"),q:x("kB"),z:x("@"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.b0r=new A.A(B.MO,null,null,null,null,null)
D.bbH=new A.aU(null,null,null,"Google Email",null,null,null,null,null,null,"admin@gmail.com",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.pF,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.bc8=new A.aU(null,null,null,"Designation / Note (Optional)",null,null,null,null,null,null,"e.g. Branch Co-Owner, Manager",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.oo,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.b_P=new A.A(B.pr,null,B.fL,null,null,null)
D.d5h=new A.h("Add Admin Email",null,null,null,null,null,null,null,null,null,null)
D.cd_=x([D.b_P,B.aj,D.d5h],y.p)
D.cLC=new A.c6(B.ak,B.f,B.i,B.k,null,B.n,null,0,D.cd_,null)
D.d5R=new A.h("Authorize Email",null,null,null,null,null,null,null,null,null,null)
D.d7O=new A.h("No additional admin emails whitelisted yet.",null,null,null,null,null,null,null,null,null,null)
D.dbf=new A.h("Enter the Google account email address of the person you want to authorize as an administrator.",null,B.fB,null,null,null,null,null,null,null,null)
D.de5=new A.h("Authorize Admin",null,null,null,null,null,null,null,null,null,null)
D.djW=new A.h("You",null,B.w4,null,null,null,null,null,null,null,null)
D.dpP=new A.h("Revoke Access",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["GJKg3WDSAFHiAbunbGUWzNmlTUE="]=a.current})($__dart_deferred_initializers__);