((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
eau(){return new B.Ik(null)},
wl:function wl(d,e,f){this.a=d
this.b=e
this.c=f},
Ik:function Ik(d){this.a=d},
aSv:function aSv(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
cEK:function cEK(d,e){this.a=d
this.b=e},
cEI:function cEI(d){this.a=d},
cEJ:function cEJ(d){this.a=d},
cEQ:function cEQ(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cEP:function cEP(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cEM:function cEM(d){this.a=d},
cEL:function cEL(){},
cEN:function cEN(d){this.a=d},
cEO:function cEO(d){this.a=d},
cF6:function cF6(d){this.a=d},
cF5:function cF5(d){this.a=d},
cF7:function cF7(){},
cFd:function cFd(d){this.a=d},
cF8:function cF8(d){this.a=d},
cF9:function cF9(d,e){this.a=d
this.b=e},
cFb:function cFb(d){this.a=d},
cF4:function cF4(d,e){this.a=d
this.b=e},
cFa:function cFa(){},
cFc:function cFc(d,e,f){this.a=d
this.b=e
this.c=f},
cF3:function cF3(d,e,f){this.a=d
this.b=e
this.c=f},
cF2:function cF2(d,e,f){this.a=d
this.b=e
this.c=f},
cEU:function cEU(){},
cEV:function cEV(){},
cEW:function cEW(){},
cEX:function cEX(){},
cEY:function cEY(){},
cEZ:function cEZ(){},
cF1:function cF1(d){this.a=d},
cER:function cER(){},
cF0:function cF0(){},
cF_:function cF_(d,e){this.a=d
this.b=e},
cES:function cES(d,e,f){this.a=d
this.b=e
this.c=f},
cET:function cET(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[18]
B=a.updateHolder(c[13],B)
D=c[23]
B.wl.prototype={
G(){return this.c.$0()},
ga9(){return this.a}}
B.Ik.prototype={
ab(){return new B.aSv(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aSv.prototype={
wZ(d,e){return this.bBr(d,e)},
bBr(d4,d5){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
var $async$wZ=A.j(function(d6,d7){if(d6===1){t.push(d7)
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
p=A.d1(b0.b(d5.h(0,"originalData"))?A.d1(b0.a(d5.h(0,"originalData")),b1,b2):A.d1(d5,b1,b2),b1,b2)
J.eX(p,"deletedAt")
J.eX(p,"type")
J.eX(p,"libraryId")
J.eX(p,"displayName")
J.eX(p,"expiresAt")
J.eX(p,"deletedBy")
J.eX(p,"originalData")
J.eX(p,"linkedPayments")
if(J.p(r,"plan"))J.O(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:b3=A.bd(J.o(p,"seatId"))
b4=$.f
b5=(b4==null?$.f=$.K():b4).D("[DEFAULT]")
A.C(b5,$.a6(),!0)
x=5
return A.d(A.a2(new A.J(b5)).m("libraries").v(c9).m("students").bd(0,"seatId",b3).bd(0,"membershipStatus","active").Y(),$async$wZ)
case 5:b6=d7
x=b6.ga2().length!==0?6:7
break
case 6:b7=C.h.ga7(b6.ga2()).G().h(0,"name")
if(b7==null)b7="another student"
b4=s.c
if(b4==null){x=1
break}x=8
return A.d(A.bA(null,null,!0,null,new B.cEK(b3,b7),b4,null,!0,!0,y.y),$async$wZ)
case 8:if(d7!==!0){x=1
break}J.O(p,"seatId",null)
case 7:case 4:u=10
b4=$.f
b5=(b4==null?$.f=$.K():b4).D("[DEFAULT]")
b4=$.a6()
A.C(b5,b4,!0)
b8=A.a2(new A.J(b5))
o=A.ft(b8,b8.ge0().eX())
b8=$.f
b5=(b8==null?$.f=$.K():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
n=A.a2(new A.J(b5)).m("libraries").v(c9).m(q).v(d4)
b8=$.f
b5=(b8==null?$.f=$.K():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
m=A.a2(new A.J(b5)).m("libraries").v(c9).m("recycle_bin").v(d4)
b8=y.P
o.j1(n,p,A.dh(!0),b8)
o.b.kq(m.gc1())
if(J.p(r,"receipt")){b9=A.aW(d5.h(0,"amount"))
c0=b9==null?null:b9
l=c0==null?0:c0
b9=J.o(p,"status")
k=J.B(b9==null?"active":b9).toLowerCase()
if(l>0&&!J.p(k,"voided")){b9=$.f
b5=(b9==null?$.f=$.K():b9).D("[DEFAULT]")
A.C(b5,b4,!0)
A.aD3(o,A.a2(new A.J(b5)),c9,l,1,J.o(p,"createdAt"))}j=d5.h(0,"linkedPayments")
if(y.j.b(j))for(b4=J.bB(j);b4.F();){i=b4.gZ()
if(!b0.b(i))continue
h=A.d1(i,b1,b2)
b9=J.o(h,"id")
g=J.B(b9==null?"":b9)
b9=J.a9(g)
c1=$.f
if(b9!==0){b5=(c1==null?$.f=$.K():c1).D("[DEFAULT]")
A.C(b5,$.a6(),!0)
c2=A.a2(new A.J(b5)).m("libraries").v(c9).m("payments").v(g)}else{b5=(c1==null?$.f=$.K():c1).D("[DEFAULT]")
A.C(b5,$.a6(),!0)
c2=A.a2(new A.J(b5)).m("libraries").v(c9).m("payments").hq()}f=c2
J.O(h,"id",C.h.gal(f.a.b.a))
J.O(h,"aggregateSyncedByClient",!0)
o.j1(f,h,A.dh(!0),b8)}}x=J.p(r,"payment")?13:14
break
case 13:b0=A.aW(J.o(p,"amount"))
if(b0==null)b0=null
if(b0==null){b0=A.aW(d5.h(0,"amount"))
if(b0==null)b0=null
l=b0}else l=b0
e=l==null?0:l
b0=J.o(p,"studentId")
d=A.E(b0==null?d5.h(0,"studentId"):b0)
b0=J.o(p,"status")
if(b0==null)b0=d5.h(0,"status")
a0=J.B(b0==null?"":b0).toLowerCase()
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.O(p,"aggregateSyncedByClient",!0)
o.j1(n,p,A.dh(!0),b8)
b0=$.f
b5=(b0==null?$.f=$.K():b0).D("[DEFAULT]")
A.C(b5,$.a6(),!0)
b0=A.a2(new A.J(b5))
b2=J.o(p,"date")
if(b2==null)b2=J.o(p,"createdAt")
A.aD3(o,b0,c9,e,1,b2)}u=16
b0=$.f
b5=(b0==null?$.f=$.K():b0).D("[DEFAULT]")
A.C(b5,$.a6(),!0)
a1=A.a2(new A.J(b5)).m("libraries").v(c9).m("receipts")
x=19
return A.d(J.apn(a1,"paymentId",d4).Y(),$async$wZ)
case 19:a2=d7
for(b0=a2.ga2(),b2=b0.length,b4=y.K,c3=0;c3<b0.length;b0.length===b2||(0,A.Z)(b0),++c3){a3=b0[c3]
b9=a3.gbV()
c1=$.aO()
c4=c1.aE()
c5=c1.aE()
c1=c1.ac()
o.eC(b9,A.N(["status","active","isDeleted",!1,"deletedAt",new A.aa(c4,c4),"voidReason",new A.aa(c5,c5),"updatedAt",new A.aa(c1,c1)],b1,b4),b8)}b0=J.o(p,"receiptId")
a4=J.B(b0==null?"":b0)
x=J.a9(a4)!==0?20:21
break
case 20:x=22
return A.d(a1.v(a4).Y(),$async$wZ)
case 22:a5=d7
if(a5.gaT()){b0=a5.gbV()
b2=$.aO()
b9=b2.aE()
c1=b2.aE()
b2=b2.ac()
o.eC(b0,A.N(["status","active","isDeleted",!1,"deletedAt",new A.aa(b9,b9),"voidReason",new A.aa(c1,c1),"updatedAt",new A.aa(b2,b2)],b1,b4),b8)}case 21:u=10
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
b5=(b0==null?$.f=$.K():b0).D("[DEFAULT]")
A.C(b5,$.a6(),!0)
x=29
return A.d(A.a2(new A.J(b5)).m("libraries").v(c9).m("students").v(d).Y(),$async$wZ)
case 29:a6=d7
if(a6.gaT()){b0=a6.G()
b0=A.aW(b0==null?null:b0.h(0,"pendingDueBalance"))
c7=b0==null?null:b0
a7=c7==null?0:c7
a8=C.l.a6(a7-e,0,1/0)
b0=a6.gbV()
b2=$.aO().ac()
o.eC(b0,A.N(["pendingDueBalance",a8,"updatedAt",new A.aa(b2,b2)],b1,y.K),b8)}u=10
x=28
break
case 26:u=25
d1=t.pop()
x=28
break
case 25:x=10
break
case 28:case 24:case 14:x=30
return A.d(o.b.eI(),$async$wZ)
case 30:u=32
b0=$.f
b5=(b0==null?$.f=$.K():b0).D("[DEFAULT]")
A.C(b5,$.a6(),!0)
x=35
return A.d(A.a2(new A.J(b5)).m("recycle_bin").v(d4).a.aE(),$async$wZ)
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
if(b0!=null)b0.K(y.q).f.a1(A.aR(null,null,null,C.W,C.a6,C.y,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null,null),null,C.K,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
d3=t.pop()
a9=A.ad(d3)
b0=s.c
if(b0!=null)A.cp(b0,a9,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$wZ,w)},
aIg(d,e,f,g){var x=null
return A.bA(x,x,!0,x,new B.cEQ(new A.ay(C.au,$.ax()),f,g,e),d,x,!0,!0,y.y)},
JD(d){return this.bgX(d)},
bgX(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$JD=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gO().E($.aA(),y.T)
k=l==null?"":l
if(J.a9(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aIg(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$JD)
case 3:if(f!==!0){x=1
break}u=5
p=$.f
o=(p==null?$.f=$.K():p).D("[DEFAULT]")
p=$.a6()
A.C(o,p,!0)
n=A.a2(new A.J(o))
r=A.ft(n,n.ge0().eX())
n=$.f
o=(n==null?$.f=$.K():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a2(new A.J(o)).m("libraries").v(k).m("recycle_bin").v(d)
r.b.kq(n.gc1())
n=$.f
o=(n==null?$.f=$.K():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a2(new A.J(o)).m("libraries").v(k).m("plans").v(d)
r.b.kq(n.gc1())
x=8
return A.d(r.b.eI(),$async$JD)
case 8:u=10
n=$.f
o=(n==null?$.f=$.K():n).D("[DEFAULT]")
A.C(o,p,!0)
x=13
return A.d(A.a2(new A.J(o)).m("recycle_bin").v(d).a.aE(),$async$JD)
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
if(p!=null)p.K(y.q).f.a1(D.cNJ)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.ad(i)
p=s.c
if(p!=null)A.Sx(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$JD,w)},
z3(d){return this.biE(d)},
biE(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$z3=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aIg(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$z3)
case 3:if(a4!==!0){x=1
break}u=5
d=$.f
i=(d==null?$.f=$.K():d).D("[DEFAULT]")
d=$.a6()
A.C(i,d,!0)
x=8
return A.d(A.a2(new A.J(i)).m("libraries").v(a2).m("recycle_bin").Y(),$async$z3)
case 8:r=a4
h=$.f
i=(h==null?$.f=$.K():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a2(new A.J(i))
q=A.ft(d,d.ge0().eX())
for(d=r.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){p=d[g]
f=p.gbV()
q.b.kq(f.gc1())}d=$.f
i=(d==null?$.f=$.K():d).D("[DEFAULT]")
A.C(i,$.a6(),!0)
x=9
return A.d(A.a2(new A.J(i)).m("libraries").v(a2).m("plans").Y(),$async$z3)
case 9:o=a4
for(d=o.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){n=d[g]
if(n.G().h(0,"deletedAt")!=null){f=n.gbV()
q.b.kq(f.gc1())}}x=10
return A.d(q.b.eI(),$async$z3)
case 10:u=12
d=$.f
i=(d==null?$.f=$.K():d).D("[DEFAULT]")
d=$.a6()
A.C(i,d,!0)
x=15
return A.d(A.a2(new A.J(i)).m("recycle_bin").bd(0,"libraryId",a2).Y(),$async$z3)
case 15:m=a4
h=$.f
i=(h==null?$.f=$.K():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a2(new A.J(i))
l=A.ft(d,d.ge0().eX())
for(d=m.ga2(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){k=d[g]
f=k.gbV()
l.b.kq(f.gc1())}x=16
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
if(d!=null)d.K(y.q).f.a1(D.cOx)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.ad(a1)
d=s.c
if(d!=null)A.cp(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$z3,w)},
S(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="Recycle Bin",l="[DEFAULT]",k="libraries",j="recycle_bin",i=o.gO().a0($.aA(),y.T)
if(i==null)i=""
if(i.length===0){x=A.aL(n,n,n,C.bQ,n,n,new B.cF5(d),n,n,n,"Back",n)
w=A.aE(d,C.ac,y.J)
w=w==null?n:w.gWl()
return A.hj(!1,A.cm(A.cH(n,n,n,!0,!0,n,n,1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,A.ii(C.a2,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.ct),n,n,n,1,n,!0),n,E.US,n,!1,n,n),new B.cF6(d),y.K)}x=$.f
v=(x==null?$.f=$.K():x).D(l)
x=$.a6()
A.C(v,x,!0)
u=A.a2(new A.J(v)).m(k).v(i).m(j).dR()
w=$.f
v=(w==null?$.f=$.K():w).D(l)
A.C(v,x,!0)
t=A.a2(new A.J(v)).m(k).v(i).m("plans").dR()
w=$.f
v=(w==null?$.f=$.K():w).D(l)
A.C(v,x,!0)
s=A.a2(new A.J(v)).m(j).bd(0,"libraryId",i).dR().iu(new B.cF7())
x=A.aL(n,n,n,C.bQ,n,n,new B.cF8(d),n,n,n,"Back",n)
w=A.aE(d,C.ac,y.J)
w=w==null?n:w.gWl()
w=A.ii(C.a2,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.ct)
r=A.a([A.dT(D.aZp,D.dmc,new B.cF9(o,i),n)],y.p)
q=o.x
p=A.af(q).i("V<1,jW>")
q=A.Y(new A.V(q,new B.cFa(),p),p.i("aJ.E"))
return A.hj(!1,A.au9(A.cm(A.cH(r,n,n,!0,!0,n,A.y3(n,n,n,2,!0,n,n,n,new B.cFb(o),n,C.lh,q,n,n),1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,w,n,n,n,1,n,!0),n,A.h8(new B.cFc(o,t,s),n,u,y.C),n,!1,n,n),0,6),new B.cFd(d),y.K)}}
var z=a.updateTypes(["a8(wl)","L(wl,wl)"])
B.cEK.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.q(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x,x)
return A.bV(A.a([A.ba(C.aY,x,x,x,new B.cEI(d),x,x),A.c9(D.d1L,new B.cEJ(d),x)],y.p),x,x,w,x,x,x,x,D.cHB,x)},
$S:6}
B.cEI.prototype={
$0(){A.a4(this.a,!1).P(!1)
return null},
$S:0}
B.cEJ.prototype={
$0(){A.a4(this.a,!1).P(!0)
return null},
$S:0}
B.cEQ.prototype={
$1(d){var x=this
return new A.f3(new B.cEP(x.a,x.b,x.c,x.d,d),null)},
$S:16}
B.cEP.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.d.n(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,t,C.bS,t,t,t),o=y.p
s=A.y(A.a([A.c(u.d,t,t,t,t,t,t,t,t,t),C.Q,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,t,A.z(t,t,A.G(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.X,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.M,A.bF(t,C.ae,!0,t,!0,C.y,t,A.bH(),s,t,t,t,t,t,2,A.c7(t,C.T,t,C.cz,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.G,!0,t,!0,t,!1,t,C.as,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cEM(e),t,t,t,!1,t,t,!1,t,!0,t,C.aa,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.N,t,C.P,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.o)
x=u.e
w=A.ba(C.aY,t,t,t,new B.cEN(x),t,t)
v=A.b2(C.a5,t,t,t,t,t,t,t,t)
return A.bV(A.a([w,A.c9(D.dlJ,r.toUpperCase()===q?new B.cEO(x):t,v)],o),t,t,s,t,D.aWM,t,t,p,t)},
$S:30}
B.cEM.prototype={
$1(d){return this.a.$1(new B.cEL())},
$S:7}
B.cEL.prototype={
$0(){},
$S:0}
B.cEN.prototype={
$0(){A.a4(this.a,!1).P(!1)
return null},
$S:0}
B.cEO.prototype={
$0(){A.a4(this.a,!1).P(!0)
return null},
$S:0}
B.cF6.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ag(x).c
w===$&&A.b()
if(w.du())A.ag(x).P(null)
else A.ag(x).b9("/admin/home",null)},
$S:29}
B.cF5.prototype={
$0(){var x=this.a,w=A.ag(x).c
w===$&&A.b()
return w.du()?A.ag(x).P(null):A.ag(x).b9("/admin/home",null)},
$S:0}
B.cF7.prototype={
$1(d){A.f5().$1("Global bin query note: "+A.q(d))},
$S:4}
B.cFd.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ag(x).c
w===$&&A.b()
if(w.du())A.ag(x).P(null)
else A.ag(x).b9("/admin/home",null)},
$S:29}
B.cF8.prototype={
$0(){var x=this.a,w=A.ag(x).c
w===$&&A.b()
return w.du()?A.ag(x).P(null):A.ag(x).b9("/admin/home",null)},
$S:0}
B.cF9.prototype={
$0(){return this.a.z3(this.b)},
$S:0}
B.cFb.prototype={
$1(d){var x=this.a
x.t(new B.cF4(x,d))},
$S:28}
B.cF4.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.cFa.prototype={
$1(d){return A.mQ(null,null,d)},
$S:1943}
B.cFc.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aF(new A.Q(C.bs,A.y(A.a([D.b0k,C.E,A.c(A.iE(w,x),x,x,x,x,x,C.H1,C.al,x,x)],y.p),C.k,x,C.f,C.C,0,C.o),x),x,x)
return A.h8(new B.cF3(this.a,this.c,e),x,this.b,y.C)},
$S:95}
B.cF3.prototype={
$2(d,e){return A.h8(new B.cF2(this.a,this.c,e),null,this.b,y.C)},
$S:365}
B.cF2.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.fi&&e.b==null)return C.bk
x=y.N
w=A.I(x,y.v)
e=e.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ia(0,x,t)
o=A.qv(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.ga9(),new B.wl(r.ga9(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
m=r.G()
if(m.h(0,"deletedAt")!=null&&!w.aq(r.ga9())){t=A.qv(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.ga9())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.ga9(),new B.wl(r.ga9(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga2(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
if(!w.aq(r.ga9())){q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ia(0,x,t)
o=A.qv(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.ga9(),new B.wl(r.ga9(),p.toLowerCase(),n))}}e=w.$ti.i("cZ<2>")
l=A.Y(new A.cZ(w,e),e.i("P.E"))
C.h.dS(l,new B.cEU())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.af(l).i("ao<1>")
k=A.Y(new A.ao(l,new B.cEV(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.af(l).i("ao<1>")
k=A.Y(new A.ao(l,new B.cEW(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.af(l).i("ao<1>")
k=A.Y(new A.ao(l,new B.cEX(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.af(l).i("ao<1>")
k=A.Y(new A.ao(l,new B.cEY(),x),x.i("P.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.af(l).i("ao<1>")
k=A.Y(new A.ao(l,new B.cEZ(),x),x.i("P.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.zj(C.jO,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.kI(A.lM(j,new B.cF_(f,e),x,C.hW,j,new B.cF0(),!1),new B.cF1(e))},
$S:95}
B.cEU.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.dM)x=A.eE(t.gbm())
else x=typeof t=="string"?A.ds(t):null
if(s instanceof A.dM)w=A.eE(s.gbm())
else w=typeof s=="string"?A.ds(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bg(0,x)},
$S:z+1}
B.cEV.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cEW.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cEX.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cEY.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cEZ.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cF1.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.t(new B.cER())
x=2
return A.d(A.h4(C.p_,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.cER.prototype={
$0(){},
$S:0}
B.cF0.prototype={
$2(d,e){return C.c3},
$S:99}
B.cF_.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.q(w==null?a1.a:w)}w=A.aW(a2.h(0,"amount"))
w=w==null?f:C.l.N(w,0)
w=A.q(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.q(v==null?"Cash":v)
t=C.d0
s=C.bl
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.aW(a2.h(0,"amount"))
w=w==null?f:C.l.N(w,0)
x="Payment: \u20b9"+A.q(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.q(w==null?"Cash":w)
t=C.iM
s=C.W
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.q(a2.h(0,"price"))
v=A.q(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.q(r==null?"months":r)
t=C.mG
s=C.eT
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.q(w==null?"Configured":w)+" seats"
t=C.rd
s=C.ck
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hB
s=C.eU
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.eW(q)?"Phone: "+A.q(q):""
u=w+(J.eW(p)?" \u2022 Seat: "+A.q(p):"")
t=C.fz
s=C.bv
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.dM?A.eE(o.gbm()):f
if(typeof o=="string")l=A.ds(o)
if(l!=null){n=A.aC("dd MMM yyyy",f).a3(l)
m=C.j.a6(30-C.j.af(new A.ac(Date.now(),0,!1).cL(l).a,864e8),0,30)}}w=A.dc(s.k(0.12),f,A.X(t,s,f,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,f,C.dM,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,f,C.m1,f,f,f))
k.push(C.dd)
j=s.k(0.15)
i=A.i(4)
i=A.a([A.t(f,A.c(a3.toUpperCase(),f,f,f,f,f,A.z(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.v(j,f,f,i,f,f,C.p),f,f,f,f,C.bH,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,f,C.kE,f,f,f))
i.push(C.cl)
j=m<=5
h=j?C.oQ:C.fs
g=A.i(4)
i.push(A.t(f,A.c(""+m+" days left",f,f,f,f,f,A.z(f,f,j?C.ft:C.bg,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.v(h,f,f,g,f,f,C.p),f,f,f,f,C.bH,f,f,f))
k.push(A.r(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.c2(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.y(k,C.x,f,C.f,C.i,0,C.o),f,f,v,f,A.r(A.a([A.aL(f,f,f,C.a_J,f,f,new B.cES(i,a1,a2),f,f,f,"Restore "+a3,f),A.aL(f,f,f,C.a0Q,f,f,new B.cET(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:97}
B.cES.prototype={
$0(){return this.a.wZ(this.b.a,this.c)},
$S:0}
B.cET.prototype={
$0(){return this.a.JD(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.wl,A.a0)
x(B.Ik,A.qb)
x(B.aSv,A.pc)
w(A.n4,[B.cEK,B.cEQ,B.cEM,B.cF7,B.cFb,B.cFa,B.cEV,B.cEW,B.cEX,B.cEY,B.cEZ])
w(A.q9,[B.cEI,B.cEJ,B.cEL,B.cEN,B.cEO,B.cF5,B.cF8,B.cF9,B.cF4,B.cF1,B.cER,B.cES,B.cET])
w(A.qa,[B.cEP,B.cF6,B.cFd,B.cFc,B.cF3,B.cF2,B.cEU,B.cF0,B.cF_])})()
A.yq(b.typeUniverse,JSON.parse('{"Ik":{"ak":[],"w":[]},"aSv":{"ap":["Ik"]}}'))
var y=(function rtii(){var x=A.aB
return{J:x("n0"),s:x("a7<e>"),p:x("a7<w>"),j:x("T<@>"),P:x("ae<e,@>"),f:x("ae<@,@>"),K:x("a0"),C:x("de<ae<e,@>>"),N:x("e"),v:x("wl"),q:x("r3"),y:x("a8"),z:x("@"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aWM=new A.A(C.cX,36,C.a5,null,null,null)
D.aZp=new A.A(C.C6,null,C.a5,null,null,null)
D.b0k=new A.A(C.iL,48,C.a5,null,null,null)
D.aVR=new A.A(C.cX,null,C.bl,null,null,null)
D.d9N=new A.h("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.c4j=x([D.aVR,C.D,D.d9N],y.p)
D.cHB=new A.c6(C.ai,C.f,C.i,C.k,null,C.o,null,0,D.c4j,null)
D.dgO=new A.h("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cNJ=new A.bK(D.dgO,null,null,null,null,null,null,null,null,null,null,null,null,C.K,!1,null,null,null,C.y,null)
D.d0A=new A.h("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cOx=new A.bK(D.d0A,null,null,null,null,null,null,null,null,null,null,null,null,C.K,!1,null,null,null,C.y,null)
D.d1L=new A.h("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.dlJ=new A.h("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.dmc=new A.h("Empty All",null,C.jr,null,null,null,null,null,null,null,null)})()};
(a=>{a["HEZlxRpvLlUdSUmaXilHTNS/ZvM="]=a.current})($__dart_deferred_initializers__);