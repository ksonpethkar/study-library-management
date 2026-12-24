((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,C={
e7U(){return new C.FH(null)},
FH:function FH(d){this.a=d},
aM2:function aM2(d){var _=this
_.x=_.w="all"
_.y=""
_.z=100
_.Q=d
_.d=$
_.c=_.a=null},
c28:function c28(){},
c2h:function c2h(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t){var _=this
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
_.Q=o
_.as=p
_.at=q
_.ax=r
_.ay=s
_.ch=t},
c2g:function c2g(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u){var _=this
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
_.Q=o
_.as=p
_.at=q
_.ax=r
_.ay=s
_.ch=t
_.CW=u},
c2c:function c2c(d,e){this.a=d
this.b=e},
c2d:function c2d(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c2a:function c2a(){},
c2b:function c2b(d){this.a=d},
c2e:function c2e(d,e,f){this.a=d
this.b=e
this.c=f},
c2f:function c2f(d){this.a=d},
c29:function c29(){},
c2w:function c2w(d){this.a=d},
c2x:function c2x(d,e,f){this.a=d
this.b=e
this.c=f},
c2p:function c2p(){},
c2q:function c2q(d){this.a=d},
c2r:function c2r(d){this.a=d},
c2s:function c2s(d,e){this.a=d
this.b=e},
c2t:function c2t(d){this.a=d},
c2o:function c2o(d){this.a=d},
c2u:function c2u(d){this.a=d},
c2n:function c2n(d,e){this.a=d
this.b=e},
c2v:function c2v(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
c2m:function c2m(){},
c2l:function c2l(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c2j:function c2j(d){this.a=d},
c2i:function c2i(d){this.a=d},
c2k:function c2k(d,e,f){this.a=d
this.b=e
this.c=f},
c27:function c27(d,e){this.a=d
this.b=e},
c26:function c26(d,e){this.a=d
this.b=e},
c25:function c25(d,e){this.a=d
this.b=e},
c24:function c24(d,e){this.a=d
this.b=e}},D,E
J=c[1]
B=c[0]
A=c[2]
C=a.updateHolder(c[11],C)
D=c[16]
E=c[17]
C.FH.prototype={
a9(){return new C.aM2(new B.ax(A.at,$.ay()))}}
C.aM2.prototype={
u(){var x=this.Q
x.U$=$.ay()
x.a_$=0
this.aA()},
aep(d){d=d.toLowerCase()
if(d==="created"||d==="add")return"CREATED"
if(d==="deleted"||d==="remove")return"DELETED"
if(d==="updated"||d==="edit")return"UPDATED"
if(d==="restored")return"RESTORED"
if(d==="login")return"LOGIN"
if(d==="logout")return"LOGOUT"
if(d==="approved")return"APPROVED"
if(d==="rejected")return"REJECTED"
if(d==="voided")return"VOIDED"
if(d==="exported")return"EXPORT"
if(d==="imported")return"RESTORE"
return d.toUpperCase()},
aeq(d,e){d=d.toLowerCase()
if(d==="created"||d==="add"||d==="approved")return e?A.hJ:A.ct
if(d==="deleted"||d==="remove"||d==="rejected"||d==="voided")return e?A.jf:A.hc
if(d==="updated"||d==="edit")return e?A.nF:A.fR
if(d==="restored")return e?A.VJ:A.VP
if(d==="login"||d==="logout")return e?A.tT:A.kp
if(d==="exported"||d==="imported")return e?A.Bi:A.WR
return e?A.c6:A.lp},
aBc(d,e){var x=this.aeq(d,e)
return x.k(e?0.2:0.12)},
a1z(d){if(d instanceof B.e_)return B.fh(d.gbp())
if(typeof d=="string")return B.dQ(d)
if(y.k.b(d))return d
return null},
aAX(d){var x,w,v,u,t,s=d.h(0,"actorName")
if(s==null)s=d.h(0,"userName")
x=A.c.l(J.B(s==null?"":s))
s=d.h(0,"actorRole")
w=A.c.l(J.B(s==null?"":s))
s=d.h(0,"userEmail")
v=A.c.l(J.B(s==null?"":s))
s=d.h(0,"platform")
u=A.c.l(J.B(s==null?"":s))
if(x.length!==0)t=w.length!==0?x+" ("+w+")":x
else t=v.length!==0?v:"Admin"
return u.length!==0?t+" \u2022 "+u:t},
a_I(a4){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0="amount",a1="studentName",a2=a4.h(0,"summary"),a3=a2==null?d:A.c.l(J.B(a2))
if(a3!=null&&a3.length!==0)return a3
a2=a4.h(0,"action")
x=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityType")
w=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityName")
v=a2==null?d:A.c.l(J.B(a2))
a2=y.P
u=a2.b(a4.h(0,"details"))?a2.a(a4.h(0,"details")):B.K(y.N,y.z)
if(w==="receipt"){a2=u.h(0,"receiptNumber")
if(a2==null)a2=v
t=J.B(a2==null?"":a2)
s=u.h(0,a0)!=null?"\u20b9"+B.q(u.h(0,a0)):""
if(x==="voided"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.c.l("Voided Receipt #"+a2+" "+r)}if(x==="deleted"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.c.l("Deleted Fee Receipt #"+a2+" "+r)}if(x==="created"){a2=t.length!==0?t:""
r=s.length!==0?"("+s+")":""
return A.c.l("Generated Fee Receipt #"+a2+" "+r)}return A.c.l("Receipt #"+(t.length!==0?t:"")+" ("+x+")")}if(w==="payment"){a2=v==null?u.h(0,a1):v
q=J.B(a2==null?"":a2)
a2=u.h(0,a0)
if(a2==null)a2=u.h(0,"voidedAmount")
s=a2==null?u.h(0,"deletedAmount"):a2
if(s==null)s=""
p=J.B(s).length!==0?"\u20b9"+B.q(s):""
a2=u.h(0,"event")
o=a2==null?d:J.B(a2)
if(o==null)o=x
n=q.length!==0?" for "+q:""
if(x==="voided"||o==="payment_voided")return A.c.l("Voided Payment "+p+n)
if(x==="deleted")return A.c.l("Deleted Payment Record "+p+n)
if(x==="created")return A.c.l("Recorded Payment "+p+n)
return A.c.l("Payment Updated "+p+n)}if(w==="expense"){a2=v==null?u.h(0,"title"):v
m=J.B(a2==null?"Expense":a2)
s=u.h(0,a0)!=null?" (\u20b9"+B.q(u.h(0,a0))+")":""
if(x==="created")return"Added Expense: "+m+s
if(x==="deleted")return"Deleted Expense: "+m+s
return"Updated Expense: "+m+s}if(w==="recyclebin"){a2=v==null?u.h(0,"displayName"):v
return"Permanently Deleted "+J.B(a2==null?"Item":a2)+" from Recycle Bin"}if(w==="student"){if((v==null?d:v.length!==0)===!0)a2=v
else{a2=u.h(0,"name")
if(a2==null)a2=u.h(0,a1)
if(a2==null)a2="Student"}l=J.B(a2)
if(x==="created")return"Enrolled Student: "+l
if(x==="deleted")return"Moved Student to Recycle Bin: "+l
if(x==="restored")return"Restored Student from Bin: "+l
if(J.p(u.h(0,"seatAssigned"),!0))return"Assigned Seat to "+l
return"Updated Student: "+l}if(w==="seat"||w==="section"){a2=v==null?u.h(0,"seatId"):v
if(a2==null)a2=u.h(0,"sectionName")
k=A.c.l(A.c.hS(A.c.l(J.B(a2==null?"":a2)),B.ah("^(Seat\\s*#*|#)+",!1,!1,!1),""))
if(x==="updated")return"Updated Seat / Layout "+(k.length!==0?"#"+k:"")
if(x==="created")return"Created Seat / Section "+(k.length!==0?k:"")
return A.c.l(x+" Seat "+k)}if(x==="login"){a2=u.h(0,"email")
j=a2==null?a4.h(0,"userEmail"):a2
return"Admin Login: "+B.q(j==null?"Admin":j)}if(w==="request"){a2=v==null?u.h(0,a1):v
q=J.B(a2==null?"Student":a2)
a2=u.h(0,"requestType")
if(a2==null)a2=u.h(0,"type")
i=J.B(a2==null?"":a2)
h=i.length!==0?" ("+i+")":""
if(x==="approved")return"Approved Request"+h+" for "+q
if(x==="rejected")return"Rejected Request"+h+" for "+q
return"Request"+h+": "+q+" ("+x+")"}if(x==="exported"){a2=u.h(0,"type")
return"Exported "+J.B(a2==null?"Backup":a2)}if(x==="imported")return"Restored Data from Backup File"
a2=a4.h(0,"message")
g=a2==null?d:J.B(a2)
if(g!=null&&g.length!==0)return g
f=x.length!==0?x[0].toUpperCase()+A.c.bo(x,1):"Action"
e=w.length!==0?w[0].toUpperCase()+A.c.bo(w,1):""
a2=v==null?"":v
return A.c.l(f+" "+e+" "+a2)},
bCe(d){var x,w,v,u,t,s=null,r="entityId",q=d.h(0,"action")
q=J.B(q==null?"":q)
x=d.h(0,"entityType")
w=J.B(x==null?"":x).toLowerCase()
if(q.toLowerCase()==="deleted")q=w==="student"||w==="recyclebin"
else q=!1
if(q)return s
q=y.P
v=q.b(d.h(0,"details"))?q.a(d.h(0,"details")):A.fG
if(w==="student"){q=d.h(0,r)
q=q==null?s:J.B(q).length!==0
q=q===!0}else q=!1
if(q)return J.B(d.h(0,r))
q=v.h(0,"createdStudentId")
u=q==null?s:J.B(q)
if(u!=null&&u.length!==0)return u
q=v.h(0,"studentId")
t=q==null?s:J.B(q)
if(t!=null&&t.length!==0)return t
return s},
a_v(d){return this.bjR(d)},
bjR(a2){var x=0,w=B.n(y.H),v,u=this,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$a_v=B.j(function(a3,a4){if(a3===1)return B.k(a4,w)
for(;;)switch(x){case 0:a1=u.c
a1.toString
a1=B.aK(a1,A.ah,y.J)
t=a2.length
if(t===0){t=u.c.K(y.q).f
a1=a1==null?null:a1.gTF()
t.a0(B.aM(null,null,null,null,null,A.y,null,B.c(a1==null?"No audit records found":a1,null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
x=1
break}s=new C.c28()
for(a1=y.s,r=0,q="Timestamp,Action,Category,Summary,Actor,Role,Email,Platform,RecordId,Reason\n";r<a2.length;a2.length===t||(0,B.Z)(a2),++r){p=a2[r]
o=u.a1z(p.h(0,"timestamp"))
n=o!=null?B.aB("yyyy-MM-dd HH:mm:ss",null).a2(o):""
m=p.h(0,"action")
l=u.aep(J.B(m==null?"":m))
m=p.h(0,"entityType")
m=J.B(m==null?"":m)
k=u.a_I(p)
j=p.h(0,"actorName")
i=J.B(j==null?"":j)
j=p.h(0,"actorRole")
h=J.B(j==null?"":j)
j=p.h(0,"userEmail")
g=J.B(j==null?"":j)
j=p.h(0,"platform")
f=J.B(j==null?"":j)
j=p.h(0,"entityId")
e=J.B(j==null?"":j)
j=p.h(0,"reason")
if(j==null){j=p.h(0,"details")
j=j==null?null:J.o(j,"reason")}d=J.B(j==null?"":j)
q+=A.h.aX(B.a([s.$1(n),s.$1(l),s.$1(m.toUpperCase()),s.$1(k),s.$1(i),s.$1(h),s.$1(g),s.$1(f),s.$1(e),s.$1(d)],a1),",")+"\n"}a0="audit_log_"+B.aB("yyyyMMdd_HHmm",null).a2(new B.ae(Date.now(),0,!1))+".csv"
x=3
return B.d(B.lV(A.cx.bw(q.charCodeAt(0)==0?q:q),a0,"text/csv",!1),$async$a_v)
case 3:a1=u.c
if(a1!=null)a1.K(y.q).f.a0(B.aM(null,null,null,null,null,A.y,null,B.c("Exported "+a2.length+" audit records ("+a0+")",null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
case 1:return B.l(v,w)}})
return B.m($async$a_v,w)},
bFZ(a3,a4){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j="details",i=B.aK(a3,A.ah,y.J),h=B.F(a3).ax.a===A.ay,g=a4.h(0,"action"),f=J.B(g==null?"":g),e=l.aeq(f,h),d=l.aBc(f,h),a0=l.a_I(a4),a1=l.a1z(a4.h(0,"timestamp")),a2=a1!=null?B.aB("dd MMMM yyyy, hh:mm:ss a",k).a2(a1):"Unknown date"
g=a4.h(0,"actorName")
x=A.c.l(J.B(g==null?"":g))
g=a4.h(0,"actorRole")
w=A.c.l(J.B(g==null?"":g))
g=a4.h(0,"userEmail")
if(g==null)g=a4.h(0,"userName")
v=A.c.l(J.B(g==null?"Admin":g))
if(x.length!==0){g=w.length!==0?" ("+w+")":""
u=v.length!==0?"\n"+v:""
t=x+g+u}else t=v
g=a4.h(0,"platform")
s=A.c.l(J.B(g==null?"":g))
g=a4.h(0,"entityType")
r=J.B(g==null?"":g)
g=a4.h(0,"entityId")
q=J.B(g==null?"":g)
g=a4.h(0,"reason")
if(g==null){g=a4.h(0,j)
g=g==null?k:J.o(g,"reason")}p=A.c.l(J.B(g==null?"":g))
g=y.f
o=g.b(a4.h(0,"changes"))?B.cJ(g.a(a4.h(0,"changes")),y.N,y.z):k
g=y.P
n=g.b(a4.h(0,j))?g.a(a4.h(0,j)):k
m=l.bCe(a4)
g=h?D.aHA:A.B
B.dG(g,new C.c2h(l,d,e,f,a2,s,h,a0,p,i,t,r,q,o,n,m,a3),a3,!0,A.ei,!0,!1,y.z)},
aB0(d){var x,w
if(d==null)return"\u2014"
x=A.c.l(J.B(d))
if(x.length===0)return"\u2014"
w=B.dQ(x)
if(w!=null&&A.c.m(x,"T"))return B.aB("dd MMM yyyy",null).a2(w)
return x},
aB_(d){var x,w
if(D.akE.ao(d)){x=D.akE.h(0,d)
x.toString
return x}x=B.nb(d,B.ah("([A-Z])",!0,!1,!1),new C.c29(),null)
w=A.c.l(B.az(x,"_"," "))
if(w.length===0)return d
return w[0].toUpperCase()+A.c.bo(w,1)},
ac2(d,e,f){var x=null,w=y.p,v=B.a([],w)
A.h.B(v,B.a([new B.P(A.xB,B.X(f,A.aC,x,x,x,16),x),A.D],w))
v.push(B.D(B.y(B.a([B.c(d,x,x,x,x,x,B.A(x,x,A.aC,x,x,x,x,x,x,x,x,11.5,x,x,x,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),A.aN,B.c(e,x,x,x,x,x,A.hW,x,x,x)],w),A.x,x,A.f,A.i,0,A.n),1,x))
return new B.P(A.BM,B.r(v,A.x,A.f,A.i,0,x,x),x)},
buv(d){var x,w
if(this.x==="all")return!0
if(d==null)return!1
x=new B.ae(Date.now(),0,!1)
w=this.x
if(w==="today")return d.gbn()===B.bb(x)&&d.gbi()===B.bx(x)&&d.gbz()===B.cg(x)
if(w==="7d")return d.f8(x.dk(-6048e8))
if(w==="month")return d.gbn()===B.bb(x)&&d.gbi()===B.bx(x)
return!0},
b9Q(d){var x,w,v=d.h(0,"action"),u=J.B(v==null?"":v).toLowerCase()
v=d.h(0,"entityType")
x=J.B(v==null?"":v).toLowerCase()
switch(this.w){case"student":return x==="student"||A.c.m(u,"student")
case"receipt":return x==="receipt"||x==="payment"||x==="expense"||A.c.m(u,"receipt")
case"seat":v=!0
if(x!=="seat")if(x!=="section")if(!A.c.m(u,"seat")){w=d.h(0,"details")
if((w==null?null:J.o(w,"seatId"))==null){v=d.h(0,"details")
v=(v==null?null:J.o(v,"sectionId"))!=null}}return v
case"request":return x==="request"
case"staff":return x==="staff"||u==="login"||u==="logout"
case"system":return u==="exported"||u==="imported"||x==="settings"||x==="recyclebin"||x==="plan"||x==="announcement"
default:return!0}},
buw(d){var x,w,v,u,t,s,r,q,p,o,n=this
if(n.y.length===0)return!0
x=n.a_I(d)
w=n.aAX(d)
v=d.h(0,"userEmail")
v=J.B(v==null?"":v)
u=d.h(0,"action")
u=J.B(u==null?"":u)
t=d.h(0,"entityType")
t=J.B(t==null?"":t)
s=d.h(0,"entityId")
s=J.B(s==null?"":s)
r=d.h(0,"reason")
r=J.B(r==null?"":r)
q=d.h(0,"details")
q=q==null?null:J.B(q)
if(q==null)q=""
p=d.h(0,"changes")
p=p==null?null:J.B(p)
if(p==null)p=""
o=n.y
return A.c.m(x.toLowerCase(),o)||A.c.m(w.toLowerCase(),o)||A.c.m(v.toLowerCase(),o)||A.c.m(u.toLowerCase(),o)||A.c.m(t.toLowerCase(),o)||A.c.m(s.toLowerCase(),o)||A.c.m(r.toLowerCase(),o)||A.c.m(q.toLowerCase(),o)||A.c.m(p.toLowerCase(),o)},
R(d){var x,w,v=null,u=y.J,t=B.aK(d,A.ah,u),s=this.gM().Z($.aA(),y.T)
if(s==null)s=""
x=B.F(d)
if(s.length===0){t=B.aN(v,v,v,A.c2,v,v,new C.c2w(d),v,v,v,"Back",v)
u=B.aK(d,A.ah,u)
u=u==null?v:u.gLK()
return B.cm(B.cR(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,B.c(u==null?"Audit Trail & Activity Log":u,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0),v,E.Vz,v,!1,v,v)}u=$.f
w=(u==null?$.f=$.H():u).D("[DEFAULT]")
B.C(w,$.a5(),!0)
return B.hk(new C.c2x(this,t,x.ax.a===A.ay),v,B.a0(new B.G(w)).n("libraries").v(s).n("audit_log").pA("timestamp",!0).cN(this.z).dg(),y.C)},
EN(d,e){var x=null,w=this.w
return B.ed(x,x,x,B.c(d,x,x,x,x,x,x,x,x,x),x,x,new C.c27(this,e),x,w===e,x,x,A.ae)},
Zx(d,e){var x=null,w=this.x
return B.iW(x,x,x,B.c(d,x,x,x,x,x,A.cY,x,x,x),x,new C.c25(this,e),w===e,x,x,!1,x,A.ae)}}
var z=a.updateTypes([])
C.c28.prototype={
$1(d){return'"'+B.az(d,'"','""')+'"'},
$S:14}
C.c2h.prototype={
$1(d){var x=this
return B.aF(new B.cq(A.qK,B.oN(new C.c2g(x.a,x.b,x.c,x.d,x.e,x.f,x.r,x.w,x.x,x.y,x.z,x.Q,x.as,x.at,x.ax,x.ay,d,x.ch),!1,0.65,0.92,0.4),null),null,null)},
$S:581}
C.c2g.prototype={
$2(d,e){var x,w,v,u,t,s,r=this,q=null,p=B.aF(B.t(q,q,A.m,q,q,new B.u(A.c6,q,q,B.i(2),q,q,A.p),q,4,q,A.e0,q,q,q,40),q,q),o=B.i(6),n=r.c,m=B.a1(n,1.2),l=r.a,k=y.p
o=B.a([B.t(q,B.c(l.aep(r.d),q,q,q,q,q,B.A(q,q,n,q,q,q,q,q,q,q,q,11,q,q,A.w,q,q,!0,q,0.8,q,q,q,q,q,q),q,q,q),A.m,q,q,new B.u(r.b,q,m,o,q,q,A.p),q,q,q,q,A.d0,q,q,q),A.ak,B.D(B.c(r.e,q,q,q,q,q,B.A(q,q,A.aC,q,q,q,q,q,q,q,q,12,q,q,q,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),1,q)],k)
m=r.f
if(m.length!==0){x=r.r?A.hF:A.e9
w=B.i(6)
o.push(B.t(q,B.c(m,q,q,q,q,q,D.cXI,q,q,q),A.m,q,q,new B.u(x,q,q,w,q,q,A.p),q,q,q,q,A.cs,q,q,q))}p=B.a([p,B.r(o,A.k,A.f,A.i,0,q,q),A.E,B.c(r.w,q,q,q,q,q,D.cWt,q,q,q)],k)
o=r.x
if(o.length!==0){m=n.k(0.08)
x=B.i(8)
w=B.a1(n.k(0.3),1)
n=B.X(A.uL,n,q,q,q,16)
v=r.y
v=v==null?q:v.gak3()
A.h.B(p,B.a([A.a8,B.t(q,B.r(B.a([n,A.D,B.D(B.c((v==null?"Reason / Note":v)+": "+o,q,q,q,q,q,A.Sc,q,q,q),1,q)],k),A.x,A.f,A.i,0,q,q),A.m,q,q,new B.u(m,q,w,x,q,q,A.p),q,q,q,q,A.cg,q,q,q)],k))}p.push(A.ab)
p.push(A.fU)
p.push(A.au)
o=r.y
n=o==null
m=n?q:o.gak2()
if(m==null)m="Performed By"
p.push(l.ac2(m,r.z,A.Mo))
m=r.Q
if(m.length!==0){x=n?q:o.gajL()
if(x==null)x="Entity Category"
p.push(l.ac2(x,m.toUpperCase(),A.a_3))}m=r.as
if(m.length!==0){x=n?q:o.gak4()
p.push(l.ac2(x==null?"Entity Record ID":x,m,A.rC))}m=r.at
if(m!=null&&m.a!==0){x=n?q:o.gajM()
x=B.c(x==null?"Changes (Before \u2192 After)":x,q,q,q,q,q,A.bE,q,q,q)
w=r.r
v=w?D.WS:D.aHO
u=B.i(10)
t=B.a1(w?A.eW:A.bM,1)
s=B.E(m).i("dj<1,2>")
s=B.fK(new B.dj(m,s),new C.c2c(l,w),s.i("O.E"),y.D)
m=B.V(s,B.E(s).i("O.E"))
A.h.B(p,B.a([A.E,x,A.O,B.t(q,B.y(m,A.x,q,A.f,A.i,0,A.n),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aJ,q,q,1/0)],k))}p.push(new B.cV(new C.c2d(l,r.ax,o,r.r),q))
p.push(A.bo)
m=r.ay
if(m!=null){l=n?q:o.gak1()
A.h.B(p,B.a([B.bf(D.b7N,B.c(l==null?"Open Student Profile":l,q,q,q,q,q,q,q,q,q),new C.c2e(r.ch,r.CW,m),q),A.O],k))}o=n?q:o.gq4()
p.push(B.iu(D.b4s,B.c(o==null?"Close":o,q,q,q,q,q,q,q,q,q),new C.c2f(r.ch),q))
return B.fd(p,e,q,D.aOm,q,q,!1)},
$S:1994}
C.c2c.prototype={
$1(d){var x,w,v,u,t,s,r=null,q=d.b,p=y.f.b(q)?B.cJ(q,y.N,y.z):A.fG
q=this.a
x=q.aB0(p.h(0,"from"))
w=q.aB0(p.h(0,"to"))
q=B.c(q.aB_(d.a),r,r,r,r,r,B.A(r,r,A.aC,r,r,r,r,r,r,r,r,11.5,r,r,A.w,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
v=A.a4.k(0.12)
u=B.i(6)
u=B.t(r,B.c(x,r,r,r,r,r,D.cYh,r,r,r),A.m,r,r,new B.u(v,r,r,u,r,r,A.p),r,r,r,r,A.cs,r,r,r)
v=A.X.k(0.14)
t=B.i(6)
s=y.p
return new B.P(A.i7,B.y(B.a([q,A.aE,B.r(B.a([new B.db(1,A.bf,u,r),D.cCA,new B.db(1,A.bf,B.t(r,B.c(w,r,r,r,r,r,B.A(r,r,this.b?A.vr:A.ct,r,r,r,r,r,r,r,r,11.5,r,r,A.W,r,r,!0,r,r,r,r,r,r,r,r),r,r,r),A.m,r,r,new B.u(v,r,r,t,r,r,A.p),r,r,r,r,A.cs,r,r,r),r)],s),A.k,A.f,A.i,0,r,r)],s),A.x,r,A.f,A.i,0,A.n),r)},
$S:429}
C.c2d.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.b
p=p==null?q:p.geX()
if(p==null)p=D.aBP
x=p.ez(p,new C.c2a()).e_(0)
if(x.length===0)return A.aF
p=r.c
p=p==null?q:p.gajR()
p=B.c(p==null?"Operation Summary & Details":p,q,q,q,q,q,A.bE,q,q,q)
w=r.d
v=w?D.WS:A.hs
u=B.i(10)
t=B.a1(w?A.eW:A.bM,1)
s=B.ac(x).i("U<1,P>")
w=B.V(new B.U(x,new C.c2b(r.a),s),s.i("aE.E"))
return B.y(B.a([A.E,p,A.O,B.t(q,B.y(w,A.x,q,A.f,A.i,0,A.n),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aJ,q,q,1/0)],y.p),A.x,q,A.f,A.i,0,A.n)},
$S:134}
C.c2a.prototype={
$1(d){var x
if(d.a!=="libraryId"){x=d.b
x=x!=null&&A.c.l(B.q(x)).length!==0}else x=!1
return x},
$S:319}
C.c2b.prototype={
$1(d){var x,w=null,v=this.a.aB_(d.a),u=d.b
if(B.l0(u))x=u?"Yes":"No"
else x=B.q(u)
return new B.P(A.i7,B.r(B.a([B.bg(B.c(v,w,w,w,w,w,B.A(w,w,A.aC,w,w,w,w,w,w,w,w,12,w,w,A.W,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),w,124),A.D,B.D(B.c(x,w,w,w,w,w,A.atQ,w,w,w),1,w)],y.p),A.x,A.f,A.i,0,w,w),w)},
$S:429}
C.c2e.prototype={
$0(){B.a4(this.a,!1).O(null)
B.af(this.b).b2("/admin/students/"+this.c,null,y.X)},
$S:0}
C.c2f.prototype={
$0(){B.a4(this.a,!1).O(null)
return null},
$S:0}
C.c29.prototype={
$1(d){return" "+B.q(d.fE(1))},
$S:37}
C.c2w.prototype={
$0(){var x=this.a,w=B.af(x).c
w===$&&B.b()
return w.cZ()?B.af(x).O(null):B.af(x).aT("/admin/home",null)},
$S:0}
C.c2x.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j=e.b,i=j==null?k:j.ga3()
if(i==null)i=B.a([],y.G)
j=B.ac(i).i("U<1,a6<e,@>>")
x=B.V(new B.U(i,new C.c2p(),j),j.i("aE.E"))
j=this.a
w=B.ac(x).i("al<1>")
v=B.V(new B.al(x,new C.c2q(j),w),w.i("O.E"))
w=B.aN(k,k,k,A.c2,k,k,new C.c2r(d),k,k,k,"Back",k)
u=B.aK(d,A.ah,y.J)
u=u==null?k:u.gLK()
u=B.c(u==null?"Audit Trail & Activity Log":u,k,k,k,k,k,k,k,k,k)
t=this.b
s=t==null
r=s?k:t.gajS()
if(r==null)r="Export CSV"
q=y.p
r=B.a([B.aN(k,k,k,A.ym,k,k,new C.c2s(j,v),k,k,k,r,k)],q)
p=s?k:t.gak5()
if(p==null)p="Search student, phone, receipt, desk, or staff..."
o=j.y.length!==0?B.aN(k,k,k,A.yv,k,k,new C.c2t(j),k,k,k,k,k):k
u=B.cR(r,k,k,!0,!0,k,new B.Xt(new B.P(A.Yc,B.bo(k,A.a7,!1,k,!0,A.y,k,B.bq(),j.Q,k,k,k,k,k,2,B.c9(k,new B.eJ(4,B.i(10),A.G),k,A.fC,k,k,k,k,!0,k,k,k,k,k,k,k,!0,k,k,k,k,k,k,k,k,k,k,k,k,k,k,p,k,k,k,k,k,!0,k,k,k,!0,!0,!1,k,A.NH,k,k,k,k,k,k,o,k,k,k,k,k),A.F,!0,k,!0,k,!1,k,A.ao,k,k,k,k,k,k,k,k,1,k,k,!1,"\u2022",k,new C.c2u(j),k,k,k,!1,k,k,!1,k,!0,k,A.a5,k,k,k,k,k,k,k,k,k,k,k,k,!0,A.M,k,A.P,k,k,k,k),k),D.cQK,k),1,k,k,k,!1,k,!1,k,k,w,k,!0,k,k,k,k,k,u,k,k,k,1,k,!0)
w=s?k:t.gajT()
w=j.EN(w==null?"All Events":w,"all")
r=s?k:t.gajY()
r=j.EN(r==null?"Students":r,"student")
p=s?k:t.gajU()
p=j.EN(p==null?"Receipts & Fees":p,"receipt")
o=s?k:t.gajW()
o=j.EN(o==null?"Seats & Layout":o,"seat")
n=s?k:t.gajV()
n=j.EN(n==null?"Requests":n,"request")
m=s?k:t.gajX()
m=j.EN(m==null?"Staff & Security":m,"staff")
l=s?k:t.gajZ()
w=B.bP(B.r(B.a([w,A.D,r,A.D,p,A.D,o,A.D,n,A.D,m,A.D,j.EN(l==null?"System & Backup":l,"system")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.BR,k,k,A.aj)
r=s?k:t.gajO()
r=j.Zx(r==null?"All Dates":r,"all")
p=s?k:t.gajQ()
p=j.Zx(p==null?"Today":p,"today")
o=s?k:t.gajN()
o=j.Zx(o==null?"Last 7 Days":o,"7d")
s=s?k:t.gajP()
return B.cm(u,k,B.y(B.a([w,B.bP(B.r(B.a([r,A.aq,p,A.aq,o,A.aq,j.Zx(s==null?"This Month":s,"month")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.Yi,k,k,A.aj),A.c5,B.D(new B.cV(new C.c2v(j,e,i,t,v,this.c),k),1,k)],q),A.k,k,A.f,A.i,0,A.n),k,!1,k,k)},
$S:1996}
C.c2p.prototype={
$1(d){return d.G()},
$S:106}
C.c2q.prototype={
$1(d){var x=this.a
return x.buv(x.a1z(d.h(0,"timestamp")))&&x.b9Q(d)&&x.buw(d)},
$S:22}
C.c2r.prototype={
$0(){var x=this.a,w=B.af(x).c
w===$&&B.b()
return w.cZ()?B.af(x).O(null):B.af(x).aT("/admin/home",null)},
$S:0}
C.c2s.prototype={
$0(){return this.a.a_v(this.b)},
$S:0}
C.c2t.prototype={
$0(){var x=this.a
x.q(new C.c2o(x))},
$S:0}
C.c2o.prototype={
$0(){var x=this.a
x.y=""
x.Q.hV(A.fh)},
$S:0}
C.c2u.prototype={
$1(d){var x=this.a
return x.q(new C.c2n(x,d))},
$S:7}
C.c2n.prototype={
$0(){return this.a.y=A.c.l(this.b).toLowerCase()},
$S:0}
C.c2v.prototype={
$1(d){var x,w,v,u,t=this,s=null
if(t.b.a===A.fa&&t.c.length===0)return A.bm
x=t.c.length
if(x===0){x=t.d
w=x==null
v=w?s:x.gTF()
if(v==null)v="No audit records found"
x=w?s:x.gak0()
return new B.zJ(D.aTB,v,x==null?"All administrative actions, fee receipts, expenses, and seat changes appear here in real-time.":x,s,s,s)}w=t.e
v=w.length
if(v===0){x=t.d
x=x==null?s:x.gTF()
return B.aF(new B.P(A.fo,B.c(x==null?"No matching audit records for this filter.":x,s,s,s,s,s,A.jy,s,s,s),s),s,s)}u=t.a
x=x>=u.z?1:0
return B.lA(s,new C.c2l(u,w,t.d,t.f),v+x,A.i8,s,new C.c2m(),!1)},
$S:24}
C.c2m.prototype={
$2(d,e){return A.c5},
$S:97}
C.c2l.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j=l.b
if(e===j.length){j=l.c
j=j==null?k:j.gak_()
return new B.P(A.aw,B.aF(B.bL(D.b8o,B.c(j==null?"Load older logs":j,k,k,k,k,k,k,k,k,k),new C.c2j(l.a),k),k,k),k)}x=j[e]
j=x.h(0,"action")
w=J.B(j==null?"":j)
j=l.a
v=j.a_I(x)
u=j.aAX(x)
t=j.a1z(x.h(0,"timestamp"))
s=t!=null?B.aB("dd MMM yyyy, hh:mm a",k).a2(t):""
r=l.d
q=j.aeq(w,r)
p=j.aBc(w,r)
r=B.i(6)
o=B.a1(q,1.2)
r=B.t(k,B.c(j.aep(w),k,k,k,k,k,B.A(k,k,q,k,k,k,k,k,k,k,k,10,k,k,A.w,k,k,!0,k,0.6,k,k,k,k,k,k),k,k,k),A.m,k,k,new B.u(p,k,o,r,k,k,A.p),k,k,k,k,A.cV,k,k,k)
o=B.c(v,k,k,k,k,k,A.hB,k,k,k)
n=y.p
m=B.a([B.X(A.Mo,A.aC,k,k,k,13),A.ax,B.D(B.c(u,k,1,A.T,k,k,B.A(k,k,A.aC,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k),1,k)],n)
if(s.length!==0)A.h.B(m,B.a([A.D,B.c(s,k,k,k,k,k,B.A(k,k,A.ea,k,k,k,k,k,k,k,k,11,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k)],n))
return B.bd(!1,k,!0,new B.P(A.iS,B.r(B.a([r,A.a6,B.D(B.y(B.a([o,A.aE,B.r(m,A.k,A.f,A.i,0,k,k)],n),A.x,k,A.f,A.i,0,A.n),1,k),A.aq,A.Nt],n),A.x,A.f,A.i,0,k,k),k),k,!0,k,k,k,k,k,k,k,k,k,k,k,new C.c2k(j,d,x),k,k,k,k,k,k,k)},
$S:67}
C.c2j.prototype={
$0(){var x=this.a
return x.q(new C.c2i(x))},
$S:0}
C.c2i.prototype={
$0(){return this.a.z+=100},
$S:0}
C.c2k.prototype={
$0(){return this.a.bFZ(this.b,this.c)},
$S:0}
C.c27.prototype={
$1(d){var x=this.a
return x.q(new C.c26(x,this.b))},
$S:2}
C.c26.prototype={
$0(){return this.a.w=this.b},
$S:0}
C.c25.prototype={
$1(d){var x=this.a
return x.q(new C.c24(x,this.b))},
$S:2}
C.c24.prototype={
$0(){return this.a.x=this.b},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.FH,B.rI)
x(C.aM2,B.qq)
w(B.o3,[C.c28,C.c2h,C.c2c,C.c2d,C.c2a,C.c2b,C.c29,C.c2p,C.c2q,C.c2u,C.c2v,C.c27,C.c25])
w(B.rH,[C.c2g,C.c2x,C.c2m,C.c2l])
w(B.rG,[C.c2e,C.c2f,C.c2w,C.c2r,C.c2s,C.c2t,C.c2o,C.c2n,C.c2j,C.c2i,C.c2k,C.c26,C.c24])})()
B.Bx(b.typeUniverse,JSON.parse('{"FH":{"ak":[],"v":[]},"aM2":{"am":["FH"]}}'))
var y=(function rtii(){var x=B.aD
return{J:x("oA"),k:x("ae"),G:x("a9<eT<a6<e,@>>>"),s:x("a9<e>"),p:x("a9<v>"),P:x("a6<e,@>"),f:x("a6<@,@>"),D:x("P"),C:x("d_<a6<e,@>>"),N:x("e"),q:x("rk"),z:x("@"),X:x("a3?"),T:x("e?"),H:x("~")}})();(function constants(){D.aBP=new B.oP(B.aD("oP<bn<e,@>>"))
D.aHA=new B.W(1,0.11764705882352941,0.11764705882352941,0.11764705882352941,A.A)
D.aHO=new B.W(1,0.9686274509803922,0.9686274509803922,0.9686274509803922,A.A)
D.WS=new B.W(1,0.1568627450980392,0.1568627450980392,0.1568627450980392,A.A)
D.aOm=new B.ai(20,16,20,32)
D.aTB=new B.a2(61509,"MaterialIcons",null,!1)
D.b4s=new B.z(A.o7,18,null,null,null,null)
D.b7N=new B.z(A.uM,18,null,null,null,null)
D.b8o=new B.z(A.hw,18,null,null,null,null)
D.cBf={studentName:0,studentId:1,createdStudentId:2,phone:3,email:4,membershipNumber:5,releasedSeat:6,seatId:7,movedToRecycleBin:8,permanentDelete:9,amount:10,voidedAmount:11,oldAmount:12,newAmount:13,receiptNumber:14,paymentMethod:15,method:16,requestType:17,rejectionReason:18,planName:19,planStartDate:20,planEndDate:21,membershipStatus:22,pendingDueBalance:23,walletBalance:24,title:25,category:26,itemType:27,displayName:28}
D.akE=new B.aR(D.cBf,["Student Name","Student ID","Student ID","Phone","Email","Membership #","Released Seat","Desk / Seat","Moved to Recycle Bin","Permanent Delete","Amount (\u20b9)","Voided Amount (\u20b9)","Previous Amount (\u20b9)","New Amount (\u20b9)","Receipt #","Payment Method","Payment Method","Request Type","Rejection Reason","Plan Name","Plan Start","Plan End","Status","Pending Dues (\u20b9)","Wallet Credit (\u20b9)","Title","Category","Item Type","Item Name"],B.aD("aR<e,e>"))
D.b7U=new B.z(A.kw,14,A.aQ,null,null,null)
D.cCA=new B.P(A.BU,D.b7U,null)
D.cQK=new B.ao(1/0,60)
D.cWt=new B.R(!0,null,null,null,null,null,17.5,A.w,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cXI=new B.R(!0,null,null,null,null,null,10.5,A.W,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cYh=new B.R(!0,A.hQ,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,A.hm,null,null,null,null,null,null,null,null)})()};
(a=>{a["dNJ4JpB2k+SU4ku3xXD+mlzd3P4="]=a.current})($__dart_deferred_initializers__);