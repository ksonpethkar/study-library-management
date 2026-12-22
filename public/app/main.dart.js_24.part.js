((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,C={
e8n(){return new C.FJ(null)},
FJ:function FJ(d){this.a=d},
aM3:function aM3(d){var _=this
_.x=_.w="all"
_.y=""
_.z=100
_.Q=d
_.d=$
_.c=_.a=null},
c2a:function c2a(){},
c2j:function c2j(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t){var _=this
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
c2i:function c2i(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u){var _=this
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
c2e:function c2e(d,e){this.a=d
this.b=e},
c2f:function c2f(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c2c:function c2c(){},
c2d:function c2d(d){this.a=d},
c2g:function c2g(d,e,f){this.a=d
this.b=e
this.c=f},
c2h:function c2h(d){this.a=d},
c2b:function c2b(){},
c2y:function c2y(d){this.a=d},
c2z:function c2z(d,e,f){this.a=d
this.b=e
this.c=f},
c2r:function c2r(){},
c2s:function c2s(d){this.a=d},
c2t:function c2t(d){this.a=d},
c2u:function c2u(d,e){this.a=d
this.b=e},
c2v:function c2v(d){this.a=d},
c2q:function c2q(d){this.a=d},
c2w:function c2w(d){this.a=d},
c2p:function c2p(d,e){this.a=d
this.b=e},
c2x:function c2x(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
c2o:function c2o(){},
c2n:function c2n(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c2l:function c2l(d){this.a=d},
c2k:function c2k(d){this.a=d},
c2m:function c2m(d,e,f){this.a=d
this.b=e
this.c=f},
c29:function c29(d,e){this.a=d
this.b=e},
c28:function c28(d,e){this.a=d
this.b=e},
c27:function c27(d,e){this.a=d
this.b=e},
c26:function c26(d,e){this.a=d
this.b=e}},D,E
J=c[1]
B=c[0]
A=c[2]
C=a.updateHolder(c[11],C)
D=c[16]
E=c[17]
C.FJ.prototype={
a9(){return new C.aM3(new B.ax(A.at,$.ay()))}}
C.aM3.prototype={
u(){var x=this.Q
x.U$=$.ay()
x.Z$=0
this.aA()},
aes(d){d=d.toLowerCase()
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
aet(d,e){d=d.toLowerCase()
if(d==="created"||d==="add"||d==="approved")return e?A.hI:A.cs
if(d==="deleted"||d==="remove"||d==="rejected"||d==="voided")return e?A.jg:A.hd
if(d==="updated"||d==="edit")return e?A.nG:A.f9
if(d==="restored")return e?A.VW:A.W0
if(d==="login"||d==="logout")return e?A.tT:A.ko
if(d==="exported"||d==="imported")return e?A.Bj:A.X2
return e?A.c5:A.lo},
aBf(d,e){var x=this.aet(d,e)
return x.k(e?0.2:0.12)},
a1C(d){if(d instanceof B.dZ)return B.fh(d.gbr())
if(typeof d=="string")return B.dO(d)
if(y.k.b(d))return d
return null},
aB_(d){var x,w,v,u,t,s=d.h(0,"actorName")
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
a_L(a4){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0="amount",a1="studentName",a2=a4.h(0,"summary"),a3=a2==null?d:A.c.l(J.B(a2))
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
k=A.c.l(A.c.i0(A.c.l(J.B(a2==null?"":a2)),B.ah("^(Seat\\s*#*|#)+",!1,!1,!1),""))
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
f=x.length!==0?x[0].toUpperCase()+A.c.bq(x,1):"Action"
e=w.length!==0?w[0].toUpperCase()+A.c.bq(w,1):""
a2=v==null?"":v
return A.c.l(f+" "+e+" "+a2)},
bCi(d){var x,w,v,u,t,s=null,r="entityId",q=d.h(0,"action")
q=J.B(q==null?"":q)
x=d.h(0,"entityType")
w=J.B(x==null?"":x).toLowerCase()
if(q.toLowerCase()==="deleted")q=w==="student"||w==="recyclebin"
else q=!1
if(q)return s
q=y.P
v=q.b(d.h(0,"details"))?q.a(d.h(0,"details")):A.fu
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
a_y(d){return this.bjT(d)},
bjT(a2){var x=0,w=B.n(y.H),v,u=this,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$a_y=B.j(function(a3,a4){if(a3===1)return B.k(a4,w)
for(;;)switch(x){case 0:a1=u.c
a1.toString
a1=B.aL(a1,A.ah,y.J)
t=a2.length
if(t===0){t=u.c.J(y.q).f
a1=a1==null?null:a1.gTH()
t.a0(B.aH(null,null,null,null,null,A.y,null,B.c(a1==null?"No audit records found":a1,null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
x=1
break}s=new C.c2a()
for(a1=y.s,r=0,q="Timestamp,Action,Category,Summary,Actor,Role,Email,Platform,RecordId,Reason\n";r<a2.length;a2.length===t||(0,B.Z)(a2),++r){p=a2[r]
o=u.a1C(p.h(0,"timestamp"))
n=o!=null?B.aC("yyyy-MM-dd HH:mm:ss",null).a2(o):""
m=p.h(0,"action")
l=u.aes(J.B(m==null?"":m))
m=p.h(0,"entityType")
m=J.B(m==null?"":m)
k=u.a_L(p)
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
q+=A.h.aY(B.a([s.$1(n),s.$1(l),s.$1(m.toUpperCase()),s.$1(k),s.$1(i),s.$1(h),s.$1(g),s.$1(f),s.$1(e),s.$1(d)],a1),",")+"\n"}a0="audit_log_"+B.aC("yyyyMMdd_HHmm",null).a2(new B.ae(Date.now(),0,!1))+".csv"
x=3
return B.d(B.lV(A.cx.bx(q.charCodeAt(0)==0?q:q),a0,"text/csv",!1),$async$a_y)
case 3:a1=u.c
if(a1!=null)a1.J(y.q).f.a0(B.aH(null,null,null,null,null,A.y,null,B.c("Exported "+a2.length+" audit records ("+a0+")",null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
case 1:return B.l(v,w)}})
return B.m($async$a_y,w)},
bG5(a3,a4){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j="details",i=B.aL(a3,A.ah,y.J),h=B.I(a3).ax.a===A.ay,g=a4.h(0,"action"),f=J.B(g==null?"":g),e=l.aet(f,h),d=l.aBf(f,h),a0=l.a_L(a4),a1=l.a1C(a4.h(0,"timestamp")),a2=a1!=null?B.aC("dd MMMM yyyy, hh:mm:ss a",k).a2(a1):"Unknown date"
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
o=g.b(a4.h(0,"changes"))?B.cB(g.a(a4.h(0,"changes")),y.N,y.z):k
g=y.P
n=g.b(a4.h(0,j))?g.a(a4.h(0,j)):k
m=l.bCi(a4)
g=h?D.aHO:A.B
B.dG(g,new C.c2j(l,d,e,f,a2,s,h,a0,p,i,t,r,q,o,n,m,a3),a3,!0,A.et,!0,!1,y.z)},
aB3(d){var x,w
if(d==null)return"\u2014"
x=A.c.l(J.B(d))
if(x.length===0)return"\u2014"
w=B.dO(x)
if(w!=null&&A.c.m(x,"T"))return B.aC("dd MMM yyyy",null).a2(w)
return x},
aB2(d){var x,w
if(D.akT.ao(d)){x=D.akT.h(0,d)
x.toString
return x}x=B.nd(d,B.ah("([A-Z])",!0,!1,!1),new C.c2b(),null)
w=A.c.l(B.az(x,"_"," "))
if(w.length===0)return d
return w[0].toUpperCase()+A.c.bq(w,1)},
ac4(d,e,f){var x=null,w=y.p,v=B.a([],w)
A.h.B(v,B.a([new B.P(A.xD,B.Y(f,A.aC,x,x,x,16),x),A.D],w))
v.push(B.D(B.y(B.a([B.c(d,x,x,x,x,x,B.A(x,x,A.aC,x,x,x,x,x,x,x,x,11.5,x,x,x,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),A.aM,B.c(e,x,x,x,x,x,A.h6,x,x,x)],w),A.x,x,A.f,A.i,0,A.n),1,x))
return new B.P(A.BN,B.r(v,A.x,A.f,A.i,0,x,x),x)},
buz(d){var x,w
if(this.x==="all")return!0
if(d==null)return!1
x=new B.ae(Date.now(),0,!1)
w=this.x
if(w==="today")return d.gbn()===B.bc(x)&&d.gbi()===B.bx(x)&&d.gbz()===B.cb(x)
if(w==="7d")return d.fb(x.cS(-6048e8))
if(w==="month")return d.gbn()===B.bc(x)&&d.gbi()===B.bx(x)
return!0},
b9R(d){var x,w,v=d.h(0,"action"),u=J.B(v==null?"":v).toLowerCase()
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
buA(d){var x,w,v,u,t,s,r,q,p,o,n=this
if(n.y.length===0)return!0
x=n.a_L(d)
w=n.aB_(d)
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
R(d){var x,w,v=null,u=y.J,t=B.aL(d,A.ah,u),s=this.gN().a_($.aA(),y.T)
if(s==null)s=""
x=B.I(d)
if(s.length===0){t=B.aN(v,v,v,A.c1,v,v,new C.c2y(d),v,v,v,"Back",v)
u=B.aL(d,A.ah,u)
u=u==null?v:u.gLL()
return B.cj(B.cN(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,B.c(u==null?"Audit Trail & Activity Log":u,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0),v,E.VM,v,!1,v,v)}u=$.f
w=(u==null?$.f=$.G():u).D("[DEFAULT]")
B.C(w,$.a5(),!0)
return B.h_(new C.c2z(this,t,x.ax.a===A.ay),v,B.a0(new B.F(w)).n("libraries").v(s).n("audit_log").nC("timestamp",!0).cM(this.z).d8(),y.C)},
EO(d,e){var x=null,w=this.w
return B.eb(x,x,x,B.c(d,x,x,x,x,x,x,x,x,x),x,x,new C.c29(this,e),x,w===e,x,x,A.ae)},
ZA(d,e){var x=null,w=this.x
return B.iH(x,x,x,B.c(d,x,x,x,x,x,A.cZ,x,x,x),x,new C.c27(this,e),w===e,x,x,!1,x,A.ae)}}
var z=a.updateTypes([])
C.c2a.prototype={
$1(d){return'"'+B.az(d,'"','""')+'"'},
$S:14}
C.c2j.prototype={
$1(d){var x=this
return B.aF(new B.cr(A.qL,B.o5(new C.c2i(x.a,x.b,x.c,x.d,x.e,x.f,x.r,x.w,x.x,x.y,x.z,x.Q,x.as,x.at,x.ax,x.ay,d,x.ch),!1,0.65,0.92,0.4),null),null,null)},
$S:588}
C.c2i.prototype={
$2(d,e){var x,w,v,u,t,s,r=this,q=null,p=B.aF(B.t(q,q,A.m,q,q,new B.u(A.c5,q,q,B.i(2),q,q,A.p),q,4,q,A.e2,q,q,q,40),q,q),o=B.i(6),n=r.c,m=B.a1(n,1.2),l=r.a,k=y.p
o=B.a([B.t(q,B.c(l.aes(r.d),q,q,q,q,q,B.A(q,q,n,q,q,q,q,q,q,q,q,11,q,q,A.w,q,q,!0,q,0.8,q,q,q,q,q,q),q,q,q),A.m,q,q,new B.u(r.b,q,m,o,q,q,A.p),q,q,q,q,A.d3,q,q,q),A.ak,B.D(B.c(r.e,q,q,q,q,q,B.A(q,q,A.aC,q,q,q,q,q,q,q,q,12,q,q,q,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),1,q)],k)
m=r.f
if(m.length!==0){x=r.r?A.hF:A.ea
w=B.i(6)
o.push(B.t(q,B.c(m,q,q,q,q,q,D.cYc,q,q,q),A.m,q,q,new B.u(x,q,q,w,q,q,A.p),q,q,q,q,A.cv,q,q,q))}p=B.a([p,B.r(o,A.k,A.f,A.i,0,q,q),A.E,B.c(r.w,q,q,q,q,q,D.cWZ,q,q,q)],k)
o=r.x
if(o.length!==0){m=n.k(0.08)
x=B.i(8)
w=B.a1(n.k(0.3),1)
n=B.Y(A.uM,n,q,q,q,16)
v=r.y
v=v==null?q:v.gak8()
A.h.B(p,B.a([A.a8,B.t(q,B.r(B.a([n,A.D,B.D(B.c((v==null?"Reason / Note":v)+": "+o,q,q,q,q,q,A.Sp,q,q,q),1,q)],k),A.x,A.f,A.i,0,q,q),A.m,q,q,new B.u(m,q,w,x,q,q,A.p),q,q,q,q,A.cg,q,q,q)],k))}p.push(A.ab)
p.push(A.fF)
p.push(A.au)
o=r.y
n=o==null
m=n?q:o.gak7()
if(m==null)m="Performed By"
p.push(l.ac4(m,r.z,A.Mr))
m=r.Q
if(m.length!==0){x=n?q:o.gajQ()
if(x==null)x="Entity Category"
p.push(l.ac4(x,m.toUpperCase(),A.a_e))}m=r.as
if(m.length!==0){x=n?q:o.gak9()
p.push(l.ac4(x==null?"Entity Record ID":x,m,A.rC))}m=r.at
if(m!=null&&m.a!==0){x=n?q:o.gajR()
x=B.c(x==null?"Changes (Before \u2192 After)":x,q,q,q,q,q,A.bG,q,q,q)
w=r.r
v=w?D.X3:D.aI1
u=B.i(10)
t=B.a1(w?A.eW:A.bP,1)
s=B.E(m).i("dh<1,2>")
s=B.fJ(new B.dh(m,s),new C.c2e(l,w),s.i("O.E"),y.D)
m=B.V(s,B.E(s).i("O.E"))
A.h.B(p,B.a([A.E,x,A.N,B.t(q,B.y(m,A.x,q,A.f,A.i,0,A.n),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aK,q,q,1/0)],k))}p.push(new B.cU(new C.c2f(l,r.ax,o,r.r),q))
p.push(A.bm)
m=r.ay
if(m!=null){l=n?q:o.gak6()
A.h.B(p,B.a([B.bd(D.b8_,B.c(l==null?"Open Student Profile":l,q,q,q,q,q,q,q,q,q),new C.c2g(r.ch,r.CW,m),q),A.N],k))}o=n?q:o.gq5()
p.push(B.ic(D.b4C,B.c(o==null?"Close":o,q,q,q,q,q,q,q,q,q),new C.c2h(r.ch),q))
return B.f6(p,e,q,D.aOx,q,q,!1)},
$S:601}
C.c2e.prototype={
$1(d){var x,w,v,u,t,s,r=null,q=d.b,p=y.f.b(q)?B.cB(q,y.N,y.z):A.fu
q=this.a
x=q.aB3(p.h(0,"from"))
w=q.aB3(p.h(0,"to"))
q=B.c(q.aB2(d.a),r,r,r,r,r,B.A(r,r,A.aC,r,r,r,r,r,r,r,r,11.5,r,r,A.w,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
v=A.a2.k(0.12)
u=B.i(6)
u=B.t(r,B.c(x,r,r,r,r,r,D.cYL,r,r,r),A.m,r,r,new B.u(v,r,r,u,r,r,A.p),r,r,r,r,A.cv,r,r,r)
v=A.X.k(0.14)
t=B.i(6)
s=y.p
return new B.P(A.hL,B.y(B.a([q,A.aE,B.r(B.a([new B.db(1,A.bf,u,r),D.cCG,new B.db(1,A.bf,B.t(r,B.c(w,r,r,r,r,r,B.A(r,r,this.b?A.vr:A.cs,r,r,r,r,r,r,r,r,11.5,r,r,A.W,r,r,!0,r,r,r,r,r,r,r,r),r,r,r),A.m,r,r,new B.u(v,r,r,t,r,r,A.p),r,r,r,r,A.cv,r,r,r),r)],s),A.k,A.f,A.i,0,r,r)],s),A.x,r,A.f,A.i,0,A.n),r)},
$S:634}
C.c2f.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.b
p=p==null?q:p.geX()
if(p==null)p=D.aC4
x=p.eA(p,new C.c2c()).e0(0)
if(x.length===0)return A.aJ
p=r.c
p=p==null?q:p.gajW()
p=B.c(p==null?"Operation Summary & Details":p,q,q,q,q,q,A.bG,q,q,q)
w=r.d
v=w?D.X3:A.hs
u=B.i(10)
t=B.a1(w?A.eW:A.bP,1)
s=B.ac(x).i("S<1,P>")
w=B.V(new B.S(x,new C.c2d(r.a),s),s.i("aE.E"))
return B.y(B.a([A.E,p,A.N,B.t(q,B.y(w,A.x,q,A.f,A.i,0,A.n),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aK,q,q,1/0)],y.p),A.x,q,A.f,A.i,0,A.n)},
$S:149}
C.c2c.prototype={
$1(d){var x
if(d.a!=="libraryId"){x=d.b
x=x!=null&&A.c.l(B.q(x)).length!==0}else x=!1
return x},
$S:348}
C.c2d.prototype={
$1(d){var x,w=null,v=this.a.aB2(d.a),u=d.b
if(B.kZ(u))x=u?"Yes":"No"
else x=B.q(u)
return new B.P(A.hL,B.r(B.a([B.bh(B.c(v,w,w,w,w,w,B.A(w,w,A.aC,w,w,w,w,w,w,w,w,12,w,w,A.W,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),w,124),A.D,B.D(B.c(x,w,w,w,w,w,A.au5,w,w,w),1,w)],y.p),A.x,A.f,A.i,0,w,w),w)},
$S:634}
C.c2g.prototype={
$0(){B.a4(this.a,!1).O(null)
B.ag(this.b).b2("/admin/students/"+this.c,null,y.X)},
$S:0}
C.c2h.prototype={
$0(){B.a4(this.a,!1).O(null)
return null},
$S:0}
C.c2b.prototype={
$1(d){return" "+B.q(d.fF(1))},
$S:37}
C.c2y.prototype={
$0(){var x=this.a,w=B.ag(x).c
w===$&&B.b()
return w.da()?B.ag(x).O(null):B.ag(x).aV("/admin/home",null)},
$S:0}
C.c2z.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j=e.b,i=j==null?k:j.ga3()
if(i==null)i=B.a([],y.G)
j=B.ac(i).i("S<1,a6<e,@>>")
x=B.V(new B.S(i,new C.c2r(),j),j.i("aE.E"))
j=this.a
w=B.ac(x).i("al<1>")
v=B.V(new B.al(x,new C.c2s(j),w),w.i("O.E"))
w=B.aN(k,k,k,A.c1,k,k,new C.c2t(d),k,k,k,"Back",k)
u=B.aL(d,A.ah,y.J)
u=u==null?k:u.gLL()
u=B.c(u==null?"Audit Trail & Activity Log":u,k,k,k,k,k,k,k,k,k)
t=this.b
s=t==null
r=s?k:t.gajX()
if(r==null)r="Export CSV"
q=y.p
r=B.a([B.aN(k,k,k,A.ym,k,k,new C.c2u(j,v),k,k,k,r,k)],q)
p=s?k:t.gaka()
if(p==null)p="Search student, phone, receipt, desk, or staff..."
o=j.y.length!==0?B.aN(k,k,k,A.yv,k,k,new C.c2v(j),k,k,k,k,k):k
u=B.cN(r,k,k,!0,!0,k,new B.Xv(new B.P(A.Yo,B.bl(k,A.a7,!1,k,!0,A.y,k,B.bp(),j.Q,k,k,k,k,k,2,B.c4(k,new B.eG(4,B.i(10),A.G),k,A.fG,k,k,k,k,!0,k,k,k,k,k,k,k,!0,k,k,k,k,k,k,k,k,k,k,k,k,k,k,p,k,k,k,k,k,!0,k,k,k,!0,!0,!1,k,A.NN,k,k,k,k,k,k,o,k,k,k,k,k),A.F,!0,k,!0,k,!1,k,A.an,k,k,k,k,k,k,k,k,1,k,k,!1,"\u2022",k,new C.c2w(j),k,k,k,!1,k,k,!1,k,!0,k,A.a5,k,k,k,k,k,k,k,k,k,k,k,k,!0,A.O,k,A.P,k,k,k,k),k),D.cRd,k),1,k,k,k,!1,k,!1,k,k,w,k,!0,k,k,k,k,k,u,k,k,k,1,k,!0)
w=s?k:t.gajY()
w=j.EO(w==null?"All Events":w,"all")
r=s?k:t.gak2()
r=j.EO(r==null?"Students":r,"student")
p=s?k:t.gajZ()
p=j.EO(p==null?"Receipts & Fees":p,"receipt")
o=s?k:t.gak0()
o=j.EO(o==null?"Seats & Layout":o,"seat")
n=s?k:t.gak_()
n=j.EO(n==null?"Requests":n,"request")
m=s?k:t.gak1()
m=j.EO(m==null?"Staff & Security":m,"staff")
l=s?k:t.gak3()
w=B.bP(B.r(B.a([w,A.D,r,A.D,p,A.D,o,A.D,n,A.D,m,A.D,j.EO(l==null?"System & Backup":l,"system")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.BS,k,k,A.al)
r=s?k:t.gajT()
r=j.ZA(r==null?"All Dates":r,"all")
p=s?k:t.gajV()
p=j.ZA(p==null?"Today":p,"today")
o=s?k:t.gajS()
o=j.ZA(o==null?"Last 7 Days":o,"7d")
s=s?k:t.gajU()
return B.cj(u,k,B.y(B.a([w,B.bP(B.r(B.a([r,A.aq,p,A.aq,o,A.aq,j.ZA(s==null?"This Month":s,"month")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.Yu,k,k,A.al),A.c6,B.D(new B.cU(new C.c2x(j,e,i,t,v,this.c),k),1,k)],q),A.k,k,A.f,A.i,0,A.n),k,!1,k,k)},
$S:2002}
C.c2r.prototype={
$1(d){return d.G()},
$S:108}
C.c2s.prototype={
$1(d){var x=this.a
return x.buz(x.a1C(d.h(0,"timestamp")))&&x.b9R(d)&&x.buA(d)},
$S:21}
C.c2t.prototype={
$0(){var x=this.a,w=B.ag(x).c
w===$&&B.b()
return w.da()?B.ag(x).O(null):B.ag(x).aV("/admin/home",null)},
$S:0}
C.c2u.prototype={
$0(){return this.a.a_y(this.b)},
$S:0}
C.c2v.prototype={
$0(){var x=this.a
x.q(new C.c2q(x))},
$S:0}
C.c2q.prototype={
$0(){var x=this.a
x.y=""
x.Q.hV(A.fi)},
$S:0}
C.c2w.prototype={
$1(d){var x=this.a
return x.q(new C.c2p(x,d))},
$S:7}
C.c2p.prototype={
$0(){return this.a.y=A.c.l(this.b).toLowerCase()},
$S:0}
C.c2x.prototype={
$1(d){var x,w,v,u,t=this,s=null
if(t.b.a===A.fb&&t.c.length===0)return A.bj
x=t.c.length
if(x===0){x=t.d
w=x==null
v=w?s:x.gTH()
if(v==null)v="No audit records found"
x=w?s:x.gak5()
return new B.zQ(D.aTJ,v,x==null?"All administrative actions, fee receipts, expenses, and seat changes appear here in real-time.":x,s,s,s)}w=t.e
v=w.length
if(v===0){x=t.d
x=x==null?s:x.gTH()
return B.aF(new B.P(A.fp,B.c(x==null?"No matching audit records for this filter.":x,s,s,s,s,s,A.jy,s,s,s),s),s,s)}u=t.a
x=x>=u.z?1:0
return B.lz(s,new C.c2n(u,w,t.d,t.f),v+x,A.i9,s,new C.c2o(),!1)},
$S:23}
C.c2o.prototype={
$2(d,e){return A.c6},
$S:99}
C.c2n.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j=l.b
if(e===j.length){j=l.c
j=j==null?k:j.gak4()
return new B.P(A.aw,B.aF(B.bD(A.a31,B.c(j==null?"Load older logs":j,k,k,k,k,k,k,k,k,k),new C.c2l(l.a),k),k,k),k)}x=j[e]
j=x.h(0,"action")
w=J.B(j==null?"":j)
j=l.a
v=j.a_L(x)
u=j.aB_(x)
t=j.a1C(x.h(0,"timestamp"))
s=t!=null?B.aC("dd MMM yyyy, hh:mm a",k).a2(t):""
r=l.d
q=j.aet(w,r)
p=j.aBf(w,r)
r=B.i(6)
o=B.a1(q,1.2)
r=B.t(k,B.c(j.aes(w),k,k,k,k,k,B.A(k,k,q,k,k,k,k,k,k,k,k,10,k,k,A.w,k,k,!0,k,0.6,k,k,k,k,k,k),k,k,k),A.m,k,k,new B.u(p,k,o,r,k,k,A.p),k,k,k,k,A.cW,k,k,k)
o=B.c(v,k,k,k,k,k,A.hB,k,k,k)
n=y.p
m=B.a([B.Y(A.Mr,A.aC,k,k,k,13),A.ax,B.D(B.c(u,k,1,A.T,k,k,B.A(k,k,A.aC,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k),1,k)],n)
if(s.length!==0)A.h.B(m,B.a([A.D,B.c(s,k,k,k,k,k,B.A(k,k,A.eb,k,k,k,k,k,k,k,k,11,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k)],n))
return B.bf(!1,k,!0,new B.P(A.iS,B.r(B.a([r,A.a6,B.D(B.y(B.a([o,A.aE,B.r(m,A.k,A.f,A.i,0,k,k)],n),A.x,k,A.f,A.i,0,A.n),1,k),A.aq,A.Ny],n),A.x,A.f,A.i,0,k,k),k),k,!0,k,k,k,k,k,k,k,k,k,k,k,new C.c2m(j,d,x),k,k,k,k,k,k,k)},
$S:66}
C.c2l.prototype={
$0(){var x=this.a
return x.q(new C.c2k(x))},
$S:0}
C.c2k.prototype={
$0(){return this.a.z+=100},
$S:0}
C.c2m.prototype={
$0(){return this.a.bG5(this.b,this.c)},
$S:0}
C.c29.prototype={
$1(d){var x=this.a
return x.q(new C.c28(x,this.b))},
$S:2}
C.c28.prototype={
$0(){return this.a.w=this.b},
$S:0}
C.c27.prototype={
$1(d){var x=this.a
return x.q(new C.c26(x,this.b))},
$S:2}
C.c26.prototype={
$0(){return this.a.x=this.b},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.FJ,B.rE)
x(C.aM3,B.qr)
w(B.o3,[C.c2a,C.c2j,C.c2e,C.c2f,C.c2c,C.c2d,C.c2b,C.c2r,C.c2s,C.c2w,C.c2x,C.c29,C.c27])
w(B.rD,[C.c2i,C.c2z,C.c2o,C.c2n])
w(B.rC,[C.c2g,C.c2h,C.c2y,C.c2t,C.c2u,C.c2v,C.c2q,C.c2p,C.c2l,C.c2k,C.c2m,C.c28,C.c26])})()
B.Bz(b.typeUniverse,JSON.parse('{"FJ":{"ak":[],"v":[]},"aM3":{"am":["FJ"]}}'))
var y=(function rtii(){var x=B.aD
return{J:x("oC"),k:x("ae"),G:x("a8<eK<a6<e,@>>>"),s:x("a8<e>"),p:x("a8<v>"),P:x("a6<e,@>"),f:x("a6<@,@>"),D:x("P"),C:x("d0<a6<e,@>>"),N:x("e"),q:x("rj"),z:x("@"),X:x("a3?"),T:x("e?"),H:x("~")}})();(function constants(){D.aC4=new B.oQ(B.aD("oQ<bq<e,@>>"))
D.aHO=new B.W(1,0.11764705882352941,0.11764705882352941,0.11764705882352941,A.A)
D.aI1=new B.W(1,0.9686274509803922,0.9686274509803922,0.9686274509803922,A.A)
D.X3=new B.W(1,0.1568627450980392,0.1568627450980392,0.1568627450980392,A.A)
D.aOx=new B.ai(20,16,20,32)
D.aTJ=new B.a2(61509,"MaterialIcons",null,!1)
D.b4C=new B.z(A.o7,18,null,null,null,null)
D.b8_=new B.z(A.uN,18,null,null,null,null)
D.cBm={studentName:0,studentId:1,createdStudentId:2,phone:3,email:4,membershipNumber:5,releasedSeat:6,seatId:7,movedToRecycleBin:8,permanentDelete:9,amount:10,voidedAmount:11,oldAmount:12,newAmount:13,receiptNumber:14,paymentMethod:15,method:16,requestType:17,rejectionReason:18,planName:19,planStartDate:20,planEndDate:21,membershipStatus:22,pendingDueBalance:23,walletBalance:24,title:25,category:26,itemType:27,displayName:28}
D.akT=new B.aQ(D.cBm,["Student Name","Student ID","Student ID","Phone","Email","Membership #","Released Seat","Desk / Seat","Moved to Recycle Bin","Permanent Delete","Amount (\u20b9)","Voided Amount (\u20b9)","Previous Amount (\u20b9)","New Amount (\u20b9)","Receipt #","Payment Method","Payment Method","Request Type","Rejection Reason","Plan Name","Plan Start","Plan End","Status","Pending Dues (\u20b9)","Wallet Credit (\u20b9)","Title","Category","Item Type","Item Name"],B.aD("aQ<e,e>"))
D.b86=new B.z(A.kw,14,A.aQ,null,null,null)
D.cCG=new B.P(A.BV,D.b86,null)
D.cRd=new B.an(1/0,60)
D.cWZ=new B.R(!0,null,null,null,null,null,17.5,A.w,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cYc=new B.R(!0,null,null,null,null,null,10.5,A.W,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cYL=new B.R(!0,A.hR,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,A.hm,null,null,null,null,null,null,null,null)})()};
(a=>{a["SBpBjr3hVLMEe7BK6igG3l81tTQ="]=a.current})($__dart_deferred_initializers__);