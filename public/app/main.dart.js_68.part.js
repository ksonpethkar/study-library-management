((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,F,B={
emA(){return new B.J1(null)},
wS:function wS(d,e,f){this.a=d
this.b=e
this.c=f},
J1:function J1(d){this.a=d},
aUl:function aUl(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
cMN:function cMN(d,e){this.a=d
this.b=e},
cML:function cML(d){this.a=d},
cMM:function cMM(d){this.a=d},
cMT:function cMT(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cMS:function cMS(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cMP:function cMP(d){this.a=d},
cMO:function cMO(){},
cMQ:function cMQ(d){this.a=d},
cMR:function cMR(d){this.a=d},
cN9:function cN9(d){this.a=d},
cN8:function cN8(d){this.a=d},
cNa:function cNa(){},
cNg:function cNg(d){this.a=d},
cNb:function cNb(d){this.a=d},
cNc:function cNc(d,e){this.a=d
this.b=e},
cNe:function cNe(d){this.a=d},
cN7:function cN7(d,e){this.a=d
this.b=e},
cNd:function cNd(){},
cNf:function cNf(d,e,f){this.a=d
this.b=e
this.c=f},
cN6:function cN6(d,e,f){this.a=d
this.b=e
this.c=f},
cN5:function cN5(d,e,f){this.a=d
this.b=e
this.c=f},
cMX:function cMX(){},
cMY:function cMY(){},
cMZ:function cMZ(){},
cN_:function cN_(){},
cN0:function cN0(){},
cN1:function cN1(){},
cN4:function cN4(d){this.a=d},
cMU:function cMU(){},
cN3:function cN3(){},
cN2:function cN2(d,e){this.a=d
this.b=e},
cMV:function cMV(d,e,f){this.a=d
this.b=e
this.c=f},
cMW:function cMW(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[62]
F=c[39]
B=a.updateHolder(c[25],B)
D=c[65]
B.wS.prototype={
F(){return this.c.$0()},
gad(){return this.a}}
B.J1.prototype={
a9(){return new B.aUl(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aUl.prototype={
wX(d,e){return this.bEM(d,e)},
bEM(d4,d5){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
var $async$wX=A.j(function(d6,d7){if(d6===1){t.push(d7)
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
p=A.cR(b0.b(d5.h(0,"originalData"))?A.cR(b0.a(d5.h(0,"originalData")),b1,b2):A.cR(d5,b1,b2),b1,b2)
J.eF(p,"deletedAt")
J.eF(p,"type")
J.eF(p,"libraryId")
J.eF(p,"displayName")
J.eF(p,"expiresAt")
J.eF(p,"deletedBy")
J.eF(p,"originalData")
J.eF(p,"linkedPayments")
if(J.p(r,"plan"))J.K(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:b3=A.bh(J.o(p,"seatId"))
b4=$.f
b5=(b4==null?$.f=$.H():b4).C("[DEFAULT]")
A.C(b5,$.a4(),!0)
x=5
return A.d(A.a1(new A.G(b5)).n("libraries").v(c9).n("students").b1(0,"seatId",b3).b1(0,"membershipStatus","active").V(),$async$wX)
case 5:b6=d7
x=b6.ga3().length!==0?6:7
break
case 6:b7=C.h.ga5(b6.ga3()).F().h(0,"name")
if(b7==null)b7="another student"
b4=s.c
if(b4==null){x=1
break}x=8
return A.d(A.bz(null,null,!0,null,new B.cMN(b3,b7),b4,null,!0,!0,y.y),$async$wX)
case 8:if(d7!==!0){x=1
break}J.K(p,"seatId",null)
case 7:case 4:u=10
b4=$.f
b5=(b4==null?$.f=$.H():b4).C("[DEFAULT]")
b4=$.a4()
A.C(b5,b4,!0)
b8=A.a1(new A.G(b5))
o=A.fI(b8,b8.ge9().eX())
b8=$.f
b5=(b8==null?$.f=$.H():b8).C("[DEFAULT]")
A.C(b5,b4,!0)
n=A.a1(new A.G(b5)).n("libraries").v(c9).n(q).v(d4)
b8=$.f
b5=(b8==null?$.f=$.H():b8).C("[DEFAULT]")
A.C(b5,b4,!0)
m=A.a1(new A.G(b5)).n("libraries").v(c9).n("recycle_bin").v(d4)
b8=y.P
o.iG(n,p,A.cY(!0),b8)
o.b.ka(m.gc_())
if(J.p(r,"receipt")){b9=A.b1(d5.h(0,"amount"))
c0=b9==null?null:b9
l=c0==null?0:c0
b9=J.o(p,"status")
k=J.B(b9==null?"active":b9).toLowerCase()
if(l>0&&!J.p(k,"voided")){b9=$.f
b5=(b9==null?$.f=$.H():b9).C("[DEFAULT]")
A.C(b5,b4,!0)
A.aEz(o,A.a1(new A.G(b5)),c9,l,1,J.o(p,"createdAt"))}j=d5.h(0,"linkedPayments")
if(y.j.b(j))for(b4=J.bE(j);b4.G();){i=b4.ga1()
if(!b0.b(i))continue
h=A.cR(i,b1,b2)
b9=J.o(h,"id")
g=J.B(b9==null?"":b9)
b9=J.a8(g)
c1=$.f
if(b9!==0){b5=(c1==null?$.f=$.H():c1).C("[DEFAULT]")
A.C(b5,$.a4(),!0)
c2=A.a1(new A.G(b5)).n("libraries").v(c9).n("payments").v(g)}else{b5=(c1==null?$.f=$.H():c1).C("[DEFAULT]")
A.C(b5,$.a4(),!0)
c2=A.a1(new A.G(b5)).n("libraries").v(c9).n("payments").h8()}f=c2
J.K(h,"id",C.h.gam(f.a.b.a))
J.K(h,"aggregateSyncedByClient",!0)
o.iG(f,h,A.cY(!0),b8)}}x=J.p(r,"payment")?13:14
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
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.K(p,"aggregateSyncedByClient",!0)
o.iG(n,p,A.cY(!0),b8)
b0=$.f
b5=(b0==null?$.f=$.H():b0).C("[DEFAULT]")
A.C(b5,$.a4(),!0)
b0=A.a1(new A.G(b5))
b2=J.o(p,"date")
if(b2==null)b2=J.o(p,"createdAt")
A.aEz(o,b0,c9,e,1,b2)}u=16
b0=$.f
b5=(b0==null?$.f=$.H():b0).C("[DEFAULT]")
A.C(b5,$.a4(),!0)
a1=A.a1(new A.G(b5)).n("libraries").v(c9).n("receipts")
x=19
return A.d(J.a32(a1,"paymentId",d4).V(),$async$wX)
case 19:a2=d7
for(b0=a2.ga3(),b2=b0.length,b4=y.K,c3=0;c3<b0.length;b0.length===b2||(0,A.Z)(b0),++c3){a3=b0[c3]
b9=a3.gbM()
c1=$.aH()
c4=c1.aB()
c5=c1.aB()
c1=c1.a8()
o.fu(b9,A.L(["status","active","isDeleted",!1,"deletedAt",new A.ab(c4,c4),"voidReason",new A.ab(c5,c5),"updatedAt",new A.ab(c1,c1)],b1,b4),b8)}b0=J.o(p,"receiptId")
a4=J.B(b0==null?"":b0)
x=J.a8(a4)!==0?20:21
break
case 20:x=22
return A.d(a1.v(a4).V(),$async$wX)
case 22:a5=d7
if(a5.gaN()){b0=a5.gbM()
b2=$.aH()
b9=b2.aB()
c1=b2.aB()
b2=b2.a8()
o.fu(b0,A.L(["status","active","isDeleted",!1,"deletedAt",new A.ab(b9,b9),"voidReason",new A.ab(c1,c1),"updatedAt",new A.ab(b2,b2)],b1,b4),b8)}case 21:u=10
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
A.C(b5,$.a4(),!0)
x=29
return A.d(A.a1(new A.G(b5)).n("libraries").v(c9).n("students").v(d).V(),$async$wX)
case 29:a6=d7
if(a6.gaN()){b0=a6.F()
b0=A.b1(b0==null?null:b0.h(0,"pendingDueBalance"))
c7=b0==null?null:b0
a7=c7==null?0:c7
a8=C.l.a4(a7-e,0,1/0)
b0=a6.gbM()
b2=$.aH().a8()
o.fu(b0,A.L(["pendingDueBalance",a8,"updatedAt",new A.ab(b2,b2)],b1,y.K),b8)}u=10
x=28
break
case 26:u=25
d1=t.pop()
x=28
break
case 25:x=10
break
case 28:case 24:case 14:x=30
return A.d(o.b.eH(),$async$wX)
case 30:u=32
b0=$.f
b5=(b0==null?$.f=$.H():b0).C("[DEFAULT]")
A.C(b5,$.a4(),!0)
x=35
return A.d(A.a1(new A.G(b5)).n("recycle_bin").v(d4).a.aB(),$async$wX)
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
if(b0!=null)b0.J(y.q).f.a0(A.aN(null,null,null,C.Y,C.a9,C.y,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null,null),null,C.H,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
d3=t.pop()
a9=A.ae(d3)
b0=s.c
if(b0!=null)A.cp(b0,a9,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$wX,w)},
aKR(d,e,f,g){var x=null
return A.bz(x,x,!0,x,new B.cMT(new A.az(C.au,$.aA()),f,g,e),d,x,!0,!0,y.y)},
JS(d){return this.bjZ(d)},
bjZ(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$JS=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gL().E($.aC(),y.T)
k=l==null?"":l
if(J.a8(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aKR(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$JS)
case 3:if(f!==!0){x=1
break}u=5
p=$.f
o=(p==null?$.f=$.H():p).C("[DEFAULT]")
p=$.a4()
A.C(o,p,!0)
n=A.a1(new A.G(o))
r=A.fI(n,n.ge9().eX())
n=$.f
o=(n==null?$.f=$.H():n).C("[DEFAULT]")
A.C(o,p,!0)
n=A.a1(new A.G(o)).n("libraries").v(k).n("recycle_bin").v(d)
r.b.ka(n.gc_())
n=$.f
o=(n==null?$.f=$.H():n).C("[DEFAULT]")
A.C(o,p,!0)
n=A.a1(new A.G(o)).n("libraries").v(k).n("plans").v(d)
r.b.ka(n.gc_())
x=8
return A.d(r.b.eH(),$async$JS)
case 8:u=10
n=$.f
o=(n==null?$.f=$.H():n).C("[DEFAULT]")
A.C(o,p,!0)
x=13
return A.d(A.a1(new A.G(o)).n("recycle_bin").v(d).a.aB(),$async$JS)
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
if(p!=null)p.J(y.q).f.a0(D.cS_)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.ae(i)
p=s.c
if(p!=null)A.M9(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$JS,w)},
z0(d){return this.blH(d)},
blH(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$z0=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aKR(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$z0)
case 3:if(a4!==!0){x=1
break}u=5
d=$.f
i=(d==null?$.f=$.H():d).C("[DEFAULT]")
d=$.a4()
A.C(i,d,!0)
x=8
return A.d(A.a1(new A.G(i)).n("libraries").v(a2).n("recycle_bin").V(),$async$z0)
case 8:r=a4
h=$.f
i=(h==null?$.f=$.H():h).C("[DEFAULT]")
A.C(i,d,!0)
d=A.a1(new A.G(i))
q=A.fI(d,d.ge9().eX())
for(d=r.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){p=d[g]
f=p.gbM()
q.b.ka(f.gc_())}d=$.f
i=(d==null?$.f=$.H():d).C("[DEFAULT]")
A.C(i,$.a4(),!0)
x=9
return A.d(A.a1(new A.G(i)).n("libraries").v(a2).n("plans").V(),$async$z0)
case 9:o=a4
for(d=o.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){n=d[g]
if(n.F().h(0,"deletedAt")!=null){f=n.gbM()
q.b.ka(f.gc_())}}x=10
return A.d(q.b.eH(),$async$z0)
case 10:u=12
d=$.f
i=(d==null?$.f=$.H():d).C("[DEFAULT]")
d=$.a4()
A.C(i,d,!0)
x=15
return A.d(A.a1(new A.G(i)).n("recycle_bin").b1(0,"libraryId",a2).V(),$async$z0)
case 15:m=a4
h=$.f
i=(h==null?$.f=$.H():h).C("[DEFAULT]")
A.C(i,d,!0)
d=A.a1(new A.G(i))
l=A.fI(d,d.ge9().eX())
for(d=m.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){k=d[g]
f=k.gbM()
l.b.ka(f.gc_())}x=16
return A.d(l.b.eH(),$async$z0)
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
if(d!=null)d.J(y.q).f.a0(D.cSU)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.ae(a1)
d=s.c
if(d!=null)A.cp(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$z0,w)},
R(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="Recycle Bin",l="[DEFAULT]",k="libraries",j="recycle_bin",i=o.gL().Y($.aC(),y.T)
if(i==null)i=""
if(i.length===0){x=A.aL(n,n,n,C.c0,n,n,new B.cN8(d),n,n,n,"Back",n)
w=A.aq(d,C.Q,y.J)
w=w==null?n:w.gX9()
return A.e1(!1,A.cr(A.dc(n,n,n,!0,!0,n,n,1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,A.ig(C.a2,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cD),n,n,n,1,n,!0),n,F.Vu,n,!1,n,n),new B.cN9(d),y.K)}x=$.f
v=(x==null?$.f=$.H():x).C(l)
x=$.a4()
A.C(v,x,!0)
u=A.a1(new A.G(v)).n(k).v(i).n(j).dg()
w=$.f
v=(w==null?$.f=$.H():w).C(l)
A.C(v,x,!0)
t=A.a1(new A.G(v)).n(k).v(i).n("plans").dg()
w=$.f
v=(w==null?$.f=$.H():w).C(l)
A.C(v,x,!0)
s=A.a1(new A.G(v)).n(j).b1(0,"libraryId",i).dg().i4(new B.cNa())
x=A.aL(n,n,n,C.c0,n,n,new B.cNb(d),n,n,n,"Back",n)
w=A.aq(d,C.Q,y.J)
w=w==null?n:w.gX9()
w=A.ig(C.a2,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cD)
r=A.a([A.dJ(D.b0y,D.ds3,new B.cNc(o,i),n)],y.p)
q=o.x
p=A.ad(q).i("U<1,iH>")
q=A.X(new A.U(q,new B.cNd(),p),p.i("aG.E"))
return A.e1(!1,A.a5s(A.cr(A.dc(r,n,n,!0,!0,n,A.ve(n,n,n,2,!0,n,n,n,new B.cNe(o),n,C.lx,q,n,n),1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,w,n,n,n,1,n,!0),n,A.h1(new B.cNf(o,t,s),n,u,y.C),n,!1,n,n),0,6),new B.cNg(d),y.K)}}
var z=a.updateTypes(["aa(wS)","M(wS,wS)"])
B.cMN.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.t(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x,x)
return A.bR(A.a([A.b3(C.aY,x,x,x,new B.cML(d),x,x),A.c3(D.d6X,new B.cMM(d),x)],y.p),x,x,w,x,x,x,x,D.cLD,x)},
$S:6}
B.cML.prototype={
$0(){A.a5(this.a,!1).N(!1)
return null},
$S:0}
B.cMM.prototype={
$0(){A.a5(this.a,!1).N(!0)
return null},
$S:0}
B.cMT.prototype={
$1(d){var x=this
return new A.f6(new B.cMS(x.a,x.b,x.c,x.d,d),null)},
$S:18}
B.cMS.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.c.l(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,t,C.bQ,t,t,t),o=y.p
s=A.y(A.a([A.c(u.d,t,t,t,t,t,t,t,t,t),C.R,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,t,A.z(t,t,A.D(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.W,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.M,A.bl(t,C.a8,!0,t,!0,C.y,t,A.bn(),s,t,t,t,t,t,2,A.c0(t,C.T,t,C.cx,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.F,!0,t,!0,t,!1,t,C.al,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cMP(e),t,t,t,!1,t,t,!1,t,!0,t,C.a4,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.N,t,C.P,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.n)
x=u.e
w=A.b3(C.aY,t,t,t,new B.cMQ(x),t,t)
v=A.aY(C.a5,t,t,t,t,t,t,t,t,t)
return A.bR(A.a([w,A.c3(D.dry,r.toUpperCase()===q?new B.cMR(x):t,v)],o),t,t,s,t,D.aYI,t,t,p,t)},
$S:31}
B.cMP.prototype={
$1(d){return this.a.$1(new B.cMO())},
$S:8}
B.cMO.prototype={
$0(){},
$S:0}
B.cMQ.prototype={
$0(){A.a5(this.a,!1).N(!1)
return null},
$S:0}
B.cMR.prototype={
$0(){A.a5(this.a,!1).N(!0)
return null},
$S:0}
B.cN9.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bV())A.a9(x).N(null)
else A.a9(x).aI("/admin/home",null)},
$S:12}
B.cN8.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bV()?A.a9(x).N(null):A.a9(x).aI("/admin/home",null)},
$S:0}
B.cNa.prototype={
$1(d){A.dG().$1("Global bin query note: "+A.t(d))},
$S:4}
B.cNg.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.a9(x).c
w===$&&A.b()
if(w.bV())A.a9(x).N(null)
else A.a9(x).aI("/admin/home",null)},
$S:12}
B.cNb.prototype={
$0(){var x=this.a,w=A.a9(x).c
w===$&&A.b()
return w.bV()?A.a9(x).N(null):A.a9(x).aI("/admin/home",null)},
$S:0}
B.cNc.prototype={
$0(){return this.a.z0(this.b)},
$S:0}
B.cNe.prototype={
$1(d){var x=this.a
x.q(new B.cN7(x,d))},
$S:32}
B.cN7.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.cNd.prototype={
$1(d){return A.lY(null,null,d)},
$S:1998}
B.cNf.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aF(new A.P(C.bh,A.y(A.a([D.b2A,C.E,A.c(A.e0(w,x),x,x,x,x,x,C.Hz,C.af,x,x)],y.p),C.k,x,C.f,C.C,0,C.n),x),x,x)
return A.h1(new B.cN6(this.a,this.c,e),x,this.b,y.C)},
$S:77}
B.cN6.prototype={
$2(d,e){return A.h1(new B.cN5(this.a,this.c,e),null,this.b,y.C)},
$S:329}
B.cN5.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.f1&&e.b==null)return C.bo
x=y.N
w=A.J(x,y.v)
e=e.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
q=r.F()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).hS(0,x,t)
o=A.qR(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gad(),new B.wS(r.gad(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
m=r.F()
if(m.h(0,"deletedAt")!=null&&!w.aq(r.gad())){t=A.qR(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.gad())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.gad(),new B.wS(r.gad(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
if(!w.aq(r.gad())){q=r.F()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).hS(0,x,t)
o=A.qR(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.gad(),new B.wS(r.gad(),p.toLowerCase(),n))}}e=w.$ti.i("d4<2>")
l=A.X(new A.d4(w,e),e.i("O.E"))
C.h.dk(l,new B.cMX())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.ad(l).i("al<1>")
k=A.X(new A.al(l,new B.cMY(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.ad(l).i("al<1>")
k=A.X(new A.al(l,new B.cMZ(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.ad(l).i("al<1>")
k=A.X(new A.al(l,new B.cN_(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.ad(l).i("al<1>")
k=A.X(new A.al(l,new B.cN0(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.ad(l).i("al<1>")
k=A.X(new A.al(l,new B.cN1(),x),x.i("O.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.zK(C.iZ,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.kW(A.lP(j,new B.cN2(f,e),x,C.ih,j,new B.cN3(),!1),new B.cN4(e))},
$S:77}
B.cMX.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.dK)x=A.f0(t.gbo())
else x=typeof t=="string"?A.dH(t):null
if(s instanceof A.dK)w=A.f0(s.gbo())
else w=typeof s=="string"?A.dH(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bc(0,x)},
$S:z+1}
B.cMY.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cMZ.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cN_.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cN0.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cN1.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cN4.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.q(new B.cMU())
x=2
return A.d(A.h4(C.ra,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.cMU.prototype={
$0(){},
$S:0}
B.cN3.prototype={
$2(d,e){return C.ca},
$S:102}
B.cN2.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.t(w==null?a1.a:w)}w=A.b1(a2.h(0,"amount"))
w=w==null?f:C.l.P(w,0)
w=A.t(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.t(v==null?"Cash":v)
t=C.cZ
s=C.be
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.b1(a2.h(0,"amount"))
w=w==null?f:C.l.P(w,0)
x="Payment: \u20b9"+A.t(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.t(w==null?"Cash":w)
t=C.iG
s=C.Y
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.t(a2.h(0,"price"))
v=A.t(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.t(r==null?"months":r)
t=C.n7
s=C.f6
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.t(w==null?"Configured":w)+" seats"
t=C.rE
s=C.co
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hm
s=C.eQ
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.fa(q)?"Phone: "+A.t(q):""
u=w+(J.fa(p)?" \u2022 Seat: "+A.t(p):"")
t=C.fx
s=C.bs
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.dK?A.f0(o.gbo()):f
if(typeof o=="string")l=A.dH(o)
if(l!=null){n=A.aD("dd MMM yyyy",f).a2(l)
m=C.j.a4(30-C.j.ac(new A.ag(Date.now(),0,!1).c2(l).a,864e8),0,30)}}w=A.dg(s.k(0.12),f,A.V(t,s,f,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,f,C.dJ,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,f,C.kh,f,f,f))
k.push(C.d9)
j=s.k(0.15)
i=A.i(4)
i=A.a([A.r(f,A.c(a3.toUpperCase(),f,f,f,f,f,A.z(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(j,f,f,i,f,f,C.p),f,f,f,f,C.bw,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,f,C.kZ,f,f,f))
i.push(C.cq)
j=m<=5
h=j?C.p9:C.fb
g=A.i(4)
i.push(A.r(f,A.c(""+m+" days left",f,f,f,f,f,A.z(f,f,j?C.fH:C.ba,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(h,f,f,g,f,f,C.p),f,f,f,f,C.bw,f,f,f))
k.push(A.q(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.c4(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.y(k,C.x,f,C.f,C.i,0,C.n),f,f,v,f,A.q(A.a([A.aL(f,f,f,E.a0s,f,f,new B.cMV(i,a1,a2),f,f,f,"Restore "+a3,f),A.aL(f,f,f,C.a1B,f,f,new B.cMW(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:101}
B.cMV.prototype={
$0(){return this.a.wX(this.b.a,this.c)},
$S:0}
B.cMW.prototype={
$0(){return this.a.JS(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.wS,A.a_)
x(B.J1,A.jT)
x(B.aUl,A.jJ)
w(A.iy,[B.cMN,B.cMT,B.cMP,B.cNa,B.cNe,B.cNd,B.cMY,B.cMZ,B.cN_,B.cN0,B.cN1])
w(A.jq,[B.cML,B.cMM,B.cMO,B.cMQ,B.cMR,B.cN8,B.cNb,B.cNc,B.cN7,B.cN4,B.cMU,B.cMV,B.cMW])
w(A.jr,[B.cMS,B.cN9,B.cNg,B.cNf,B.cN6,B.cN5,B.cMX,B.cN3,B.cN2])})()
A.k5(b.typeUniverse,JSON.parse('{"J1":{"aj":[],"v":[]},"aUl":{"am":["J1"]}}'))
var y=(function rtii(){var x=A.aw
return{J:x("i4"),s:x("a3<e>"),p:x("a3<v>"),j:x("R<@>"),P:x("a6<e,@>"),f:x("a6<@,@>"),K:x("a_"),C:x("cK<a6<e,@>>"),N:x("e"),v:x("wS"),q:x("kC"),y:x("aa"),z:x("@"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aYI=new A.A(C.cF,36,C.a5,null,null,null)
D.b0y=new A.A(C.CG,null,C.a5,null,null,null)
D.b2A=new A.A(C.hV,48,C.a5,null,null,null)
D.aXL=new A.A(C.cF,null,C.be,null,null,null)
D.dfj=new A.h("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.c7q=x([D.aXL,C.D,D.dfj],y.p)
D.cLD=new A.c6(C.am,C.f,C.i,C.k,null,C.n,null,0,D.c7q,null)
D.dmw=new A.h("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cS_=new A.bs(D.dmw,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d5D=new A.h("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cSU=new A.bs(D.d5D,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d6X=new A.h("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.dry=new A.h("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.ds3=new A.h("Empty All",null,C.jF,null,null,null,null,null,null,null,null)})()};
(a=>{a["jeBFyf1DNTtRF14kRIIujl5kJm8="]=a.current})($__dart_deferred_initializers__);