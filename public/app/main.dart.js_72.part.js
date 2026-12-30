((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
eba(){return new C.FC(null)},
FC:function FC(d){this.a=d},
ag8:function ag8(){this.d=$
this.c=this.a=null},
c0W:function c0W(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c0T:function c0T(){},
c0U:function c0U(d){this.a=d},
c0V:function c0V(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
c0S:function c0S(d,e){this.a=d
this.b=e},
c0Q:function c0Q(d){this.a=d},
c0R:function c0R(d,e,f){this.a=d
this.b=e
this.c=f},
c10:function c10(d){this.a=d},
c0Z:function c0Z(d){this.a=d},
c1_:function c1_(d,e,f){this.a=d
this.b=e
this.c=f},
c0Y:function c0Y(d,e,f){this.a=d
this.b=e
this.c=f},
c0X:function c0X(d,e){this.a=d
this.b=e},
ebc(){var x=$.b0Z().df()
return new A.cG(new C.b2d(),x,x.$ti.i("cG<aR.T,R<a6<e,@>>>"))},
b2d:function b2d(){},
b2c:function b2c(){}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[28],C)
D=c[41]
C.FC.prototype={
a9(){return new C.ag8()}}
C.ag8.prototype={
bHq(){var x=null,w=$.aA(),v=this.c
v.toString
A.bz(x,x,!0,x,new C.c0W(this,new A.cc(x,y.w),new A.az(B.au,w),new A.az(B.au,w)),v,x,!0,!0,y.z)},
bhA(d){var x=null,w=this.c
w.toString
A.bz(x,x,!0,x,new C.c0S(this,d),w,x,!0,!0,y.z)},
R(d){var x,w,v=null,u=A.D(d),t=$.f,s=(t==null?$.f=$.H():t).C("[DEFAULT]")
A.C(s,$.a5(),!0)
t=A.b0(new A.G(s)).gbu()
if(t==null)x=v
else{t=t.a.c.a.b
x=t==null?v:t.toLowerCase()}t=A.aL(v,v,v,B.c0,v,v,new C.c0Z(d),v,v,v,"Back",v)
w=A.au(d,B.U,y.J)
w=w==null?v:w.gal2()
t=A.dc(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,A.c(w==null?"Authorized Admin Emails":w,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0)
w=A.NR(v,v,D.b0t,D.d62,this.gbHp())
return A.e_(!1,A.cr(t,v,A.h0(new C.c1_(this,u,x),v,C.ebc(),y.D),v,!1,w,v),new C.c10(d),y.K)}}
var z=a.updateTypes(["~()"])
C.c0W.prototype={
$1(d){var x=this,w=null,v=x.b,u=x.c,t=x.d,s=y.p,r=A.md(w,A.y(A.a([D.dbr,B.Q,A.c7(w,!1,w,u,D.bbO,w,!1,w,w,w,w,B.kX,w,1,w,!1,w,w,w,w,!1,w,w,B.M,w,B.P,w,new C.c0T()),B.E,A.c7(w,!1,w,t,D.bcf,w,!1,w,w,w,w,w,w,1,w,!1,w,w,w,w,!1,w,w,B.M,w,B.P,w,w)],s),B.k,w,B.f,B.C,0,B.n),v)
return A.bQ(A.a([A.b3(B.aY,w,w,w,new C.c0U(d),w,w),A.c3(D.dei,new C.c0V(x.a,v,u,t,d),w)],s),w,w,r,w,w,w,w,D.cLK,w)},
$S:6}
C.c0T.prototype={
$1(d){if(d==null||B.c.l(d).length===0)return"Email is required"
if(!B.c.m(d,"@")||!B.c.m(d,"."))return"Enter a valid email"
return null},
$S:5}
C.c0U.prototype={
$0(){A.a4(this.a,!1).N(null)
return null},
$S:0}
C.c0V.prototype={
$0(){var x=0,w=A.n(y.H),v,u=this,t,s,r,q
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:if(!u.b.gaI().jI()){x=1
break}t=$.f
s=(t==null?$.f=$.H():t).C("[DEFAULT]")
A.C(s,$.a5(),!0)
t=A.b0(new A.G(s)).gbu()
r=t==null?null:t.a.c.a.b
if(r==null)r="owner"
q=B.c.l(u.c.a.a).toLowerCase()
x=3
return A.d(A.aqT(q,r,B.c.l(u.d.a.a)),$async$$0)
case 3:t=u.e
if(t.e!=null){A.a4(t,!1).N(null)
t=u.a.c
if(t==null){x=1
break}t.J(y.q).f.a0(A.aO(null,null,null,B.Y,null,B.y,null,A.c(q+" is now authorized as an administrator!",null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}case 1:return A.l(v,w)}})
return A.m($async$$0,w)},
$S:1}
C.c0S.prototype={
$1(d){var x,w,v=null,u=this.a,t=u.c
t.toString
t=A.au(t,B.U,y.J)
t=t==null?v:t.gasW()
t=A.c(t==null?"Revoke Admin Authorization?":t,v,v,v,v,v,v,v,v,v)
x=this.b
w=A.c('Are you sure you want to remove "'+x+'"? They will no longer be able to log in to administrative portals.',v,v,v,v,v,v,v,v,v)
return A.bQ(A.a([A.b3(B.aY,v,v,v,new C.c0Q(d),v,v),A.c3(D.dq2,new C.c0R(u,x,d),A.aY(B.a5,v,v,v,v,v,v,v,v,v))],y.p),v,v,w,v,v,v,v,t,v)},
$S:6}
C.c0Q.prototype={
$0(){A.a4(this.a,!1).N(null)
return null},
$S:0}
C.c0R.prototype={
$0(){var x=0,w=A.n(y.H),v,u=this,t,s
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:s=u.b
x=3
return A.d(A.aqU(s),$async$$0)
case 3:t=u.c
if(t.e!=null){A.a4(t,!1).N(null)
t=u.a.c
if(t==null){x=1
break}t.J(y.q).f.a0(A.aO(null,null,null,null,null,B.y,null,A.c("Revoked admin access for "+s,null,null,null,null,null,null,null,null,null),null,B.H,null,null,null,null,null,null,null,null,null,null))}case 1:return A.l(v,w)}})
return A.m($async$$0,w)},
$S:1}
C.c10.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bV())A.a9(x).N(null)
else A.a9(x).aK("/admin/home",null)},
$S:12}
C.c0Z.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bV()?A.a9(x).N(null):A.a9(x).aK("/admin/home",null)},
$S:0}
C.c1_.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p=null
if(e.a===B.f0)return B.bm
x=e.b
if(x==null)x=A.a([],y.t)
w=this.b
v=w.ax
u=v.d
u=(u==null?v.b:u).k(0.5)
t=A.i(12)
s=w.ok
r=y.p
t=A.r(p,A.q(A.a([A.V(B.on,v.b,p,p,p,28),B.dy,A.E(A.c("Only emails listed here can access library setup and management features. Unauthorized Google sign-ins are restricted.",p,p,p,p,p,s.z,p,p,p),1,p)],r),B.k,B.f,B.i,0,p,p),B.m,p,p,new A.u(u,p,p,t,p,p,B.p),p,p,p,p,B.ay,p,p,p)
u=J.aS(x)
q=u.gH(x)
s=s.w
s=s==null?p:s.aT(B.w)
s=A.a([t,B.bo,A.c("Approved Admin Accounts ("+q+")",p,p,p,p,p,s,p,p,p),B.E],r)
if(u.gah(x)){w=v.ry
if(w==null){w=v.E
if(w==null)w=v.k3}s.push(A.bJ(new A.P(B.fs,A.aF(A.y(A.a([A.V(B.kB,w,p,p,p,48),B.E,D.d8_],r),B.k,p,B.f,B.i,0,B.n),p,p),p),p,p,p,p,p,p))}else B.h.B(s,u.f2(x,new C.c0Y(this.a,this.c,w),y.l))
s.push(B.H8)
return A.fi(s,p,p,B.ay,p,p,!1)},
$S:1987}
C.c0Y.prototype={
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
u=t==null?u.b:t}t=v?B.ik:B.pt
u=A.dg(u,n,A.V(t,v?B.Y:o.c.ax.b,n,n,n,n),n,n,n)
t=y.p
s=A.a([new A.da(1,B.bh,A.c(l,n,n,B.R,n,n,B.bQ,n,n,n),n)],t)
if(v)B.h.B(s,A.a([B.D,A.r(n,D.dk8,B.m,n,n,new A.u(B.Y.k(0.15),n,n,A.i(8),n,n,B.p),n,n,n,n,B.fu,n,n,n)],t))
s=A.q(s,B.k,B.f,B.i,0,n,n)
t=A.a([],t)
if(x.length!==0)t.push(A.c(x,n,n,n,n,n,B.ly,n,n,n))
if(w.length!==0){r=o.c
q=r.ok.Q
if(q==null)r=n
else{r=r.ax
p=r.ry
if(p==null){p=r.E
r=p==null?r.k3:p}else r=p
r=q.bh(r)}t.push(A.c("Added by: "+w,n,n,n,n,n,r,n,n,n))}t=A.y(t,B.x,n,B.f,B.i,0,B.n)
return A.bJ(A.c4(!1,n,n,n,!0,n,n,n,!0,n,n,u,n,n,n,n,n,!1,n,n,n,n,n,t,n,n,s,n,v?n:A.aL(n,n,n,B.pG,n,n,new C.c0X(o.a,l),n,n,n,"Revoke Admin Access",n),n),n,n,n,n,B.fr,new A.ao(m,B.G))},
$S:494}
C.c0X.prototype={
$0(){return this.a.bhA(this.b)},
$S:0}
C.b2d.prototype={
$1(d){var x=d.ga3(),w=A.ad(x).i("U<1,a6<e,@>>")
x=A.X(new A.U(x,new C.b2c(),w),w.i("aG.E"))
return x},
$S:634}
C.b2c.prototype={
$1(d){var x=A.cQ(d.F(),y.N,y.z)
x.j(0,"id",d.gac())
return x},
$S:109};(function installTearOffs(){var x=a._instance_0u
x(C.ag8.prototype,"gbHp","bHq",0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.FC,A.jT)
x(C.ag8,A.jJ)
w(A.ix,[C.c0W,C.c0T,C.c0S,C.c0Y,C.b2d,C.b2c])
w(A.jq,[C.c0U,C.c0V,C.c0Q,C.c0R,C.c0Z,C.c0X])
w(A.jr,[C.c10,C.c1_])})()
A.k5(b.typeUniverse,JSON.parse('{"FC":{"aj":[],"v":[]},"ag8":{"am":["FC"]}}'))
var y=(function rtii(){var x=A.aw
return{J:x("i4"),t:x("a3<a6<e,@>>"),p:x("a3<v>"),w:x("cc<Ht>"),D:x("R<a6<e,@>>"),K:x("a_"),N:x("e"),l:x("v"),q:x("kB"),z:x("@"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.b0t=new A.A(B.MQ,null,null,null,null,null)
D.bbO=new A.aU(null,null,null,"Google Email",null,null,null,null,null,null,"admin@gmail.com",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.pH,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.bcf=new A.aU(null,null,null,"Designation / Note (Optional)",null,null,null,null,null,null,"e.g. Branch Co-Owner, Manager",null,null,null,null,null,!0,!0,!1,null,null,null,null,null,null,null,null,null,B.oq,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,B.S,!0,null,null,null,null)
D.b_R=new A.A(B.pt,null,B.fM,null,null,null)
D.d5t=new A.h("Add Admin Email",null,null,null,null,null,null,null,null,null,null)
D.cd7=x([D.b_R,B.aj,D.d5t],y.p)
D.cLK=new A.c6(B.ak,B.f,B.i,B.k,null,B.n,null,0,D.cd7,null)
D.d62=new A.h("Authorize Email",null,null,null,null,null,null,null,null,null,null)
D.d8_=new A.h("No additional admin emails whitelisted yet.",null,null,null,null,null,null,null,null,null,null)
D.dbr=new A.h("Enter the Google account email address of the person you want to authorize as an administrator.",null,B.fD,null,null,null,null,null,null,null,null)
D.dei=new A.h("Authorize Admin",null,null,null,null,null,null,null,null,null,null)
D.dk8=new A.h("You",null,B.w4,null,null,null,null,null,null,null,null)
D.dq2=new A.h("Revoke Access",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["1t2mGlv8VLfwGCZCn24ZMGvfzdc="]=a.current})($__dart_deferred_initializers__);