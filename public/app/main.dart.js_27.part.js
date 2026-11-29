((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={
dNi(){return new C.Eh(null)},
Eh:function Eh(d){this.a=d},
aJ_:function aJ_(d){var _=this
_.w="all"
_.x=""
_.y=d
_.d=$
_.c=_.a=null},
bYL:function bYL(d,e,f,g,h,i,j,k,l,m,n){var _=this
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
bYK:function bYK(d,e,f,g,h,i,j,k,l,m,n,o){var _=this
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
bYI:function bYI(){},
bYJ:function bYJ(d){this.a=d},
bYU:function bYU(d){this.a=d},
bYV:function bYV(d){this.a=d},
bYW:function bYW(d){this.a=d},
bYT:function bYT(d){this.a=d},
bYX:function bYX(d){this.a=d},
bYS:function bYS(d,e){this.a=d
this.b=e},
bYY:function bYY(d,e){this.a=d
this.b=e},
bYN:function bYN(){},
bYO:function bYO(){},
bYP:function bYP(d){this.a=d},
bYR:function bYR(){},
bYQ:function bYQ(d,e,f){this.a=d
this.b=e
this.c=f},
bYM:function bYM(d,e,f){this.a=d
this.b=e
this.c=f},
bYH:function bYH(d,e){this.a=d
this.b=e},
bYG:function bYG(d,e){this.a=d
this.b=e}},D,E
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[13],C)
D=c[18]
E=c[19]
C.Eh.prototype={
a9(){return new C.aJ_(new A.ay(B.au,$.ax()))}}
C.aJ_.prototype={
t(){var x=this.y
x.X$=$.ax()
x.Z$=0
this.aD()},
aum(d){d=d.toLowerCase()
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
aaS(d,e){d=d.toLowerCase()
if(d==="created"||d==="add"||d==="approved")return e?B.hc:B.cl
if(d==="deleted"||d==="remove"||d==="rejected"||d==="voided")return e?B.iN:B.hu
if(d==="updated"||d==="edit")return e?B.ob:B.hO
if(d==="restored")return e?B.TL:B.TP
if(d==="login")return e?B.pX:B.jd
if(d==="exported"||d==="imported")return e?B.Ah:B.UL
return e?B.c5:B.ms},
aun(d,e){var x=this.aaS(d,e)
return x.m(e?0.2:0.12)},
aaP(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i="amount",h="studentName",g=d.h(0,"action"),f=J.J(g==null?"":g).toLowerCase()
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
if(f==="deleted"){g=A.q(J.eL(u)?u:"")
s=t.length!==0?"("+t+")":""
return B.d.p("Deleted Fee Receipt #"+g+" "+s)}if(f==="created"){g=A.q(J.eL(u)?u:"")
s=t.length!==0?"("+t+")":""
return B.d.p("Generated Fee Receipt #"+g+" "+s)}return B.d.p("Receipt #"+A.q(J.eL(u)?u:"")+" ("+f+")")}if(x==="payment"){g=v.h(0,i)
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
if(f==="updated")return"Updated Seat / Layout "+(J.eL(o)?"#"+A.q(o):"")
if(f==="created")return"Created Seat / Section "+A.q(J.eL(o)?o:"")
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
k=f.length!==0?f[0].toUpperCase()+B.d.bl(f,1):"Action"
j=x.length!==0?x[0].toUpperCase()+B.d.bl(x,1):""
g=w==null?"":w
return B.d.p(k+" "+j+" "+g)},
bwz(d,e){var x,w,v,u,t,s=this,r="dd MMMM yyyy, hh:mm:ss a",q={},p=A.H(d).ax.a===B.ay,o=e.h(0,"action"),n=J.J(o==null?"":o),m=s.aaS(n,p),l=s.aun(n,p),k=s.aaP(e),j=e.h(0,"timestamp")
q.a="Unknown date"
if(j instanceof A.e4)q.a=A.aL(r,null).a7(A.eM(j.gbo()))
else if(typeof j=="string"){x=A.dH(j)
if(x!=null)q.a=A.aL(r,null).a7(x)}o=e.h(0,"userEmail")
if(o==null)o=e.h(0,"userName")
w=J.J(o==null?"Admin":o)
o=e.h(0,"entityType")
v=J.J(o==null?"":o)
o=e.h(0,"entityId")
u=J.J(o==null?"":o)
o=y.y
t=o.b(e.h(0,"details"))?o.a(e.h(0,"details")):null
o=p?D.aDP:B.B
A.dP(o,new C.bYL(q,s,l,m,n,k,w,v,u,t,p),d,!0,B.ej,!1,!1,y.b)},
a8z(d,e,f){var x=null,w=y.u,v=A.a([],w)
B.h.B(v,A.a([A.W(f,B.az,x,x,16),B.D],w))
v.push(A.bp(A.c(d,x,x,x,x,A.A(x,x,B.az,x,x,x,x,x,x,x,x,12.5,x,x,x,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),x,130))
v.push(A.K(A.c(e,x,x,x,x,B.dV,x,x,x),1,x))
return new A.S(B.AM,A.u(v,B.k,B.f,B.i,0,x,x),x)},
P(d){var x,w,v,u,t,s,r=this,q=null,p=r.gU().a3($.aD(),y.v)
if(p==null)p=""
x=A.H(d)
if(p.length===0)return A.ck(A.cz(q,q,q,!0,!0,q,q,1,q,q,q,!1,q,!1,q,q,A.aK(q,q,q,B.bL,q,q,new C.bYU(d),q,q,q,"Back",q),q,!0,q,q,q,q,q,D.cQ3,q,q,q,1,q,!0),q,E.TE,q,!1,q,q)
w=$.h
v=(w==null?$.h=$.M():w).D("[DEFAULT]")
A.G(v,$.a9(),!0)
u=A.a4(new A.L(v)).n("libraries").v(p).n("audit_log").eg()
w=A.aK(q,q,q,B.bL,q,q,new C.bYV(d),q,q,q,"Back",q)
t=r.x.length!==0?A.aK(q,q,q,B.xo,q,q,new C.bYW(r),q,q,q,q,q):q
s=y.u
return A.ck(A.cz(q,q,q,!0,!0,q,new A.VJ(new A.S(D.aJe,A.bN(q,B.ag,!1,q,!0,B.z,q,A.bO(),r.y,q,q,q,q,q,2,A.cd(q,new A.eW(4,A.i(10),B.F),q,B.hw,q,q,q,q,!0,q,q,q,q,q,q,q,!0,q,q,q,q,q,q,q,q,q,q,q,q,q,q,"Search by student, receipt, action, or admin...",q,q,q,q,q,!0,q,q,q,!0,!0,!1,q,D.aSH,q,q,q,q,q,q,t,q,q,q,q,q),B.H,!0,q,!0,q,!1,q,B.ax,q,q,q,q,q,q,q,q,1,q,q,!1,"\u2022",q,new C.bYX(r),q,q,q,!1,q,q,!1,q,!0,q,B.ac,q,q,q,q,q,q,q,q,q,q,q,q,!0,B.O,q,B.R,q,q,q,q),q),D.cvl,q),1,q,q,q,!1,q,!1,q,q,w,q,!0,q,q,q,q,q,D.d0a,q,q,q,1,q,!0),q,A.z(A.a([A.c4(A.u(A.a([r.Im("All Events","all"),B.D,r.Im("Students","student"),B.D,r.Im("Receipts & Fees","receipt"),B.D,r.Im("Seats & Layout","seat"),B.D,r.Im("Security & Logins","login"),B.D,r.Im("System & Backup","system")],s),B.k,B.f,B.i,0,q,q),q,B.H,q,B.dB,q,q,B.ae),B.c3,A.K(A.hD(new C.bYY(r,x.ax.a===B.ay),q,u,y.t),1,q)],s),B.k,q,B.f,B.i,0,B.o),q,!1,q,q)},
Im(d,e){var x=null,w=this.w
return A.fQ(x,x,A.c(d,x,x,x,x,x,x,x,x),x,x,new C.bYH(this,e),x,w===e,x,x,B.ap)}}
var z=a.updateTypes([])
C.bYL.prototype={
$1(d){var x=this
return A.nv(new C.bYK(x.a,x.b,x.c,x.d,x.e,x.f,x.r,x.w,x.x,x.y,x.z,d),!1,0.6,0.9,0.4)},
$S:150}
C.bYK.prototype={
$2(d,e){var x,w=this,v=null,u=A.aF(A.w(v,v,B.n,v,v,new A.x(B.c5,v,v,A.i(2),v,v,B.t),v,4,v,B.eg,v,v,v,40),v,v),t=A.i(6),s=w.d,r=A.a3(s,1.2),q=w.b,p=y.u
t=A.a([u,A.u(A.a([A.w(v,A.c(q.aum(w.e),v,v,v,v,A.A(v,v,s,v,v,v,v,v,v,v,v,11,v,v,B.w,v,v,!0,v,0.8,v,v,v,v,v,v),v,v,v),B.n,v,v,new A.x(w.c,v,r,t,v,v,B.t),v,v,v,v,B.dd,v,v,v),B.am,A.K(A.c(w.a.a,v,v,v,v,A.A(v,v,B.az,v,v,v,v,v,v,v,v,12,v,v,v,v,v,!0,v,v,v,v,v,v,v,v),v,v,v),1,v)],p),B.k,B.f,B.i,0,v,v),B.E,A.c(w.f,v,v,v,v,B.cY,v,v,v),B.Q,B.fb,B.N,q.a8z("Actor / Performed By",w.r,B.KU)],p)
u=w.w
if(u.length!==0)t.push(q.a8z("Entity Category",u.toUpperCase(),B.XM))
u=w.x
if(u.length!==0)t.push(q.a8z("Entity Record ID",u,B.qK))
u=w.y
if(u!=null&&u.gcO(u)){s=w.z
r=s?D.aEt:B.hb
q=A.i(10)
x=A.a3(s?B.eD:B.bG,1)
u=u.geX()
B.h.B(t,A.a([B.E,D.cWx,B.N,A.w(v,A.z(u.f6(u,new C.bYI(),y.x).dT(0),B.x,v,B.f,B.i,0,B.o),B.n,v,v,new A.x(r,v,x,q,v,v,B.t),v,v,v,v,B.aS,v,v,v)],p))}t.push(B.br)
t.push(A.jV(D.aUb,B.mJ,new C.bYJ(w.Q),v))
return A.fy(t,e,D.aK_,v,v,!1)},
$S:1863}
C.bYI.prototype={
$1(d){var x=null
return new A.S(B.JB,A.u(A.a([A.bp(A.c(d.a,x,x,x,x,A.A(x,x,B.az,x,x,x,x,x,x,x,x,12,x,x,B.a1,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),x,120),A.K(A.c(A.q(d.b),x,x,x,x,B.aqs,x,x,x),1,x)],y.u),B.x,B.f,B.i,0,x,x),x)},
$S:1864}
C.bYJ.prototype={
$0(){A.a7(this.a,!1).R(null)
return null},
$S:0}
C.bYU.prototype={
$0(){var x=this.a,w=A.ae(x).c
w===$&&A.b()
return w.dD()?A.ae(x).R(null):A.ae(x).bd("/admin/home",null)},
$S:0}
C.bYV.prototype={
$0(){var x=this.a,w=A.ae(x).c
w===$&&A.b()
return w.dD()?A.ae(x).R(null):A.ae(x).bd("/admin/home",null)},
$S:0}
C.bYW.prototype={
$0(){var x=this.a
x.u(new C.bYT(x))},
$S:0}
C.bYT.prototype={
$0(){var x=this.a
x.x=""
x.y.i7(B.fw)},
$S:0}
C.bYX.prototype={
$1(d){var x=this.a
return x.u(new C.bYS(x,d))},
$S:8}
C.bYS.prototype={
$0(){return this.a.x=B.d.p(this.b).toLowerCase()},
$S:0}
C.bYY.prototype={
$2(d,e){var x,w,v,u,t
if(e.a===B.fo)return B.be
x=e.b
w=x==null?null:x.ga4()
if(w==null)w=A.a([],y.C)
if(w.length===0)return D.aL8
x=A.ac(w).i("X<1,af<e,@>>")
v=A.Z(new A.X(w,new C.bYN(),x),x.i("aJ.E"))
B.h.e8(v,new C.bYO())
x=this.a
u=A.ac(v).i("av<1>")
t=A.Z(new A.av(v,new C.bYP(x),u),u.i("P.E"))
u=t.length
if(u===0)return D.aA2
return A.ly(null,new C.bYQ(x,t,this.b),u,B.ik,null,new C.bYR(),!1)},
$S:98}
C.bYN.prototype={
$1(d){return d.I()},
$S:118}
C.bYO.prototype={
$2(d,e){var x,w,v="timestamp",u=d.h(0,v),t=e.h(0,v),s=A.aA(1970,1,1,0,0,0,0),r=A.aA(1970,1,1,0,0,0,0)
if(u instanceof A.e4)s=A.eM(u.gbo())
if(t instanceof A.e4)r=A.eM(t.gbo())
if(typeof u=="string"){x=A.dH(u)
s=x==null?s:x}if(typeof t=="string"){w=A.dH(t)
r=w==null?r:w}return r.bf(0,s)},
$S:165}
C.bYP.prototype={
$1(d){var x,w,v,u,t,s=d.h(0,"action"),r=J.J(s==null?"":s).toLowerCase()
s=d.h(0,"entityType")
x=J.J(s==null?"":s).toLowerCase()
s=this.a
w=s.aaP(d)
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
C.bYR.prototype={
$2(d,e){return B.c3},
$S:84}
C.bYQ.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m=null,l=this.b[e],k=l.h(0,"action"),j=J.J(k==null?"":k)
k=this.a
x=k.aaP(l)
w=l.h(0,"userEmail")
if(w==null)w=l.h(0,"userName")
v=J.J(w==null?"Admin":w)
u=l.h(0,"timestamp")
if(u!=null){t=u instanceof A.e4?A.eM(u.gbo()):m
if(typeof u=="string")t=A.dH(u)
s=t!=null?A.aL("dd MMM yyyy, hh:mm a",m).a7(t):""}else s=""
w=this.c
r=k.aaS(j,w)
q=k.aun(j,w)
w=A.i(6)
p=A.a3(r,1.2)
w=A.w(m,A.c(k.aum(j),m,m,m,m,A.A(m,m,r,m,m,m,m,m,m,m,m,10,m,m,B.w,m,m,!0,m,0.6,m,m,m,m,m,m),m,m,m),B.n,m,m,new A.x(q,m,p,w,m,m,B.t),m,m,m,m,B.d7,m,m,m)
p=A.c(x,m,m,m,m,B.i6,m,m,m)
o=y.u
n=A.a([A.W(B.KU,B.az,m,m,13),B.at,A.K(A.c(v,1,B.Y,m,m,A.A(m,m,B.az,m,m,m,m,m,m,m,m,11.5,m,m,m,m,m,!0,m,m,m,m,m,m,m,m),m,m,m),1,m)],o)
if(s.length!==0)B.h.B(n,A.a([B.D,A.c(s,m,m,m,m,A.A(m,m,B.e9,m,m,m,m,m,m,m,m,11,m,m,m,m,m,!0,m,m,m,m,m,m,m,m),m,m,m)],o))
return A.bk(!1,m,!0,new A.S(B.il,A.u(A.a([w,B.a3,A.K(A.z(A.a([p,B.aH,A.u(n,B.k,B.f,B.i,0,m,m)],o),B.x,m,B.f,B.i,0,B.o),1,m),B.ao,B.LL],o),B.x,B.f,B.i,0,m,m),m),m,!0,m,m,m,m,m,m,m,m,m,m,m,new C.bYM(k,d,l),m,m,m,m,m,m,m)},
$S:102}
C.bYM.prototype={
$0(){return this.a.bwz(this.b,this.c)},
$S:0}
C.bYH.prototype={
$1(d){var x=this.a
return x.u(new C.bYG(x,this.b))},
$S:2}
C.bYG.prototype={
$0(){return this.a.w=this.b},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.Eh,A.oP)
x(C.aJ_,A.o3)
w(A.mo,[C.bYL,C.bYI,C.bYX,C.bYN,C.bYP,C.bYH])
w(A.oO,[C.bYK,C.bYY,C.bYO,C.bYR,C.bYQ])
w(A.oN,[C.bYJ,C.bYU,C.bYV,C.bYW,C.bYT,C.bYS,C.bYM,C.bYG])})()
A.vW(b.typeUniverse,JSON.parse('{"Eh":{"ak":[],"v":[]},"aJ_":{"ap":["Eh"]}}'))
var y={C:A.az("a2<fJ<af<e,@>>>"),u:A.az("a2<v>"),y:A.az("af<e,@>"),x:A.az("S"),t:A.az("dq<af<e,@>>"),w:A.az("e"),b:A.az("@"),v:A.az("e?")};(function constants(){D.cWn=new A.f("No matching audit records for this filter.",null,B.iD,null,null,null,null,null,null,null,null)
D.cik=new A.S(B.fq,D.cWn,null)
D.aA2=new A.da(B.a4,null,null,D.cik,null)
D.aDP=new A.T(1,0.11764705882352941,0.11764705882352941,0.11764705882352941,B.A)
D.aEt=new A.T(1,0.1568627450980392,0.1568627450980392,0.1568627450980392,B.A)
D.aJe=new A.aj(16,0,16,10)
D.aK_=new A.aj(20,16,20,32)
D.aON=new A.a1(61509,"MaterialIcons",null,!1)
D.aL8=new A.yE(D.aON,"No audit records found","All your administrative actions, payments, and seat updates will appear here in real-time.",null,null,null)
D.aSH=new A.y(B.tW,20,null,null,null)
D.aUb=new A.y(B.nm,18,null,null,null)
D.cvl=new A.al(1/0,60)
D.cQ3=new A.f("Audit Log",null,null,null,null,null,null,null,null,null,null)
D.cWx=new A.f("Operation Parameters & Details",null,B.bD,null,null,null,null,null,null,null,null)
D.d0a=new A.f("Audit Trail & Activity Log",null,null,null,null,null,null,null,null,null,null)})()};
(a=>{a["uOLlIbag1q7f//sGc5WlezDkU68="]=a.current})($__dart_deferred_initializers__);