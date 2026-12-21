((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,B={
eiJ(){return new B.IO(null)},
wW:function wW(d,e,f){this.a=d
this.b=e
this.c=f},
IO:function IO(d){this.a=d},
aU2:function aU2(d){var _=this
_.w="All"
_.x=d
_.d=$
_.c=_.a=null},
cL5:function cL5(d,e){this.a=d
this.b=e},
cL3:function cL3(d){this.a=d},
cL4:function cL4(d){this.a=d},
cLb:function cLb(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cLa:function cLa(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cL7:function cL7(d){this.a=d},
cL6:function cL6(){},
cL8:function cL8(d){this.a=d},
cL9:function cL9(d){this.a=d},
cLs:function cLs(d){this.a=d},
cLr:function cLr(d){this.a=d},
cLt:function cLt(){},
cLz:function cLz(d){this.a=d},
cLu:function cLu(d){this.a=d},
cLv:function cLv(d,e){this.a=d
this.b=e},
cLx:function cLx(d){this.a=d},
cLq:function cLq(d,e){this.a=d
this.b=e},
cLw:function cLw(){},
cLy:function cLy(d,e,f){this.a=d
this.b=e
this.c=f},
cLp:function cLp(d,e,f){this.a=d
this.b=e
this.c=f},
cLo:function cLo(d,e,f){this.a=d
this.b=e
this.c=f},
cLf:function cLf(){},
cLg:function cLg(){},
cLh:function cLh(){},
cLi:function cLi(){},
cLj:function cLj(){},
cLk:function cLk(){},
cLn:function cLn(d){this.a=d},
cLc:function cLc(){},
cLm:function cLm(){},
cLl:function cLl(d,e){this.a=d
this.b=e},
cLd:function cLd(d,e,f){this.a=d
this.b=e
this.c=f},
cLe:function cLe(d,e){this.a=d
this.b=e}},D
J=c[1]
A=c[0]
C=c[2]
E=c[17]
B=a.updateHolder(c[12],B)
D=c[23]
B.wW.prototype={
G(){return this.c.$0()},
ga9(){return this.a}}
B.IO.prototype={
ab(){return new B.aU2(A.a(["All","Students","Receipts & Payments","Plans","Sections","Announcements"],y.s))}}
B.aU2.prototype={
x_(d,e){return this.bCk(d,e)},
bCk(d4,d5){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
var $async$x_=A.j(function(d6,d7){if(d6===1){t.push(d7)
x=u}for(;;)switch(x){case 0:c8=s.gN().E($.aA(),y.T)
c9=c8==null?"":c8
if(J.ab(c9)===0){x=1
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
p=A.cG(b0.b(d5.h(0,"originalData"))?A.cG(b0.a(d5.h(0,"originalData")),b1,b2):A.cG(d5,b1,b2),b1,b2)
J.f2(p,"deletedAt")
J.f2(p,"type")
J.f2(p,"libraryId")
J.f2(p,"displayName")
J.f2(p,"expiresAt")
J.f2(p,"deletedBy")
J.f2(p,"originalData")
J.f2(p,"linkedPayments")
if(J.p(r,"plan"))J.M(p,"deletedAt",null)
x=J.p(r,"student")&&J.o(p,"seatId")!=null?3:4
break
case 3:b3=A.bi(J.o(p,"seatId"))
b4=$.f
b5=(b4==null?$.f=$.G():b4).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=5
return A.d(A.a_(new A.F(b5)).n("libraries").v(c9).n("students").b7(0,"seatId",b3).b7(0,"membershipStatus","active").W(),$async$x_)
case 5:b6=d7
x=b6.ga3().length!==0?6:7
break
case 6:b7=C.h.ga6(b6.ga3()).G().h(0,"name")
if(b7==null)b7="another student"
b4=s.c
if(b4==null){x=1
break}x=8
return A.d(A.bA(null,null,!0,null,new B.cL5(b3,b7),b4,null,!0,!0,y.y),$async$x_)
case 8:if(d7!==!0){x=1
break}J.M(p,"seatId",null)
case 7:case 4:u=10
b4=$.f
b5=(b4==null?$.f=$.G():b4).D("[DEFAULT]")
b4=$.a5()
A.C(b5,b4,!0)
b8=A.a_(new A.F(b5))
o=A.fu(b8,b8.gdX().eR())
b8=$.f
b5=(b8==null?$.f=$.G():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
n=A.a_(new A.F(b5)).n("libraries").v(c9).n(q).v(d4)
b8=$.f
b5=(b8==null?$.f=$.G():b8).D("[DEFAULT]")
A.C(b5,b4,!0)
m=A.a_(new A.F(b5)).n("libraries").v(c9).n("recycle_bin").v(d4)
b8=y.P
o.iB(n,p,A.d5(!0),b8)
o.b.ki(m.gbZ())
if(J.p(r,"receipt")){b9=A.b1(d5.h(0,"amount"))
c0=b9==null?null:b9
l=c0==null?0:c0
b9=J.o(p,"status")
k=J.B(b9==null?"active":b9).toLowerCase()
if(l>0&&!J.p(k,"voided")){b9=$.f
b5=(b9==null?$.f=$.G():b9).D("[DEFAULT]")
A.C(b5,b4,!0)
A.aEl(o,A.a_(new A.F(b5)),c9,l,1,J.o(p,"createdAt"))}j=d5.h(0,"linkedPayments")
if(y.j.b(j))for(b4=J.bG(j);b4.F();){i=b4.ga1()
if(!b0.b(i))continue
h=A.cG(i,b1,b2)
b9=J.o(h,"id")
g=J.B(b9==null?"":b9)
b9=J.ab(g)
c1=$.f
if(b9!==0){b5=(c1==null?$.f=$.G():c1).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
c2=A.a_(new A.F(b5)).n("libraries").v(c9).n("payments").v(g)}else{b5=(c1==null?$.f=$.G():c1).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
c2=A.a_(new A.F(b5)).n("libraries").v(c9).n("payments").fU()}f=c2
J.M(h,"id",C.h.gak(f.a.b.a))
J.M(h,"aggregateSyncedByClient",!0)
o.iB(f,h,A.d5(!0),b8)}}x=J.p(r,"payment")?13:14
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
if(e>0&&!J.p(a0,"voided")&&!J.p(a0,"cancelled")&&!J.p(a0,"refunded")){J.M(p,"aggregateSyncedByClient",!0)
o.iB(n,p,A.d5(!0),b8)
b0=$.f
b5=(b0==null?$.f=$.G():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
b0=A.a_(new A.F(b5))
b2=J.o(p,"date")
if(b2==null)b2=J.o(p,"createdAt")
A.aEl(o,b0,c9,e,1,b2)}u=16
b0=$.f
b5=(b0==null?$.f=$.G():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
a1=A.a_(new A.F(b5)).n("libraries").v(c9).n("receipts")
x=19
return A.d(J.aqw(a1,"paymentId",d4).W(),$async$x_)
case 19:a2=d7
for(b0=a2.ga3(),b2=b0.length,b4=y.K,c3=0;c3<b0.length;b0.length===b2||(0,A.Z)(b0),++c3){a3=b0[c3]
b9=a3.gbL()
c1=$.aG()
c4=c1.aw()
c5=c1.aw()
c1=c1.a8()
o.f_(b9,A.J(["status","active","isDeleted",!1,"deletedAt",new A.a7(c4,c4),"voidReason",new A.a7(c5,c5),"updatedAt",new A.a7(c1,c1)],b1,b4),b8)}b0=J.o(p,"receiptId")
a4=J.B(b0==null?"":b0)
x=J.ab(a4)!==0?20:21
break
case 20:x=22
return A.d(a1.v(a4).W(),$async$x_)
case 22:a5=d7
if(a5.gaP()){b0=a5.gbL()
b2=$.aG()
b9=b2.aw()
c1=b2.aw()
b2=b2.a8()
o.f_(b0,A.J(["status","active","isDeleted",!1,"deletedAt",new A.a7(b9,b9),"voidReason",new A.a7(c1,c1),"updatedAt",new A.a7(b2,b2)],b1,b4),b8)}case 21:u=10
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
b5=(b0==null?$.f=$.G():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=29
return A.d(A.a_(new A.F(b5)).n("libraries").v(c9).n("students").v(d).W(),$async$x_)
case 29:a6=d7
if(a6.gaP()){b0=a6.G()
b0=A.b1(b0==null?null:b0.h(0,"pendingDueBalance"))
c7=b0==null?null:b0
a7=c7==null?0:c7
a8=C.l.a4(a7-e,0,1/0)
b0=a6.gbL()
b2=$.aG().a8()
o.f_(b0,A.J(["pendingDueBalance",a8,"updatedAt",new A.a7(b2,b2)],b1,y.K),b8)}u=10
x=28
break
case 26:u=25
d1=t.pop()
x=28
break
case 25:x=10
break
case 28:case 24:case 14:x=30
return A.d(o.b.eC(),$async$x_)
case 30:u=32
b0=$.f
b5=(b0==null?$.f=$.G():b0).D("[DEFAULT]")
A.C(b5,$.a5(),!0)
x=35
return A.d(A.a_(new A.F(b5)).n("recycle_bin").v(d4).a.aw(),$async$x_)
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
if(b0!=null)b0.K(y.q).f.a0(A.aI(null,null,null,C.X,C.a9,C.y,null,A.c("Restored "+r.toUpperCase()+" successfully! \u2713",null,null,null,null,null,null,null,null,null),null,C.H,null,null,null,null,null,null,null,null,null,null))
u=2
x=12
break
case 10:u=9
d3=t.pop()
a9=A.ad(d3)
b0=s.c
if(b0!=null)A.ct(b0,a9,"student")
x=12
break
case 9:x=2
break
case 12:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$x_,w)},
aIB(d,e,f,g){var x=null
return A.bA(x,x,!0,x,new B.cLb(new A.ax(C.at,$.ay()),f,g,e),d,x,!0,!0,y.y)},
JQ(d){return this.bhE(d)},
bhE(d){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$JQ=A.j(function(e,f){if(e===1){t.push(f)
x=u}for(;;)switch(x){case 0:l=s.gN().E($.aA(),y.T)
k=l==null?"":l
if(J.ab(k)===0){x=1
break}p=s.c
p.toString
x=3
return A.d(s.aIB(p,"This will permanently destroy this record. This action cannot be undone.","DELETE","Delete Forever?"),$async$JQ)
case 3:if(f!==!0){x=1
break}u=5
p=$.f
o=(p==null?$.f=$.G():p).D("[DEFAULT]")
p=$.a5()
A.C(o,p,!0)
n=A.a_(new A.F(o))
r=A.fu(n,n.gdX().eR())
n=$.f
o=(n==null?$.f=$.G():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a_(new A.F(o)).n("libraries").v(k).n("recycle_bin").v(d)
r.b.ki(n.gbZ())
n=$.f
o=(n==null?$.f=$.G():n).D("[DEFAULT]")
A.C(o,p,!0)
n=A.a_(new A.F(o)).n("libraries").v(k).n("plans").v(d)
r.b.ki(n.gbZ())
x=8
return A.d(r.b.eC(),$async$JQ)
case 8:u=10
n=$.f
o=(n==null?$.f=$.G():n).D("[DEFAULT]")
A.C(o,p,!0)
x=13
return A.d(A.a_(new A.F(o)).n("recycle_bin").v(d).a.aw(),$async$JQ)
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
if(p!=null)p.K(y.q).f.a0(D.cSF)
u=2
x=7
break
case 5:u=4
i=t.pop()
q=A.ad(i)
p=s.c
if(p!=null)A.Tg(p,q)
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$JQ,w)},
z5(d){return this.bjk(d)},
bjk(a2){var x=0,w=A.n(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$z5=A.j(function(a3,a4){if(a3===1){t.push(a4)
x=u}for(;;)switch(x){case 0:d=s.c
d.toString
x=3
return A.d(s.aIB(d,"This will permanently destroy ALL items in the recycle bin. No data can be restored afterwards.","EMPTY","Empty Recycle Bin?"),$async$z5)
case 3:if(a4!==!0){x=1
break}u=5
d=$.f
i=(d==null?$.f=$.G():d).D("[DEFAULT]")
d=$.a5()
A.C(i,d,!0)
x=8
return A.d(A.a_(new A.F(i)).n("libraries").v(a2).n("recycle_bin").W(),$async$z5)
case 8:r=a4
h=$.f
i=(h==null?$.f=$.G():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a_(new A.F(i))
q=A.fu(d,d.gdX().eR())
for(d=r.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){p=d[g]
f=p.gbL()
q.b.ki(f.gbZ())}d=$.f
i=(d==null?$.f=$.G():d).D("[DEFAULT]")
A.C(i,$.a5(),!0)
x=9
return A.d(A.a_(new A.F(i)).n("libraries").v(a2).n("plans").W(),$async$z5)
case 9:o=a4
for(d=o.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){n=d[g]
if(n.G().h(0,"deletedAt")!=null){f=n.gbL()
q.b.ki(f.gbZ())}}x=10
return A.d(q.b.eC(),$async$z5)
case 10:u=12
d=$.f
i=(d==null?$.f=$.G():d).D("[DEFAULT]")
d=$.a5()
A.C(i,d,!0)
x=15
return A.d(A.a_(new A.F(i)).n("recycle_bin").b7(0,"libraryId",a2).W(),$async$z5)
case 15:m=a4
h=$.f
i=(h==null?$.f=$.G():h).D("[DEFAULT]")
A.C(i,d,!0)
d=A.a_(new A.F(i))
l=A.fu(d,d.gdX().eR())
for(d=m.ga3(),h=d.length,g=0;g<d.length;d.length===h||(0,A.Z)(d),++g){k=d[g]
f=k.gbL()
l.b.ki(f.gbZ())}x=16
return A.d(l.b.eC(),$async$z5)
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
if(d!=null)d.K(y.q).f.a0(D.cTv)
u=2
x=7
break
case 5:u=4
a1=t.pop()
j=A.ad(a1)
d=s.c
if(d!=null)A.ct(d,j,"student")
x=7
break
case 4:x=2
break
case 7:case 1:return A.l(v,w)
case 2:return A.k(t.at(-1),w)}})
return A.m($async$z5,w)},
R(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m="Recycle Bin",l="[DEFAULT]",k="libraries",j="recycle_bin",i=o.gN().a_($.aA(),y.T)
if(i==null)i=""
if(i.length===0){x=A.aN(n,n,n,C.c2,n,n,new B.cLr(d),n,n,n,"Back",n)
w=A.aL(d,C.ah,y.J)
w=w==null?n:w.gWO()
return A.fU(!1,A.cj(A.cN(n,n,n,!0,!0,n,n,1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,A.iI(C.a1,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cy),n,n,n,1,n,!0),n,E.VI,n,!1,n,n),new B.cLs(d),y.K)}x=$.f
v=(x==null?$.f=$.G():x).D(l)
x=$.a5()
A.C(v,x,!0)
u=A.a_(new A.F(v)).n(k).v(i).n(j).d7()
w=$.f
v=(w==null?$.f=$.G():w).D(l)
A.C(v,x,!0)
t=A.a_(new A.F(v)).n(k).v(i).n("plans").d7()
w=$.f
v=(w==null?$.f=$.G():w).D(l)
A.C(v,x,!0)
s=A.a_(new A.F(v)).n(j).b7(0,"libraryId",i).d7().hM(new B.cLt())
x=A.aN(n,n,n,C.c2,n,n,new B.cLu(d),n,n,n,"Back",n)
w=A.aL(d,C.ah,y.J)
w=w==null?n:w.gWO()
w=A.iI(C.a1,A.c(w==null?m:w,n,n,n,n,n,n,n,n,n),C.cy)
r=A.a([A.dL(D.b12,D.dth,new B.cLv(o,i),n)],y.p)
q=o.x
p=A.ac(q).i("S<1,hF>")
q=A.V(new A.S(q,new B.cLw(),p),p.i("aE.E"))
return A.fU(!1,A.a53(A.cj(A.cN(r,n,n,!0,!0,n,A.ti(n,n,n,2,!0,n,n,n,new B.cLx(o),n,C.lu,q,n,n),1,n,n,n,!1,n,!1,n,n,x,n,!0,n,n,n,n,n,w,n,n,n,1,n,!0),n,A.fZ(new B.cLy(o,t,s),n,u,y.C),n,!1,n,n),0,6),new B.cLz(d),y.K)}}
var z=a.updateTypes(["a9(wW)","L(wW,wW)"])
B.cL5.prototype={
$1(d){var x=null,w=A.c('Desk "'+this.a+'" is currently assigned to active student "'+A.q(this.b)+'".\n\nTo prevent a double-booking collision, would you like to restore this student with an unassigned seat status?',x,x,x,x,x,x,x,x,x)
return A.bR(A.a([A.b5(C.aY,x,x,x,new B.cL3(d),x,x),A.c2(D.d7u,new B.cL4(d),x)],y.p),x,x,w,x,x,x,x,D.cLR,x)},
$S:6}
B.cL3.prototype={
$0(){A.a3(this.a,!1).O(!1)
return null},
$S:0}
B.cL4.prototype={
$0(){A.a3(this.a,!1).O(!0)
return null},
$S:0}
B.cLb.prototype={
$1(d){var x=this
return new A.f0(new B.cLa(x.a,x.b,x.c,x.d,d),null)},
$S:16}
B.cLa.prototype={
$2(d,e){var x,w,v,u=this,t=null,s=u.a,r=C.c.m(s.a.a),q=u.b,p=A.c(u.c,t,t,t,t,t,C.bE,t,t,t),o=y.p
s=A.y(A.a([A.c(u.d,t,t,t,t,t,t,t,t,t),C.Q,A.c('To confirm, please type "'+q+'" below:',t,t,t,t,t,A.A(t,t,A.I(d).ax.fy,t,t,t,t,t,t,t,t,t,t,t,C.W,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),C.M,A.bl(t,C.a7,!0,t,!0,C.y,t,A.bo(),s,t,t,t,t,t,2,A.c3(t,C.S,t,C.cB,t,t,t,t,!0,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,t,q,t,t,t,t,t,t,t,t,t,!0,!0,!1,t,t,t,t,t,t,t,t,t,t,t,t,t,t),C.F,!0,t,!0,t,!1,t,C.am,t,t,t,t,t,t,t,t,1,t,t,!1,"\u2022",t,new B.cL7(e),t,t,t,!1,t,t,!1,t,!0,t,C.a5,t,t,t,t,t,t,t,t,t,t,t,t,!0,C.O,t,C.P,t,t,t,t)],o),C.x,t,C.f,C.C,0,C.n)
x=u.e
w=A.b5(C.aY,t,t,t,new B.cL8(x),t,t)
v=A.b_(C.a2,t,t,t,t,t,t,t,t)
return A.bR(A.a([w,A.c2(D.dsM,r.toUpperCase()===q?new B.cL9(x):t,v)],o),t,t,s,t,D.aZi,t,t,p,t)},
$S:30}
B.cL7.prototype={
$1(d){return this.a.$1(new B.cL6())},
$S:7}
B.cL6.prototype={
$0(){},
$S:0}
B.cL8.prototype={
$0(){A.a3(this.a,!1).O(!1)
return null},
$S:0}
B.cL9.prototype={
$0(){A.a3(this.a,!1).O(!0)
return null},
$S:0}
B.cLs.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ag(x).c
w===$&&A.b()
if(w.d9())A.ag(x).O(null)
else A.ag(x).aV("/admin/home",null)},
$S:23}
B.cLr.prototype={
$0(){var x=this.a,w=A.ag(x).c
w===$&&A.b()
return w.d9()?A.ag(x).O(null):A.ag(x).aV("/admin/home",null)},
$S:0}
B.cLt.prototype={
$1(d){A.fb().$1("Global bin query note: "+A.q(d))},
$S:4}
B.cLz.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=A.ag(x).c
w===$&&A.b()
if(w.d9())A.ag(x).O(null)
else A.ag(x).aV("/admin/home",null)},
$S:23}
B.cLu.prototype={
$0(){var x=this.a,w=A.ag(x).c
w===$&&A.b()
return w.d9()?A.ag(x).O(null):A.ag(x).aV("/admin/home",null)},
$S:0}
B.cLv.prototype={
$0(){return this.a.z5(this.b)},
$S:0}
B.cLx.prototype={
$1(d){var x=this.a
x.q(new B.cLq(x,d))},
$S:26}
B.cLq.prototype={
$0(){var x=this.a
x.w=x.x[this.b]},
$S:0}
B.cLw.prototype={
$1(d){return A.n5(null,null,d)},
$S:2005}
B.cLy.prototype={
$2(d,e){var x=null,w=e.c
if(w!=null)return A.aF(new A.P(C.bq,A.y(A.a([D.b36,C.E,A.c(A.iD(w,x),x,x,x,x,x,C.Ht,C.an,x,x)],y.p),C.k,x,C.f,C.C,0,C.n),x),x,x)
return A.fZ(new B.cLp(this.a,this.c,e),x,this.b,y.C)},
$S:70}
B.cLp.prototype={
$2(d,e){return A.fZ(new B.cLo(this.a,this.c,e),null,this.b,y.C)},
$S:312}
B.cLo.prototype={
$2(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=null,i="originalData",h="type",g="name",f={},e=this.b
if(e.a===C.fb&&e.b==null)return C.bj
x=y.N
w=A.K(x,y.v)
e=e.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ie(0,x,t)
o=A.qJ(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.ga9(),new B.wW(r.ga9(),p.toLowerCase(),n))}e=this.c.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
m=r.G()
if(m.h(0,"deletedAt")!=null&&!w.ao(r.ga9())){t=A.qJ(j,j,x,u)
t.B(0,m)
t.j(0,"id",r.ga9())
t.j(0,h,"plan")
p=m.h(0,g)
t.j(0,g,p==null?"Plan":p)
p=m.h(0,g)
t.j(0,"displayName",p==null?"Plan":p)
w.j(0,r.ga9(),new B.wW(r.ga9(),"plan",t))}}e=a0.b
if(e!=null)for(e=e.ga3(),v=e.length,u=y.f,t=y.z,s=0;s<e.length;e.length===v||(0,A.Z)(e),++s){r=e[s]
if(!w.ao(r.ga9())){q=r.G()
if(u.b(q.h(0,i))){p=u.a(q.h(0,i)).ie(0,x,t)
o=A.qJ(j,j,x,t)
o.B(0,p)
o.B(0,q)
n=o}else n=q
p=n.h(0,h)
p=J.B(p==null?"student":p)
w.j(0,r.ga9(),new B.wW(r.ga9(),p.toLowerCase(),n))}}e=w.$ti.i("d2<2>")
l=A.V(new A.d2(w,e),e.i("O.E"))
C.h.dk(l,new B.cLf())
f.a=null
e=this.a
x=e.w
if(x==="Students"){x=A.ac(l).i("al<1>")
k=A.V(new A.al(l,new B.cLg(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Receipts & Payments"||x==="Receipts"||x==="Payments"){x=A.ac(l).i("al<1>")
k=A.V(new A.al(l,new B.cLh(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Plans"){x=A.ac(l).i("al<1>")
k=A.V(new A.al(l,new B.cLi(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Sections"){x=A.ac(l).i("al<1>")
k=A.V(new A.al(l,new B.cLj(),x),x.i("O.E"))
f.a=k
x=k}else if(x==="Announcements"){x=A.ac(l).i("al<1>")
k=A.V(new A.al(l,new B.cLk(),x),x.i("O.E"))
f.a=k
x=k}else{f.a=l
x=l}x=x.length
if(x===0){e=e.w
return new A.zN(C.jl,"No deleted "+(e==="All"?"items":e.toLowerCase())+" found!","Deleted items appear here for 30 days and can be restored anytime.",j,j,j)}return A.kH(A.ly(j,new B.cLl(f,e),x,C.i8,j,new B.cLm(),!1),new B.cLn(e))},
$S:70}
B.cLf.prototype={
$2(d,e){var x,w,v,u="deletedAt",t=d.c.h(0,u),s=e.c.h(0,u)
if(t instanceof A.e_)x=A.fh(t.gbq())
else x=typeof t=="string"?A.dQ(t):null
if(s instanceof A.e_)w=A.fh(s.gbq())
else w=typeof s=="string"?A.dQ(s):null
v=x==null
if(v&&w==null)return 0
if(v)return 1
if(w==null)return-1
return w.bh(0,x)},
$S:z+1}
B.cLg.prototype={
$1(d){return d.b==="student"},
$S:z+0}
B.cLh.prototype={
$1(d){var x=d.b
return x==="receipt"||x==="payment"},
$S:z+0}
B.cLi.prototype={
$1(d){return d.b==="plan"},
$S:z+0}
B.cLj.prototype={
$1(d){return d.b==="section"},
$S:z+0}
B.cLk.prototype={
$1(d){return d.b==="announcement"},
$S:z+0}
B.cLn.prototype={
$0(){var x=0,w=A.n(y.H),v=this
var $async$$0=A.j(function(d,e){if(d===1)return A.k(e,w)
for(;;)switch(x){case 0:v.a.q(new B.cLc())
x=2
return A.d(A.h5(C.r7,null,y.z),$async$$0)
case 2:return A.l(null,w)}})
return A.m($async$$0,w)},
$S:1}
B.cLc.prototype={
$0(){},
$S:0}
B.cLm.prototype={
$2(d,e){return C.c6},
$S:95}
B.cLl.prototype={
$2(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=null,e="displayName",d="paymentMethod",a0="name",a1=this.a.a[a5],a2=a1.c,a3=a1.b
switch(a3){case"receipt":x=a2.h(0,e)
if(x==null){w=a2.h(0,"receiptNumber")
x="Receipt #"+A.q(w==null?a1.a:w)}w=A.b1(a2.h(0,"amount"))
w=w==null?f:C.l.P(w,0)
w=A.q(w==null?0:w)
v=a2.h(0,d)
u="Amount: \u20b9"+w+" \u2022 Paid via: "+A.q(v==null?"Cash":v)
t=C.d0
s=C.bk
break
case"payment":x=a2.h(0,e)
if(x==null){w=A.b1(a2.h(0,"amount"))
w=w==null?f:C.l.P(w,0)
x="Payment: \u20b9"+A.q(w==null?0:w)}w=a2.h(0,d)
if(w==null)w=a2.h(0,"method")
u="Method: "+A.q(w==null?"Cash":w)
t=C.iB
s=C.X
break
case"plan":x=a2.h(0,a0)
if(x==null)x="Plan"
w=A.q(a2.h(0,"price"))
v=A.q(a2.h(0,"duration"))
r=a2.h(0,"durationUnit")
u="Fee: \u20b9"+w+" \u2022 "+v+" "+A.q(r==null?"months":r)
t=C.mU
s=C.f0
break
case"section":x=a2.h(0,a0)
if(x==null)x="Section / Hall"
w=a2.h(0,"totalSeats")
u=A.q(w==null?"Configured":w)+" seats"
t=C.ry
s=C.cp
break
case"announcement":x=a2.h(0,"title")
if(x==null)x="Announcement"
u=a2.h(0,"message")
if(u==null)u=""
t=C.hP
s=C.f1
break
case"student":default:x=a2.h(0,a0)
if(x==null)x="Student"
q=a2.h(0,"phone")
if(q==null)q=""
p=a2.h(0,"seatId")
if(p==null)p=""
w=J.eN(q)?"Phone: "+A.q(q):""
u=w+(J.eN(p)?" \u2022 Seat: "+A.q(p):"")
t=C.fs
s=C.bt
break}o=a2.h(0,"deletedAt")
n=""
m=30
if(o!=null){l=o instanceof A.e_?A.fh(o.gbq()):f
if(typeof o=="string")l=A.dQ(o)
if(l!=null){n=A.aC("dd MMM yyyy",f).a2(l)
m=C.j.a4(30-C.j.ad(new A.ae(Date.now(),0,!1).cg(l).a,864e8),0,30)}}w=A.dj(s.k(0.12),f,A.Y(t,s,f,f,f,22),f,f,f)
v=A.c(x,f,f,f,f,f,C.dW,f,f,f)
r=y.p
k=A.a([],r)
if(u.length!==0)k.push(A.c(u,f,f,f,f,f,C.jx,f,f,f))
k.push(C.da)
j=s.k(0.15)
i=A.i(4)
i=A.a([A.t(f,A.c(a3.toUpperCase(),f,f,f,f,f,A.A(f,f,s,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(j,f,f,i,f,f,C.p),f,f,f,f,C.bA,f,f,f),C.D],r)
if(n.length!==0)i.push(A.c("Deleted: "+n,f,f,f,f,f,C.kP,f,f,f))
i.push(C.cn)
j=m<=5
h=j?C.p4:C.f8
g=A.i(4)
i.push(A.t(f,A.c(""+m+" days left",f,f,f,f,f,A.A(f,f,j?C.fz:C.bd,f,f,f,f,f,f,f,f,10,f,f,C.w,f,f,!0,f,f,f,f,f,f,f,f),f,f,f),C.m,f,f,new A.u(h,f,f,g,f,f,C.p),f,f,f,f,C.bA,f,f,f))
k.push(A.r(i,C.k,C.f,C.i,0,f,f))
i=this.b
return A.bZ(!1,f,f,f,!0,f,f,f,!0,f,f,w,f,f,f,f,f,!1,f,f,f,f,f,A.y(k,C.x,f,C.f,C.i,0,C.n),f,f,v,f,A.r(A.a([A.aN(f,f,f,C.a0P,f,f,new B.cLd(i,a1,a2),f,f,f,"Restore "+a3,f),A.aN(f,f,f,C.a2_,f,f,new B.cLe(i,a1),f,f,f,"Delete Forever",f)],r),C.k,C.f,C.C,0,f,f),f)},
$S:101}
B.cLd.prototype={
$0(){return this.a.x_(this.b.a,this.c)},
$S:0}
B.cLe.prototype={
$0(){return this.a.JQ(this.b.a)},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(B.wW,A.a4)
x(B.IO,A.rF)
x(B.aU2,A.qq)
w(A.o2,[B.cL5,B.cLb,B.cL7,B.cLt,B.cLx,B.cLw,B.cLg,B.cLh,B.cLi,B.cLj,B.cLk])
w(A.rD,[B.cL3,B.cL4,B.cL6,B.cL8,B.cL9,B.cLr,B.cLu,B.cLv,B.cLq,B.cLn,B.cLc,B.cLd,B.cLe])
w(A.rE,[B.cLa,B.cLs,B.cLz,B.cLy,B.cLp,B.cLo,B.cLf,B.cLm,B.cLl])})()
A.BA(b.typeUniverse,JSON.parse('{"IO":{"ak":[],"v":[]},"aU2":{"am":["IO"]}}'))
var y=(function rtii(){var x=A.aD
return{J:x("oC"),s:x("a8<e>"),p:x("a8<v>"),j:x("U<@>"),P:x("a6<e,@>"),f:x("a6<@,@>"),K:x("a4"),C:x("d_<a6<e,@>>"),N:x("e"),v:x("wW"),q:x("rk"),y:x("a9"),z:x("@"),T:x("e?"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.aZi=new A.z(C.cJ,36,C.a2,null,null,null)
D.b12=new A.z(C.Cs,null,C.a2,null,null,null)
D.b36=new A.z(C.iA,48,C.a2,null,null,null)
D.aYi=new A.z(C.cJ,null,C.bk,null,null,null)
D.dg6=new A.h("Seat Already Occupied",null,null,null,null,null,null,null,null,null,null)
D.c7Y=x([D.aYi,C.D,D.dg6],y.p)
D.cLR=new A.c8(C.ak,C.f,C.i,C.k,null,C.n,null,0,D.c7Y,null)
D.dnx=new A.h("Permanently deleted.",null,null,null,null,null,null,null,null,null,null)
D.cSF=new A.bF(D.dnx,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d6c=new A.h("Recycle bin emptied.",null,null,null,null,null,null,null,null,null,null)
D.cTv=new A.bF(D.d6c,null,null,null,null,null,null,null,null,null,null,null,null,C.H,!1,null,null,null,C.y,null)
D.d7u=new A.h("Restore Without Seat",null,null,null,null,null,null,null,null,null,null)
D.dsM=new A.h("Delete Permanently",null,null,null,null,null,null,null,null,null,null)
D.dth=new A.h("Empty All",null,C.j6,null,null,null,null,null,null,null,null)})()};
(a=>{a["gdmIzq9FqXPXpE7SNH4UnjSqhO4="]=a.current})($__dart_deferred_initializers__);