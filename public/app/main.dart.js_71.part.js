((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,F,B={
epn(){return new B.Jd(null)},
wZ:function wZ(d,e,f){this.a=d
this.b=e
this.c=f},
Jd:function Jd(d){this.a=d},
aUT:function aUT(d){var _=this
_.w="All"
_.Q=_.z=_.y=_.x=null
_.as=d
_.d=$
_.c=_.a=null},
cOD:function cOD(){},
cOG:function cOG(d,e){this.a=d
this.b=e},
cOE:function cOE(d){this.a=d},
cOF:function cOF(d){this.a=d},
cOM:function cOM(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cOL:function cOL(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cOI:function cOI(d){this.a=d},
cOH:function cOH(){},
cOJ:function cOJ(d){this.a=d},
cOK:function cOK(d){this.a=d},
cP2:function cP2(d){this.a=d},
cP1:function cP1(d){this.a=d},
cP8:function cP8(d){this.a=d},
cP3:function cP3(d){this.a=d},
cP4:function cP4(d,e){this.a=d
this.b=e},
cP6:function cP6(d){this.a=d},
cP0:function cP0(d,e){this.a=d
this.b=e},
cP5:function cP5(){},
cP7:function cP7(d,e,f){this.a=d
this.b=e
this.c=f},
cP_:function cP_(d,e,f){this.a=d
this.b=e
this.c=f},
cOZ:function cOZ(d,e,f){this.a=d
this.b=e
this.c=f},
cOQ:function cOQ(){},
cOR:function cOR(){},
cOS:function cOS(){},
cOT:function cOT(){},
cOU:function cOU(){},
cOV:function cOV(){},
cOY:function cOY(d){this.a=d},
cON:function cON(){},
cOX:function cOX(){},
cOW:function cOW(d,e){this.a=d
this.b=e},
cOO:function cOO(d,e,f){this.a=d
this.b=e
this.c=f},
cOP:function cOP(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[62]
F=c[39]
B=a.updateHolder(c[25],B)
D=c[65]
B.wZ.prototype={
F(){return this.c.$0()},
gad(){return this.a}}
B.Jd.prototype={
aa(){return new B.aUT(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aUT.prototype={
bEp(d){var x,w,v,u=this,t="[DEFAULT]",s="libraries",r="recycle_bin"
if(u.x===d&&u.y!=null)return
u.x=d
x=$.f
w=(x==null?$.f=$.H():x).C(t)
x=$.a3()
A.C(w,x,!0)
u.y=A.a1(new A.G(w)).n(s).u(d).n(r).mL("deletedAt",!0).bY(100).dT()
v=$.f
w=(v==null?$.f=$.H():v).C(t)
A.C(w,x,!0)
u.z=A.a1(new A.G(w)).n(s).u(d).n("plans").dT()
v=$.f
w=(v==null?$.f=$.H():v).C(t)
A.C(w,x,!0)
u.Q=A.a1(new A.G(w)).n(r).b4(0,"libraryId",d).bY(100).dT().ib(new B.cOD())},
x_(d,e){return this.bFC(d,e)},
bFC(d4,d5){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
var $async$x_=A.j(function(d6,d7){if(d6===1){t.push(d7)
x=u}for(;;)switch(x){case 0:c8=s.gK().E($.aD(),y.T)
c9=c8==null?"":c8
if(J.a6(c9)===0){x=1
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
p=A.cN(b0.b(d5.h(0,"originalData"))?A.cN(b0.a(d5.h(0,"originalData")),b1,b2):A.cN(d5,b1,b2),b1,b2)
J.eo(p,"deletedAt")
J.eo(p,"type")
J.eo(p,"libraryId")
J.eo(p,"displayName")
J.eo(p,"expiresAt")
J.eo(p,"deletedBy")
J.eo(p,"originalData")
J.eo(p,"linkedPayments")
if(J.p(r,"plan"))J.E(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:b3=A.bj(J.o(p,"seatId"))
b4=$.f
b5=(b4==null?$.f=$.H():b4).C("[DEFAULT]")
A.C(b5,$.a3(),!0)
x=5
return A.d(A.a1(new A.G(b5)).n("libraries").u(c9).n("students").b4(0,"seatId",b3).b4(0,"membershipStatus","active").U(),$async$x_)
case 5:b6=d7
x=b6.ga3().length!==0?6:7
break
case 6:b7=C.h.ga5(b6.ga3()).F().h(0,"name")
if(b7==null)b7="another student"
b4=s.c
if(b4==null){x=1
break}x=8
return A.d(A.by(null,null,!0,null,new B.cOG(b3,b7),b4,null,!0,!0,y.y),$async$x_)
case 8:if(d7!==!0){x=1
break}J.E(p,"seatId",null)
case 7:case 4:u=10
b4=$.f
b5=(b4==null?$.f=$.H():b4).C("[DEFAULT]")
b4=$.a3()
A.C(b5,b4,!0)
b8=A.a1(new A.G(b5))
o=A.fG(b8,b8.ge0().eW())
b8=$.f
b5=(b8==null?$.f=$.H():b8).C("[DEFAULT]")
A.C(b5,b4,!0)
n=A.a1(new A.G(b5)).n("libraries").u(c9).n(q).u(d4)
b8=$.f
b5=(b8==null?$.f=$.H():b8).C("[DEFAULT]")
A.C(b5,b4,!0)
m=A.a1(new A.G(b5)).n("libraries").u(c9).n("recycle_bin").u(d4)
b8=y.P
o.iH(n,p,A.cV(!0),b8)
o.b.ka(m.gc1())
if(J.p(r,"receipt")){b9=A.b2(d5.h(0,"amount"))
c0=b9==null?null:b9
l=c0==null?0:c0
b9=J.o(p,"status")
k=J.B(b9==null?"active":b9).toLowerCase()
if(l>0&&!J.p(k,"voided")){b9=$.f
b5=(b9==null?$.f=$.H():b9).C("[DEFAULT]")
A.C(b5,b4,!0)
A.aF1(o,A.a1(new A.G(b5)),c9,l,1,J.o(p,"createdAt"))}j=d5.h(0,"linkedPayments")
if(y.j.b(j))for(b4=J.bx(j);b4.G();){i=b4.ga1()
if(!b0.b(i))continue
h=A.cN(i,b1,b2)
b9=J.o(h,"id")
g=J.B(b9==null?"":b9)
b9=J.a6(g)
c1=$.f
if(b9!==0){b5=(c1==null?$.f=$.H():c1).C("[DEFAULT]")
A.C(b5,$.a3(),!0)
c2=A.a1(new A.G(b5)).n("libraries").u(c9).n("payments").u(g)}else{b5=(c1==null?$.f=$.H():c1).C("[DEFAULT]")
A.C(b5,$.a3(),!0)
c2=A.a1(new A.G(b5)).n("libraries").u(c9).n("payments").hb()}f=c2
J.E(h,"id",C.h.gam(f.a.b.a))
J.E(h,"aggregateSyncedByClient",!0)
o.iH(f,h,A.cV(!0),b8)}}x=J.p(r,"payment")?13:14
break
case 13:b0=A.b2(J.o(p,"amount"))
if(b0==null)b0=null
if(b0==null){b0=A.b2(d5.h(0,"amount"))
if(b0==null)b0=null
l=b0}else l=b0
e=l==null?0:l
b0=J.o(p,"studentId")
d=A.Q(b0==null?d5.h(0,"studentId"):b0)
b0=J.o(p,"status")
if(b0==null)b0=d5.h(0,"status")
a0=J.B(b0==null?"":b0).toLowerCase()
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.E(p,"aggregateSyncedByClient",!0)
o.iH(n,p,A.cV(!0),b8)
b0=$.f
b5=(b0==null?$.f=$.H():b0).C("[DEFAULT]")
A.C(b5,$.a3(),!0)
b0=A.a1(new A.G(b5))
b2=J.o(p,"date")
if(b2==null)b2=J.o(p,"createdAt")
A.aF1(o,b0,c9,e,1,b2)}u=16
b0=$.f
b5=(b0==null?$.f=$.H():b0).C("[DEFAULT]")
A.C(b5,$.a3(),!0)
a1=A.a1(new A.G(b5)).n("libraries").u(c9).n("receipts")
x=19
return A.d(J.a3j(a1,"paymentId",d4).U(),$async$x_)
case 19:a2=d7
for(b0=a2.ga3(),b2=b0.length,b4=y.K,c3=0;c3<b0.length;b0.length===b2||(0,A.a_)(b0),++c3){a3=b0[c3]
b9=a3.gbN()
c1=$.aH()
c4=c1.av()
c5=c1.av()
c1=c1.a9()
o.fi(b9,A.L(["status","active","isDeleted",!1,"deletedAt",new A.aa(c4,c4),"voidReason",new A.aa(c5,c5),"updatedAt",new A.aa(c1,c1)],b1,b4),b8)}b0=J.o(p,"receiptId")
a4=J.B(b0==null?"":b0)
x=J.a6(a4)!==0?20:21
break
case 20:x=22
return A.d(a1.u(a4).U(),$async$x_)
case 22:a5=d7
if(a5.gaM()){b0=a5.gbN()
b2=$.aH()
b9=b2.av()
c1=b2.av()
b2=b2.a9()
o.fi(b0,A.L(["status","active","isDeleted",!1,"deletedAt",new A.aa(b9,b9),"voidReason",new A.aa(c1,c1),"updatedAt",new A.aa(b2,b2)],b1,b4),b8)}case 21:u=10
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
b5=(b0==null?$.f=$.H():b0).C("[DEFAULT]")
A.C(b5,$.a3(),!0)
x=29
return A.d(A.a1(new A.G(b5)).n("libraries").u(c9).n("students").u(d).U(),$async$x_)
case 29:a6=d7
if(a6.gaM()){b0=a6.F()
b0=A.b2(b0==null?null:b0.h(0,"pendingDueBalance"))
c7=b0==null?null:b0
a7=c7==null?0:c7
a8=C.l.a4(a7-e,0,1/0)
b0=a6.gbN()
b2=$.aH().a9()
o.fi(b0,A.L(["pendingDueBalance",a8,"updatedAt",new A.aa(b2,b2)],b1,y.K),b8)}u=10
x=28
break
case 26:u=25
d1=t.pop()
x=28
break
case 25:x=10
break
case 28:case 24:case 14:x=30
return A.d(o.b.eE(),$async$x_)
case 30:u=32
b0=$.f
b5=(b0==null?$.f=$.H():b0).C("[DEFAULT]")
A.C(b5,$.a3(),!0)
x=35
return A.d(A.a1(new A.G(b5)).n("recycle_bin").u(d4).a.av(),$async$x_)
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
if(b0!=null)b0.J(y.q).f.a0(A.aM(null,null,null,C.Y,C.a9,C.y,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null,null),null,C.H,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
d3=t.pop()
a9=A.ae(d3)
b0=s.c
if(b0!=null)A.co(b0,a9,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$x_,w)},
aLk(d,e,f,g){var x=null
return A.by(x,x,!0,x,new B.cOM(new A.az(C.aw,$.aA()),f,g,e),d,x,!0,!0,y.y)},
K1(d){return this.bkE(d)},
bkE(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$K1=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gK().E($.aD(),y.T)
k=l==null?"":l
if(J.a6(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aLk(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$K1)
case 3:if(f!==!0){x=1
break}u=5
p=$.f
o=(p==null?$.f=$.H():p).C("[DEFAULT]")
p=$.a3()
A.C(o,p,!0)
n=A.a1(new A.G(o))
r=A.fG(n,n.ge0().eW())
n=$.f
o=(n==null?$.f=$.H():n).C("[DEFAULT]")
A.C(o,p,!0)
n=A.a1(new A.G(o)).n("libraries").u(k).n("recycle_bin").u(d)
r.b.ka(n.gc1())
n=$.f
o=(n==null?$.f=$.H():n).C("[DEFAULT]")
A.C(o,p,!0)
n=A.a1(new A.G(o)).n("libraries").u(k).n("plans").u(d)
r.b.ka(n.gc1())
x=8
return A.d(r.b.eE(),$async$K1)
case 8:u=10
n=$.f
o=(n==null?$.f=$.H():n).C("[DEFAULT]")
A.C(o,p,!0)
x=13
return A.d(A.a1(new A.G(o)).n("recycle_bin").u(d).a.av(),$async$K1)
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
if(p!=null)p.J(y.q).f.a0(D.cST)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.ae(i)
p=s.c
if(p!=null)A.Mo(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$K1,w)},
z3(d){return this.bmm(d)},
bmm(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$z3=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aLk(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$z3)
case 3:if(a4!==!0){x=1
break}u=5
d=$.f
i=(d==null?$.f=$.H():d).C("[DEFAULT]")
d=$.a3()
A.C(i,d,!0)
x=8
return A.d(A.a1(new A.G(i)).n("libraries").u(a2).n("recycle_bin").U(),$async$z3)
case 8:r=a4
h=$.f
i=(h==null?$.f=$.H():h).C("[DEFAULT]")
A.C(i,d,!0)
d=A.a1(new A.G(i))
q=A.fG(d,d.ge0().eW())
for(d=r.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){p=d[g]
f=p.gbN()
q.b.ka(f.gc1())}d=$.f
i=(d==null?$.f=$.H():d).C("[DEFAULT]")
A.C(i,$.a3(),!0)
x=9
return A.d(A.a1(new A.G(i)).n("libraries").u(a2).n("plans").U(),$async$z3)
case 9:o=a4
for(d=o.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){n=d[g]
if(n.F().h(0,"deletedAt")!=null){f=n.gbN()
q.b.ka(f.gc1())}}x=10
return A.d(q.b.eE(),$async$z3)
case 10:u=12
d=$.f
i=(d==null?$.f=$.H():d).C("[DEFAULT]")
d=$.a3()
A.C(i,d,!0)
x=15
return A.d(A.a1(new A.G(i)).n("recycle_bin").b4(0,"libraryId",a2).U(),$async$z3)
case 15:m=a4
h=$.f
i=(h==null?$.f=$.H():h).C("[DEFAULT]")
A.C(i,d,!0)
d=A.a1(new A.G(i))
l=A.fG(d,d.ge0().eW())
for(d=m.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){k=d[g]
f=k.gbN()
l.b.ka(f.gc1())}x=16
return A.d(l.b.eE(),$async$z3)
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
if(d!=null)d.J(y.q).f.a0(D.cTM)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.ae(a1)
d=s.c
if(d!=null)A.co(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$z3,w)},
R(d){var x,w,v,u,t,s,r,q,p=this,o=null,n="Recycle Bin",m=p.gK().W($.aD(),y.T)
if(m==null)m=""
if(m.length===0){x=A.aJ(o,o,o,C.c0,o,o,new B.cP1(d),o,o,o,"Back",o)
w=A.ar(d,C.Q,y.J)
w=w==null?o:w.gXt()
return A.e3(!1,A.ct(A.df(o,o,o,!0,!0,o,o,1,o,o,o,!1,o,!1,o,o,x,o,!0,o,o,o,o,o,A.ic(C.a0,A.c(w==null?n:w,o,o,o,o,o,o,o,o,o),C.cC),o,o,o,1,o,!0),o,F.VI,o,!1,o,o),new B.cP2(d),y.K)}p.bEp(m)
x=p.y
x.toString
w=p.z
w.toString
v=p.Q
v.toString
u=A.aJ(o,o,o,C.c0,o,o,new B.cP3(d),o,o,o,"Back",o)
t=A.ar(d,C.Q,y.J)
t=t==null?o:t.gXt()
t=A.ic(C.a0,A.c(t==null?n:t,o,o,o,o,o,o,o,o,o),C.cC)
s=A.a([A.dM(D.b15,D.dtq,new B.cP4(p,m),o)],y.p)
r=p.as
q=A.ad(r).i("T<1,iO>")
r=A.W(new A.T(r,new B.cP5(),q),q.i("aG.E"))
return A.e3(!1,A.a5K(A.ct(A.df(s,o,o,!0,!0,o,A.vk(o,o,o,2,!0,o,o,o,new B.cP6(p),o,C.lA,r,o,o),1,o,o,o,!1,o,!1,o,o,u,o,!0,o,o,o,o,o,t,o,o,o,1,o,!0),o,A.h6(new B.cP7(p,w,v),o,x,y.C),o,!1,o,o),0,6),new B.cP8(d),y.K)}}
var z=a.updateTypes(["ab(wZ)","M(wZ,wZ)"])
B.cOD.prototype={
$1(d){A.ds().$1("Global bin query note: "+A.t(d))},
$S:4}
B.cOG.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.t(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x,x)
return A.bS(A.a([A.b3(C.aY,x,x,x,new B.cOE(d),x,x),A.c_(D.d7W,new B.cOF(d),x)],y.p),x,x,w,x,x,x,x,D.cMr,x)},
$S:6}
B.cOE.prototype={
$0(){A.a5(this.a,!1).M(!1)
return null},
$S:0}
B.cOF.prototype={
$0(){A.a5(this.a,!1).M(!0)
return null},
$S:0}
B.cOM.prototype={
$1(d){var x=this
return new A.f0(new B.cOL(x.a,x.b,x.c,x.d,d),null)},
$S:18}
B.cOL.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.c.l(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,t,C.bL,t,t,t),o=y.p
s=A.y(A.a([A.c(u.d,t,t,t,t,t,t,t,t,t),C.S,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,t,A.z(t,t,A.D(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.V,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.M,A.bn(t,C.ad,!0,t,!0,C.y,t,A.bq(),s,t,t,t,t,t,2,A.c4(t,C.T,t,C.cr,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.F,!0,t,!0,t,!1,t,C.al,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cOI(e),t,t,t,!1,t,t,!1,t,!0,t,C.a5,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.O,t,C.P,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.n)
x=u.e
w=A.b3(C.aY,t,t,t,new B.cOJ(x),t,t)
v=A.aX(C.a3,t,t,t,t,t,t,t,t,t)
return A.bS(A.a([w,A.c_(D.dsW,r.toUpperCase()===q?new B.cOK(x):t,v)],o),t,t,s,t,D.aZe,t,t,p,t)},
$S:31}
B.cOI.prototype={
$1(d){return this.a.$1(new B.cOH())},
$S:8}
B.cOH.prototype={
$0(){},
$S:0}
B.cOJ.prototype={
$0(){A.a5(this.a,!1).M(!1)
return null},
$S:0}
B.cOK.prototype={
$0(){A.a5(this.a,!1).M(!0)
return null},
$S:0}
B.cP2.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bX())A.a9(x).M(null)
else A.a9(x).aI("/admin/home",null)},
$S:12}
B.cP1.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bX()?A.a9(x).M(null):A.a9(x).aI("/admin/home",null)},
$S:0}
B.cP8.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bX())A.a9(x).M(null)
else A.a9(x).aI("/admin/home",null)},
$S:12}
B.cP3.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bX()?A.a9(x).M(null):A.a9(x).aI("/admin/home",null)},
$S:0}
B.cP4.prototype={
$0(){return this.a.z3(this.b)},
$S:0}
B.cP6.prototype={
$1(d){var x=this.a
x.q(new B.cP0(x,d))},
$S:32}
B.cP0.prototype={
$0(){var x=this.a
x.w=x.as[this.b]},
$S:0}
B.cP5.prototype={
$1(d){return A.m2(null,null,d)},
$S:2010}
B.cP7.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aF(new A.P(C.bg,A.y(A.a([D.b39,C.E,A.c(A.dU(w,x),x,x,x,x,x,C.HI,C.af,x,x)],y.p),C.k,x,C.f,C.C,0,C.n),x),x,x)
return A.h6(new B.cP_(this.a,this.c,e),x,this.b,y.C)},
$S:80}
B.cP_.prototype={
$2(d,e){return A.h6(new B.cOZ(this.a,this.c,e),null,this.b,y.C)},
$S:359}
B.cOZ.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.fj&&e.b==null)return C.bm
x=y.N
w=A.J(x,y.v)
e=e.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
q=r.F()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).hV(0,x,t)
o=A.qU(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gad(),new B.wZ(r.gad(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
m=r.F()
if(m.h(0,"deletedAt")!=null&&!w.aq(r.gad())){t=A.qU(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.gad())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.gad(),new B.wZ(r.gad(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
if(!w.aq(r.gad())){q=r.F()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).hV(0,x,t)
o=A.qU(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gad(),new B.wZ(r.gad(),p.toLowerCase(),n))}}e=w.$ti.i("d6<2>")
l=A.W(new A.d6(w,e),e.i("O.E"))
C.h.dd(l,new B.cOQ())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.ad(l).i("al<1>")
k=A.W(new A.al(l,new B.cOR(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.ad(l).i("al<1>")
k=A.W(new A.al(l,new B.cOS(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.ad(l).i("al<1>")
k=A.W(new A.al(l,new B.cOT(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.ad(l).i("al<1>")
k=A.W(new A.al(l,new B.cOU(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.ad(l).i("al<1>")
k=A.W(new A.al(l,new B.cOV(),x),x.i("O.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.zS(C.j3,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.l_(A.lF(j,new B.cOW(f,e),x,C.ii,j,new B.cOX(),!1),new B.cOY(e))},
$S:80}
B.cOQ.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.dz)x=A.eQ(t.gbh())
else x=typeof t=="string"?A.dA(t):null
if(s instanceof A.dz)w=A.eQ(s.gbh())
else w=typeof s=="string"?A.dA(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bd(0,x)},
$S:z+1}
B.cOR.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cOS.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cOT.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cOU.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cOV.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cOY.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.q(new B.cON())
x=2
return A.d(A.h4(C.ri,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.cON.prototype={
$0(){},
$S:0}
B.cOX.prototype={
$2(d,e){return C.cb},
$S:95}
B.cOW.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.t(w==null?a1.a:w)}w=A.b2(a2.h(0,"amount"))
w=w==null?f:C.l.P(w,0)
w=A.t(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.t(v==null?"Cash":v)
t=C.d0
s=C.bd
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.b2(a2.h(0,"amount"))
w=w==null?f:C.l.P(w,0)
x="Payment: \u20b9"+A.t(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.t(w==null?"Cash":w)
t=C.iH
s=C.Y
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.t(a2.h(0,"price"))
v=A.t(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.t(r==null?"months":r)
t=C.m4
s=C.fb
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.t(w==null?"Configured":w)+" seats"
t=C.rM
s=C.cp
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hd
s=C.el
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.fb(q)?"Phone: "+A.t(q):""
u=w+(J.fb(p)?" \u2022 Seat: "+A.t(p):"")
t=C.fC
s=C.bp
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.dz?A.eQ(o.gbh()):f
if(typeof o=="string")l=A.dA(o)
if(l!=null){n=A.aC("dd MMM yyyy",f).a2(l)
m=C.j.a4(30-C.j.a8(new A.af(Date.now(),0,!1).c_(l).a,864e8),0,30)}}w=A.dm(s.k(0.12),f,A.V(t,s,f,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,f,C.e_,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,f,C.kl,f,f,f))
k.push(C.d6)
j=s.k(0.15)
i=A.i(4)
i=A.a([A.r(f,A.c(a3.toUpperCase(),f,f,f,f,f,A.z(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(j,f,f,i,f,f,C.p),f,f,f,f,C.bA,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,f,C.l2,f,f,f))
i.push(C.cs)
j=m<=5
h=j?C.pe:C.f3
g=A.i(4)
i.push(A.r(f,A.c(""+m+" days left",f,f,f,f,f,A.z(f,f,j?C.fv:C.ba,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(h,f,f,g,f,f,C.p),f,f,f,f,C.bA,f,f,f))
k.push(A.q(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.c0(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.y(k,C.x,f,C.f,C.i,0,C.n),f,f,v,f,A.q(A.a([A.aJ(f,f,f,E.a0F,f,f,new B.cOO(i,a1,a2),f,f,f,"Restore "+a3,f),A.aJ(f,f,f,C.a1P,f,f,new B.cOP(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:102}
B.cOO.prototype={
$0(){return this.a.x_(this.b.a,this.c)},
$S:0}
B.cOP.prototype={
$0(){return this.a.K1(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.wZ,A.a0)
x(B.Jd,A.jW)
x(B.aUT,A.jM)
w(A.iv,[B.cOD,B.cOG,B.cOM,B.cOI,B.cP6,B.cP5,B.cOR,B.cOS,B.cOT,B.cOU,B.cOV])
w(A.ju,[B.cOE,B.cOF,B.cOH,B.cOJ,B.cOK,B.cP1,B.cP3,B.cP4,B.cP0,B.cOY,B.cON,B.cOO,B.cOP])
w(A.jv,[B.cOL,B.cP2,B.cP8,B.cP7,B.cP_,B.cOZ,B.cOQ,B.cOX,B.cOW])})()
A.k9(b.typeUniverse,JSON.parse('{"Jd":{"aj":[],"v":[]},"aUT":{"an":["Jd"]}}'))
var y=(function rtii(){var x=A.av
return{J:x("i7"),s:x("a4<e>"),p:x("a4<v>"),j:x("R<@>"),P:x("a8<e,@>"),f:x("a8<@,@>"),K:x("a0"),C:x("cS<a8<e,@>>"),N:x("e"),v:x("wZ"),q:x("kG"),y:x("ab"),z:x("@"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aZe=new A.A(C.cJ,36,C.a3,null,null,null)
D.b15=new A.A(C.CP,null,C.a3,null,null,null)
D.b39=new A.A(C.i_,48,C.a3,null,null,null)
D.aYh=new A.A(C.cJ,null,C.bd,null,null,null)
D.dgo=new A.h("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.c85=x([D.aYh,C.D,D.dgo],y.p)
D.cMr=new A.c8(C.am,C.f,C.i,C.k,null,C.n,null,0,D.c85,null)
D.dnO=new A.h("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cST=new A.bt(D.dnO,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d6E=new A.h("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cTM=new A.bt(D.d6E,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d7W=new A.h("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.dsW=new A.h("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.dtq=new A.h("Empty All",null,C.jN,null,null,null,null,null,null,null,null)})()};
(a=>{a["FCf3cD/2NEGP6Sorg3Bt0WqkCwA="]=a.current})($__dart_deferred_initializers__);