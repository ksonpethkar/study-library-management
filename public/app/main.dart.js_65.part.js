((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,C={
eb5(){return new C.FK(null)},
FK:function FK(d){this.a=d},
aMe:function aMe(d){var _=this
_.x=_.w="all"
_.y=""
_.z=100
_.Q=d
_.d=$
_.c=_.a=null},
c2O:function c2O(){},
c2X:function c2X(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t){var _=this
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
c2W:function c2W(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u){var _=this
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
c2S:function c2S(d,e){this.a=d
this.b=e},
c2T:function c2T(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c2Q:function c2Q(){},
c2R:function c2R(d){this.a=d},
c2U:function c2U(d,e,f){this.a=d
this.b=e
this.c=f},
c2V:function c2V(d){this.a=d},
c2P:function c2P(){},
c3d:function c3d(d){this.a=d},
c3c:function c3c(d){this.a=d},
c3e:function c3e(d,e,f){this.a=d
this.b=e
this.c=f},
c34:function c34(){},
c35:function c35(d){this.a=d},
c3b:function c3b(d){this.a=d},
c36:function c36(d){this.a=d},
c37:function c37(d,e){this.a=d
this.b=e},
c38:function c38(d){this.a=d},
c33:function c33(d){this.a=d},
c39:function c39(d){this.a=d},
c32:function c32(d,e){this.a=d
this.b=e},
c3a:function c3a(d,e,f,g,h,i){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i},
c31:function c31(){},
c30:function c30(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
c2Z:function c2Z(d){this.a=d},
c2Y:function c2Y(d){this.a=d},
c3_:function c3_(d,e,f){this.a=d
this.b=e
this.c=f},
c2N:function c2N(d,e){this.a=d
this.b=e},
c2M:function c2M(d,e){this.a=d
this.b=e},
c2L:function c2L(d,e){this.a=d
this.b=e},
c2K:function c2K(d,e){this.a=d
this.b=e}},D,E,F
J=c[1]
B=c[0]
A=c[2]
C=a.updateHolder(c[24],C)
D=c[38]
E=c[40]
F=c[39]
C.FK.prototype={
a8(){return new C.aMe(new B.az(A.au,$.aA()))}}
C.aMe.prototype={
u(){var x=this.Q
x.U$=$.aA()
x.a_$=0
this.az()},
af0(d){d=d.toLowerCase()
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
af1(d,e){d=d.toLowerCase()
if(d==="created"||d==="add"||d==="approved")return e?A.hM:A.ct
if(d==="deleted"||d==="remove"||d==="rejected"||d==="voided")return e?A.jk:A.he
if(d==="updated"||d==="edit")return e?A.nN:A.fn
if(d==="restored")return e?A.Vz:A.VH
if(d==="login"||d==="logout")return e?A.tT:A.kp
if(d==="exported"||d==="imported")return e?A.Br:A.WH
return e?A.c7:A.lp},
aD9(d,e){var x=this.af1(d,e)
return x.k(e?0.2:0.12)},
a21(d){if(d instanceof B.dN)return B.f0(d.gbo())
if(typeof d=="string")return B.dK(d)
if(y.k.b(d))return d
return null},
aCU(d){var x,w,v,u,t,s=d.h(0,"actorName")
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
a06(a4){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0="amount",a1="studentName",a2=a4.h(0,"summary"),a3=a2==null?d:A.c.l(J.B(a2))
if(a3!=null&&a3.length!==0)return a3
a2=a4.h(0,"action")
x=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityType")
w=J.B(a2==null?"":a2).toLowerCase()
a2=a4.h(0,"entityName")
v=a2==null?d:A.c.l(J.B(a2))
a2=y.P
u=a2.b(a4.h(0,"details"))?a2.a(a4.h(0,"details")):B.J(y.N,y.z)
if(w==="receipt"){a2=u.h(0,"receiptNumber")
if(a2==null)a2=v
t=J.B(a2==null?"":a2)
s=u.h(0,a0)!=null?"\u20b9"+B.t(u.h(0,a0)):""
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
p=J.B(s).length!==0?"\u20b9"+B.t(s):""
a2=u.h(0,"event")
o=a2==null?d:J.B(a2)
if(o==null)o=x
n=q.length!==0?" for "+q:""
if(x==="voided"||o==="payment_voided")return A.c.l("Voided Payment "+p+n)
if(x==="deleted")return A.c.l("Deleted Payment Record "+p+n)
if(x==="created")return A.c.l("Recorded Payment "+p+n)
return A.c.l("Payment Updated "+p+n)}if(w==="expense"){a2=v==null?u.h(0,"title"):v
m=J.B(a2==null?"Expense":a2)
s=u.h(0,a0)!=null?" (\u20b9"+B.t(u.h(0,a0))+")":""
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
k=A.c.l(A.c.hO(A.c.l(J.B(a2==null?"":a2)),B.ah("^(Seat\\s*#*|#)+",!1,!1,!1),""))
if(x==="updated")return"Updated Seat / Layout "+(k.length!==0?"#"+k:"")
if(x==="created")return"Created Seat / Section "+(k.length!==0?k:"")
return A.c.l(x+" Seat "+k)}if(x==="login"){a2=u.h(0,"email")
j=a2==null?a4.h(0,"userEmail"):a2
return"Admin Login: "+B.t(j==null?"Admin":j)}if(w==="request"){a2=v==null?u.h(0,a1):v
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
bEk(d){var x,w,v,u,t,s=null,r="entityId",q=d.h(0,"action")
q=J.B(q==null?"":q)
x=d.h(0,"entityType")
w=J.B(x==null?"":x).toLowerCase()
if(q.toLowerCase()==="deleted")q=w==="student"||w==="recyclebin"
else q=!1
if(q)return s
q=y.P
v=q.b(d.h(0,"details"))?q.a(d.h(0,"details")):A.fx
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
a_U(d){return this.blU(d)},
blU(a2){var x=0,w=B.n(y.H),v,u=this,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$a_U=B.j(function(a3,a4){if(a3===1)return B.k(a4,w)
for(;;)switch(x){case 0:a1=u.c
a1.toString
a1=B.au(a1,A.U,y.J)
t=a2.length
if(t===0){t=u.c.J(y.q).f
a1=a1==null?null:a1.gTP()
t.a0(B.aO(null,null,null,null,null,A.y,null,B.c(a1==null?"No audit records found":a1,null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
x=1
break}s=new C.c2O()
for(a1=y.s,r=0,q="Timestamp,Action,Category,Summary,Actor,Role,Email,Platform,RecordId,Reason\n";r<a2.length;a2.length===t||(0,B.a_)(a2),++r){p=a2[r]
o=u.a21(p.h(0,"timestamp"))
n=o!=null?B.aD("yyyy-MM-dd HH:mm:ss",null).a2(o):""
m=p.h(0,"action")
l=u.af0(J.B(m==null?"":m))
m=p.h(0,"entityType")
m=J.B(m==null?"":m)
k=u.a06(p)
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
q+=A.h.b_(B.a([s.$1(n),s.$1(l),s.$1(m.toUpperCase()),s.$1(k),s.$1(i),s.$1(h),s.$1(g),s.$1(f),s.$1(e),s.$1(d)],a1),",")+"\n"}a0="audit_log_"+B.aD("yyyyMMdd_HHmm",null).a2(new B.ag(Date.now(),0,!1))+".csv"
x=3
return B.d(B.mb(A.cv.bw(q.charCodeAt(0)==0?q:q),a0,"text/csv",!1),$async$a_U)
case 3:a1=u.c
if(a1!=null)a1.J(y.q).f.a0(B.aO(null,null,null,null,null,A.y,null,B.c("Exported "+a2.length+" audit records ("+a0+")",null,null,null,null,null,null,null,null,null),null,A.H,null,null,null,null,null,null,null,null,null,null))
case 1:return B.l(v,w)}})
return B.m($async$a_U,w)},
bI7(a3,a4){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j="details",i=B.au(a3,A.U,y.J),h=B.D(a3).ax.a===A.ar,g=a4.h(0,"action"),f=J.B(g==null?"":g),e=l.af1(f,h),d=l.aD9(f,h),a0=l.a06(a4),a1=l.a21(a4.h(0,"timestamp")),a2=a1!=null?B.aD("dd MMMM yyyy, hh:mm:ss a",k).a2(a1):"Unknown date"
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
o=g.b(a4.h(0,"changes"))?B.cW(g.a(a4.h(0,"changes")),y.N,y.z):k
g=y.P
n=g.b(a4.h(0,j))?g.a(a4.h(0,j)):k
m=l.bEk(a4)
g=h?D.aHh:A.B
B.dJ(g,new C.c2X(l,d,e,f,a2,s,h,a0,p,i,t,r,q,o,n,m,a3),a3,!0,A.eg,!0,!1,y.z)},
aCY(d){var x,w
if(d==null)return"\u2014"
x=A.c.l(J.B(d))
if(x.length===0)return"\u2014"
w=B.dK(x)
if(w!=null&&A.c.m(x,"T"))return B.aD("dd MMM yyyy",null).a2(w)
return x},
aCX(d){var x,w
if(D.ako.ap(d)){x=D.ako.h(0,d)
x.toString
return x}x=B.np(d,B.ah("([A-Z])",!0,!1,!1),new C.c2P(),null)
w=A.c.l(B.aB(x,"_"," "))
if(w.length===0)return d
return w[0].toUpperCase()+A.c.bq(w,1)},
acD(d,e,f){var x=null,w=y.p,v=B.a([],w)
A.h.B(v,B.a([new B.P(A.xA,B.V(f,A.aD,x,x,x,16),x),A.D],w))
v.push(B.E(B.y(B.a([B.c(d,x,x,x,x,x,B.z(x,x,A.aD,x,x,x,x,x,x,x,x,11.5,x,x,x,x,x,!0,x,x,x,x,x,x,x,x),x,x,x),A.aI,B.c(e,x,x,x,x,x,A.i0,x,x,x)],w),A.x,x,A.f,A.i,0,A.n),1,x))
return new B.P(A.BT,B.q(v,A.x,A.f,A.i,0,x,x),x)},
bwE(d){var x,w
if(this.x==="all")return!0
if(d==null)return!1
x=new B.ag(Date.now(),0,!1)
w=this.x
if(w==="today")return d.gbn()===B.bb(x)&&d.gbi()===B.bv(x)&&d.gbz()===B.ce(x)
if(w==="7d")return d.f6(x.df(-6048e8))
if(w==="month")return d.gbn()===B.bb(x)&&d.gbi()===B.bv(x)
return!0},
bbK(d){var x,w,v=d.h(0,"action"),u=J.B(v==null?"":v).toLowerCase()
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
bwF(d){var x,w,v,u,t,s,r,q,p,o,n=this
if(n.y.length===0)return!0
x=n.a06(d)
w=n.aCU(d)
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
R(d){var x,w,v=null,u=y.J,t=B.au(d,A.U,u),s=this.gL().Y($.aC(),y.T)
if(s==null)s=""
x=B.D(d)
if(s.length===0){t=B.aL(v,v,v,A.c0,v,v,new C.c3c(d),v,v,v,"Back",v)
u=B.au(d,A.U,u)
u=u==null?v:u.gLM()
return B.e_(!1,B.cq(B.dc(v,v,v,!0,!0,v,v,1,v,v,v,!1,v,!1,v,v,t,v,!0,v,v,v,v,v,B.c(u==null?"Audit Trail & Activity Log":u,v,v,v,v,v,v,v,v,v),v,v,v,1,v,!0),v,F.Vp,v,!1,v,v),new C.c3d(d),y.K)}u=$.f
w=(u==null?$.f=$.I():u).D("[DEFAULT]")
B.C(w,$.a7(),!0)
return B.h2(new C.c3e(this,t,x.ax.a===A.ar),v,B.a2(new B.G(w)).n("libraries").v(s).n("audit_log").pA("timestamp",!0).cN(this.z).di(),y.C)},
EG(d,e){var x=null,w=this.w
return B.em(x,x,x,B.c(d,x,x,x,x,x,x,x,x,x),x,x,new C.c2N(this,e),x,w===e,x,x,A.ac)},
ZS(d,e){var x=null,w=this.x
return B.j0(x,x,x,B.c(d,x,x,x,x,x,A.cI,x,x,x),x,new C.c2L(this,e),w===e,x,x,!1,x,A.ac)}}
var z=a.updateTypes([])
C.c2O.prototype={
$1(d){return'"'+B.aB(d,'"','""')+'"'},
$S:15}
C.c2X.prototype={
$1(d){var x=this
return B.aF(new B.cl(A.p0,B.oS(new C.c2W(x.a,x.b,x.c,x.d,x.e,x.f,x.r,x.w,x.x,x.y,x.z,x.Q,x.as,x.at,x.ax,x.ay,d,x.ch),!1,0.65,0.92,0.4),null),null,null)},
$S:585}
C.c2W.prototype={
$2(d,e){var x,w,v,u,t,s,r=this,q=null,p=B.aF(B.r(q,q,A.m,q,q,new B.u(A.c7,q,q,B.i(2),q,q,A.p),q,4,q,A.eb,q,q,q,40),q,q),o=B.i(6),n=r.c,m=B.a0(n,1.2),l=r.a,k=y.p
o=B.a([B.r(q,B.c(l.af0(r.d),q,q,q,q,q,B.z(q,q,n,q,q,q,q,q,q,q,q,11,q,q,A.w,q,q,!0,q,0.8,q,q,q,q,q,q),q,q,q),A.m,q,q,new B.u(r.b,q,m,o,q,q,A.p),q,q,q,q,A.df,q,q,q),A.aj,B.E(B.c(r.e,q,q,q,q,q,B.z(q,q,A.aD,q,q,q,q,q,q,q,q,12,q,q,q,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),1,q)],k)
m=r.f
if(m.length!==0){x=r.r?A.hJ:A.eK
w=B.i(6)
o.push(B.r(q,B.c(m,q,q,q,q,q,D.cXp,q,q,q),A.m,q,q,new B.u(x,q,q,w,q,q,A.p),q,q,q,q,A.cr,q,q,q))}p=B.a([p,B.q(o,A.k,A.f,A.i,0,q,q),A.E,B.c(r.w,q,q,q,q,q,D.cWb,q,q,q)],k)
o=r.x
if(o.length!==0){m=n.k(0.08)
x=B.i(8)
w=B.a0(n.k(0.3),1)
n=B.V(A.uP,n,q,q,q,16)
v=r.y
v=v==null?q:v.gakW()
A.h.B(p,B.a([A.ab,B.r(q,B.q(B.a([n,A.D,B.E(B.c((v==null?"Reason / Note":v)+": "+o,q,q,q,q,q,A.S6,q,q,q),1,q)],k),A.x,A.f,A.i,0,q,q),A.m,q,q,new B.u(m,q,w,x,q,q,A.p),q,q,q,q,A.c4,q,q,q)],k))}p.push(A.ae)
p.push(A.fX)
p.push(A.av)
o=r.y
n=o==null
m=n?q:o.gakV()
if(m==null)m="Performed By"
p.push(l.acD(m,r.z,E.Mj))
m=r.Q
if(m.length!==0){x=n?q:o.gakD()
if(x==null)x="Entity Category"
p.push(l.acD(x,m.toUpperCase(),A.ZP))}m=r.as
if(m.length!==0){x=n?q:o.gakX()
p.push(l.acD(x==null?"Entity Record ID":x,m,A.rD))}m=r.at
if(m!=null&&m.a!==0){x=n?q:o.gakE()
x=B.c(x==null?"Changes (Before \u2192 After)":x,q,q,q,q,q,A.bG,q,q,q)
w=r.r
v=w?D.WI:D.aHw
u=B.i(10)
t=B.a0(w?A.fb:A.bP,1)
s=B.H(m).i("dl<1,2>")
s=B.fX(new B.dl(m,s),new C.c2S(l,w),s.i("O.E"),y.D)
m=B.X(s,B.H(s).i("O.E"))
A.h.B(p,B.a([A.E,x,A.N,B.r(q,B.y(m,A.x,q,A.f,A.i,0,A.n),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aK,q,q,1/0)],k))}p.push(new B.cL(new C.c2T(l,r.ax,o,r.r),q))
p.push(A.bo)
m=r.ay
if(m!=null){l=n?q:o.gakU()
A.h.B(p,B.a([B.bi(D.b7s,B.c(l==null?"Open Student Profile":l,q,q,q,q,q,q,q,q,q),new C.c2U(r.ch,r.CW,m),q),A.N],k))}o=n?q:o.gn1()
p.push(B.iM(D.b4b,B.c(o==null?"Close":o,q,q,q,q,q,q,q,q,q),new C.c2V(r.ch),q))
return B.fh(p,e,q,D.aO0,q,q,!1)},
$S:1982}
C.c2S.prototype={
$1(d){var x,w,v,u,t,s,r=null,q=d.b,p=y.f.b(q)?B.cW(q,y.N,y.z):A.fx
q=this.a
x=q.aCY(p.h(0,"from"))
w=q.aCY(p.h(0,"to"))
q=B.c(q.aCX(d.a),r,r,r,r,r,B.z(r,r,A.aD,r,r,r,r,r,r,r,r,11.5,r,r,A.w,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
v=A.a6.k(0.12)
u=B.i(6)
u=B.r(r,B.c(x,r,r,r,r,r,D.cXY,r,r,r),A.m,r,r,new B.u(v,r,r,u,r,r,A.p),r,r,r,r,A.cr,r,r,r)
v=A.Y.k(0.14)
t=B.i(6)
s=y.p
return new B.P(A.ic,B.y(B.a([q,A.aE,B.q(B.a([new B.da(1,A.bg,u,r),D.cCp,new B.da(1,A.bg,B.r(r,B.c(w,r,r,r,r,r,B.z(r,r,this.b?A.vx:A.ct,r,r,r,r,r,r,r,r,11.5,r,r,A.X,r,r,!0,r,r,r,r,r,r,r,r),r,r,r),A.m,r,r,new B.u(v,r,r,t,r,r,A.p),r,r,r,r,A.cr,r,r,r),r)],s),A.k,A.f,A.i,0,r,r)],s),A.x,r,A.f,A.i,0,A.n),r)},
$S:633}
C.c2T.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.b
p=p==null?q:p.geP()
if(p==null)p=D.aBv
x=p.ex(p,new C.c2Q()).e1(0)
if(x.length===0)return A.aG
p=r.c
p=p==null?q:p.gakJ()
p=B.c(p==null?"Operation Summary & Details":p,q,q,q,q,q,A.bG,q,q,q)
w=r.d
v=w?D.WI:A.hu
u=B.i(10)
t=B.a0(w?A.fb:A.bP,1)
s=B.ae(x).i("U<1,P>")
w=B.X(new B.U(x,new C.c2R(r.a),s),s.i("aG.E"))
return B.y(B.a([A.E,p,A.N,B.r(q,B.y(w,A.x,q,A.f,A.i,0,A.n),A.m,q,q,new B.u(v,q,t,u,q,q,A.p),q,q,q,q,A.aK,q,q,1/0)],y.p),A.x,q,A.f,A.i,0,A.n)},
$S:148}
C.c2Q.prototype={
$1(d){var x
if(d.a!=="libraryId"){x=d.b
x=x!=null&&A.c.l(B.t(x)).length!==0}else x=!1
return x},
$S:310}
C.c2R.prototype={
$1(d){var x,w=null,v=this.a.aCX(d.a),u=d.b
if(B.lf(u))x=u?"Yes":"No"
else x=B.t(u)
return new B.P(A.ic,B.q(B.a([B.bh(B.c(v,w,w,w,w,w,B.z(w,w,A.aD,w,w,w,w,w,w,w,w,12,w,w,A.X,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),w,124),A.D,B.E(B.c(x,w,w,w,w,w,A.atD,w,w,w),1,w)],y.p),A.x,A.f,A.i,0,w,w),w)},
$S:633}
C.c2U.prototype={
$0(){B.a4(this.a,!1).N(null)
B.a9(this.b).b2("/admin/students/"+this.c,null,y.X)},
$S:0}
C.c2V.prototype={
$0(){B.a4(this.a,!1).N(null)
return null},
$S:0}
C.c2P.prototype={
$1(d){return" "+B.t(d.fC(1))},
$S:37}
C.c3d.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=B.a9(x).c
w===$&&B.b()
if(w.bU())B.a9(x).N(null)
else B.a9(x).aK("/admin/home",null)},
$S:12}
C.c3c.prototype={
$0(){var x=this.a,w=B.a9(x).c
w===$&&B.b()
return w.bU()?B.a9(x).N(null):B.a9(x).aK("/admin/home",null)},
$S:0}
C.c3e.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null,j=e.b,i=j==null?k:j.ga3()
if(i==null)i=B.a([],y.G)
j=B.ae(i).i("U<1,a6<e,@>>")
x=B.X(new B.U(i,new C.c34(),j),j.i("aG.E"))
j=this.a
w=B.ae(x).i("al<1>")
v=B.X(new B.al(x,new C.c35(j),w),w.i("O.E"))
w=B.aL(k,k,k,A.c0,k,k,new C.c36(d),k,k,k,"Back",k)
u=B.au(d,A.U,y.J)
u=u==null?k:u.gLM()
u=B.c(u==null?"Audit Trail & Activity Log":u,k,k,k,k,k,k,k,k,k)
t=this.b
s=t==null
r=s?k:t.gakK()
if(r==null)r="Export CSV"
q=y.p
r=B.a([B.aL(k,k,k,A.ym,k,k,new C.c37(j,v),k,k,k,r,k)],q)
p=s?k:t.gakY()
if(p==null)p="Search student, phone, receipt, desk, or staff..."
o=j.y.length!==0?B.aL(k,k,k,A.yv,k,k,new C.c38(j),k,k,k,k,k):k
u=B.dc(r,k,k,!0,!0,k,new B.XY(new B.P(A.Y_,B.bl(k,A.a8,!1,k,!0,A.y,k,B.bn(),j.Q,k,k,k,k,k,2,B.c_(k,new B.eS(4,B.i(10),A.G),k,A.fI,k,k,k,k,!0,k,k,k,k,k,k,k,!0,k,k,k,k,k,k,k,k,k,k,k,k,k,k,p,k,k,k,k,k,!0,k,k,k,!0,!0,!1,k,A.NC,k,k,k,k,k,k,o,k,k,k,k,k),A.F,!0,k,!0,k,!1,k,A.am,k,k,k,k,k,k,k,k,1,k,k,!1,"\u2022",k,new C.c39(j),k,k,k,!1,k,k,!1,k,!0,k,A.a4,k,k,k,k,k,k,k,k,k,k,k,k,!0,A.M,k,A.P,k,k,k,k),k),D.cQh,k),1,k,k,k,!1,k,!1,k,k,w,k,!0,k,k,k,k,k,u,k,k,k,1,k,!0)
w=s?k:t.gakL()
w=j.EG(w==null?"All Events":w,"all")
r=s?k:t.gakQ()
r=j.EG(r==null?"Students":r,"student")
p=s?k:t.gakM()
p=j.EG(p==null?"Receipts & Fees":p,"receipt")
o=s?k:t.gakO()
o=j.EG(o==null?"Seats & Layout":o,"seat")
n=s?k:t.gakN()
n=j.EG(n==null?"Requests":n,"request")
m=s?k:t.gakP()
m=j.EG(m==null?"Staff & Security":m,"staff")
l=s?k:t.gakR()
w=B.bP(B.q(B.a([w,A.D,r,A.D,p,A.D,o,A.D,n,A.D,m,A.D,j.EG(l==null?"System & Backup":l,"system")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.xH,k,k,A.ak)
r=s?k:t.gakG()
r=j.ZS(r==null?"All Dates":r,"all")
p=s?k:t.gakI()
p=j.ZS(p==null?"Today":p,"today")
o=s?k:t.gakF()
o=j.ZS(o==null?"Last 7 Days":o,"7d")
s=s?k:t.gakH()
return B.e_(!1,B.cq(u,k,B.y(B.a([w,B.bP(B.q(B.a([r,A.ao,p,A.ao,o,A.ao,j.ZS(s==null?"This Month":s,"month")],q),A.k,A.f,A.i,0,k,k),k,A.F,k,A.Y5,k,k,A.ak),A.ca,B.E(new B.cL(new C.c3a(j,e,i,t,v,this.c),k),1,k)],q),A.k,k,A.f,A.i,0,A.n),k,!1,k,k),new C.c3b(d),y.K)},
$S:1984}
C.c34.prototype={
$1(d){return d.G()},
$S:108}
C.c35.prototype={
$1(d){var x=this.a
return x.bwE(x.a21(d.h(0,"timestamp")))&&x.bbK(d)&&x.bwF(d)},
$S:19}
C.c3b.prototype={
$2(d,e){var x,w
if(d)return
x=this.a
w=B.a9(x).c
w===$&&B.b()
if(w.bU())B.a9(x).N(null)
else B.a9(x).aK("/admin/home",null)},
$S:12}
C.c36.prototype={
$0(){var x=this.a,w=B.a9(x).c
w===$&&B.b()
return w.bU()?B.a9(x).N(null):B.a9(x).aK("/admin/home",null)},
$S:0}
C.c37.prototype={
$0(){return this.a.a_U(this.b)},
$S:0}
C.c38.prototype={
$0(){var x=this.a
x.q(new C.c33(x))},
$S:0}
C.c33.prototype={
$0(){var x=this.a
x.y=""
x.Q.hP(A.f6)},
$S:0}
C.c39.prototype={
$1(d){var x=this.a
return x.q(new C.c32(x,d))},
$S:7}
C.c32.prototype={
$0(){return this.a.y=A.c.l(this.b).toLowerCase()},
$S:0}
C.c3a.prototype={
$1(d){var x,w,v,u,t=this,s=null
if(t.b.a===A.f_&&t.c.length===0)return A.bm
x=t.c.length
if(x===0){x=t.d
w=x==null
v=w?s:x.gTP()
if(v==null)v="No audit records found"
x=w?s:x.gakT()
return new B.zI(D.aTl,v,x==null?"All administrative actions, fee receipts, expenses, and seat changes appear here in real-time.":x,s,s,s)}w=t.e
v=w.length
if(v===0){x=t.d
x=x==null?s:x.gTP()
return B.aF(new B.P(A.fr,B.c(x==null?"No matching audit records for this filter.":x,s,s,s,s,s,A.jD,s,s,s),s),s,s)}u=t.a
x=x>=u.z?1:0
return B.lO(s,new C.c30(u,w,t.d,t.f),v+x,A.id,s,new C.c31(),!1)},
$S:25}
C.c31.prototype={
$2(d,e){return A.ca},
$S:99}
C.c30.prototype={
$2(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j=l.b
if(e===j.length){j=l.c
j=j==null?k:j.gakS()
return new B.P(A.ay,B.aF(B.bR(D.b86,B.c(j==null?"Load older logs":j,k,k,k,k,k,k,k,k,k),new C.c2Z(l.a),k),k,k),k)}x=j[e]
j=x.h(0,"action")
w=J.B(j==null?"":j)
j=l.a
v=j.a06(x)
u=j.aCU(x)
t=j.a21(x.h(0,"timestamp"))
s=t!=null?B.aD("dd MMM yyyy, hh:mm a",k).a2(t):""
r=l.d
q=j.af1(w,r)
p=j.aD9(w,r)
r=B.i(6)
o=B.a0(q,1.2)
r=B.r(k,B.c(j.af0(w),k,k,k,k,k,B.z(k,k,q,k,k,k,k,k,k,k,k,10,k,k,A.w,k,k,!0,k,0.6,k,k,k,k,k,k),k,k,k),A.m,k,k,new B.u(p,k,o,r,k,k,A.p),k,k,k,k,A.d5,k,k,k)
o=B.c(v,k,k,k,k,k,A.hD,k,k,k)
n=y.p
m=B.a([B.V(E.Mj,A.aD,k,k,k,13),A.az,B.E(B.c(u,k,1,A.R,k,k,B.z(k,k,A.aD,k,k,k,k,k,k,k,k,11.5,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k),1,k)],n)
if(s.length!==0)A.h.B(m,B.a([A.D,B.c(s,k,k,k,k,k,B.z(k,k,A.ea,k,k,k,k,k,k,k,k,11,k,k,k,k,k,!0,k,k,k,k,k,k,k,k),k,k,k)],n))
return B.bf(!1,k,!0,new B.P(A.iU,B.q(B.a([r,A.a7,B.E(B.y(B.a([o,A.aE,B.q(m,A.k,A.f,A.i,0,k,k)],n),A.x,k,A.f,A.i,0,A.n),1,k),A.ao,A.Nn],n),A.x,A.f,A.i,0,k,k),k),k,!0,k,k,k,k,k,k,k,k,k,k,k,new C.c3_(j,d,x),k,k,k,k,k,k,k)},
$S:73}
C.c2Z.prototype={
$0(){var x=this.a
return x.q(new C.c2Y(x))},
$S:0}
C.c2Y.prototype={
$0(){return this.a.z+=100},
$S:0}
C.c3_.prototype={
$0(){return this.a.bI7(this.b,this.c)},
$S:0}
C.c2N.prototype={
$1(d){var x=this.a
return x.q(new C.c2M(x,this.b))},
$S:2}
C.c2M.prototype={
$0(){return this.a.w=this.b},
$S:0}
C.c2L.prototype={
$1(d){var x=this.a
return x.q(new C.c2K(x,this.b))},
$S:2}
C.c2K.prototype={
$0(){return this.a.x=this.b},
$S:0};(function inheritance(){var x=a.inherit,w=a.inheritMany
x(C.FK,B.jT)
x(C.aMe,B.jJ)
w(B.iw,[C.c2O,C.c2X,C.c2S,C.c2T,C.c2Q,C.c2R,C.c2P,C.c34,C.c35,C.c39,C.c3a,C.c2N,C.c2L])
w(B.jr,[C.c2W,C.c3d,C.c3e,C.c3b,C.c31,C.c30])
w(B.jq,[C.c2U,C.c2V,C.c3c,C.c36,C.c37,C.c38,C.c33,C.c32,C.c2Z,C.c2Y,C.c3_,C.c2M,C.c2K])})()
B.k4(b.typeUniverse,JSON.parse('{"FK":{"aj":[],"v":[]},"aMe":{"am":["FK"]}}'))
var y=(function rtii(){var x=B.aw
return{J:x("i4"),k:x("ag"),G:x("a3<eK<a6<e,@>>>"),s:x("a3<e>"),p:x("a3<v>"),P:x("a6<e,@>"),f:x("a6<@,@>"),K:x("Z"),D:x("P"),C:x("cJ<a6<e,@>>"),N:x("e"),q:x("kB"),z:x("@"),X:x("Z?"),T:x("e?"),H:x("~")}})();(function constants(){D.aBv=new B.oT(B.aw("oT<bp<e,@>>"))
D.aHh=new B.W(1,0.11764705882352941,0.11764705882352941,0.11764705882352941,A.A)
D.aHw=new B.W(1,0.9686274509803922,0.9686274509803922,0.9686274509803922,A.A)
D.WI=new B.W(1,0.1568627450980392,0.1568627450980392,0.1568627450980392,A.A)
D.aO0=new B.ai(20,16,20,32)
D.aTl=new B.a5(61509,"MaterialIcons",null,!1)
D.b4b=new B.A(A.oc,18,null,null,null,null)
D.b7s=new B.A(A.uR,18,null,null,null,null)
D.b86=new B.A(A.hk,18,null,null,null,null)
D.cB5={studentName:0,studentId:1,createdStudentId:2,phone:3,email:4,membershipNumber:5,releasedSeat:6,seatId:7,movedToRecycleBin:8,permanentDelete:9,amount:10,voidedAmount:11,oldAmount:12,newAmount:13,receiptNumber:14,paymentMethod:15,method:16,requestType:17,rejectionReason:18,planName:19,planStartDate:20,planEndDate:21,membershipStatus:22,pendingDueBalance:23,walletBalance:24,title:25,category:26,itemType:27,displayName:28}
D.ako=new B.aM(D.cB5,["Student Name","Student ID","Student ID","Phone","Email","Membership #","Released Seat","Desk / Seat","Moved to Recycle Bin","Permanent Delete","Amount (\u20b9)","Voided Amount (\u20b9)","Previous Amount (\u20b9)","New Amount (\u20b9)","Receipt #","Payment Method","Payment Method","Request Type","Rejection Reason","Plan Name","Plan Start","Plan End","Status","Pending Dues (\u20b9)","Wallet Credit (\u20b9)","Title","Category","Item Type","Item Name"],B.aw("aM<e,e>"))
D.b7z=new B.A(A.kA,14,A.aR,null,null,null)
D.cCp=new B.P(A.C0,D.b7z,null)
D.cQh=new B.ap(1/0,60)
D.cWb=new B.T(!0,null,null,null,null,null,17.5,A.w,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cXp=new B.T(!0,null,null,null,null,null,10.5,A.X,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cXY=new B.T(!0,A.hU,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,A.h9,null,null,null,null,null,null,null,null)})()};
(a=>{a["S+lFDoK+aecklbDFr1J4DN0IM7Y="]=a.current})($__dart_deferred_initializers__);