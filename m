Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163788;
	b=SLRdFMIh+W9yFhLhsNwYrB8dGsq1UhR4vF6epetANnr7VXpieNbjt2FqcQ4bljVNxsFw
	 QD7eT4P37dyPBqC+gSwJFV7ZvlYRHwP/gt6o7ufCtmoo06vojWsqa00kX9VpAPgegYbmH
	 WzjR4hdoCdkxNgZUF/o8RaLGnodmJco9uAaSeyZRMZjPywVjdmhfFsiU0/ag74NUoClFo
	 LHipxoFEMcHMcVWK1ZeOp+FVZ0SmItJPDn6St3HIGfOZ2m38H0IxkCJuSZBR6Yl0qWXcu
	 sz1OBsfr2DSy2aq3NH8q2BJV1WPITamYn2j1h5XCcnCe0iqi8R4P1dWy9BqmjFXmILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163788;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ihY5UrnR4ryjllgWErg9SjY+dKtp4E3aOuS+i1fWyZo=;
	b=oaA1uZgX5xt9vwAc8kN4OpSEg0cKw6lnUGphC5hXAcEGNnFwIAhNpJgMOiJ3lwnhdbWU
	 jtBDFP2ojks9T/JJvSq1AKcYOfpVJHOTTQJ13ziCg+d1rEdjYZGaet1GCt2C1q/Z/D7qy
	 xBfNM/k2HeEDPZrd9Vhyqys71XHYXEKzMdrprxGXIIt7T9lR0cW59lKsjlG6vhPGb0miY
	 glUqOebaPXOuwhuFA6nOJj3FoQL6CQfGijJzHWtbSIkLSuY03ZlIxhvBKyILlBNa9Ixbn
	 nhanRjBp8Px1Z88e0HOoiUcxNpArtFTL6ahkrjNhGbYBupg55Ora37IPqrbeljAseuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1009606A31A
	for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 01:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1009606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-58b2e1bb8a3so1927355b6e.1
        for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 17:56:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798163787; x=1798768587;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ihY5UrnR4ryjllgWErg9SjY+dKtp4E3aOuS+i1fWyZo=;
        b=r5VBLoLrfE+RZcnrV3NgTU6S2CDMItNxFH+QbiEkcHcRjsDYscxwouLYXx15OqdQHR
         MUVnr99hXL15FoN3ImpGeXA5LRIQfjfEB0W9ZjVTfkazP7JEADndhFUgQpo+laZyyqVI
         bjc3KdlqasjI+rj2Wl86L6WQ8DJ4O7hCc97I1xZXPq62fx5APidZuABWQBRsS00Ip+wa
         9gRaiev9DBXZBrWIY1cvT/45HdsZvOLglAGWerp9C2w9TZDlqQK6WodzDRHU5Gv0dpMO
         vGAw2Uw0VKDFigoT/NsPd7GsDyMT+tRTEAbwXsoX3tZjYFQhS5C6zp7F+kIyRyQTICKw
         cnzA==
X-Gm-Message-State: AB4q+uF8KQXYzuHFvONppnwPecaYAh+YZhKwA9O/P4yNyyErI6W1NOqu
	5mscBBEg0uMBOY7opNO/6ax3cmIsb03YYRT6tmfMVi+242vWjn5AIR/JyLAZpPUVQF/nnNrKN5T
	Qp1BFqN30gBel8NH/HASPkl4WNQlxXC0gkc+i12a+AcBTqrtyZ4Atpw1tiWs=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c121:b0:57f:d2f:9fe8 with SMTP id
 5614622812f47-5892dc8f9efmr7867693b6e.40.1798163786472; Thu, 24 Dec 2026
 17:56:26 -0800 (PST)
Date: Thu, 24 Dec 2026 17:56:26 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2dcd4a.c821cf8b.1dec71.0008.GAE@google.com>
Subject: [moderation/CI] Re: mm/mglru: walk page tables under per-VMA locks
From: syzbot ci <syzbot+ci2ed1facccc2843ef@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v2] mm/mglru: walk page tables under per-VMA locks
https://lore.kernel.org/all/20261217120221.4124777-1-hanchuanhua802@gmail.c=
om
* [RFC PATCH v2 1/4] mm/mglru: make should_skip_vma() take the VMA and the =
walk
* [RFC PATCH v2 2/4] mm/mglru: walk page tables under per-VMA locks
* [RFC PATCH v2 3/4] mm/mglru: hand off VMA locks without dropping the PTE =
lock
* [RFC PATCH v2 4/4] mm/mglru: update the docs for the per-VMA lock walk

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/4dd936e0-13d7-4b57-b289-e341e6026451

***

kernel build error

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm=
.git
base:      14b95caa99603d7d1c5554485075c7363a5d50f8
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/474423b3-9bf3-4439-afa8-75702d50260=
a/config

mm/vmscan.c:3749:9: error: call to undeclared function 'trylock_next_vma'; =
ISO C99 and later do not support implicit function declarations [-Wimplicit=
-function-declaration]
mm/vmscan.c:3749:7: error: incompatible integer to pointer conversion assig=
ning to 'struct vm_area_struct *' from 'int' [-Wint-conversion]
mm/vmscan.c:3764:12: error: call to undeclared function 'vma_rcu_iter_last_=
end'; ISO C99 and later do not support implicit function declarations [-Wim=
plicit-function-declaration]
mm/vmscan.c:3883:9: error: call to undeclared function 'trylock_next_vma'; =
ISO C99 and later do not support implicit function declarations [-Wimplicit=
-function-declaration]
mm/vmscan.c:3883:7: error: incompatible integer to pointer conversion assig=
ning to 'struct vm_area_struct *' from 'int' [-Wint-conversion]
mm/vmscan.c:3889:12: error: call to undeclared function 'vma_rcu_iter_last_=
end'; ISO C99 and later do not support implicit function declarations [-Wim=
plicit-function-declaration]

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[akpm@linux-foundation.org axelrasmussen@google.com baohua@kernel.org baoli=
n.wang@linux.alibaba.com baoquan.he@linux.dev corbet@lwn.net david@kernel.o=
rg hanchuanhua802@gmail.com hanchuanhua@xiaomi.com hannes@cmpxchg.org hughd=
@google.com jannh@google.com kaleshsingh@google.com kasong@tencent.com liam=
@infradead.org linux-doc@vger.kernel.org linux-kernel@vger.kernel.org linux=
-mm@kvack.org ljs@kernel.org mhocko@kernel.org mhocko@suse.com pfalcato@sus=
e.de qi.zheng@linux.dev rdunlap@infradead.org ridong.chen@linux.dev rppt@ke=
rnel.org shakeel.butt@linux.dev skhan@linuxfoundation.org surenb@google.com=
 vbabka@kernel.org wangzicheng@honor.com weixugc@google.com willy@infradead=
.org yuanchu@google.com yuzhao@google.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

