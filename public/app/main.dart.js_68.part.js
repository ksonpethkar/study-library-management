((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,F,B={
elM(){return new B.J0(null)},
wQ:function wQ(d,e,f){this.a=d
this.b=e
this.c=f},
J0:function J0(d){this.a=d},
aUi:function aUi(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
cMa:function cMa(d,e){this.a=d
this.b=e},
cM8:function cM8(d){this.a=d},
cM9:function cM9(d){this.a=d},
cMg:function cMg(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cMf:function cMf(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cMc:function cMc(d){this.a=d},
cMb:function cMb(){},
cMd:function cMd(d){this.a=d},
cMe:function cMe(d){this.a=d},
cMx:function cMx(d){this.a=d},
cMw:function cMw(d){this.a=d},
cMy:function cMy(){},
cME:function cME(d){this.a=d},
cMz:function cMz(d){this.a=d},
cMA:function cMA(d,e){this.a=d
this.b=e},
cMC:function cMC(d){this.a=d},
cMv:function cMv(d,e){this.a=d
this.b=e},
cMB:function cMB(){},
cMD:function cMD(d,e,f){this.a=d
this.b=e
this.c=f},
cMu:function cMu(d,e,f){this.a=d
this.b=e
this.c=f},
cMt:function cMt(d,e,f){this.a=d
this.b=e
this.c=f},
cMk:function cMk(){},
cMl:function cMl(){},
cMm:function cMm(){},
cMn:function cMn(){},
cMo:function cMo(){},
cMp:function cMp(){},
cMs:function cMs(d){this.a=d},
cMh:function cMh(){},
cMr:function cMr(){},
cMq:function cMq(d,e){this.a=d
this.b=e},
cMi:function cMi(d,e,f){this.a=d
this.b=e
this.c=f},
cMj:function cMj(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[62]
F=c[39]
B=a.updateHolder(c[25],B)
D=c[65]
B.wQ.prototype={
G(){return this.c.$0()},
gac(){return this.a}}
B.J0.prototype={
a8(){return new B.aUi(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aUi.prototype={
wW(d,e){return this.bEu(d,e)},
bEu(d4,d5){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
var $async$wW=A.j(function(d6,d7){if(d6===1){t.push(d7)
x=u}for(;;)switch(x){case 0:c8=s.gL().E($.aC(),y.T)
c9=c8==null?"":c8
if(J.a8(c9)===0){x=1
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
p=A.cW(b0.b(d5.h(0,"originalData"))?A.cW(b0.a(d5.h(0,"originalData")),b1,b2):A.cW(d5,b1,b2),b1,b2)
J.eN(p,"deletedAt")
J.eN(p,"type")
J.eN(p,"libraryId")
J.eN(p,"displayName")
J.eN(p,"expiresAt")
J.eN(p,"deletedBy")
J.eN(p,"originalData")
J.eN(p,"linkedPayments")
if(J.p(r,"plan"))J.L(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:b3=A.bg(J.o(p,"seatId"))
b4=$.f
b5=(b4==null?$.f=$.I():b4).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
x=5
return A.d(A.a2(new A.G(b5)).n("libraries").v(c9).n("students").b8(0,"seatId",b3).b8(0,"membershipStatus","active").V(),$async$wW)
case 5:b6=d7
x=b6.ga3().length!==0?6:7
break
case 6:b7=C.h.ga6(b6.ga3()).G().h(0,"name")
if(b7==null)b7="another student"
b4=s.c
if(b4==null){x=1
break}x=8
return A.d(A.bz(null,null,!0,null,new B.cMa(b3,b7),b4,null,!0,!0,y.y),$async$wW)
case 8:if(d7!==!0){x=1
break}J.L(p,"seatId",null)
case 7:case 4:u=10
b4=$.f
b5=(b4==null?$.f=$.I():b4).D("[DEFAULT]")
b4=$.a7()
A.C(b5,b4,!0)
b8=A.a2(new A.G(b5))
o=A.fH(b8,b8.ge9().eY())
b8=$.f
b5=(b8==null?$.f=$.I():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
n=A.a2(new A.G(b5)).n("libraries").v(c9).n(q).v(d4)
b8=$.f
b5=(b8==null?$.f=$.I():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
m=A.a2(new A.G(b5)).n("libraries").v(c9).n("recycle_bin").v(d4)
b8=y.P
o.iG(n,p,A.cX(!0),b8)
o.b.ka(m.gbZ())
if(J.p(r,"receipt")){b9=A.b1(d5.h(0,"amount"))
c0=b9==null?null:b9
l=c0==null?0:c0
b9=J.o(p,"status")
k=J.B(b9==null?"active":b9).toLowerCase()
if(l>0&&!J.p(k,"voided")){b9=$.f
b5=(b9==null?$.f=$.I():b9).D("[DEFAULT]")
A.C(b5,b4,!0)
A.aEx(o,A.a2(new A.G(b5)),c9,l,1,J.o(p,"createdAt"))}j=d5.h(0,"linkedPayments")
if(y.j.b(j))for(b4=J.bE(j);b4.F();){i=b4.ga1()
if(!b0.b(i))continue
h=A.cW(i,b1,b2)
b9=J.o(h,"id")
g=J.B(b9==null?"":b9)
b9=J.a8(g)
c1=$.f
if(b9!==0){b5=(c1==null?$.f=$.I():c1).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
c2=A.a2(new A.G(b5)).n("libraries").v(c9).n("payments").v(g)}else{b5=(c1==null?$.f=$.I():c1).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
c2=A.a2(new A.G(b5)).n("libraries").v(c9).n("payments").h6()}f=c2
J.L(h,"id",C.h.gak(f.a.b.a))
J.L(h,"aggregateSyncedByClient",!0)
o.iG(f,h,A.cX(!0),b8)}}x=J.p(r,"payment")?13:14
break
case 13:b0=A.b1(J.o(p,"amount"))
if(b0==null)b0=null
if(b0==null){b0=A.b1(d5.h(0,"amount"))
if(b0==null)b0=null
l=b0}else l=b0
e=l==null?0:l
b0=J.o(p,"studentId")
d=A.Q(b0==null?d5.h(0,"studentId"):b0)
b0=J.o(p,"status")
if(b0==null)b0=d5.h(0,"status")
a0=J.B(b0==null?"":b0).toLowerCase()
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.L(p,"aggregateSyncedByClient",!0)
o.iG(n,p,A.cX(!0),b8)
b0=$.f
b5=(b0==null?$.f=$.I():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
b0=A.a2(new A.G(b5))
b2=J.o(p,"date")
if(b2==null)b2=J.o(p,"createdAt")
A.aEx(o,b0,c9,e,1,b2)}u=16
b0=$.f
b5=(b0==null?$.f=$.I():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
a1=A.a2(new A.G(b5)).n("libraries").v(c9).n("receipts")
x=19
return A.d(J.aqI(a1,"paymentId",d4).V(),$async$wW)
case 19:a2=d7
for(b0=a2.ga3(),b2=b0.length,b4=y.K,c3=0;c3<b0.length;b0.length===b2||(0,A.a_)(b0),++c3){a3=b0[c3]
b9=a3.gbM()
c1=$.aH()
c4=c1.aB()
c5=c1.aB()
c1=c1.ab()
o.fw(b9,A.K(["status","active","isDeleted",!1,"deletedAt",new A.ac(c4,c4),"voidReason",new A.ac(c5,c5),"updatedAt",new A.ac(c1,c1)],b1,b4),b8)}b0=J.o(p,"receiptId")
a4=J.B(b0==null?"":b0)
x=J.a8(a4)!==0?20:21
break
case 20:x=22
return A.d(a1.v(a4).V(),$async$wW)
case 22:a5=d7
if(a5.gaP()){b0=a5.gbM()
b2=$.aH()
b9=b2.aB()
c1=b2.aB()
b2=b2.ab()
o.fw(b0,A.K(["status","active","isDeleted",!1,"deletedAt",new A.ac(b9,b9),"voidReason",new A.ac(c1,c1),"updatedAt",new A.ac(b2,b2)],b1,b4),b8)}case 21:u=10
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
A.C(b5,$.a7(),!0)
x=29
return A.d(A.a2(new A.G(b5)).n("libraries").v(c9).n("students").v(d).V(),$async$wW)
case 29:a6=d7
if(a6.gaP()){b0=a6.G()
b0=A.b1(b0==null?null:b0.h(0,"pendingDueBalance"))
c7=b0==null?null:b0
a7=c7==null?0:c7
a8=C.l.a4(a7-e,0,1/0)
b0=a6.gbM()
b2=$.aH().ab()
o.fw(b0,A.K(["pendingDueBalance",a8,"updatedAt",new A.ac(b2,b2)],b1,y.K),b8)}u=10
x=28
break
case 26:u=25
d1=t.pop()
x=28
break
case 25:x=10
break
case 28:case 24:case 14:x=30
return A.d(o.b.eK(),$async$wW)
case 30:u=32
b0=$.f
b5=(b0==null?$.f=$.I():b0).D("[DEFAULT]")
A.C(b5,$.a7(),!0)
x=35
return A.d(A.a2(new A.G(b5)).n("recycle_bin").v(d4).a.aB(),$async$wW)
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
if(b0!=null)b0.J(y.q).f.a0(A.aO(null,null,null,C.Y,C.aa,C.y,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null,null),null,C.H,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
d3=t.pop()
a9=A.ad(d3)
b0=s.c
if(b0!=null)A.cn(b0,a9,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$wW,w)},
aKz(d,e,f,g){var x=null
return A.bz(x,x,!0,x,new B.cMg(new A.az(C.au,$.aA()),f,g,e),d,x,!0,!0,y.y)},
JR(d){return this.bjI(d)},
bjI(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$JR=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gL().E($.aC(),y.T)
k=l==null?"":l
if(J.a8(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aKz(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$JR)
case 3:if(f!==!0){x=1
break}u=5
p=$.f
o=(p==null?$.f=$.I():p).D("[DEFAULT]")
p=$.a7()
A.C(o,p,!0)
n=A.a2(new A.G(o))
r=A.fH(n,n.ge9().eY())
n=$.f
o=(n==null?$.f=$.I():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a2(new A.G(o)).n("libraries").v(k).n("recycle_bin").v(d)
r.b.ka(n.gbZ())
n=$.f
o=(n==null?$.f=$.I():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a2(new A.G(o)).n("libraries").v(k).n("plans").v(d)
r.b.ka(n.gbZ())
x=8
return A.d(r.b.eK(),$async$JR)
case 8:u=10
n=$.f
o=(n==null?$.f=$.I():n).D("[DEFAULT]")
A.C(o,p,!0)
x=13
return A.d(A.a2(new A.G(o)).n("recycle_bin").v(d).a.aB(),$async$JR)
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
if(p!=null)p.J(y.q).f.a0(D.cRO)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.ad(i)
p=s.c
if(p!=null)A.M8(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$JR,w)},
yZ(d){return this.blq(d)},
blq(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$yZ=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aKz(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$yZ)
case 3:if(a4!==!0){x=1
break}u=5
d=$.f
i=(d==null?$.f=$.I():d).D("[DEFAULT]")
d=$.a7()
A.C(i,d,!0)
x=8
return A.d(A.a2(new A.G(i)).n("libraries").v(a2).n("recycle_bin").V(),$async$yZ)
case 8:r=a4
h=$.f
i=(h==null?$.f=$.I():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a2(new A.G(i))
q=A.fH(d,d.ge9().eY())
for(d=r.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){p=d[g]
f=p.gbM()
q.b.ka(f.gbZ())}d=$.f
i=(d==null?$.f=$.I():d).D("[DEFAULT]")
A.C(i,$.a7(),!0)
x=9
return A.d(A.a2(new A.G(i)).n("libraries").v(a2).n("plans").V(),$async$yZ)
case 9:o=a4
for(d=o.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){n=d[g]
if(n.G().h(0,"deletedAt")!=null){f=n.gbM()
q.b.ka(f.gbZ())}}x=10
return A.d(q.b.eK(),$async$yZ)
case 10:u=12
d=$.f
i=(d==null?$.f=$.I():d).D("[DEFAULT]")
d=$.a7()
A.C(i,d,!0)
x=15
return A.d(A.a2(new A.G(i)).n("recycle_bin").b8(0,"libraryId",a2).V(),$async$yZ)
case 15:m=a4
h=$.f
i=(h==null?$.f=$.I():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a2(new A.G(i))
l=A.fH(d,d.ge9().eY())
for(d=m.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.a_)(d),++g){k=d[g]
f=k.gbM()
l.b.ka(f.gbZ())}x=16
return A.d(l.b.eK(),$async$yZ)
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
if(d!=null)d.J(y.q).f.a0(D.cSJ)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.ad(a1)
d=s.c
if(d!=null)A.cn(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$yZ,w)},
R(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="Recycle Bin",l="[DEFAULT]",k="libraries",j="recycle_bin",i=o.gL().Y($.aC(),y.T)
if(i==null)i=""
if(i.length===0){x=A.aL(n,n,n,C.c0,n,n,new B.cMw(d),n,n,n,"Back",n)
w=A.au(d,C.U,y.J)
w=w==null?n:w.gX5()
return A.e_(!1,A.cq(A.dc(n,n,n,!0,!0,n,n,1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,A.im(C.a2,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cD),n,n,n,1,n,!0),n,F.Vp,n,!1,n,n),new B.cMx(d),y.K)}x=$.f
v=(x==null?$.f=$.I():x).D(l)
x=$.a7()
A.C(v,x,!0)
u=A.a2(new A.G(v)).n(k).v(i).n(j).di()
w=$.f
v=(w==null?$.f=$.I():w).D(l)
A.C(v,x,!0)
t=A.a2(new A.G(v)).n(k).v(i).n("plans").di()
w=$.f
v=(w==null?$.f=$.I():w).D(l)
A.C(v,x,!0)
s=A.a2(new A.G(v)).n(j).b8(0,"libraryId",i).di().i8(new B.cMy())
x=A.aL(n,n,n,C.c0,n,n,new B.cMz(d),n,n,n,"Back",n)
w=A.au(d,C.U,y.J)
w=w==null?n:w.gX5()
w=A.im(C.a2,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cD)
r=A.a([A.dH(D.b0B,D.drR,new B.cMA(o,i),n)],y.p)
q=o.x
p=A.ae(q).i("U<1,iG>")
q=A.X(new A.U(q,new B.cMB(),p),p.i("aG.E"))
return A.e_(!1,A.a5p(A.cq(A.dc(r,n,n,!0,!0,n,A.vb(n,n,n,2,!0,n,n,n,new B.cMC(o),n,C.lv,q,n,n),1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,w,n,n,n,1,n,!0),n,A.h2(new B.cMD(o,t,s),n,u,y.C),n,!1,n,n),0,6),new B.cME(d),y.K)}}
var z=a.updateTypes(["aa(wQ)","M(wQ,wQ)"])
B.cMa.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.t(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x,x)
return A.bQ(A.a([A.b3(C.aY,x,x,x,new B.cM8(d),x,x),A.c2(D.d6F,new B.cM9(d),x)],y.p),x,x,w,x,x,x,x,D.cLs,x)},
$S:6}
B.cM8.prototype={
$0(){A.a4(this.a,!1).N(!1)
return null},
$S:0}
B.cM9.prototype={
$0(){A.a4(this.a,!1).N(!0)
return null},
$S:0}
B.cMg.prototype={
$1(d){var x=this
return new A.f6(new B.cMf(x.a,x.b,x.c,x.d,d),null)},
$S:18}
B.cMf.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.c.l(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,t,C.bQ,t,t,t),o=y.p
s=A.y(A.a([A.c(u.d,t,t,t,t,t,t,t,t,t),C.Q,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,t,A.z(t,t,A.D(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.X,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.N,A.bl(t,C.a8,!0,t,!0,C.y,t,A.bn(),s,t,t,t,t,t,2,A.c_(t,C.S,t,C.cA,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.F,!0,t,!0,t,!1,t,C.am,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cMc(e),t,t,t,!1,t,t,!1,t,!0,t,C.a4,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.M,t,C.P,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.n)
x=u.e
w=A.b3(C.aY,t,t,t,new B.cMd(x),t,t)
v=A.aY(C.a6,t,t,t,t,t,t,t,t,t)
return A.bQ(A.a([w,A.c2(D.drl,r.toUpperCase()===q?new B.cMe(x):t,v)],o),t,t,s,t,D.aYO,t,t,p,t)},
$S:31}
B.cMc.prototype={
$1(d){return this.a.$1(new B.cMb())},
$S:7}
B.cMb.prototype={
$0(){},
$S:0}
B.cMd.prototype={
$0(){A.a4(this.a,!1).N(!1)
return null},
$S:0}
B.cMe.prototype={
$0(){A.a4(this.a,!1).N(!0)
return null},
$S:0}
B.cMx.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bU())A.a9(x).N(null)
else A.a9(x).aK("/admin/home",null)},
$S:12}
B.cMw.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bU()?A.a9(x).N(null):A.a9(x).aK("/admin/home",null)},
$S:0}
B.cMy.prototype={
$1(d){A.dX().$1("Global bin query note: "+A.t(d))},
$S:4}
B.cME.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bU())A.a9(x).N(null)
else A.a9(x).aK("/admin/home",null)},
$S:12}
B.cMz.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bU()?A.a9(x).N(null):A.a9(x).aK("/admin/home",null)},
$S:0}
B.cMA.prototype={
$0(){return this.a.yZ(this.b)},
$S:0}
B.cMC.prototype={
$1(d){var x=this.a
x.q(new B.cMv(x,d))},
$S:32}
B.cMv.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.cMB.prototype={
$1(d){return A.lY(null,null,d)},
$S:1993}
B.cMD.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aF(new A.P(C.bi,A.y(A.a([D.b2D,C.E,A.c(A.e2(w,x),x,x,x,x,x,C.Hv,C.ag,x,x)],y.p),C.k,x,C.f,C.C,0,C.n),x),x,x)
return A.h2(new B.cMu(this.a,this.c,e),x,this.b,y.C)},
$S:82}
B.cMu.prototype={
$2(d,e){return A.h2(new B.cMt(this.a,this.c,e),null,this.b,y.C)},
$S:347}
B.cMt.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.f_&&e.b==null)return C.bm
x=y.N
w=A.J(x,y.v)
e=e.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).hQ(0,x,t)
o=A.qQ(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gac(),new B.wQ(r.gac(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
m=r.G()
if(m.h(0,"deletedAt")!=null&&!w.ap(r.gac())){t=A.qQ(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.gac())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.gac(),new B.wQ(r.gac(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.a_)(e),++s){r=e[s]
if(!w.ap(r.gac())){q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).hQ(0,x,t)
o=A.qQ(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gac(),new B.wQ(r.gac(),p.toLowerCase(),n))}}e=w.$ti.i("d3<2>")
l=A.X(new A.d3(w,e),e.i("O.E"))
C.h.dj(l,new B.cMk())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.ae(l).i("al<1>")
k=A.X(new A.al(l,new B.cMl(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.ae(l).i("al<1>")
k=A.X(new A.al(l,new B.cMm(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.ae(l).i("al<1>")
k=A.X(new A.al(l,new B.cMn(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.ae(l).i("al<1>")
k=A.X(new A.al(l,new B.cMo(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.ae(l).i("al<1>")
k=A.X(new A.al(l,new B.cMp(),x),x.i("O.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.zI(C.iX,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.kV(A.lO(j,new B.cMq(f,e),x,C.id,j,new B.cMr(),!1),new B.cMs(e))},
$S:82}
B.cMk.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.dN)x=A.f0(t.gbo())
else x=typeof t=="string"?A.dK(t):null
if(s instanceof A.dN)w=A.f0(s.gbo())
else w=typeof s=="string"?A.dK(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bb(0,x)},
$S:z+1}
B.cMl.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cMm.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cMn.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cMo.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cMp.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cMs.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.q(new B.cMh())
x=2
return A.d(A.h0(C.r6,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.cMh.prototype={
$0(){},
$S:0}
B.cMr.prototype={
$2(d,e){return C.ca},
$S:99}
B.cMq.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.t(w==null?a1.a:w)}w=A.b1(a2.h(0,"amount"))
w=w==null?f:C.l.P(w,0)
w=A.t(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.t(v==null?"Cash":v)
t=C.cX
s=C.be
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.b1(a2.h(0,"amount"))
w=w==null?f:C.l.P(w,0)
x="Payment: \u20b9"+A.t(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.t(w==null?"Cash":w)
t=C.iF
s=C.Y
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.t(a2.h(0,"price"))
v=A.t(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.t(r==null?"months":r)
t=C.n3
s=C.f4
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.t(w==null?"Configured":w)+" seats"
t=C.rz
s=C.co
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hj
s=C.eP
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.fa(q)?"Phone: "+A.t(q):""
u=w+(J.fa(p)?" \u2022 Seat: "+A.t(p):"")
t=C.fv
s=C.bs
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.dN?A.f0(o.gbo()):f
if(typeof o=="string")l=A.dK(o)
if(l!=null){n=A.aD("dd MMM yyyy",f).a2(l)
m=C.j.a4(30-C.j.ad(new A.ag(Date.now(),0,!1).c1(l).a,864e8),0,30)}}w=A.dg(s.k(0.12),f,A.V(t,s,f,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,f,C.dI,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,f,C.kg,f,f,f))
k.push(C.d7)
j=s.k(0.15)
i=A.i(4)
i=A.a([A.r(f,A.c(a3.toUpperCase(),f,f,f,f,f,A.z(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(j,f,f,i,f,f,C.p),f,f,f,f,C.bw,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,f,C.kV,f,f,f))
i.push(C.cp)
j=m<=5
h=j?C.p7:C.fa
g=A.i(4)
i.push(A.r(f,A.c(""+m+" days left",f,f,f,f,f,A.z(f,f,j?C.fD:C.ba,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(h,f,f,g,f,f,C.p),f,f,f,f,C.bw,f,f,f))
k.push(A.q(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.c3(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.y(k,C.x,f,C.f,C.i,0,C.n),f,f,v,f,A.q(A.a([A.aL(f,f,f,E.a0p,f,f,new B.cMi(i,a1,a2),f,f,f,"Restore "+a3,f),A.aL(f,f,f,C.a1y,f,f,new B.cMj(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:98}
B.cMi.prototype={
$0(){return this.a.wW(this.b.a,this.c)},
$S:0}
B.cMj.prototype={
$0(){return this.a.JR(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.wQ,A.Z)
x(B.J0,A.jT)
x(B.aUi,A.jJ)
w(A.iw,[B.cMa,B.cMg,B.cMc,B.cMy,B.cMC,B.cMB,B.cMl,B.cMm,B.cMn,B.cMo,B.cMp])
w(A.jq,[B.cM8,B.cM9,B.cMb,B.cMd,B.cMe,B.cMw,B.cMz,B.cMA,B.cMv,B.cMs,B.cMh,B.cMi,B.cMj])
w(A.jr,[B.cMf,B.cMx,B.cME,B.cMD,B.cMu,B.cMt,B.cMk,B.cMr,B.cMq])})()
A.k4(b.typeUniverse,JSON.parse('{"J0":{"aj":[],"v":[]},"aUi":{"am":["J0"]}}'))
var y=(function rtii(){var x=A.aw
return{J:x("i4"),s:x("a3<e>"),p:x("a3<v>"),j:x("R<@>"),P:x("a6<e,@>"),f:x("a6<@,@>"),K:x("Z"),C:x("cJ<a6<e,@>>"),N:x("e"),v:x("wQ"),q:x("kB"),y:x("aa"),z:x("@"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aYO=new A.A(C.cF,36,C.a6,null,null,null)
D.b0B=new A.A(C.CD,null,C.a6,null,null,null)
D.b2D=new A.A(C.hR,48,C.a6,null,null,null)
D.aXS=new A.A(C.cF,null,C.be,null,null,null)
D.df1=new A.h("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.c7i=x([D.aXS,C.D,D.df1],y.p)
D.cLs=new A.c6(C.ak,C.f,C.i,C.k,null,C.n,null,0,D.c7i,null)
D.dmh=new A.h("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cRO=new A.br(D.dmh,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d5m=new A.h("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cSJ=new A.br(D.d5m,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d6F=new A.h("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.drl=new A.h("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.drR=new A.h("Empty All",null,C.jC,null,null,null,null,null,null,null,null)})()};
(a=>{a["1jX1Otli6h3n6SpJ1tFwhSbX5Lk="]=a.current})($__dart_deferred_initializers__);