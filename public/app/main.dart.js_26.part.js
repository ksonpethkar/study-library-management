((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
ef8(){return new B.IE(null)},
wH:function wH(d,e,f){this.a=d
this.b=e
this.c=f},
IE:function IE(d){this.a=d},
aTk:function aTk(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
cI0:function cI0(d,e){this.a=d
this.b=e},
cHZ:function cHZ(d){this.a=d},
cI_:function cI_(d){this.a=d},
cI6:function cI6(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cI5:function cI5(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cI2:function cI2(d){this.a=d},
cI1:function cI1(){},
cI3:function cI3(d){this.a=d},
cI4:function cI4(d){this.a=d},
cIn:function cIn(d){this.a=d},
cIm:function cIm(d){this.a=d},
cIo:function cIo(){},
cIu:function cIu(d){this.a=d},
cIp:function cIp(d){this.a=d},
cIq:function cIq(d,e){this.a=d
this.b=e},
cIs:function cIs(d){this.a=d},
cIl:function cIl(d,e){this.a=d
this.b=e},
cIr:function cIr(){},
cIt:function cIt(d,e,f){this.a=d
this.b=e
this.c=f},
cIk:function cIk(d,e,f){this.a=d
this.b=e
this.c=f},
cIj:function cIj(d,e,f){this.a=d
this.b=e
this.c=f},
cIa:function cIa(){},
cIb:function cIb(){},
cIc:function cIc(){},
cId:function cId(){},
cIe:function cIe(){},
cIf:function cIf(){},
cIi:function cIi(d){this.a=d},
cI7:function cI7(){},
cIh:function cIh(){},
cIg:function cIg(d,e){this.a=d
this.b=e},
cI8:function cI8(d,e,f){this.a=d
this.b=e
this.c=f},
cI9:function cI9(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[17]
B=a.updateHolder(c[12],B)
D=c[23]
B.wH.prototype={
G(){return this.c.$0()},
gab(){return this.a}}
B.IE.prototype={
aa(){return new B.aTk(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aTk.prototype={
x0(d,e){return this.bBZ(d,e)},
bBZ(d4,d5){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
var $async$x0=A.j(function(d6,d7){if(d6===1){t.push(d7)
x=u}for(;;)switch(x){case 0:c8=s.gN().E($.aA(),y.T)
c9=c8==null?"":c8
if(J.aa(c9)===0){x=1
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
p=A.d2(b0.b(d5.h(0,"originalData"))?A.d2(b0.a(d5.h(0,"originalData")),b1,b2):A.d2(d5,b1,b2),b1,b2)
J.f1(p,"deletedAt")
J.f1(p,"type")
J.f1(p,"libraryId")
J.f1(p,"displayName")
J.f1(p,"expiresAt")
J.f1(p,"deletedBy")
J.f1(p,"originalData")
J.f1(p,"linkedPayments")
if(J.p(r,"plan"))J.N(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:b3=A.bg(J.o(p,"seatId"))
b4=$.e
b5=(b4==null?$.e=$.F():b4).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=5
return A.d(A.a_(new A.E(b5)).m("libraries").v(c9).m("students").b6(0,"seatId",b3).b6(0,"membershipStatus","active").W(),$async$x0)
case 5:b6=d7
x=b6.ga2().length!==0?6:7
break
case 6:b7=C.h.ga6(b6.ga2()).G().h(0,"name")
if(b7==null)b7="another student"
b4=s.c
if(b4==null){x=1
break}x=8
return A.d(A.bz(null,null,!0,null,new B.cI0(b3,b7),b4,null,!0,!0,y.y),$async$x0)
case 8:if(d7!==!0){x=1
break}J.N(p,"seatId",null)
case 7:case 4:u=10
b4=$.e
b5=(b4==null?$.e=$.F():b4).D("[DEFAULT]")
b4=$.a5()
A.C(b5,b4,!0)
b8=A.a_(new A.E(b5))
o=A.fa(b8,b8.gdj().eM())
b8=$.e
b5=(b8==null?$.e=$.F():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
n=A.a_(new A.E(b5)).m("libraries").v(c9).m(q).v(d4)
b8=$.e
b5=(b8==null?$.e=$.F():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
m=A.a_(new A.E(b5)).m("libraries").v(c9).m("recycle_bin").v(d4)
b8=y.P
o.hA(n,p,A.cS(!0),b8)
o.b.ks(m.gbZ())
if(J.p(r,"receipt")){b9=A.bc(d5.h(0,"amount"))
c0=b9==null?null:b9
l=c0==null?0:c0
b9=J.o(p,"status")
k=J.B(b9==null?"active":b9).toLowerCase()
if(l>0&&!J.p(k,"voided")){b9=$.e
b5=(b9==null?$.e=$.F():b9).D("[DEFAULT]")
A.C(b5,b4,!0)
A.aDN(o,A.a_(new A.E(b5)),c9,l,1,J.o(p,"createdAt"))}j=d5.h(0,"linkedPayments")
if(y.j.b(j))for(b4=J.bF(j);b4.F();){i=b4.ga1()
if(!b0.b(i))continue
h=A.d2(i,b1,b2)
b9=J.o(h,"id")
g=J.B(b9==null?"":b9)
b9=J.aa(g)
c1=$.e
if(b9!==0){b5=(c1==null?$.e=$.F():c1).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
c2=A.a_(new A.E(b5)).m("libraries").v(c9).m("payments").v(g)}else{b5=(c1==null?$.e=$.F():c1).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
c2=A.a_(new A.E(b5)).m("libraries").v(c9).m("payments").h1()}f=c2
J.N(h,"id",C.h.gak(f.a.b.a))
J.N(h,"aggregateSyncedByClient",!0)
o.hA(f,h,A.cS(!0),b8)}}x=J.p(r,"payment")?13:14
break
case 13:b0=A.bc(J.o(p,"amount"))
if(b0==null)b0=null
if(b0==null){b0=A.bc(d5.h(0,"amount"))
if(b0==null)b0=null
l=b0}else l=b0
e=l==null?0:l
b0=J.o(p,"studentId")
d=A.Q(b0==null?d5.h(0,"studentId"):b0)
b0=J.o(p,"status")
if(b0==null)b0=d5.h(0,"status")
a0=J.B(b0==null?"":b0).toLowerCase()
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.N(p,"aggregateSyncedByClient",!0)
o.hA(n,p,A.cS(!0),b8)
b0=$.e
b5=(b0==null?$.e=$.F():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
b0=A.a_(new A.E(b5))
b2=J.o(p,"date")
if(b2==null)b2=J.o(p,"createdAt")
A.aDN(o,b0,c9,e,1,b2)}u=16
b0=$.e
b5=(b0==null?$.e=$.F():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
a1=A.a_(new A.E(b5)).m("libraries").v(c9).m("receipts")
x=19
return A.d(J.aq6(a1,"paymentId",d4).W(),$async$x0)
case 19:a2=d7
for(b0=a2.ga2(),b2=b0.length,b4=y.K,c3=0;c3<b0.length;b0.length===b2||(0,A.Z)(b0),++c3){a3=b0[c3]
b9=a3.gbP()
c1=$.aG()
c4=c1.aA()
c5=c1.aA()
c1=c1.a8()
o.ew(b9,A.K(["status","active","isDeleted",!1,"deletedAt",new A.a6(c4,c4),"voidReason",new A.a6(c5,c5),"updatedAt",new A.a6(c1,c1)],b1,b4),b8)}b0=J.o(p,"receiptId")
a4=J.B(b0==null?"":b0)
x=J.aa(a4)!==0?20:21
break
case 20:x=22
return A.d(a1.v(a4).W(),$async$x0)
case 22:a5=d7
if(a5.gaU()){b0=a5.gbP()
b2=$.aG()
b9=b2.aA()
c1=b2.aA()
b2=b2.a8()
o.ew(b0,A.K(["status","active","isDeleted",!1,"deletedAt",new A.a6(b9,b9),"voidReason",new A.a6(c1,c1),"updatedAt",new A.a6(b2,b2)],b1,b4),b8)}case 21:u=10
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
b0=$.e
b5=(b0==null?$.e=$.F():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=29
return A.d(A.a_(new A.E(b5)).m("libraries").v(c9).m("students").v(d).W(),$async$x0)
case 29:a6=d7
if(a6.gaU()){b0=a6.G()
b0=A.bc(b0==null?null:b0.h(0,"pendingDueBalance"))
c7=b0==null?null:b0
a7=c7==null?0:c7
a8=C.l.a4(a7-e,0,1/0)
b0=a6.gbP()
b2=$.aG().a8()
o.ew(b0,A.K(["pendingDueBalance",a8,"updatedAt",new A.a6(b2,b2)],b1,y.K),b8)}u=10
x=28
break
case 26:u=25
d1=t.pop()
x=28
break
case 25:x=10
break
case 28:case 24:case 14:x=30
return A.d(o.b.es(),$async$x0)
case 30:u=32
b0=$.e
b5=(b0==null?$.e=$.F():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=35
return A.d(A.a_(new A.E(b5)).m("recycle_bin").v(d4).a.aA(),$async$x0)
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
if(b0!=null)b0.K(y.q).f.a0(A.aK(null,null,null,C.X,C.aa,C.y,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null,null),null,C.H,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
d3=t.pop()
a9=A.ac(d3)
b0=s.c
if(b0!=null)A.cq(b0,a9,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$x0,w)},
aIu(d,e,f,g){var x=null
return A.bz(x,x,!0,x,new B.cI6(new A.ax(C.at,$.ay()),f,g,e),d,x,!0,!0,y.y)},
JL(d){return this.bhl(d)},
bhl(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$JL=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gN().E($.aA(),y.T)
k=l==null?"":l
if(J.aa(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aIu(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$JL)
case 3:if(f!==!0){x=1
break}u=5
p=$.e
o=(p==null?$.e=$.F():p).D("[DEFAULT]")
p=$.a5()
A.C(o,p,!0)
n=A.a_(new A.E(o))
r=A.fa(n,n.gdj().eM())
n=$.e
o=(n==null?$.e=$.F():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a_(new A.E(o)).m("libraries").v(k).m("recycle_bin").v(d)
r.b.ks(n.gbZ())
n=$.e
o=(n==null?$.e=$.F():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a_(new A.E(o)).m("libraries").v(k).m("plans").v(d)
r.b.ks(n.gbZ())
x=8
return A.d(r.b.es(),$async$JL)
case 8:u=10
n=$.e
o=(n==null?$.e=$.F():n).D("[DEFAULT]")
A.C(o,p,!0)
x=13
return A.d(A.a_(new A.E(o)).m("recycle_bin").v(d).a.aA(),$async$JL)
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
if(p!=null)p.K(y.q).f.a0(D.cQK)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.ac(i)
p=s.c
if(p!=null)A.T_(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$JL,w)},
z5(d){return this.bj2(d)},
bj2(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$z5=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aIu(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$z5)
case 3:if(a4!==!0){x=1
break}u=5
d=$.e
i=(d==null?$.e=$.F():d).D("[DEFAULT]")
d=$.a5()
A.C(i,d,!0)
x=8
return A.d(A.a_(new A.E(i)).m("libraries").v(a2).m("recycle_bin").W(),$async$z5)
case 8:r=a4
h=$.e
i=(h==null?$.e=$.F():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a_(new A.E(i))
q=A.fa(d,d.gdj().eM())
for(d=r.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){p=d[g]
f=p.gbP()
q.b.ks(f.gbZ())}d=$.e
i=(d==null?$.e=$.F():d).D("[DEFAULT]")
A.C(i,$.a5(),!0)
x=9
return A.d(A.a_(new A.E(i)).m("libraries").v(a2).m("plans").W(),$async$z5)
case 9:o=a4
for(d=o.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){n=d[g]
if(n.G().h(0,"deletedAt")!=null){f=n.gbP()
q.b.ks(f.gbZ())}}x=10
return A.d(q.b.es(),$async$z5)
case 10:u=12
d=$.e
i=(d==null?$.e=$.F():d).D("[DEFAULT]")
d=$.a5()
A.C(i,d,!0)
x=15
return A.d(A.a_(new A.E(i)).m("recycle_bin").b6(0,"libraryId",a2).W(),$async$z5)
case 15:m=a4
h=$.e
i=(h==null?$.e=$.F():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a_(new A.E(i))
l=A.fa(d,d.gdj().eM())
for(d=m.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){k=d[g]
f=k.gbP()
l.b.ks(f.gbZ())}x=16
return A.d(l.b.es(),$async$z5)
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
if(d!=null)d.K(y.q).f.a0(D.cRB)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.ac(a1)
d=s.c
if(d!=null)A.cq(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$z5,w)},
R(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="Recycle Bin",l="[DEFAULT]",k="libraries",j="recycle_bin",i=o.gN().a_($.aA(),y.T)
if(i==null)i=""
if(i.length===0){x=A.aO(n,n,n,C.c_,n,n,new B.cIm(d),n,n,n,"Back",n)
w=A.aJ(d,C.ag,y.J)
w=w==null?n:w.gWF()
return A.hz(!1,A.ck(A.cO(n,n,n,!0,!0,n,n,1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,A.iD(C.a1,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cx),n,n,n,1,n,!0),n,E.Vp,n,!1,n,n),new B.cIn(d),y.K)}x=$.e
v=(x==null?$.e=$.F():x).D(l)
x=$.a5()
A.C(v,x,!0)
u=A.a_(new A.E(v)).m(k).v(i).m(j).df()
w=$.e
v=(w==null?$.e=$.F():w).D(l)
A.C(v,x,!0)
t=A.a_(new A.E(v)).m(k).v(i).m("plans").df()
w=$.e
v=(w==null?$.e=$.F():w).D(l)
A.C(v,x,!0)
s=A.a_(new A.E(v)).m(j).b6(0,"libraryId",i).df().ii(new B.cIo())
x=A.aO(n,n,n,C.c_,n,n,new B.cIp(d),n,n,n,"Back",n)
w=A.aJ(d,C.ag,y.J)
w=w==null?n:w.gWF()
w=A.iD(C.a1,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cx)
r=A.a([A.dQ(D.b01,D.dqI,new B.cIq(o,i),n)],y.p)
q=o.x
p=A.ae(q).i("U<1,hB>")
q=A.X(new A.U(q,new B.cIr(),p),p.i("aE.E"))
return A.hz(!1,A.a4G(A.ck(A.cO(r,n,n,!0,!0,n,A.t8(n,n,n,2,!0,n,n,n,new B.cIs(o),n,C.ln,q,n,n),1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,w,n,n,n,1,n,!0),n,A.fX(new B.cIt(o,t,s),n,u,y.C),n,!1,n,n),0,6),new B.cIu(d),y.K)}}
var z=a.updateTypes(["a9(wH)","L(wH,wH)"])
B.cI0.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.q(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x,x)
return A.bR(A.a([A.b4(C.aY,x,x,x,new B.cHZ(d),x,x),A.c2(D.d5k,new B.cI_(d),x)],y.p),x,x,w,x,x,x,x,D.cKj,x)},
$S:6}
B.cHZ.prototype={
$0(){A.a4(this.a,!1).P(!1)
return null},
$S:0}
B.cI_.prototype={
$0(){A.a4(this.a,!1).P(!0)
return null},
$S:0}
B.cI6.prototype={
$1(d){var x=this
return new A.f9(new B.cI5(x.a,x.b,x.c,x.d,d),null)},
$S:16}
B.cI5.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.c.n(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,t,C.bD,t,t,t),o=y.p
s=A.y(A.a([A.c(u.d,t,t,t,t,t,t,t,t,t),C.Q,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,t,A.A(t,t,A.I(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.W,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.N,A.bo(t,C.a7,!0,t,!0,C.y,t,A.bq(),s,t,t,t,t,t,2,A.c4(t,C.S,t,C.cA,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.F,!0,t,!0,t,!1,t,C.an,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cI2(e),t,t,t,!1,t,t,!1,t,!0,t,C.a5,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.M,t,C.P,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.o)
x=u.e
w=A.b4(C.aY,t,t,t,new B.cI3(x),t,t)
v=A.b0(C.a4,t,t,t,t,t,t,t,t)
return A.bR(A.a([w,A.c2(D.dqe,r.toUpperCase()===q?new B.cI4(x):t,v)],o),t,t,s,t,D.aYh,t,t,p,t)},
$S:30}
B.cI2.prototype={
$1(d){return this.a.$1(new B.cI1())},
$S:7}
B.cI1.prototype={
$0(){},
$S:0}
B.cI3.prototype={
$0(){A.a4(this.a,!1).P(!1)
return null},
$S:0}
B.cI4.prototype={
$0(){A.a4(this.a,!1).P(!0)
return null},
$S:0}
B.cIn.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ah(x).c
w===$&&A.b()
if(w.dW())A.ah(x).P(null)
else A.ah(x).b8("/admin/home",null)},
$S:31}
B.cIm.prototype={
$0(){var x=this.a,w=A.ah(x).c
w===$&&A.b()
return w.dW()?A.ah(x).P(null):A.ah(x).b8("/admin/home",null)},
$S:0}
B.cIo.prototype={
$1(d){A.fc().$1("Global bin query note: "+A.q(d))},
$S:4}
B.cIu.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ah(x).c
w===$&&A.b()
if(w.dW())A.ah(x).P(null)
else A.ah(x).b8("/admin/home",null)},
$S:31}
B.cIp.prototype={
$0(){var x=this.a,w=A.ah(x).c
w===$&&A.b()
return w.dW()?A.ah(x).P(null):A.ah(x).b8("/admin/home",null)},
$S:0}
B.cIq.prototype={
$0(){return this.a.z5(this.b)},
$S:0}
B.cIs.prototype={
$1(d){var x=this.a
x.q(new B.cIl(x,d))},
$S:25}
B.cIl.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.cIr.prototype={
$1(d){return A.n_(null,null,d)},
$S:1970}
B.cIt.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aD(new A.P(C.bu,A.y(A.a([D.b23,C.E,A.c(A.iN(w,x),x,x,x,x,x,C.Hd,C.am,x,x)],y.p),C.k,x,C.f,C.C,0,C.o),x),x,x)
return A.fX(new B.cIk(this.a,this.c,e),x,this.b,y.C)},
$S:70}
B.cIk.prototype={
$2(d,e){return A.fX(new B.cIj(this.a,this.c,e),null,this.b,y.C)},
$S:355}
B.cIj.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.f6&&e.b==null)return C.bj
x=y.N
w=A.J(x,y.v)
e=e.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ic(0,x,t)
o=A.pB(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gab(),new B.wH(r.gab(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
m=r.G()
if(m.h(0,"deletedAt")!=null&&!w.ap(r.gab())){t=A.pB(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.gab())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.gab(),new B.wH(r.gab(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
if(!w.ap(r.gab())){q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ic(0,x,t)
o=A.pB(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gab(),new B.wH(r.gab(),p.toLowerCase(),n))}}e=w.$ti.i("d1<2>")
l=A.X(new A.d1(w,e),e.i("O.E"))
C.h.dz(l,new B.cIa())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.ae(l).i("al<1>")
k=A.X(new A.al(l,new B.cIb(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.ae(l).i("al<1>")
k=A.X(new A.al(l,new B.cIc(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.ae(l).i("al<1>")
k=A.X(new A.al(l,new B.cId(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.ae(l).i("al<1>")
k=A.X(new A.al(l,new B.cIe(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.ae(l).i("al<1>")
k=A.X(new A.al(l,new B.cIf(),x),x.i("O.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.zA(C.jS,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.kQ(A.lU(j,new B.cIg(f,e),x,C.i3,j,new B.cIh(),!1),new B.cIi(e))},
$S:70}
B.cIa.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.dZ)x=A.fh(t.gbq())
else x=typeof t=="string"?A.dO(t):null
if(s instanceof A.dZ)w=A.fh(s.gbq())
else w=typeof s=="string"?A.dO(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bg(0,x)},
$S:z+1}
B.cIb.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cIc.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cId.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cIe.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cIf.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cIi.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.q(new B.cI7())
x=2
return A.d(A.h5(C.p8,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.cI7.prototype={
$0(){},
$S:0}
B.cIh.prototype={
$2(d,e){return C.c3},
$S:94}
B.cIg.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.q(w==null?a1.a:w)}w=A.bc(a2.h(0,"amount"))
w=w==null?f:C.l.O(w,0)
w=A.q(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.q(v==null?"Cash":v)
t=C.cZ
s=C.bm
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.bc(a2.h(0,"amount"))
w=w==null?f:C.l.O(w,0)
x="Payment: \u20b9"+A.q(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.q(w==null?"Cash":w)
t=C.iz
s=C.X
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.q(a2.h(0,"price"))
v=A.q(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.q(r==null?"months":r)
t=C.mN
s=C.eV
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.q(w==null?"Configured":w)+" seats"
t=C.rq
s=C.cn
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hL
s=C.eW
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.f_(q)?"Phone: "+A.q(q):""
u=w+(J.f_(p)?" \u2022 Seat: "+A.q(p):"")
t=C.fq
s=C.bw
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.dZ?A.fh(o.gbq()):f
if(typeof o=="string")l=A.dO(o)
if(l!=null){n=A.aB("dd MMM yyyy",f).a3(l)
m=C.j.a4(30-C.j.ad(new A.ad(Date.now(),0,!1).ci(l).a,864e8),0,30)}}w=A.di(s.k(0.12),f,A.Y(t,s,f,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,f,C.dT,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,f,C.kK,f,f,f))
k.push(C.de)
j=s.k(0.15)
i=A.i(4)
i=A.a([A.t(f,A.c(a3.toUpperCase(),f,f,f,f,f,A.A(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(j,f,f,i,f,f,C.p),f,f,f,f,C.by,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,f,C.kL,f,f,f))
i.push(C.ck)
j=m<=5
h=j?C.oZ:C.f3
g=A.i(4)
i.push(A.t(f,A.c(""+m+" days left",f,f,f,f,f,A.A(f,f,j?C.fx:C.bc,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(h,f,f,g,f,f,C.p),f,f,f,f,C.by,f,f,f))
k.push(A.r(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.bZ(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.y(k,C.x,f,C.f,C.i,0,C.o),f,f,v,f,A.r(A.a([A.aO(f,f,f,C.a0p,f,f,new B.cI8(i,a1,a2),f,f,f,"Restore "+a3,f),A.aO(f,f,f,C.a1x,f,f,new B.cI9(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:92}
B.cI8.prototype={
$0(){return this.a.x0(this.b.a,this.c)},
$S:0}
B.cI9.prototype={
$0(){return this.a.JL(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.wH,A.a3)
x(B.IE,A.rv)
x(B.aTk,A.qk)
w(A.nW,[B.cI0,B.cI6,B.cI2,B.cIo,B.cIs,B.cIr,B.cIb,B.cIc,B.cId,B.cIe,B.cIf])
w(A.rt,[B.cHZ,B.cI_,B.cI1,B.cI3,B.cI4,B.cIm,B.cIp,B.cIq,B.cIl,B.cIi,B.cI7,B.cI8,B.cI9])
w(A.ru,[B.cI5,B.cIn,B.cIu,B.cIt,B.cIk,B.cIj,B.cIa,B.cIh,B.cIg])})()
A.Bi(b.typeUniverse,JSON.parse('{"IE":{"ak":[],"v":[]},"aTk":{"am":["IE"]}}'))
var y=(function rtii(){var x=A.aC
return{J:x("ow"),s:x("a7<f>"),p:x("a7<v>"),j:x("T<@>"),P:x("ab<f,@>"),f:x("ab<@,@>"),K:x("a3"),C:x("cY<ab<f,@>>"),N:x("f"),v:x("wH"),q:x("rc"),y:x("a9"),z:x("@"),T:x("f?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aYh=new A.z(C.cH,36,C.a4,null,null,null)
D.b01=new A.z(C.Cd,null,C.a4,null,null,null)
D.b23=new A.z(C.iy,48,C.a4,null,null,null)
D.aXi=new A.z(C.cH,null,C.bm,null,null,null)
D.ddQ=new A.h("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.c6w=x([D.aXi,C.D,D.ddQ],y.p)
D.cKj=new A.c8(C.aj,C.f,C.i,C.k,null,C.o,null,0,D.c6w,null)
D.dlb=new A.h("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cQK=new A.bJ(D.dlb,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d44=new A.h("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cRB=new A.bJ(D.d44,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d5k=new A.h("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.dqe=new A.h("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.dqI=new A.h("Empty All",null,C.j3,null,null,null,null,null,null,null,null)})()};
(a=>{a["VdhiyZcczFQIFgc1HMjGvtVkzWA="]=a.current})($__dart_deferred_initializers__);