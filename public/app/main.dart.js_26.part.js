((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
ecv(){return new B.Iv(null)},
wC:function wC(d,e,f){this.a=d
this.b=e
this.c=f},
Iv:function Iv(d){this.a=d},
aT0:function aT0(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
cG9:function cG9(d,e){this.a=d
this.b=e},
cG7:function cG7(d){this.a=d},
cG8:function cG8(d){this.a=d},
cGf:function cGf(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cGe:function cGe(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cGb:function cGb(d){this.a=d},
cGa:function cGa(){},
cGc:function cGc(d){this.a=d},
cGd:function cGd(d){this.a=d},
cGw:function cGw(d){this.a=d},
cGv:function cGv(d){this.a=d},
cGx:function cGx(){},
cGD:function cGD(d){this.a=d},
cGy:function cGy(d){this.a=d},
cGz:function cGz(d,e){this.a=d
this.b=e},
cGB:function cGB(d){this.a=d},
cGu:function cGu(d,e){this.a=d
this.b=e},
cGA:function cGA(){},
cGC:function cGC(d,e,f){this.a=d
this.b=e
this.c=f},
cGt:function cGt(d,e,f){this.a=d
this.b=e
this.c=f},
cGs:function cGs(d,e,f){this.a=d
this.b=e
this.c=f},
cGj:function cGj(){},
cGk:function cGk(){},
cGl:function cGl(){},
cGm:function cGm(){},
cGn:function cGn(){},
cGo:function cGo(){},
cGr:function cGr(d){this.a=d},
cGg:function cGg(){},
cGq:function cGq(){},
cGp:function cGp(d,e){this.a=d
this.b=e},
cGh:function cGh(d,e,f){this.a=d
this.b=e
this.c=f},
cGi:function cGi(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[17]
B=a.updateHolder(c[12],B)
D=c[23]
B.wC.prototype={
G(){return this.c.$0()},
gaa(){return this.a}}
B.Iv.prototype={
ac(){return new B.aT0(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aT0.prototype={
x_(d,e){return this.bBw(d,e)},
bBw(d4,d5){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
var $async$x_=A.j(function(d6,d7){if(d6===1){t.push(d7)
x=u}for(;;)switch(x){case 0:c8=s.gN().E($.aA(),y.T)
c9=c8==null?"":c8
if(J.a9(c9)===0){x=1
break}b0=d5.h(0,"type")
r=J.B(b0==null?"student":b0).toLowerCase()
q=null
switch(r){case"student":q="students"
break
case"receipt":q="receipts"
break
case"payment":q="payments"
break
case"section":q="sections"
break
case"plan":q="plans"
break
case"announcement":q="announcements"
break
default:q="students"}b0=y.f
b1=y.N
b2=y.z
p=A.d4(b0.b(d5.h(0,"originalData"))?A.d4(b0.a(d5.h(0,"originalData")),b1,b2):A.d4(d5,b1,b2),b1,b2)
J.f_(p,"deletedAt")
J.f_(p,"type")
J.f_(p,"libraryId")
J.f_(p,"displayName")
J.f_(p,"expiresAt")
J.f_(p,"deletedBy")
J.f_(p,"originalData")
J.f_(p,"linkedPayments")
if(J.p(r,"plan"))J.N(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:b3=A.bf(J.o(p,"seatId"))
b4=$.f
b5=(b4==null?$.f=$.I():b4).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=5
return A.d(A.a0(new A.F(b5)).m("libraries").v(c9).m("students").b7(0,"seatId",b3).b7(0,"membershipStatus","active").V(),$async$x_)
case 5:b6=d7
x=b6.ga2().length!==0?6:7
break
case 6:b7=C.h.ga7(b6.ga2()).G().h(0,"name")
if(b7==null)b7="another student"
b4=s.c
if(b4==null){x=1
break}x=8
return A.d(A.by(null,null,!0,null,new B.cG9(b3,b7),b4,null,!0,!0,y.y),$async$x_)
case 8:if(d7!==!0){x=1
break}J.N(p,"seatId",null)
case 7:case 4:u=10
b4=$.f
b5=(b4==null?$.f=$.I():b4).D("[DEFAULT]")
b4=$.a5()
A.C(b5,b4,!0)
b8=A.a0(new A.F(b5))
o=A.fp(b8,b8.gdS().eS())
b8=$.f
b5=(b8==null?$.f=$.I():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
n=A.a0(new A.F(b5)).m("libraries").v(c9).m(q).v(d4)
b8=$.f
b5=(b8==null?$.f=$.I():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
m=A.a0(new A.F(b5)).m("libraries").v(c9).m("recycle_bin").v(d4)
b8=y.P
o.hQ(n,p,A.cY(!0),b8)
o.b.ks(m.gbZ())
if(J.p(r,"receipt")){b9=A.bb(d5.h(0,"amount"))
c0=b9==null?null:b9
l=c0==null?0:c0
b9=J.o(p,"status")
k=J.B(b9==null?"active":b9).toLowerCase()
if(l>0&&!J.p(k,"voided")){b9=$.f
b5=(b9==null?$.f=$.I():b9).D("[DEFAULT]")
A.C(b5,b4,!0)
A.aDt(o,A.a0(new A.F(b5)),c9,l,1,J.o(p,"createdAt"))}j=d5.h(0,"linkedPayments")
if(y.j.b(j))for(b4=J.bF(j);b4.F();){i=b4.ga_()
if(!b0.b(i))continue
h=A.d4(i,b1,b2)
b9=J.o(h,"id")
g=J.B(b9==null?"":b9)
b9=J.a9(g)
c1=$.f
if(b9!==0){b5=(c1==null?$.f=$.I():c1).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
c2=A.a0(new A.F(b5)).m("libraries").v(c9).m("payments").v(g)}else{b5=(c1==null?$.f=$.I():c1).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
c2=A.a0(new A.F(b5)).m("libraries").v(c9).m("payments").hl()}f=c2
J.N(h,"id",C.h.gam(f.a.b.a))
J.N(h,"aggregateSyncedByClient",!0)
o.hQ(f,h,A.cY(!0),b8)}}x=J.p(r,"payment")?13:14
break
case 13:b0=A.bb(J.o(p,"amount"))
if(b0==null)b0=null
if(b0==null){b0=A.bb(d5.h(0,"amount"))
if(b0==null)b0=null
l=b0}else l=b0
e=l==null?0:l
b0=J.o(p,"studentId")
d=A.P(b0==null?d5.h(0,"studentId"):b0)
b0=J.o(p,"status")
if(b0==null)b0=d5.h(0,"status")
a0=J.B(b0==null?"":b0).toLowerCase()
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.N(p,"aggregateSyncedByClient",!0)
o.hQ(n,p,A.cY(!0),b8)
b0=$.f
b5=(b0==null?$.f=$.I():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
b0=A.a0(new A.F(b5))
b2=J.o(p,"date")
if(b2==null)b2=J.o(p,"createdAt")
A.aDt(o,b0,c9,e,1,b2)}u=16
b0=$.f
b5=(b0==null?$.f=$.I():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
a1=A.a0(new A.F(b5)).m("libraries").v(c9).m("receipts")
x=19
return A.d(J.apL(a1,"paymentId",d4).V(),$async$x_)
case 19:a2=d7
for(b0=a2.ga2(),b2=b0.length,b4=y.K,c3=0;c3<b0.length;b0.length===b2||(0,A.Z)(b0),++c3){a3=b0[c3]
b9=a3.gbQ()
c1=$.aJ()
c4=c1.aB()
c5=c1.aB()
c1=c1.ab()
o.eD(b9,A.K(["status","active","isDeleted",!1,"deletedAt",new A.aa(c4,c4),"voidReason",new A.aa(c5,c5),"updatedAt",new A.aa(c1,c1)],b1,b4),b8)}b0=J.o(p,"receiptId")
a4=J.B(b0==null?"":b0)
x=J.a9(a4)!==0?20:21
break
case 20:x=22
return A.d(a1.v(a4).V(),$async$x_)
case 22:a5=d7
if(a5.gaT()){b0=a5.gbQ()
b2=$.aJ()
b9=b2.aB()
c1=b2.aB()
b2=b2.ab()
o.eD(b0,A.K(["status","active","isDeleted",!1,"deletedAt",new A.aa(b9,b9),"voidReason",new A.aa(c1,c1),"updatedAt",new A.aa(b2,b2)],b1,b4),b8)}case 21:u=10
x=18
break
case 16:u=15
d0=t.pop()
x=18
break
case 15:x=10
break
case 18:x=e>0&&d!=null&&d.length!==0&&!J.p(a0,"voided")&&!J.p(a0,"refunded")?23:24
break
case 23:u=26
b0=$.f
b5=(b0==null?$.f=$.I():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=29
return A.d(A.a0(new A.F(b5)).m("libraries").v(c9).m("students").v(d).V(),$async$x_)
case 29:a6=d7
if(a6.gaT()){b0=a6.G()
b0=A.bb(b0==null?null:b0.h(0,"pendingDueBalance"))
c7=b0==null?null:b0
a7=c7==null?0:c7
a8=C.l.a5(a7-e,0,1/0)
b0=a6.gbQ()
b2=$.aJ().ab()
o.eD(b0,A.K(["pendingDueBalance",a8,"updatedAt",new A.aa(b2,b2)],b1,y.K),b8)}u=10
x=28
break
case 26:u=25
d1=t.pop()
x=28
break
case 25:x=10
break
case 28:case 24:case 14:x=30
return A.d(o.b.eF(),$async$x_)
case 30:u=32
b0=$.f
b5=(b0==null?$.f=$.I():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=35
return A.d(A.a0(new A.F(b5)).m("recycle_bin").v(d4).a.aB(),$async$x_)
case 35:u=10
x=34
break
case 32:u=31
d2=t.pop()
x=34
break
case 31:x=10
break
case 34:b0=s.c
if(b0!=null)b0.K(y.q).f.a1(A.aQ(null,null,null,C.W,C.a7,C.y,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null,null),null,C.I,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
d3=t.pop()
a9=A.af(d3)
b0=s.c
if(b0!=null)A.cp(b0,a9,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$x_,w)},
aIe(d,e,f,g){var x=null
return A.by(x,x,!0,x,new B.cGf(new A.ay(C.au,$.ax()),f,g,e),d,x,!0,!0,y.y)},
JI(d){return this.bgY(d)},
bgY(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$JI=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gN().E($.aA(),y.T)
k=l==null?"":l
if(J.a9(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aIe(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$JI)
case 3:if(f!==!0){x=1
break}u=5
p=$.f
o=(p==null?$.f=$.I():p).D("[DEFAULT]")
p=$.a5()
A.C(o,p,!0)
n=A.a0(new A.F(o))
r=A.fp(n,n.gdS().eS())
n=$.f
o=(n==null?$.f=$.I():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a0(new A.F(o)).m("libraries").v(k).m("recycle_bin").v(d)
r.b.ks(n.gbZ())
n=$.f
o=(n==null?$.f=$.I():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a0(new A.F(o)).m("libraries").v(k).m("plans").v(d)
r.b.ks(n.gbZ())
x=8
return A.d(r.b.eF(),$async$JI)
case 8:u=10
n=$.f
o=(n==null?$.f=$.I():n).D("[DEFAULT]")
A.C(o,p,!0)
x=13
return A.d(A.a0(new A.F(o)).m("recycle_bin").v(d).a.aB(),$async$JI)
case 13:u=5
x=12
break
case 10:u=9
j=t.pop()
x=12
break
case 9:x=5
break
case 12:p=s.c
if(p!=null)p.K(y.q).f.a1(D.cP8)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.af(i)
p=s.c
if(p!=null)A.SL(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$JI,w)},
z3(d){return this.biF(d)},
biF(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$z3=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aIe(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$z3)
case 3:if(a4!==!0){x=1
break}u=5
d=$.f
i=(d==null?$.f=$.I():d).D("[DEFAULT]")
d=$.a5()
A.C(i,d,!0)
x=8
return A.d(A.a0(new A.F(i)).m("libraries").v(a2).m("recycle_bin").V(),$async$z3)
case 8:r=a4
h=$.f
i=(h==null?$.f=$.I():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a0(new A.F(i))
q=A.fp(d,d.gdS().eS())
for(d=r.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){p=d[g]
f=p.gbQ()
q.b.ks(f.gbZ())}d=$.f
i=(d==null?$.f=$.I():d).D("[DEFAULT]")
A.C(i,$.a5(),!0)
x=9
return A.d(A.a0(new A.F(i)).m("libraries").v(a2).m("plans").V(),$async$z3)
case 9:o=a4
for(d=o.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){n=d[g]
if(n.G().h(0,"deletedAt")!=null){f=n.gbQ()
q.b.ks(f.gbZ())}}x=10
return A.d(q.b.eF(),$async$z3)
case 10:u=12
d=$.f
i=(d==null?$.f=$.I():d).D("[DEFAULT]")
d=$.a5()
A.C(i,d,!0)
x=15
return A.d(A.a0(new A.F(i)).m("recycle_bin").b7(0,"libraryId",a2).V(),$async$z3)
case 15:m=a4
h=$.f
i=(h==null?$.f=$.I():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a0(new A.F(i))
l=A.fp(d,d.gdS().eS())
for(d=m.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){k=d[g]
f=k.gbQ()
l.b.ks(f.gbZ())}x=16
return A.d(l.b.eF(),$async$z3)
case 16:u=5
x=14
break
case 12:u=11
a0=t.pop()
x=14
break
case 11:x=5
break
case 14:d=s.c
if(d!=null)d.K(y.q).f.a1(D.cPX)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.af(a1)
d=s.c
if(d!=null)A.cp(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$z3,w)},
R(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="Recycle Bin",l="[DEFAULT]",k="libraries",j="recycle_bin",i=o.gN().Z($.aA(),y.T)
if(i==null)i=""
if(i.length===0){x=A.aO(n,n,n,C.bZ,n,n,new B.cGv(d),n,n,n,"Back",n)
w=A.aG(d,C.ag,y.J)
w=w==null?n:w.gWu()
return A.hy(!1,A.cn(A.cR(n,n,n,!0,!0,n,n,1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,A.iC(C.a1,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cy),n,n,n,1,n,!0),n,E.Vc,n,!1,n,n),new B.cGw(d),y.K)}x=$.f
v=(x==null?$.f=$.I():x).D(l)
x=$.a5()
A.C(v,x,!0)
u=A.a0(new A.F(v)).m(k).v(i).m(j).dv()
w=$.f
v=(w==null?$.f=$.I():w).D(l)
A.C(v,x,!0)
t=A.a0(new A.F(v)).m(k).v(i).m("plans").dv()
w=$.f
v=(w==null?$.f=$.I():w).D(l)
A.C(v,x,!0)
s=A.a0(new A.F(v)).m(j).b7(0,"libraryId",i).dv().ih(new B.cGx())
x=A.aO(n,n,n,C.bZ,n,n,new B.cGy(d),n,n,n,"Back",n)
w=A.aG(d,C.ag,y.J)
w=w==null?n:w.gWu()
w=A.iC(C.a1,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cy)
r=A.a([A.dQ(D.b_i,D.dos,new B.cGz(o,i),n)],y.p)
q=o.x
p=A.ad(q).i("U<1,ik>")
q=A.Y(new A.U(q,new B.cGA(),p),p.i("aI.E"))
return A.hy(!1,A.a4q(A.cn(A.cR(r,n,n,!0,!0,n,A.uR(n,n,n,2,!0,n,n,n,new B.cGB(o),n,C.lj,q,n,n),1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,w,n,n,n,1,n,!0),n,A.hd(new B.cGC(o,t,s),n,u,y.C),n,!1,n,n),0,6),new B.cGD(d),y.K)}}
var z=a.updateTypes(["a8(wC)","L(wC,wC)"])
B.cG9.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.q(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x,x)
return A.bW(A.a([A.b6(C.aY,x,x,x,new B.cG7(d),x,x),A.c8(D.d3y,new B.cG8(d),x)],y.p),x,x,w,x,x,x,x,D.cIW,x)},
$S:6}
B.cG7.prototype={
$0(){A.a4(this.a,!1).P(!1)
return null},
$S:0}
B.cG8.prototype={
$0(){A.a4(this.a,!1).P(!0)
return null},
$S:0}
B.cGf.prototype={
$1(d){var x=this
return new A.f1(new B.cGe(x.a,x.b,x.c,x.d,d),null)},
$S:16}
B.cGe.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.c.n(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,t,C.bO,t,t,t),o=y.p
s=A.y(A.a([A.c(u.d,t,t,t,t,t,t,t,t,t),C.R,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,t,A.A(t,t,A.J(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.X,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.M,A.bx(t,C.ac,!0,t,!0,C.y,t,A.bB(),s,t,t,t,t,t,2,A.c7(t,C.T,t,C.cv,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.F,!0,t,!0,t,!1,t,C.as,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cGb(e),t,t,t,!1,t,t,!1,t,!0,t,C.a6,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.N,t,C.P,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.o)
x=u.e
w=A.b6(C.aY,t,t,t,new B.cGc(x),t,t)
v=A.b0(C.a5,t,t,t,t,t,t,t,t)
return A.bW(A.a([w,A.c8(D.dnY,r.toUpperCase()===q?new B.cGd(x):t,v)],o),t,t,s,t,D.aXB,t,t,p,t)},
$S:28}
B.cGb.prototype={
$1(d){return this.a.$1(new B.cGa())},
$S:8}
B.cGa.prototype={
$0(){},
$S:0}
B.cGc.prototype={
$0(){A.a4(this.a,!1).P(!1)
return null},
$S:0}
B.cGd.prototype={
$0(){A.a4(this.a,!1).P(!0)
return null},
$S:0}
B.cGw.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ah(x).c
w===$&&A.b()
if(w.e0())A.ah(x).P(null)
else A.ah(x).ba("/admin/home",null)},
$S:31}
B.cGv.prototype={
$0(){var x=this.a,w=A.ah(x).c
w===$&&A.b()
return w.e0()?A.ah(x).P(null):A.ah(x).ba("/admin/home",null)},
$S:0}
B.cGx.prototype={
$1(d){A.f8().$1("Global bin query note: "+A.q(d))},
$S:4}
B.cGD.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ah(x).c
w===$&&A.b()
if(w.e0())A.ah(x).P(null)
else A.ah(x).ba("/admin/home",null)},
$S:31}
B.cGy.prototype={
$0(){var x=this.a,w=A.ah(x).c
w===$&&A.b()
return w.e0()?A.ah(x).P(null):A.ah(x).ba("/admin/home",null)},
$S:0}
B.cGz.prototype={
$0(){return this.a.z3(this.b)},
$S:0}
B.cGB.prototype={
$1(d){var x=this.a
x.t(new B.cGu(x,d))},
$S:29}
B.cGu.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.cGA.prototype={
$1(d){return A.mX(null,null,d)},
$S:1951}
B.cGC.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aE(new A.Q(C.bt,A.y(A.a([D.b1g,C.E,A.c(A.iN(w,x),x,x,x,x,x,C.H8,C.al,x,x)],y.p),C.k,x,C.f,C.C,0,C.o),x),x,x)
return A.hd(new B.cGt(this.a,this.c,e),x,this.b,y.C)},
$S:79}
B.cGt.prototype={
$2(d,e){return A.hd(new B.cGs(this.a,this.c,e),null,this.b,y.C)},
$S:335}
B.cGs.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.f4&&e.b==null)return C.bk
x=y.N
w=A.H(x,y.v)
e=e.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ib(0,x,t)
o=A.pz(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gaa(),new B.wC(r.gaa(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
m=r.G()
if(m.h(0,"deletedAt")!=null&&!w.ap(r.gaa())){t=A.pz(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.gaa())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.gaa(),new B.wC(r.gaa(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
if(!w.ap(r.gaa())){q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ib(0,x,t)
o=A.pz(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gaa(),new B.wC(r.gaa(),p.toLowerCase(),n))}}e=w.$ti.i("d0<2>")
l=A.Y(new A.d0(w,e),e.i("O.E"))
C.h.dH(l,new B.cGj())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.ad(l).i("al<1>")
k=A.Y(new A.al(l,new B.cGk(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.ad(l).i("al<1>")
k=A.Y(new A.al(l,new B.cGl(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.ad(l).i("al<1>")
k=A.Y(new A.al(l,new B.cGm(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.ad(l).i("al<1>")
k=A.Y(new A.al(l,new B.cGn(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.ad(l).i("al<1>")
k=A.Y(new A.al(l,new B.cGo(),x),x.i("O.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.zr(C.jR,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.kO(A.lS(j,new B.cGp(f,e),x,C.i0,j,new B.cGq(),!1),new B.cGr(e))},
$S:79}
B.cGj.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.dZ)x=A.fe(t.gbo())
else x=typeof t=="string"?A.dP(t):null
if(s instanceof A.dZ)w=A.fe(s.gbo())
else w=typeof s=="string"?A.dP(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bg(0,x)},
$S:z+1}
B.cGk.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cGl.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cGm.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cGn.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cGo.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cGr.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.t(new B.cGg())
x=2
return A.d(A.h2(C.p3,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.cGg.prototype={
$0(){},
$S:0}
B.cGq.prototype={
$2(d,e){return C.c3},
$S:99}
B.cGp.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.q(w==null?a1.a:w)}w=A.bb(a2.h(0,"amount"))
w=w==null?f:C.l.O(w,0)
w=A.q(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.q(v==null?"Cash":v)
t=C.d1
s=C.bl
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.bb(a2.h(0,"amount"))
w=w==null?f:C.l.O(w,0)
x="Payment: \u20b9"+A.q(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.q(w==null?"Cash":w)
t=C.iv
s=C.W
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.q(a2.h(0,"price"))
v=A.q(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.q(r==null?"months":r)
t=C.mI
s=C.eW
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.q(w==null?"Configured":w)+" seats"
t=C.rl
s=C.cl
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hG
s=C.eX
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.eY(q)?"Phone: "+A.q(q):""
u=w+(J.eY(p)?" \u2022 Seat: "+A.q(p):"")
t=C.fA
s=C.bv
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.dZ?A.fe(o.gbo()):f
if(typeof o=="string")l=A.dP(o)
if(l!=null){n=A.aB("dd MMM yyyy",f).a3(l)
m=C.j.a5(30-C.j.ad(new A.ae(Date.now(),0,!1).cC(l).a,864e8),0,30)}}w=A.di(s.k(0.12),f,A.X(t,s,f,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,f,C.dR,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,f,C.lk,f,f,f))
k.push(C.de)
j=s.k(0.15)
i=A.i(4)
i=A.a([A.t(f,A.c(a3.toUpperCase(),f,f,f,f,f,A.A(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(j,f,f,i,f,f,C.p),f,f,f,f,C.bx,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,f,C.kJ,f,f,f))
i.push(C.cm)
j=m<=5
h=j?C.oU:C.fj
g=A.i(4)
i.push(A.t(f,A.c(""+m+" days left",f,f,f,f,f,A.A(f,f,j?C.fu:C.be,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(h,f,f,g,f,f,C.p),f,f,f,f,C.bx,f,f,f))
k.push(A.r(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.c_(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.y(k,C.x,f,C.f,C.i,0,C.o),f,f,v,f,A.r(A.a([A.aO(f,f,f,C.a06,f,f,new B.cGh(i,a1,a2),f,f,f,"Restore "+a3,f),A.aO(f,f,f,C.a1e,f,f,new B.cGi(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:94}
B.cGh.prototype={
$0(){return this.a.x_(this.b.a,this.c)},
$S:0}
B.cGi.prototype={
$0(){return this.a.JI(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.wC,A.a2)
x(B.Iv,A.rs)
x(B.aT0,A.qi)
w(A.nU,[B.cG9,B.cGf,B.cGb,B.cGx,B.cGB,B.cGA,B.cGk,B.cGl,B.cGm,B.cGn,B.cGo])
w(A.rq,[B.cG7,B.cG8,B.cGa,B.cGc,B.cGd,B.cGv,B.cGy,B.cGz,B.cGu,B.cGr,B.cGg,B.cGh,B.cGi])
w(A.rr,[B.cGe,B.cGw,B.cGD,B.cGC,B.cGt,B.cGs,B.cGj,B.cGq,B.cGp])})()
A.Bc(b.typeUniverse,JSON.parse('{"Iv":{"ak":[],"w":[]},"aT0":{"ap":["Iv"]}}'))
var y=(function rtii(){var x=A.aC
return{J:x("ot"),s:x("a6<e>"),p:x("a6<w>"),j:x("T<@>"),P:x("ab<e,@>"),f:x("ab<@,@>"),K:x("a2"),C:x("cX<ab<e,@>>"),N:x("e"),v:x("wC"),q:x("r9"),y:x("a8"),z:x("@"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aXB=new A.z(C.cM,36,C.a5,null,null,null)
D.b_i=new A.z(C.Cd,null,C.a5,null,null,null)
D.b1g=new A.z(C.iu,48,C.a5,null,null,null)
D.aWD=new A.z(C.cM,null,C.bl,null,null,null)
D.dbP=new A.h("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.c5t=x([D.aWD,C.D,D.dbP],y.p)
D.cIW=new A.c6(C.aj,C.f,C.i,C.k,null,C.o,null,0,D.c5t,null)
D.dj_=new A.h("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cP8=new A.bK(D.dj_,null,null,null,null,null,null,null,null,null,null,null,null,C.I,!1,null,null,null,C.y,null)
D.d2l=new A.h("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cPX=new A.bK(D.d2l,null,null,null,null,null,null,null,null,null,null,null,null,C.I,!1,null,null,null,C.y,null)
D.d3y=new A.h("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.dnY=new A.h("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.dos=new A.h("Empty All",null,C.ju,null,null,null,null,null,null,null,null)})()};
(a=>{a["k9dt2UtcltwbhAdADYTl5fd92gk="]=a.current})($__dart_deferred_initializers__);