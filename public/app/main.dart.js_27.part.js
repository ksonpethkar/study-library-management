((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
dGm(){return new C.E1(null)},
E1:function E1(d){this.a=d},
aCV:function aCV(d){var _=this
_.w="all"
_.x=""
_.y=d
_.d=$
_.c=_.a=null},
bSm:function bSm(d,e,f,g,h,i,j,k,l,m,n){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k
_.x=l
_.y=m
_.z=n},
bSl:function bSl(d,e,f,g,h,i,j,k,l,m,n,o){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k
_.x=l
_.y=m
_.z=n
_.Q=o},
bSj:function bSj(){},
bSk:function bSk(d){this.a=d},
bSv:function bSv(d){this.a=d},
bSw:function bSw(d){this.a=d},
bSx:function bSx(d){this.a=d},
bSu:function bSu(d){this.a=d},
bSy:function bSy(d){this.a=d},
bSt:function bSt(d,e){this.a=d
this.b=e},
bSz:function bSz(d,e){this.a=d
this.b=e},
bSo:function bSo(){},
bSp:function bSp(){},
bSq:function bSq(d){this.a=d},
bSs:function bSs(){},
bSr:function bSr(d,e,f){this.a=d
this.b=e
this.c=f},
bSn:function bSn(d,e,f){this.a=d
this.b=e
this.c=f},
bSi:function bSi(d,e){this.a=d
this.b=e},
bSh:function bSh(d,e){this.a=d
this.b=e}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[13],C)
D=c[18]
E=c[19]
C.E1.prototype={
a6(){return new C.aCV(new A.ay(B.at,$.ax()))}}
C.aCV.prototype={
t(){var x=this.y
x.X$=$.ax()
x.Z$=0
this.aA()},
asv(d){d=d.toLowerCase()
if(d==="created"||d==="add")return"CREATED"
if(d==="deleted"||d==="remove")return"DELETED"
if(d==="updated"||d==="edit")return"UPDATED"
if(d==="restored")return"RESTORED"
if(d==="login")return"LOGIN"
if(d==="approved")return"APPROVED"
if(d==="rejected")return"REJECTED"
if(d==="voided")return"VOIDED"
if(d==="exported")return"BACKUP"
if(d==="imported")return"RESTORE"
return d.toUpperCase()},
a9c(d,e){d=d.toLowerCase()
if(d==="created"||d==="add"||d==="approved")return e?B.fW:B.ch
if(d==="deleted"||d==="remove"||d==="rejected"||d==="voided")return e?B.is:B.ha
if(d==="updated"||d==="edit")return e?B.nA:B.hu
if(d==="restored")return e?B.RU:B.RY
if(d==="login")return e?B.pe:B.iS
if(d==="exported"||d==="imported")return e?B.zg:B.SU
return e?B.c1:B.lT},
asw(d,e){var x=this.a9c(d,e)
return x.m(e?0.2:0.12)},
a99(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i="amount",h="studentName",g=d.h(0,"action"),f=J.J(g==null?"":g).toLowerCase()
g=d.h(0,"entityType")
x=J.J(g==null?"":g).toLowerCase()
g=d.h(0,"entityName")
w=g==null?null:J.J(g)
g=y.y
v=g.b(d.h(0,"details"))?g.a(d.h(0,"details")):A.I(y.w,y.b)
if(x==="receipt"){g=v.h(0,"receiptNumber")
u=g==null?w:g
if(u==null)u=""
t=v.h(0,i)!=null?"\u20b9"+A.q(v.h(0,i)):""
if(f==="deleted"){g=A.q(J.eG(u)?u:"")
s=t.length!==0?"("+t+")":""
return B.d.p("Deleted Fee Receipt #"+g+" "+s)}if(f==="created"){g=A.q(J.eG(u)?u:"")
s=t.length!==0?"("+t+")":""
return B.d.p("Generated Fee Receipt #"+g+" "+s)}return B.d.p("Receipt #"+A.q(J.eG(u)?u:"")+" ("+f+")")}if(x==="payment"){g=v.h(0,i)
t=g==null?v.h(0,"deletedAmount"):g
if(t==null)t=""
r=J.J(t).length!==0?"\u20b9"+A.q(t):""
g=v.h(0,"event")
q=g==null?null:J.J(g)
if((q==null?f:q)==="payment_voided")return B.d.p("Voided Payment "+r)
if(f==="deleted")return B.d.p("Deleted Payment Record "+r)
if(f==="created")return B.d.p("Recorded Payment "+r)
return B.d.p("Payment Updated "+r)}if(x==="student"){g=w==null?v.h(0,"name"):w
p=g==null?v.h(0,h):g
if(p==null)p="Student"
if(f==="created")return"Enrolled Student: "+A.q(p)
if(f==="deleted")return"Moved Student to Recycle Bin: "+A.q(p)
if(f==="restored")return"Restored Student from Bin: "+A.q(p)
if(J.p(v.h(0,"seatAssigned"),!0))return"Assigned Seat to "+A.q(p)
return"Updated Student: "+A.q(p)}if(x==="seat"||x==="section"){g=w==null?v.h(0,"seatId"):w
o=g==null?v.h(0,"sectionName"):g
if(o==null)o=""
if(f==="updated")return"Updated Seat / Layout "+(J.eG(o)?"#"+A.q(o):"")
if(f==="created")return"Created Seat / Section "+A.q(J.eG(o)?o:"")
return B.d.p(f+" Seat "+A.q(o))}if(f==="login"){g=v.h(0,"email")
n=g==null?d.h(0,"userEmail"):g
return"Admin Login: "+A.q(n==null?"Admin":n)}if(x==="request"){m=w==null?v.h(0,h):w
if(m==null)m="Student"
if(f==="approved")return"Approved Admission for "+A.q(m)
if(f==="rejected")return"Rejected Admission for "+A.q(m)
return"Admission Request: "+A.q(m)+" ("+f+")"}if(f==="exported")return"Created Full System Backup"
if(f==="imported")return"Restored Data from Backup File"
g=d.h(0,"message")
l=g==null?null:J.J(g)
if(l!=null&&l.length!==0)return l
k=f.length!==0?f[0].toUpperCase()+B.d.be(f,1):"Action"
j=x.length!==0?x[0].toUpperCase()+B.d.be(x,1):""
g=w==null?"":w
return B.d.p(k+" "+j+" "+g)},
buO(d,e){var x,w,v,u,t,s=this,r="dd MMMM yyyy, hh:mm:ss a",q={},p=A.H(d).ax.a===B.ax,o=e.h(0,"action"),n=J.J(o==null?"":o),m=s.a9c(n,p),l=s.asw(n,p),k=s.a99(e),j=e.h(0,"timestamp")
q.a="Unknown date"
if(j instanceof A.e_)q.a=A.aL(r,null).a9(A.eH(j.gbg()))
else if(typeof j=="string"){x=A.dC(j)
if(x!=null)q.a=A.aL(r,null).a9(x)}o=e.h(0,"userEmail")
if(o==null)o=e.h(0,"userName")
w=J.J(o==null?"Admin":o)
o=e.h(0,"entityType")
v=J.J(o==null?"":o)
o=e.h(0,"entityId")
u=J.J(o==null?"":o)
o=y.y
t=o.b(e.h(0,"details"))?o.a(e.h(0,"details")):null
o=p?D.awm:B.B
A.dP(o,new C.bSm(q,s,l,m,n,k,w,v,u,t,p),d,!0,B.ek,!1,!1,y.b)},
a6U(d,e,f){var x=null,w=y.u,v=A.a([],w)
B.h.B(v,A.a([A.W(f,B.ay,x,x,16),B.D],w))
v.push(A.bo(A.c(d,x,x,x,x,A.A(x,x,B.ay,x,x,x,x,x,x,x,x,12.5,x,x,x,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),x,130))
v.push(A.K(A.c(e,x,x,x,x,B.dK,x,x,x),1,x))
return new A.S(B.zL,A.u(v,B.k,B.f,B.i,0,x,x),x)},
P(d){var x,w,v,u,t,s,r=this,q=null,p=r.gU().a4($.aD(),y.v)
if(p==null)p=""
x=A.H(d)
if(p.length===0)return A.ch(A.cv(q,q,q,!0,!0,q,q,1,q,q,q,!1,q,!1,q,q,A.aK(q,q,q,B.bI,q,q,new C.bSv(d),q,q,q,"Back",q),q,!0,q,q,q,q,q,D.cAx,q,q,q,1,q,!0),q,E.RN,q,!1,q,q)
w=$.h
v=(w==null?$.h=$.M():w).D("[DEFAULT]")
A.G(v,$.a9(),!0)
u=A.a4(new A.L(v)).n("libraries").v(p).n("audit_log").cQ()
w=A.aK(q,q,q,B.bI,q,q,new C.bSw(d),q,q,q,"Back",q)
t=r.x.length!==0?A.aK(q,q,q,B.ws,q,q,new C.bSx(r),q,q,q,q,q):q
s=y.u
return A.ch(A.cv(q,q,q,!0,!0,q,new A.Vn(new A.S(D.aBM,A.bN(q,B.ah,!1,q,!0,B.z,q,A.bO(),r.y,q,q,q,q,q,2,A.ca(q,new A.eP(4,A.i(10),B.F),q,B.hc,q,q,q,q,!0,q,q,q,q,q,q,q,!0,q,q,q,q,q,q,q,q,q,q,q,q,q,q,"Search by student, receipt, action, or admin...",q,q,q,q,q,!0,q,q,q,!0,!0,!1,q,D.aLd,q,q,q,q,q,q,t,q,q,q,q,q),B.H,!0,q,!0,q,!1,q,B.aw,q,q,q,q,q,q,q,q,1,q,q,!1,"\u2022",q,new C.bSy(r),q,q,q,!1,q,q,!1,q,!0,q,B.ac,q,q,q,q,q,q,q,q,q,q,q,q,!0,B.N,q,B.R,q,q,q,q),q),D.cfM,q),1,q,q,q,!1,q,!1,q,q,w,q,!0,q,q,q,q,q,D.cLD,q,q,q,1,q,!0),q,A.z(A.a([A.c2(A.u(A.a([r.GT("All Events","all"),B.D,r.GT("Students","student"),B.D,r.GT("Receipts & Fees","receipt"),B.D,r.GT("Seats & Layout","seat"),B.D,r.GT("Security & Logins","login"),B.D,r.GT("System & Backup","system")],s),B.k,B.f,B.i,0,q,q),q,B.H,q,B.ds,q,q,B.ae),B.c_,A.K(A.hz(new C.bSz(r,x.ax.a===B.ax),q,u,y.t),1,q)],s),B.k,q,B.f,B.i,0,B.o),q,!1,q,q)},
GT(d,e){var x=null,w=this.w
return A.fM(x,x,A.c(d,x,x,x,x,x,x,x,x),x,x,new C.bSi(this,e),x,w===e,x,x,B.ao)}}
var z=a.updateTypes([])
C.bSm.prototype={
$1(d){var x=this
return A.nk(new C.bSl(x.a,x.b,x.c,x.d,x.e,x.f,x.r,x.w,x.x,x.y,x.z,d),!1,0.6,0.9,0.4)},
$S:152}
C.bSl.prototype={
$2(d,e){var x,w=this,v=null,u=A.aF(A.w(v,v,B.n,v,v,new A.x(B.c1,v,v,A.i(2),v,v,B.t),v,4,v,B.e4,v,v,v,40),v,v),t=A.i(6),s=w.d,r=A.a3(s,1.2),q=w.b,p=y.u
t=A.a([u,A.u(A.a([A.w(v,A.c(q.asv(w.e),v,v,v,v,A.A(v,v,s,v,v,v,v,v,v,v,v,11,v,v,B.w,v,v,!0,v,0.8,v,v,v,v,v,v),v,v,v),B.n,v,v,new A.x(w.c,v,r,t,v,v,B.t),v,v,v,v,B.d5,v,v,v),B.al,A.K(A.c(w.a.a,v,v,v,v,A.A(v,v,B.ay,v,v,v,v,v,v,v,v,12,v,v,v,v,v,!0,v,v,v,v,v,v,v,v),v,v,v),1,v)],p),B.k,B.f,B.i,0,v,v),B.E,A.c(w.f,v,v,v,v,B.cP,v,v,v),B.Q,B.eY,B.O,q.a6U("Actor / Performed By",w.r,B.Ja)],p)
u=w.w
if(u.length!==0)t.push(q.a6U("Entity Category",u.toUpperCase(),B.VV))
u=w.x
if(u.length!==0)t.push(q.a6U("Entity Record ID",u,B.q1))
u=w.y
if(u!=null&&u.gc7(u)){s=w.z
r=s?D.ax0:B.fV
q=A.i(10)
x=A.a3(s?B.er:B.bD,1)
u=u.gdA()
B.h.B(t,A.a([B.E,D.cGZ,B.O,A.w(v,A.z(u.dK(u,new C.bSj(),y.x).cv(0),B.x,v,B.f,B.i,0,B.o),B.n,v,v,new A.x(r,v,x,q,v,v,B.t),v,v,v,v,B.aR,v,v,v)],p))}t.push(B.bo)
t.push(A.jP(D.aMI,B.m9,new C.bSk(w.Q),v))
return A.fs(t,e,D.aCw,v,v,!1)},
$S:1855}
C.bSj.prototype={
$1(d){var x=null
return new A.S(B.HS,A.u(A.a([A.bo(A.c(d.a,x,x,x,x,A.A(x,x,B.ay,x,x,x,x,x,x,x,x,12,x,x,B.a1,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),x,120),A.K(A.c(A.q(d.b),x,x,x,x,B.aj2,x,x,x),1,x)],y.u),B.x,B.f,B.i,0,x,x),x)},
$S:1856}
C.bSk.prototype={
$0(){A.a7(this.a,!1).R(null)
return null},
$S:0}
C.bSv.prototype={
$0(){var x=this.a,w=A.ae(x).c
w===$&&A.b()
return w.cs()?A.ae(x).R(null):A.ae(x).b5("/admin/home",null)},
$S:0}
C.bSw.prototype={
$0(){var x=this.a,w=A.ae(x).c
w===$&&A.b()
return w.cs()?A.ae(x).R(null):A.ae(x).b5("/admin/home",null)},
$S:0}
C.bSx.prototype={
$0(){var x=this.a
x.u(new C.bSu(x))},
$S:0}
C.bSu.prototype={
$0(){var x=this.a
x.x=""
x.y.fM(B.fg)},
$S:0}
C.bSy.prototype={
$1(d){var x=this.a
return x.u(new C.bSt(x,d))},
$S:8}
C.bSt.prototype={
$0(){return this.a.x=B.d.p(this.b).toLowerCase()},
$S:0}
C.bSz.prototype={
$2(d,e){var x,w,v,u,t
if(e.a===B.fa)return B.ba
x=e.b
w=x==null?null:x.ga3()
if(w==null)w=A.a([],y.C)
if(w.length===0)return D.aDF
x=A.ac(w).i("X<1,af<f,@>>")
v=A.Z(new A.X(w,new C.bSo(),x),x.i("aJ.E"))
B.h.cK(v,new C.bSp())
x=this.a
u=A.ac(v).i("av<1>")
t=A.Z(new A.av(v,new C.bSq(x),u),u.i("P.E"))
u=t.length
if(u===0)return D.asx
return A.lo(null,new C.bSr(x,t,this.b),u,B.i_,null,new C.bSs(),!1)},
$S:90}
C.bSo.prototype={
$1(d){return d.I()},
$S:119}
C.bSp.prototype={
$2(d,e){var x,w,v="timestamp",u=d.h(0,v),t=e.h(0,v),s=A.aA(1970,1,1,0,0,0,0),r=A.aA(1970,1,1,0,0,0,0)
if(u instanceof A.e_)s=A.eH(u.gbg())
if(t instanceof A.e_)r=A.eH(t.gbg())
if(typeof u=="string"){x=A.dC(u)
s=x==null?s:x}if(typeof t=="string"){w=A.dC(t)
r=w==null?r:w}return r.b8(0,s)},
$S:199}
C.bSq.prototype={
$1(d){var x,w,v,u,t,s=d.h(0,"action"),r=J.J(s==null?"":s).toLowerCase()
s=d.h(0,"entityType")
x=J.J(s==null?"":s).toLowerCase()
s=this.a
w=s.a99(d)
v=d.h(0,"userEmail")
if(v==null)v=d.h(0,"userName")
v=J.J(v==null?"":v)
u=s.w
if(u==="student"&&x!=="student"&&!B.d.k(r,"student"))return!1
if(u==="receipt"&&x!=="receipt"&&x!=="payment"&&!B.d.k(r,"receipt"))return!1
t=!1
if(u==="seat")if(x!=="seat")if(x!=="section")if(!B.d.k(r,"seat")){u=d.h(0,"details")
if((u==null?null:J.o(u,"seatId"))==null){u=d.h(0,"details")
u=(u==null?null:J.o(u,"sectionId"))==null}else u=t}else u=t
else u=t
else u=t
else u=t
if(u)return!1
u=s.w
if(u==="login"&&r!=="login"&&!B.d.k(r,"auth"))return!1
if(u==="system"&&r!=="exported"&&r!=="imported"&&x!=="settings")return!1
s=s.x
if(s.length!==0)if(!(B.d.k(w.toLowerCase(),s)||B.d.k(v.toLowerCase(),s)||B.d.k(r,s)||B.d.k(x,s)))return!1
return!0},
$S:19}
C.bSs.prototype={
$2(d,e){return B.c_},
$S:87}
C.bSr.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m=null,l=this.b[e],k=l.h(0,"action"),j=J.J(k==null?"":k)
k=this.a
x=k.a99(l)
w=l.h(0,"userEmail")
if(w==null)w=l.h(0,"userName")
v=J.J(w==null?"Admin":w)
u=l.h(0,"timestamp")
if(u!=null){t=u instanceof A.e_?A.eH(u.gbg()):m
if(typeof u=="string")t=A.dC(u)
s=t!=null?A.aL("dd MMM yyyy, hh:mm a",m).a9(t):""}else s=""
w=this.c
r=k.a9c(j,w)
q=k.asw(j,w)
w=A.i(6)
p=A.a3(r,1.2)
w=A.w(m,A.c(k.asv(j),m,m,m,m,A.A(m,m,r,m,m,m,m,m,m,m,m,10,m,m,B.w,m,m,!0,m,0.6,m,m,m,m,m,m),m,m,m),B.n,m,m,new A.x(q,m,p,w,m,m,B.t),m,m,m,m,B.d_,m,m,m)
p=A.c(x,m,m,m,m,B.hL,m,m,m)
o=y.u
n=A.a([A.W(B.Ja,B.ay,m,m,13),B.as,A.K(A.c(v,1,B.Y,m,m,A.A(m,m,B.ay,m,m,m,m,m,m,m,m,11.5,m,m,m,m,m,!0,m,m,m,m,m,m,m,m),m,m,m),1,m)],o)
if(s.length!==0)B.h.B(n,A.a([B.D,A.c(s,m,m,m,m,A.A(m,m,B.dZ,m,m,m,m,m,m,m,m,11,m,m,m,m,m,!0,m,m,m,m,m,m,m,m),m,m,m)],o))
return A.bj(!1,m,!0,new A.S(B.i0,A.u(A.a([w,B.a3,A.K(A.z(A.a([p,B.aG,A.u(n,B.k,B.f,B.i,0,m,m)],o),B.x,m,B.f,B.i,0,B.o),1,m),B.an,B.K2],o),B.x,B.f,B.i,0,m,m),m),m,!0,m,m,m,m,m,m,m,m,m,m,m,new C.bSn(k,d,l),m,m,m,m,m,m,m)},
$S:104}
C.bSn.prototype={
$0(){return this.a.buO(this.b,this.c)},
$S:0}
C.bSi.prototype={
$1(d){var x=this.a
return x.u(new C.bSh(x,this.b))},
$S:2}
C.bSh.prototype={
$0(){return this.a.w=this.b},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.E1,A.oD)
x(C.aCV,A.nR)
w(A.mb,[C.bSm,C.bSj,C.bSy,C.bSo,C.bSq,C.bSi])
w(A.oC,[C.bSl,C.bSz,C.bSp,C.bSs,C.bSr])
w(A.oB,[C.bSk,C.bSv,C.bSw,C.bSx,C.bSu,C.bSt,C.bSn,C.bSh])})()
A.vI(b.typeUniverse,JSON.parse('{"E1":{"ak":[],"v":[]},"aCV":{"ap":["E1"]}}'))
var y={C:A.az("a2<fF<af<f,@>>>"),u:A.az("a2<v>"),y:A.az("af<f,@>"),x:A.az("S"),t:A.az("dl<af<f,@>>"),w:A.az("f"),b:A.az("@"),v:A.az("f?")};(function constants(){D.cGP=new A.e("No matching audit records for this filter.",null,B.ih,null,null,null,null,null,null,null,null)
D.c2L=new A.S(B.fc,D.cGP,null)
D.asx=new A.d5(B.a4,null,null,D.c2L,null)
D.awm=new A.T(1,0.11764705882352941,0.11764705882352941,0.11764705882352941,B.A)
D.ax0=new A.T(1,0.1568627450980392,0.1568627450980392,0.1568627450980392,B.A)
D.aBM=new A.aj(16,0,16,10)
D.aCw=new A.aj(20,16,20,32)
D.aHj=new A.a1(61509,"MaterialIcons",null,!1)
D.aDF=new A.yo(D.aHj,"No audit records found","All your administrative actions, payments, and seat updates will appear here in real-time.",null,null,null)
D.aLd=new A.y(B.ta,20,null,null,null)
D.aMI=new A.y(B.mM,18,null,null,null)
D.cfM=new A.al(1/0,60)
D.cAx=new A.e("Audit Log",null,null,null,null,null,null,null,null,null,null)
D.cGZ=new A.e("Operation Parameters & Details",null,B.bA,null,null,null,null,null,null,null,null)
D.cLD=new A.e("Audit Trail & Activity Log",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["PWwUO+aFrLveezdL0JD/g8sISCQ="]=a.current})($__dart_deferred_initializers__);