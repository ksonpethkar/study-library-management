((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
ebs(){return new B.It(null)},
wz:function wz(d,e,f){this.a=d
this.b=e
this.c=f},
It:function It(d){this.a=d},
aSQ:function aSQ(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
cFp:function cFp(d,e){this.a=d
this.b=e},
cFn:function cFn(d){this.a=d},
cFo:function cFo(d){this.a=d},
cFv:function cFv(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cFu:function cFu(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cFr:function cFr(d){this.a=d},
cFq:function cFq(){},
cFs:function cFs(d){this.a=d},
cFt:function cFt(d){this.a=d},
cFM:function cFM(d){this.a=d},
cFL:function cFL(d){this.a=d},
cFN:function cFN(){},
cFT:function cFT(d){this.a=d},
cFO:function cFO(d){this.a=d},
cFP:function cFP(d,e){this.a=d
this.b=e},
cFR:function cFR(d){this.a=d},
cFK:function cFK(d,e){this.a=d
this.b=e},
cFQ:function cFQ(){},
cFS:function cFS(d,e,f){this.a=d
this.b=e
this.c=f},
cFJ:function cFJ(d,e,f){this.a=d
this.b=e
this.c=f},
cFI:function cFI(d,e,f){this.a=d
this.b=e
this.c=f},
cFz:function cFz(){},
cFA:function cFA(){},
cFB:function cFB(){},
cFC:function cFC(){},
cFD:function cFD(){},
cFE:function cFE(){},
cFH:function cFH(d){this.a=d},
cFw:function cFw(){},
cFG:function cFG(){},
cFF:function cFF(d,e){this.a=d
this.b=e},
cFx:function cFx(d,e,f){this.a=d
this.b=e
this.c=f},
cFy:function cFy(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[17]
B=a.updateHolder(c[12],B)
D=c[23]
B.wz.prototype={
G(){return this.c.$0()},
ga9(){return this.a}}
B.It.prototype={
ab(){return new B.aSQ(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aSQ.prototype={
x_(d,e){return this.bBq(d,e)},
bBq(d4,d5){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
var $async$x_=A.j(function(d6,d7){if(d6===1){t.push(d7)
x=u}for(;;)switch(x){case 0:c8=s.gO().E($.aA(),y.T)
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
p=A.d6(b0.b(d5.h(0,"originalData"))?A.d6(b0.a(d5.h(0,"originalData")),b1,b2):A.d6(d5,b1,b2),b1,b2)
J.eY(p,"deletedAt")
J.eY(p,"type")
J.eY(p,"libraryId")
J.eY(p,"displayName")
J.eY(p,"expiresAt")
J.eY(p,"deletedBy")
J.eY(p,"originalData")
J.eY(p,"linkedPayments")
if(J.p(r,"plan"))J.N(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:b3=A.bd(J.o(p,"seatId"))
b4=$.f
b5=(b4==null?$.f=$.J():b4).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
x=5
return A.d(A.a2(new A.I(b5)).m("libraries").v(c9).m("students").be(0,"seatId",b3).be(0,"membershipStatus","active").X(),$async$x_)
case 5:b6=d7
x=b6.ga2().length!==0?6:7
break
case 6:b7=C.h.ga7(b6.ga2()).G().h(0,"name")
if(b7==null)b7="another student"
b4=s.c
if(b4==null){x=1
break}x=8
return A.d(A.bB(null,null,!0,null,new B.cFp(b3,b7),b4,null,!0,!0,y.y),$async$x_)
case 8:if(d7!==!0){x=1
break}J.N(p,"seatId",null)
case 7:case 4:u=10
b4=$.f
b5=(b4==null?$.f=$.J():b4).D("[DEFAULT]")
b4=$.a7()
A.C(b5,b4,!0)
b8=A.a2(new A.I(b5))
o=A.fv(b8,b8.gdZ().eX())
b8=$.f
b5=(b8==null?$.f=$.J():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
n=A.a2(new A.I(b5)).m("libraries").v(c9).m(q).v(d4)
b8=$.f
b5=(b8==null?$.f=$.J():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
m=A.a2(new A.I(b5)).m("libraries").v(c9).m("recycle_bin").v(d4)
b8=y.P
o.j1(n,p,A.dh(!0),b8)
o.b.kp(m.gbY())
if(J.p(r,"receipt")){b9=A.bc(d5.h(0,"amount"))
c0=b9==null?null:b9
l=c0==null?0:c0
b9=J.o(p,"status")
k=J.B(b9==null?"active":b9).toLowerCase()
if(l>0&&!J.p(k,"voided")){b9=$.f
b5=(b9==null?$.f=$.J():b9).D("[DEFAULT]")
A.C(b5,b4,!0)
A.aDl(o,A.a2(new A.I(b5)),c9,l,1,J.o(p,"createdAt"))}j=d5.h(0,"linkedPayments")
if(y.j.b(j))for(b4=J.bz(j);b4.F();){i=b4.gZ()
if(!b0.b(i))continue
h=A.d6(i,b1,b2)
b9=J.o(h,"id")
g=J.B(b9==null?"":b9)
b9=J.a9(g)
c1=$.f
if(b9!==0){b5=(c1==null?$.f=$.J():c1).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
c2=A.a2(new A.I(b5)).m("libraries").v(c9).m("payments").v(g)}else{b5=(c1==null?$.f=$.J():c1).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
c2=A.a2(new A.I(b5)).m("libraries").v(c9).m("payments").hs()}f=c2
J.N(h,"id",C.h.gam(f.a.b.a))
J.N(h,"aggregateSyncedByClient",!0)
o.j1(f,h,A.dh(!0),b8)}}x=J.p(r,"payment")?13:14
break
case 13:b0=A.bc(J.o(p,"amount"))
if(b0==null)b0=null
if(b0==null){b0=A.bc(d5.h(0,"amount"))
if(b0==null)b0=null
l=b0}else l=b0
e=l==null?0:l
b0=J.o(p,"studentId")
d=A.P(b0==null?d5.h(0,"studentId"):b0)
b0=J.o(p,"status")
if(b0==null)b0=d5.h(0,"status")
a0=J.B(b0==null?"":b0).toLowerCase()
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.N(p,"aggregateSyncedByClient",!0)
o.j1(n,p,A.dh(!0),b8)
b0=$.f
b5=(b0==null?$.f=$.J():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
b0=A.a2(new A.I(b5))
b2=J.o(p,"date")
if(b2==null)b2=J.o(p,"createdAt")
A.aDl(o,b0,c9,e,1,b2)}u=16
b0=$.f
b5=(b0==null?$.f=$.J():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
a1=A.a2(new A.I(b5)).m("libraries").v(c9).m("receipts")
x=19
return A.d(J.apE(a1,"paymentId",d4).X(),$async$x_)
case 19:a2=d7
for(b0=a2.ga2(),b2=b0.length,b4=y.K,c3=0;c3<b0.length;b0.length===b2||(0,A.Z)(b0),++c3){a3=b0[c3]
b9=a3.gbR()
c1=$.aM()
c4=c1.aC()
c5=c1.aC()
c1=c1.ac()
o.eB(b9,A.K(["status","active","isDeleted",!1,"deletedAt",new A.aa(c4,c4),"voidReason",new A.aa(c5,c5),"updatedAt",new A.aa(c1,c1)],b1,b4),b8)}b0=J.o(p,"receiptId")
a4=J.B(b0==null?"":b0)
x=J.a9(a4)!==0?20:21
break
case 20:x=22
return A.d(a1.v(a4).X(),$async$x_)
case 22:a5=d7
if(a5.gaT()){b0=a5.gbR()
b2=$.aM()
b9=b2.aC()
c1=b2.aC()
b2=b2.ac()
o.eB(b0,A.K(["status","active","isDeleted",!1,"deletedAt",new A.aa(b9,b9),"voidReason",new A.aa(c1,c1),"updatedAt",new A.aa(b2,b2)],b1,b4),b8)}case 21:u=10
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
b5=(b0==null?$.f=$.J():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
x=29
return A.d(A.a2(new A.I(b5)).m("libraries").v(c9).m("students").v(d).X(),$async$x_)
case 29:a6=d7
if(a6.gaT()){b0=a6.G()
b0=A.bc(b0==null?null:b0.h(0,"pendingDueBalance"))
c7=b0==null?null:b0
a7=c7==null?0:c7
a8=C.l.a5(a7-e,0,1/0)
b0=a6.gbR()
b2=$.aM().ac()
o.eB(b0,A.K(["pendingDueBalance",a8,"updatedAt",new A.aa(b2,b2)],b1,y.K),b8)}u=10
x=28
break
case 26:u=25
d1=t.pop()
x=28
break
case 25:x=10
break
case 28:case 24:case 14:x=30
return A.d(o.b.eI(),$async$x_)
case 30:u=32
b0=$.f
b5=(b0==null?$.f=$.J():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
x=35
return A.d(A.a2(new A.I(b5)).m("recycle_bin").v(d4).a.aC(),$async$x_)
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
if(b0!=null)b0.K(y.q).f.a1(A.aQ(null,null,null,C.W,C.a6,C.y,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null,null),null,C.K,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
d3=t.pop()
a9=A.ac(d3)
b0=s.c
if(b0!=null)A.cn(b0,a9,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$x_,w)},
aIa(d,e,f,g){var x=null
return A.bB(x,x,!0,x,new B.cFv(new A.ay(C.au,$.ax()),f,g,e),d,x,!0,!0,y.y)},
JG(d){return this.bgS(d)},
bgS(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$JG=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gO().E($.aA(),y.T)
k=l==null?"":l
if(J.a9(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aIa(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$JG)
case 3:if(f!==!0){x=1
break}u=5
p=$.f
o=(p==null?$.f=$.J():p).D("[DEFAULT]")
p=$.a7()
A.C(o,p,!0)
n=A.a2(new A.I(o))
r=A.fv(n,n.gdZ().eX())
n=$.f
o=(n==null?$.f=$.J():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a2(new A.I(o)).m("libraries").v(k).m("recycle_bin").v(d)
r.b.kp(n.gbY())
n=$.f
o=(n==null?$.f=$.J():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a2(new A.I(o)).m("libraries").v(k).m("plans").v(d)
r.b.kp(n.gbY())
x=8
return A.d(r.b.eI(),$async$JG)
case 8:u=10
n=$.f
o=(n==null?$.f=$.J():n).D("[DEFAULT]")
A.C(o,p,!0)
x=13
return A.d(A.a2(new A.I(o)).m("recycle_bin").v(d).a.aC(),$async$JG)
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
if(p!=null)p.K(y.q).f.a1(D.cOt)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.ac(i)
p=s.c
if(p!=null)A.SI(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$JG,w)},
z3(d){return this.biz(d)},
biz(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$z3=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aIa(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$z3)
case 3:if(a4!==!0){x=1
break}u=5
d=$.f
i=(d==null?$.f=$.J():d).D("[DEFAULT]")
d=$.a7()
A.C(i,d,!0)
x=8
return A.d(A.a2(new A.I(i)).m("libraries").v(a2).m("recycle_bin").X(),$async$z3)
case 8:r=a4
h=$.f
i=(h==null?$.f=$.J():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a2(new A.I(i))
q=A.fv(d,d.gdZ().eX())
for(d=r.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){p=d[g]
f=p.gbR()
q.b.kp(f.gbY())}d=$.f
i=(d==null?$.f=$.J():d).D("[DEFAULT]")
A.C(i,$.a7(),!0)
x=9
return A.d(A.a2(new A.I(i)).m("libraries").v(a2).m("plans").X(),$async$z3)
case 9:o=a4
for(d=o.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){n=d[g]
if(n.G().h(0,"deletedAt")!=null){f=n.gbR()
q.b.kp(f.gbY())}}x=10
return A.d(q.b.eI(),$async$z3)
case 10:u=12
d=$.f
i=(d==null?$.f=$.J():d).D("[DEFAULT]")
d=$.a7()
A.C(i,d,!0)
x=15
return A.d(A.a2(new A.I(i)).m("recycle_bin").be(0,"libraryId",a2).X(),$async$z3)
case 15:m=a4
h=$.f
i=(h==null?$.f=$.J():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a2(new A.I(i))
l=A.fv(d,d.gdZ().eX())
for(d=m.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){k=d[g]
f=k.gbR()
l.b.kp(f.gbY())}x=16
return A.d(l.b.eI(),$async$z3)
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
if(d!=null)d.K(y.q).f.a1(D.cPg)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.ac(a1)
d=s.c
if(d!=null)A.cn(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$z3,w)},
R(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="Recycle Bin",l="[DEFAULT]",k="libraries",j="recycle_bin",i=o.gO().a0($.aA(),y.T)
if(i==null)i=""
if(i.length===0){x=A.aO(n,n,n,C.bY,n,n,new B.cFL(d),n,n,n,"Back",n)
w=A.aG(d,C.ag,y.J)
w=w==null?n:w.gWr()
return A.hw(!1,A.cp(A.cX(n,n,n,!0,!0,n,n,1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,A.iz(C.a2,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cw),n,n,n,1,n,!0),n,E.V3,n,!1,n,n),new B.cFM(d),y.K)}x=$.f
v=(x==null?$.f=$.J():x).D(l)
x=$.a7()
A.C(v,x,!0)
u=A.a2(new A.I(v)).m(k).v(i).m(j).dF()
w=$.f
v=(w==null?$.f=$.J():w).D(l)
A.C(v,x,!0)
t=A.a2(new A.I(v)).m(k).v(i).m("plans").dF()
w=$.f
v=(w==null?$.f=$.J():w).D(l)
A.C(v,x,!0)
s=A.a2(new A.I(v)).m(j).be(0,"libraryId",i).dF().il(new B.cFN())
x=A.aO(n,n,n,C.bY,n,n,new B.cFO(d),n,n,n,"Back",n)
w=A.aG(d,C.ag,y.J)
w=w==null?n:w.gWr()
w=A.iz(C.a2,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cw)
r=A.a([A.dT(D.aZV,D.dnh,new B.cFP(o,i),n)],y.p)
q=o.x
p=A.ae(q).i("V<1,iS>")
q=A.Y(new A.V(q,new B.cFQ(),p),p.i("aI.E"))
return A.hw(!1,A.auq(A.cp(A.cX(r,n,n,!0,!0,n,A.uP(n,n,n,2,!0,n,n,n,new B.cFR(o),n,C.kG,q,n,n),1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,w,n,n,n,1,n,!0),n,A.hb(new B.cFS(o,t,s),n,u,y.C),n,!1,n,n),0,6),new B.cFT(d),y.K)}}
var z=a.updateTypes(["a8(wz)","L(wz,wz)"])
B.cFp.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.q(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x,x)
return A.bV(A.a([A.b6(C.aY,x,x,x,new B.cFn(d),x,x),A.ca(D.d2F,new B.cFo(d),x)],y.p),x,x,w,x,x,x,x,D.cIl,x)},
$S:6}
B.cFn.prototype={
$0(){A.a4(this.a,!1).P(!1)
return null},
$S:0}
B.cFo.prototype={
$0(){A.a4(this.a,!1).P(!0)
return null},
$S:0}
B.cFv.prototype={
$1(d){var x=this
return new A.f4(new B.cFu(x.a,x.b,x.c,x.d,d),null)},
$S:16}
B.cFu.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.d.n(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,t,C.bR,t,t,t),o=y.p
s=A.y(A.a([A.c(u.d,t,t,t,t,t,t,t,t,t),C.R,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,t,A.z(t,t,A.G(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.X,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.M,A.bF(t,C.af,!0,t,!0,C.y,t,A.bH(),s,t,t,t,t,t,2,A.c7(t,C.T,t,C.cz,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.G,!0,t,!0,t,!1,t,C.as,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cFr(e),t,t,t,!1,t,t,!1,t,!0,t,C.aa,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.N,t,C.P,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.o)
x=u.e
w=A.b6(C.aY,t,t,t,new B.cFs(x),t,t)
v=A.b_(C.a5,t,t,t,t,t,t,t,t)
return A.bV(A.a([w,A.ca(D.dmN,r.toUpperCase()===q?new B.cFt(x):t,v)],o),t,t,s,t,D.aXe,t,t,p,t)},
$S:29}
B.cFr.prototype={
$1(d){return this.a.$1(new B.cFq())},
$S:8}
B.cFq.prototype={
$0(){},
$S:0}
B.cFs.prototype={
$0(){A.a4(this.a,!1).P(!1)
return null},
$S:0}
B.cFt.prototype={
$0(){A.a4(this.a,!1).P(!0)
return null},
$S:0}
B.cFM.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ah(x).c
w===$&&A.b()
if(w.e_())A.ah(x).P(null)
else A.ah(x).bb("/admin/home",null)},
$S:30}
B.cFL.prototype={
$0(){var x=this.a,w=A.ah(x).c
w===$&&A.b()
return w.e_()?A.ah(x).P(null):A.ah(x).bb("/admin/home",null)},
$S:0}
B.cFN.prototype={
$1(d){A.f6().$1("Global bin query note: "+A.q(d))},
$S:4}
B.cFT.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ah(x).c
w===$&&A.b()
if(w.e_())A.ah(x).P(null)
else A.ah(x).bb("/admin/home",null)},
$S:30}
B.cFO.prototype={
$0(){var x=this.a,w=A.ah(x).c
w===$&&A.b()
return w.e_()?A.ah(x).P(null):A.ah(x).bb("/admin/home",null)},
$S:0}
B.cFP.prototype={
$0(){return this.a.z3(this.b)},
$S:0}
B.cFR.prototype={
$1(d){var x=this.a
x.t(new B.cFK(x,d))},
$S:28}
B.cFK.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.cFQ.prototype={
$1(d){return A.mX(null,null,d)},
$S:1942}
B.cFS.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aE(new A.Q(C.bt,A.y(A.a([D.b0S,C.E,A.c(A.iJ(w,x),x,x,x,x,x,C.H3,C.al,x,x)],y.p),C.k,x,C.f,C.C,0,C.o),x),x,x)
return A.hb(new B.cFJ(this.a,this.c,e),x,this.b,y.C)},
$S:98}
B.cFJ.prototype={
$2(d,e){return A.hb(new B.cFI(this.a,this.c,e),null,this.b,y.C)},
$S:286}
B.cFI.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.fk&&e.b==null)return C.bk
x=y.N
w=A.F(x,y.v)
e=e.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ia(0,x,t)
o=A.qz(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.ga9(),new B.wz(r.ga9(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
m=r.G()
if(m.h(0,"deletedAt")!=null&&!w.aq(r.ga9())){t=A.qz(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.ga9())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.ga9(),new B.wz(r.ga9(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
if(!w.aq(r.ga9())){q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ia(0,x,t)
o=A.qz(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.ga9(),new B.wz(r.ga9(),p.toLowerCase(),n))}}e=w.$ti.i("cZ<2>")
l=A.Y(new A.cZ(w,e),e.i("O.E"))
C.h.dG(l,new B.cFz())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.ae(l).i("al<1>")
k=A.Y(new A.al(l,new B.cFA(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.ae(l).i("al<1>")
k=A.Y(new A.al(l,new B.cFB(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.ae(l).i("al<1>")
k=A.Y(new A.al(l,new B.cFC(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.ae(l).i("al<1>")
k=A.Y(new A.al(l,new B.cFD(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.ae(l).i("al<1>")
k=A.Y(new A.al(l,new B.cFE(),x),x.i("O.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.zp(C.jP,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.kO(A.lR(j,new B.cFF(f,e),x,C.hZ,j,new B.cFG(),!1),new B.cFH(e))},
$S:98}
B.cFz.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.dZ)x=A.fd(t.gbo())
else x=typeof t=="string"?A.dP(t):null
if(s instanceof A.dZ)w=A.fd(s.gbo())
else w=typeof s=="string"?A.dP(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bf(0,x)},
$S:z+1}
B.cFA.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cFB.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cFC.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cFD.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cFE.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cFH.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.t(new B.cFw())
x=2
return A.d(A.h1(C.p1,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.cFw.prototype={
$0(){},
$S:0}
B.cFG.prototype={
$2(d,e){return C.c4},
$S:100}
B.cFF.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.q(w==null?a1.a:w)}w=A.bc(a2.h(0,"amount"))
w=w==null?f:C.l.N(w,0)
w=A.q(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.q(v==null?"Cash":v)
t=C.d1
s=C.bl
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.bc(a2.h(0,"amount"))
w=w==null?f:C.l.N(w,0)
x="Payment: \u20b9"+A.q(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.q(w==null?"Cash":w)
t=C.it
s=C.W
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.q(a2.h(0,"price"))
v=A.q(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.q(r==null?"months":r)
t=C.mG
s=C.eV
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.q(w==null?"Configured":w)+" seats"
t=C.ri
s=C.cl
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hF
s=C.eW
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.eW(q)?"Phone: "+A.q(q):""
u=w+(J.eW(p)?" \u2022 Seat: "+A.q(p):"")
t=C.fA
s=C.bv
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.dZ?A.fd(o.gbo()):f
if(typeof o=="string")l=A.dP(o)
if(l!=null){n=A.aB("dd MMM yyyy",f).a3(l)
m=C.j.a5(30-C.j.af(new A.af(Date.now(),0,!1).cL(l).a,864e8),0,30)}}w=A.de(s.k(0.12),f,A.X(t,s,f,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,f,C.dR,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,f,C.m2,f,f,f))
k.push(C.dd)
j=s.k(0.15)
i=A.i(4)
i=A.a([A.t(f,A.c(a3.toUpperCase(),f,f,f,f,f,A.z(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(j,f,f,i,f,f,C.p),f,f,f,f,C.bx,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,f,C.kI,f,f,f))
i.push(C.cm)
j=m<=5
h=j?C.oS:C.fi
g=A.i(4)
i.push(A.t(f,A.c(""+m+" days left",f,f,f,f,f,A.z(f,f,j?C.fu:C.be,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(h,f,f,g,f,f,C.p),f,f,f,f,C.bx,f,f,f))
k.push(A.r(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.c1(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.y(k,C.x,f,C.f,C.i,0,C.o),f,f,v,f,A.r(A.a([A.aO(f,f,f,C.a_X,f,f,new B.cFx(i,a1,a2),f,f,f,"Restore "+a3,f),A.aO(f,f,f,C.a12,f,f,new B.cFy(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:96}
B.cFx.prototype={
$0(){return this.a.x_(this.b.a,this.c)},
$S:0}
B.cFy.prototype={
$0(){return this.a.JG(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.wz,A.a1)
x(B.It,A.rr)
x(B.aSQ,A.qf)
w(A.nT,[B.cFp,B.cFv,B.cFr,B.cFN,B.cFR,B.cFQ,B.cFA,B.cFB,B.cFC,B.cFD,B.cFE])
w(A.rp,[B.cFn,B.cFo,B.cFq,B.cFs,B.cFt,B.cFL,B.cFO,B.cFP,B.cFK,B.cFH,B.cFw,B.cFx,B.cFy])
w(A.rq,[B.cFu,B.cFM,B.cFT,B.cFS,B.cFJ,B.cFI,B.cFz,B.cFG,B.cFF])})()
A.B9(b.typeUniverse,JSON.parse('{"It":{"ak":[],"w":[]},"aSQ":{"ap":["It"]}}'))
var y=(function rtii(){var x=A.aC
return{J:x("os"),s:x("a5<e>"),p:x("a5<w>"),j:x("T<@>"),P:x("ad<e,@>"),f:x("ad<@,@>"),K:x("a1"),C:x("dg<ad<e,@>>"),N:x("e"),v:x("wz"),q:x("r8"),y:x("a8"),z:x("@"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aXe=new A.A(C.cM,36,C.a5,null,null,null)
D.aZV=new A.A(C.C8,null,C.a5,null,null,null)
D.b0S=new A.A(C.is,48,C.a5,null,null,null)
D.aWh=new A.A(C.cM,null,C.bl,null,null,null)
D.daL=new A.h("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.c4X=x([D.aWh,C.D,D.daL],y.p)
D.cIl=new A.c6(C.aj,C.f,C.i,C.k,null,C.o,null,0,D.c4X,null)
D.dhQ=new A.h("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cOt=new A.bL(D.dhQ,null,null,null,null,null,null,null,null,null,null,null,null,C.K,!1,null,null,null,C.y,null)
D.d1t=new A.h("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cPg=new A.bL(D.d1t,null,null,null,null,null,null,null,null,null,null,null,null,C.K,!1,null,null,null,C.y,null)
D.d2F=new A.h("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.dmN=new A.h("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.dnh=new A.h("Empty All",null,C.js,null,null,null,null,null,null,null,null)})()};
(a=>{a["YtoI22zHa/U206MlxY8HBBuzUFE="]=a.current})($__dart_deferred_initializers__);